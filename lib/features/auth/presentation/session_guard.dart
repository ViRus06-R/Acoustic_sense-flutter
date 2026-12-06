import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/application/realtime.dart';
import '../../../core/application/sync.dart';
import '../../../core/models/models.dart';
import '../../../core/providers.dart';
import '../../../core/realtime/realtime_event.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/log.dart';
import '../../profile/application/profile_controller.dart';
import '../../settings/application/settings_controller.dart';
import '../application/auth_controller.dart';

/// App-wide session behaviour:
/// * idle timeout (server setting) -> "Your session expired", return after login
/// * biometric unlock after N minutes in the background (if enabled)
/// * pauses real-time in the background and resumes in the foreground
/// * push: permission explainer, device token registration, local alerts
///   while open (respecting preferences), tap -> Alert detail.
class SessionGuard extends ConsumerStatefulWidget {
  const SessionGuard({super.key, required this.child});
  final Widget child;

  @override
  ConsumerState<SessionGuard> createState() => _SessionGuardState();
}

class _SessionGuardState extends ConsumerState<SessionGuard> {
  late final AppLifecycleListener _lifecycle;
  DateTime _lastInteraction = DateTime.now();
  DateTime? _backgroundAt;
  Timer? _idleTimer;
  StreamSubscription<RealtimeEvent>? _alertSub;
  StreamSubscription<String>? _tapSub;
  StreamSubscription<String>? _tokenSub;
  bool _pushStarted = false;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onHide: _onBackground,
      onShow: _onForeground,
    );
    _idleTimer = Timer.periodic(
      const Duration(seconds: 20),
      (_) => _checkIdle(),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _idleTimer?.cancel();
    _alertSub?.cancel();
    _tapSub?.cancel();
    _tokenSub?.cancel();
    super.dispose();
  }

  void _onBackground() {
    _backgroundAt = DateTime.now();
    ref.read(realtimeStatusProvider.notifier).onBackground();
  }

  void _onForeground() {
    ref.read(realtimeStatusProvider.notifier).onForeground();
    final since = _backgroundAt;
    _backgroundAt = null;
    final auth = ref.read(authControllerProvider);
    if (since != null &&
        auth.isAuthenticated &&
        ref.read(biometricEnabledProvider) &&
        DateTime.now().difference(since) >=
            ref.read(appConfigProvider).biometricLockAfter) {
      ref.read(authControllerProvider.notifier).lock();
    }
    _checkIdle();
  }

  void _checkIdle() {
    final auth = ref.read(authControllerProvider);
    if (!auth.isAuthenticated || auth.offlineSession) return;
    if (DateTime.now().difference(_lastInteraction) > auth.sessionTimeout) {
      ref.read(authControllerProvider.notifier).expireSession();
    }
  }

  // ---------------------------------------------------------------- push

  Future<void> _startPush() async {
    if (_pushStarted) return;
    _pushStarted = true;
    final push = ref.read(pushServiceProvider);
    await push.init();
    _tapSub ??= push.onAlertTapped.listen(
      (id) => ref.read(routerProvider).push('/alert/$id'),
    );
    await _maybeAskPermission();
    await _registerToken();
    _tokenSub ??= push.onTokenRefresh.listen((t) => _sendToken(t));
    _alertSub ??= ref.read(realtimeEventsProvider).listen(_onRealtime);
  }

  Future<void> _maybeAskPermission() async {
    final push = ref.read(pushServiceProvider);
    final kv = ref.read(keyValueStoreProvider);
    if (kv.get('push.explained') == '1') return;
    if (!await push.needsPermissionPrompt()) return;
    final ctx = rootNavigatorKey.currentContext;
    if (ctx == null || !ctx.mounted) return;
    final go = await showDialog<bool>(
      context: ctx,
      builder: (c) => AlertDialog(
        icon: const Icon(
          Icons.notifications_active_outlined,
          color: AppColors.tealDark,
          size: 36,
        ),
        title: const Text(
          'Get alerted the moment a machine sounds wrong',
          style: AppText.title,
        ),
        content: const Text(
          'Acoustic Sense can notify you about anomaly, warning and offline alerts for your sites, '
          'even when the app is closed. Android will ask for permission next. You can change this '
          'later in system settings.',
          style: AppText.body,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: const Text('Not now'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Continue'),
          ),
        ],
      ),
    );
    await kv.put('push.explained', '1');
    if (go == true) await push.requestPermission();
  }

  Future<void> _registerToken() async {
    final t = await ref.read(pushServiceProvider).deviceToken();
    if (t != null) await _sendToken(t);
  }

  Future<void> _sendToken(String token) async {
    try {
      final platform = kIsWeb ? 'web' : (Platform.isIOS ? 'ios' : 'android');
      await ref.read(authRepositoryProvider).registerDevice(token, platform);
    } catch (e) {
      Log.w('device registration failed', e);
    }
  }

  Future<void> _onRealtime(RealtimeEvent e) async {
    if (e is! AlertRaised) return;
    final user = ref.read(currentUserProvider);
    if (user == null || !user.notifyVia.includesPush) return;
    final matrix = await ref.read(notificationMatrixProvider.future);
    if (!matrix.forSeverity(e.alert.severity).push) return;
    final a = e.alert;
    await ref
        .read(pushServiceProvider)
        .showAlert(
          alertId: a.id,
          title: '${a.machineName}: ${a.severity.label}',
          body: a.severity == AlertSeverity.offline
              ? 'No heartbeat from ${a.nodeId}'
              : 'Score ${a.score.toStringAsFixed(3)} vs thr ${a.threshold.toStringAsFixed(3)}',
        );
  }

  @override
  Widget build(BuildContext context) {
    // Keep these alive for the whole session.
    ref.watch(pendingSyncProvider);
    ref.watch(realtimeStatusProvider);
    ref.listen<bool>(authControllerProvider.select((s) => s.isAuthenticated), (
      prev,
      signedIn,
    ) {
      if (signedIn) {
        _lastInteraction = DateTime.now();
        WidgetsBinding.instance.addPostFrameCallback((_) => _startPush());
      } else {
        _pushStarted = false;
        _alertSub?.cancel();
        _alertSub = null;
      }
    });
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (_) => _lastInteraction = DateTime.now(),
      child: widget.child,
    );
  }
}
