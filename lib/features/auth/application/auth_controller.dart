import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/models.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/providers.dart';
import '../../../core/utils/log.dart';
import '../data/auth_repository.dart';

enum AuthStatus { unknown, unauthenticated, pendingApproval, authenticated }

class AuthState {
  const AuthState({
    required this.status,
    this.user,
    this.notice,
    this.returnTo,
    this.locked = false,
    this.sessionTimeout = const Duration(minutes: 30),
    this.pendingName,
    this.pendingSubmittedAt,
    this.offlineSession = false,
  });

  final AuthStatus status;
  final AppUser? user;

  /// Shown on the sign-in screen, e.g. "Your session expired".
  final String? notice;

  /// Where to go after signing in again.
  final String? returnTo;

  /// Biometric lock after the app was in the background.
  final bool locked;
  final Duration sessionTimeout;
  final String? pendingName;
  final DateTime? pendingSubmittedAt;

  /// Signed in from cached data while the server was unreachable.
  final bool offlineSession;

  bool get isAuthenticated => status == AuthStatus.authenticated;

  AuthState copyWith({
    AuthStatus? status,
    AppUser? user,
    String? notice,
    bool clearNotice = false,
    String? returnTo,
    bool clearReturnTo = false,
    bool? locked,
    Duration? sessionTimeout,
    bool? offlineSession,
  }) => AuthState(
    status: status ?? this.status,
    user: user ?? this.user,
    notice: clearNotice ? null : (notice ?? this.notice),
    returnTo: clearReturnTo ? null : (returnTo ?? this.returnTo),
    locked: locked ?? this.locked,
    sessionTimeout: sessionTimeout ?? this.sessionTimeout,
    pendingName: pendingName,
    pendingSubmittedAt: pendingSubmittedAt,
    offlineSession: offlineSession ?? this.offlineSession,
  );
}

final authControllerProvider = NotifierProvider<AuthController, AuthState>(
  AuthController.new,
);

/// Convenience: the signed-in user (null when signed out).
final currentUserProvider = Provider<AppUser?>(
  (ref) => ref.watch(authControllerProvider).user,
);

class AuthController extends Notifier<AuthState> {
  static const _lastUserKey = 'auth.last_user';
  static const rememberedEmailKey = 'auth.remembered_email';

  String? _refreshToken;
  bool _persist = false;
  Future<void>? _restoring;

  /// Last known router location, used to return after re-authentication.
  String? currentLocation;

  @override
  AuthState build() {
    scheduleMicrotask(restore);
    return const AuthState(status: AuthStatus.unknown);
  }

  AuthRepository get _repo => ref.read(authRepositoryProvider);

  /// Restores a session from the stored refresh token (splash screen).
  Future<void> restore() => _restoring ??= _restore();

  Future<void> _restore() async {
    try {
      final rt = await ref.read(tokenStoreProvider).readRefreshToken();
      if (rt == null) {
        state = const AuthState(status: AuthStatus.unauthenticated);
        return;
      }
      _refreshToken = rt;
      _persist = true;
      try {
        final tokens = await _repo.refresh(rt);
        await _storeTokens(tokens.accessToken, tokens.refreshToken);
        final me = await _repo.me();
        await _saveUser(me.user);
        state = AuthState(
          status: AuthStatus.authenticated,
          user: me.user,
          sessionTimeout: Duration(minutes: me.sessionTimeoutMinutes),
        );
      } on ApiException catch (e) {
        final cached = _cachedUser();
        if (e.isNetwork && cached != null) {
          // Offline start: show cached data read-only until we reconnect.
          state = AuthState(
            status: AuthStatus.authenticated,
            user: cached,
            offlineSession: true,
          );
        } else {
          await _clearLocal();
          state = const AuthState(status: AuthStatus.unauthenticated);
        }
      }
    } finally {
      _restoring = null;
    }
  }

