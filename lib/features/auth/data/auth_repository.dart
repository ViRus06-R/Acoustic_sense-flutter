import '../../../core/mock/mock_gateway.dart';
import '../../../core/models/admin_models.dart';
import '../../../core/models/auth_models.dart';
import '../../../core/models/models.dart';
import '../../../core/network/api_client.dart';

abstract class AuthRepository {
  Future<LoginResponse> login(String email, String password);
  Future<AuthTokens> refresh(String refreshToken);
  Future<MeResponse> me();
  Future<void> logout(String? refreshToken);
  Future<void> register(RegistrationRequest request);
  Future<void> resendVerification(String email);
  Future<void> verifyEmail(String token);
  Future<void> forgotPassword(String email);
  Future<void> resetPassword(String token, String password);
  Future<void> setPassword(String token, String password);
  Future<void> changePassword(String current, String next);
  Future<List<PublicSite>> publicSites();
  Future<PasswordPolicy> passwordPolicy();
  Future<List<ActiveSession>> sessions();
  Future<void> revokeSession(String id);
  Future<void> revokeAllSessions();
  Future<AppUser> updateProfile(ProfileUpdate update);
  Future<void> registerDevice(String token, String platform);
  Future<void> unregisterDevice(String token);
}

class ApiAuthRepository implements AuthRepository {
  ApiAuthRepository(this.api);
  final ApiClient api;

  @override
  Future<LoginResponse> login(String email, String password) => api.post(
    '/api/auth/login',
    skipAuth: true,
    body: {'email': email.trim(), 'password': password},
    parse: (d) => LoginResponse.fromJson(asMap(d)),
  );

  @override
  Future<AuthTokens> refresh(String refreshToken) => api.post(
    '/api/auth/refresh',
    skipAuth: true,
    body: {'refreshToken': refreshToken},
    parse: (d) => AuthTokens.fromJson(asMap(d)),
  );

  @override
  Future<MeResponse> me() =>
      api.get('/api/auth/me', parse: (d) => MeResponse.fromJson(asMap(d)));

  @override
  Future<void> logout(String? refreshToken) =>
      api.postVoid('/api/auth/logout', body: {'refreshToken': refreshToken});

  @override
  Future<void> register(RegistrationRequest r) =>
      api.postVoid('/api/auth/register', skipAuth: true, body: r.toJson());

  @override
  Future<void> resendVerification(String email) => api.postVoid(
    '/api/auth/resend-verification',
    skipAuth: true,
    body: {'email': email.trim()},
  );

  @override
  Future<void> verifyEmail(String token) => api.postVoid(
    '/api/auth/verify-email',
    skipAuth: true,
    body: {'token': token},
  );

  @override
  Future<void> forgotPassword(String email) => api.postVoid(
    '/api/auth/forgot-password',
    skipAuth: true,
    body: {'email': email.trim()},
  );

  @override
  Future<void> resetPassword(String token, String password) => api.postVoid(
    '/api/auth/reset-password',
    skipAuth: true,
    body: {'token': token, 'password': password},
  );

  @override
  Future<void> setPassword(String token, String password) => api.postVoid(
    '/api/auth/set-password',
    skipAuth: true,
    body: {'token': token, 'password': password},
  );

  @override
  Future<void> changePassword(String current, String next) => api.postVoid(
    '/api/auth/change-password',
    body: {'currentPassword': current, 'newPassword': next},
  );

  @override
  Future<List<PublicSite>> publicSites() => api.get(
    '/api/auth/public-sites',
    parse: (d) => asList(d, PublicSite.fromJson),
  );

  @override
  Future<PasswordPolicy> passwordPolicy() => api.get(
    '/api/auth/password-policy',
    parse: (d) => PasswordPolicy.fromJson(asMap(d)),
  );

  @override
  Future<List<ActiveSession>> sessions() => api.get(
    '/api/auth/sessions',
    parse: (d) => asList(d, ActiveSession.fromJson),
  );

  @override
  Future<void> revokeSession(String id) => api.delete('/api/auth/sessions/$id');

  @override
  Future<void> revokeAllSessions() =>
      api.postVoid('/api/auth/sessions/revoke-all');

  @override
  Future<AppUser> updateProfile(ProfileUpdate u) => api.patch(
    '/api/me/profile',
    body: u.toJson(),
    parse: (d) => AppUser.fromJson(asMap(d)),
  );

  @override
  Future<void> registerDevice(String token, String platform) => api.postVoid(
    '/api/devices',
    body: {'token': token, 'platform': platform},
  );

  @override
  Future<void> unregisterDevice(String token) =>
      api.delete('/api/devices/${Uri.encodeComponent(token)}');
}

class MockAuthRepository implements AuthRepository {
  MockAuthRepository(this.gw);
  final MockGateway gw;

  @override
  Future<LoginResponse> login(String email, String password) =>
      gw.open(() => gw.backend.login(email, password));

  @override
  Future<AuthTokens> refresh(String refreshToken) =>
      gw.open(() => gw.backend.refresh(refreshToken));

  @override
  Future<MeResponse> me() => gw.call(gw.backend.me);

  @override
  Future<void> logout(String? refreshToken) =>
      gw.open(() => gw.backend.logout(refreshToken));

  @override
  Future<void> register(RegistrationRequest r) =>
      gw.open(() => gw.backend.register(r));

  @override
  Future<void> resendVerification(String email) =>
      gw.open(() => gw.backend.resendVerification(email));

  @override
  Future<void> verifyEmail(String token) =>
      gw.open(() => gw.backend.verifyEmail(token));

  @override
  Future<void> forgotPassword(String email) =>
      gw.open(() => gw.backend.forgotPassword(email));

  @override
  Future<void> resetPassword(String token, String password) =>
      gw.open(() => gw.backend.resetPassword(token, password));

  @override
  Future<void> setPassword(String token, String password) =>
      gw.open(() => gw.backend.resetPassword(token, password));

  @override
  Future<void> changePassword(String current, String next) =>
      gw.call((u) => gw.backend.changePassword(u, current, next));

  @override
  Future<List<PublicSite>> publicSites() =>
      gw.open(() => gw.backend.publicSites());

  @override
  Future<PasswordPolicy> passwordPolicy() =>
      gw.open(() => gw.backend.passwordPolicy);

  @override
  Future<List<ActiveSession>> sessions() => gw.call(gw.backend.sessions);

  @override
  Future<void> revokeSession(String id) =>
      gw.call((u) => gw.backend.revokeSession(u, id));

  @override
  Future<void> revokeAllSessions() => gw.call(gw.backend.revokeAllSessions);

  @override
  Future<AppUser> updateProfile(ProfileUpdate p) =>
      gw.call((u) => gw.backend.updateProfile(u, p));

  @override
  Future<void> registerDevice(String token, String platform) =>
      gw.call((u) => gw.backend.registerDevice(u, token, platform));

  @override
  Future<void> unregisterDevice(String token) =>
      gw.call((u) => gw.backend.unregisterDevice(u, token));
}
