import '../config/app_config.dart';
import '../models/models.dart';
import '../network/api_exception.dart';
import '../network/auth_interceptor.dart';
import 'mock_backend.dart';

/// Simulates the network boundary for MOCK repositories: latency, offline
/// failures, and authentication via the in-memory access token.
class MockGateway {
  MockGateway(this.backend, this.tokens, this.config);

  final MockBackend backend;
  final AccessTokenHolder tokens;
  final AppConfig config;

  Future<void> _wire() async {
    if (config.mockLatency > Duration.zero) {
      await Future<void>.delayed(config.mockLatency);
    }
    if (backend.simulateOffline) throw const ApiException.network();
  }

  /// An authenticated call; [fn] receives the signed-in user.
  Future<T> call<T>(T Function(AppUser user) fn) async {
    await _wire();
    final user = backend.userForToken(tokens.token);
    final result = fn(user);
    backend.flushEvents();
    return result;
  }

  /// An unauthenticated call (sign in, sign up, password reset).
  Future<T> open<T>(T Function() fn) async {
    await _wire();
    return fn();
  }
}
