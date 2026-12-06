import 'package:flutter/foundation.dart';

/// Which data source the app talks to.
enum AppMode { live, mock }

/// Build-time configuration supplied through `--dart-define`.
///
/// * `API_BASE_URL`  e.g. `https://api.example.com` or `http://10.0.2.2:8000`
/// * `USE_MOCK`      `true` forces MOCK mode even when a base URL is set.
/// * `REALTIME_PATH` path of the WebSocket endpoint (default `/api/realtime`).
/// * `ENABLE_FIREBASE` `true` once google-services.json / GoogleService-Info.plist are added.
/// * `SECURE_SCREENS` hide sensitive screens from the app switcher (default true).
/// * `BIOMETRIC_LOCK_MINUTES` background time before biometric unlock (default 2).
class AppConfig {
  const AppConfig({
    required this.apiBaseUrl,
    required this.forceMock,
    this.realtimePath = '/api/realtime',
    this.enableFirebase = false,
    this.secureScreens = true,
    this.biometricLockAfter = const Duration(minutes: 2),
    this.mockLatency = const Duration(milliseconds: 350),
    this.mockTicker = true,
    this.mockTickInterval = const Duration(seconds: 3),
    this.defaultTimezone = 'Asia/Karachi',
    this.connectTimeout = const Duration(seconds: 10),
    this.receiveTimeout = const Duration(seconds: 20),
  });

  factory AppConfig.fromEnvironment() {
    const base = String.fromEnvironment('API_BASE_URL');
    const useMock = bool.fromEnvironment('USE_MOCK', defaultValue: false);
    const realtimePath = String.fromEnvironment(
      'REALTIME_PATH',
      defaultValue: '/api/realtime',
    );
    const firebase = bool.fromEnvironment('ENABLE_FIREBASE');
    const secure = bool.fromEnvironment('SECURE_SCREENS', defaultValue: true);
    const lockMinutes = int.fromEnvironment(
      'BIOMETRIC_LOCK_MINUTES',
      defaultValue: 2,
    );
    return AppConfig(
      apiBaseUrl: base.trim(),
      forceMock: useMock,
      realtimePath: realtimePath,
      enableFirebase: firebase,
      secureScreens: secure,
      biometricLockAfter: const Duration(minutes: lockMinutes),
    );
  }

  /// Configuration used by tests: MOCK, no latency, no background ticker.
  factory AppConfig.test() => const AppConfig(
    apiBaseUrl: '',
    forceMock: true,
    mockLatency: Duration.zero,
    mockTicker: false,
    secureScreens: false,
  );

  final String apiBaseUrl;
  final bool forceMock;
  final String realtimePath;
  final bool enableFirebase;
  final bool secureScreens;
  final Duration biometricLockAfter;
  final Duration mockLatency;
  final bool mockTicker;
  final Duration mockTickInterval;
  final String defaultTimezone;
  final Duration connectTimeout;
  final Duration receiveTimeout;

  /// MOCK until an API base URL is configured (or when explicitly forced).
  AppMode get mode =>
      forceMock || apiBaseUrl.isEmpty ? AppMode.mock : AppMode.live;

  bool get isMock => mode == AppMode.mock;

  /// Release builds must use HTTPS. Returns an error message or null.
  String? validate({bool releaseMode = kReleaseMode}) {
    if (mode == AppMode.mock) return null;
    final uri = Uri.tryParse(apiBaseUrl);
    if (uri == null || !uri.hasScheme || uri.host.isEmpty) {
      return 'API_BASE_URL "$apiBaseUrl" is not a valid URL.';
    }
    if (releaseMode && uri.scheme != 'https') {
      return 'Release builds require an HTTPS API_BASE_URL.';
    }
    return null;
  }

  Uri realtimeUri() {
    final base = Uri.parse(apiBaseUrl);
    return base.replace(
      scheme: base.scheme == 'https' ? 'wss' : 'ws',
      path: realtimePath,
    );
  }
}
