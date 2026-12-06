import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../core/application/connectivity.dart';
import '../../../core/application/site_scope.dart';
import '../../../core/models/admin_models.dart';
import '../../../core/models/auth_models.dart';
import '../../../core/models/models.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/format.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_messenger.dart';
import '../../../core/widgets/dialogs.dart';
import '../../../core/widgets/misc_widgets.dart';
import '../../../core/widgets/status_pill.dart';
import '../../auth/application/auth_controller.dart';
import '../../auth/application/auth_forms.dart';
import '../../auth/presentation/widgets/auth_widgets.dart';
import '../application/profile_controller.dart';

final _versionProvider = FutureProvider<String>((ref) async {
  try {
    final i = await PackageInfo.fromPlatform();
    return '${i.version} (${i.buildNumber})';
  } catch (_) {
    return '1.0.0';
  }
});

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  final _form = GlobalKey<FormState>();
  late final AppUser _user = ref.read(currentUserProvider)!;
  late final _name = TextEditingController(text: _user.name);
  late final _phone = TextEditingController(text: _user.phone);
  late NotifyVia _notify = _user.notifyVia;
  Map<String, String> _errors = {};
  bool _busy = false;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _errors = {});
    if (!(_form.currentState?.validate() ?? false)) return;
    setState(() => _busy = true);
    try {
      await ref
          .read(profileActionsProvider)
          .update(
            ProfileUpdate(
              name: _name.text.trim(),
              phone: _phone.text.trim().isEmpty ? null : _phone.text.trim(),
              notifyVia: _notify,
            ),
          );
      showAppMessage('Profile saved.', tone: Tone.success);
    } catch (e) {
      final err = ApiException.from(e);
      setState(() => _errors = err.fieldErrors);
      if (err.fieldErrors.isEmpty) {
        showAppMessage(err.message, tone: Tone.danger);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _toggleBiometric(bool v) async {
    if (v) {
      final bio = ref.read(biometricServiceProvider);
      if (!await bio.isAvailable()) {
        showAppMessage(
          'No fingerprint or face unlock is set up on this phone.',
          tone: Tone.warning,
        );
        return;
      }
      if (!await bio.authenticate('Confirm to turn on biometric unlock')) {
        return;
      }
    }
    await ref.read(biometricEnabledProvider.notifier).set(v);
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider) ?? _user;
    final sites = ref.watch(sitesProvider).value ?? const <Site>[];
    final biometric = ref.watch(biometricEnabledProvider);
    final isMock = ref.watch(appConfigProvider).isMock;
    final config = ref.watch(appConfigProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('My profile')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.xxl,
        ),
        children: [
          Row(
            children: [
              InitialsAvatar(user.initials, size: 56),
              const SizedBox(width: AppSpacing.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(user.name, style: AppText.title),
                    Text(user.email, style: AppText.muted),
                    const SizedBox(height: 4),
                    RoleChip(user.role),
                  ],
                ),
              ),
            ],
          ),
          const SectionHeader('Details'),
          AppCard(
            child: Form(
              key: _form,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    controller: _name,
                    decoration: InputDecoration(
                      labelText: 'Name',
                      errorText: _errors['name'],
                    ),
                    validator: Validators.name,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  TextFormField(
                    controller: _phone,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      labelText: 'Phone',
                      errorText: _errors['phone'],
                    ),
                    validator: Validators.phone,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  DropdownButtonFormField<NotifyVia>(
                    isExpanded: true,
                    initialValue: _notify,
                    decoration: const InputDecoration(
                      labelText: 'Notify me via',
                    ),
                    items: [
                      for (final n in NotifyVia.values)
                        DropdownMenuItem(value: n, child: Text(n.label)),
                    ],
                    onChanged: (v) => setState(() => _notify = v ?? _notify),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  FilledButton(
                    onPressed: _busy ? null : _save,
                    child: const Text('Save details'),
                  ),
                ],
              ),
            ),
          ),
          const SectionHeader('Site access'),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    for (final s in sites)
                      StatusPill(
                        label: s.name,
                        tone: Tone.brand,
                        showDot: false,
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                const Text(
                  'Ask an administrator to change your site access.',
                  style: AppText.caption,
                ),
              ],
            ),
          ),
          const SectionHeader('Security'),
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.password_rounded),
                  title: const Text('Change password'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => showModalBottomSheet<void>(
                    context: context,
                    isScrollControlled: true,
                    builder: (_) => const _ChangePasswordSheet(),
                  ),
                ),
                SwitchListTile(
                  secondary: const Icon(Icons.fingerprint),
                  title: const Text('Biometric unlock'),
                  subtitle: Text(
                    'Ask for fingerprint or face after ${config.biometricLockAfter.inMinutes} min in the background',
                  ),
                  value: biometric,
                  onChanged: _toggleBiometric,
                ),
              ],
            ),
          ),
          const SectionHeader('Active sessions'),
          const _Sessions(),
          if (isMock) ...[
            const SectionHeader('Demo tools (MOCK mode only)'),
            AppCard(
              padding: EdgeInsets.zero,
              child: SwitchListTile(
                secondary: const Icon(Icons.wifi_off_rounded),
                title: const Text('Simulate offline'),
                subtitle: const Text(
                  'Shows cached data and queues acknowledgements',
                ),
                value: ref.watch(simulateOfflineProvider),
                onChanged: ref.read(simulateOfflineProvider.notifier).set,
              ),
            ),
          ],
          const SectionHeader('About'),
          AppCard(
            child: Column(
              children: [
                InfoRow(
                  'App version',
                  ref.watch(_versionProvider).value ?? '-',
                ),
                InfoRow('Data source', isMock ? 'MOCK (demo data)' : 'LIVE'),
                InfoRow('Timezone', Fmt.timezoneName),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.dangerDark,
            ),
            onPressed: () =>
                ref.read(authControllerProvider.notifier).signOut(),
            icon: const Icon(Icons.logout),
            label: const Text('Sign out'),
          ),
        ],
      ),
    );
  }
}