  Future<void> signIn(
    String email,
    String password, {
    required bool rememberMe,
  }) async {
    final res = await _repo.login(email, password);
    _persist = rememberMe;
    await _storeTokens(res.accessToken, res.refreshToken);
    final kv = ref.read(keyValueStoreProvider);
    if (rememberMe) {
      await kv.put(rememberedEmailKey, email.trim());
    } else {
      await kv.remove(rememberedEmailKey);
    }
    await _saveUser(res.user);
    state = AuthState(
      status: AuthStatus.authenticated,
      user: res.user,
      returnTo: state.returnTo,
      sessionTimeout: Duration(minutes: res.sessionTimeoutMinutes),
    );
  }

  /// Called by the sign-in screen when the server says the account is
  /// verified but not yet approved.
  void showPendingApproval({String? name, DateTime? submittedAt}) {
    state = AuthState(
      status: AuthStatus.pendingApproval,
      pendingName: name,
      pendingSubmittedAt: submittedAt,
    );
  }

  /// Used by the token interceptor: rotates the refresh token and returns a
  /// new access token (or null when the session is no longer valid).
  Future<String?> refreshTokens(AuthRepository api) async {
    final rt =
        _refreshToken ?? await ref.read(tokenStoreProvider).readRefreshToken();
    if (rt == null) return null;
    final tokens = await api.refresh(rt);
    await _storeTokens(tokens.accessToken, tokens.refreshToken);
    return tokens.accessToken;
  }

  /// The server rejected our credentials (refresh failed or idle timeout).
  void expireSession({String? returnTo}) {
    if (state.status != AuthStatus.authenticated) return;
    final back = returnTo ?? currentLocation;
    unawaited(_clearLocal());
    state = AuthState(
      status: AuthStatus.unauthenticated,
      notice: 'Your session expired. Please sign in again.',
      returnTo: back,
    );
  }

  Future<void> signOut() async {
    final rt = _refreshToken;
    try {
      await _repo.logout(rt);
    } catch (e) {
      Log.w('server logout failed (continuing)', e);
    }
    await _clearLocal();
    state = const AuthState(status: AuthStatus.unauthenticated);
  }

  void consumeReturnTo() {
    if (state.returnTo != null || state.notice != null) {
      state = state.copyWith(clearReturnTo: true, clearNotice: true);
    }
  }

  void lock() {
    if (state.isAuthenticated) state = state.copyWith(locked: true);
  }

  void unlock() => state = state.copyWith(locked: false);

  void updateUser(AppUser user) {
    unawaited(_saveUser(user));
    state = state.copyWith(user: user);
  }

  /// After reconnecting from an offline start, swap in a real session.
  Future<void> revalidate() async {
    if (!state.offlineSession) return;
    final rt = _refreshToken;
    if (rt == null) return;
    try {
      final tokens = await _repo.refresh(rt);
      await _storeTokens(tokens.accessToken, tokens.refreshToken);
      final me = await _repo.me();
      state = state.copyWith(user: me.user, offlineSession: false);
    } on ApiException catch (e) {
      if (!e.isNetwork) expireSession();
    }
  }

  // ---------------------------------------------------------------- local

  Future<void> _storeTokens(String access, String refresh) async {
    ref.read(accessTokenProvider).token = access;
    _refreshToken = refresh;
    final store = ref.read(tokenStoreProvider);
    if (_persist) {
      await store.writeRefreshToken(refresh);
    } else {
      await store.clear();
    }
  }

  Future<void> _saveUser(AppUser u) =>
      ref.read(keyValueStoreProvider).put(_lastUserKey, jsonEncode(u.toJson()));

  AppUser? _cachedUser() {
    final raw = ref.read(keyValueStoreProvider).get(_lastUserKey);
    if (raw == null) return null;
    try {
      return AppUser.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  /// Clears tokens, cached data and queued actions.
  Future<void> _clearLocal() async {
    ref.read(accessTokenProvider).token = null;
    _refreshToken = null;
    await ref.read(tokenStoreProvider).clear();
    await ref.read(cacheStoreProvider).clear();
    final kv = ref.read(keyValueStoreProvider);
    await kv.remove(_lastUserKey);
    await kv.remove('offline_action_queue');
    await kv.remove('site_scope');
  }
}