class _Sessions extends ConsumerWidget {
  const _Sessions();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sessions = ref.watch(sessionsProvider);
    final actions = ref.read(profileActionsProvider);
    return AppCard(
      padding: EdgeInsets.zero,
      child: sessions.when(
        loading: () => const Padding(
          padding: EdgeInsets.all(AppSpacing.lg),
          child: Center(child: CircularProgressIndicator()),
        ),
        error: (e, _) => ListTile(
          title: const Text('Could not load sessions'),
          trailing: TextButton(
            onPressed: () => ref.invalidate(sessionsProvider),
            child: const Text('Retry'),
          ),
        ),
        data: (list) => Column(
          children: [
            for (final s in list)
              ListTile(
                leading: Icon(
                  s.current ? Icons.smartphone : Icons.devices_other,
                ),
                title: Text(s.device + (s.current ? ' (this device)' : '')),
                subtitle: Text(
                  '${s.location ?? 'Unknown location'} · ${Fmt.relative(s.lastActiveAt)}',
                ),
                trailing: s.current
                    ? null
                    : TextButton(
                        onPressed: () async {
                          try {
                            await actions.revokeSession(s.id);
                            showAppMessage(
                              'Signed out ${s.device}.',
                              tone: Tone.success,
                            );
                          } catch (e) {
                            showAppMessage(
                              ApiException.from(e).message,
                              tone: Tone.danger,
                            );
                          }
                        },
                        child: const Text('Sign out'),
                      ),
              ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: OutlinedButton(
                onPressed: () async {
                  final ok = await confirmDialog(
                    context,
                    title: 'Sign out everywhere?',
                    message: 'Every session, including this one, will be signed out.',
                    confirmLabel: 'Sign out everywhere',
                    destructive: true,
                  );
                  if (!ok) return;
                  try {
                    await actions.signOutEverywhere();
                  } catch (e) {
                    showAppMessage(
                      ApiException.from(e).message,
                      tone: Tone.danger,
                    );
                  }
                },
                child: const Text('Sign out everywhere'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChangePasswordSheet extends ConsumerStatefulWidget {
  const _ChangePasswordSheet();

  @override
  ConsumerState<_ChangePasswordSheet> createState() =>
      _ChangePasswordSheetState();
}

class _ChangePasswordSheetState extends ConsumerState<_ChangePasswordSheet> {
  final _form = GlobalKey<FormState>();
  final _current = TextEditingController();
  final _next = TextEditingController();
  final _confirm = TextEditingController();
  Map<String, String> _errors = {};
  bool _busy = false;

  @override
  void dispose() {
    _current.dispose();
    _next.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _errors = {});
    if (!(_form.currentState?.validate() ?? false)) return;
    setState(() => _busy = true);
    try {
      await ref
          .read(profileActionsProvider)
          .changePassword(_current.text, _next.text);
      if (!mounted) return;
      Navigator.pop(context);
      showAppMessage('Password changed.', tone: Tone.success);
    } catch (e) {
      final err = ApiException.from(e);
      setState(() => _errors = err.fieldErrors);
      if (err.fieldErrors.isEmpty) {
        showAppMessage(err.message, tone: Tone.danger);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final policy =
        ref.watch(passwordPolicyProvider).value ?? const PasswordPolicy();
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            0,
            AppSpacing.xl,
            AppSpacing.xl,
          ),
          child: Form(
            key: _form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text('Change password', style: AppText.title),
                const SizedBox(height: AppSpacing.lg),
                PasswordField(
                  controller: _current,
                  label: 'Current password',
                  errorText: _errors['currentPassword'],
                  validator: (v) => Validators.required(v, 'Current password'),
                ),
                const SizedBox(height: AppSpacing.lg),
                PasswordField(
                  controller: _next,
                  label: 'New password',
                  autofillHints: const [AutofillHints.newPassword],
                  errorText: _errors['newPassword'],
                  onChanged: (_) => setState(() {}),
                  validator: (v) => Validators.password(v, policy),
                ),
                PasswordPolicyFeedback(password: _next.text, policy: policy),
                const SizedBox(height: AppSpacing.lg),
                PasswordField(
                  controller: _confirm,
                  label: 'Confirm new password',
                  textInputAction: TextInputAction.done,
                  validator: (v) => Validators.confirm(v, _next.text),
                ),
                const SizedBox(height: AppSpacing.xl),
                FilledButton(
                  onPressed: _busy ? null : _save,
                  child: const Text('Change password'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
