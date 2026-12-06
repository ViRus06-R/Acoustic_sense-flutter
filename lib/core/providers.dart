import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/alerts/data/alerts_repository.dart';
import '../features/auth/application/auth_controller.dart';
import '../features/auth/data/auth_repository.dart';
import '../features/dashboard/data/dashboard_repository.dart';
import '../features/machines/data/machines_repository.dart';
import '../features/nodes/data/nodes_repository.dart';
import '../features/notifications/data/notifications_repository.dart';
import '../features/reports/data/reports_repository.dart';
import '../features/settings/data/settings_repository.dart';
import '../features/settings/data/sites_repository.dart';
import '../features/users/data/users_repository.dart';
import 'config/app_config.dart';
import 'mock/mock_backend.dart';
import 'mock/mock_gateway.dart';
import 'mock/mock_realtime_channel.dart';
import 'network/api_client.dart';
import 'network/auth_interceptor.dart';
import 'push/push_service.dart';
import 'realtime/realtime_channel.dart';
import 'security/biometric_service.dart';
import 'storage/cache_store.dart';
import 'storage/key_value_store.dart';
import 'storage/token_store.dart';
import 'utils/export_service.dart';

// ---------------------------------------------------------------- platform
// These are overridden in main() and in tests.

final appConfigProvider = Provider<AppConfig>(
  (ref) => AppConfig.fromEnvironment(),
);

final keyValueStoreProvider = Provider<KeyValueStore>(
  (ref) => MemoryKeyValueStore(),
);

final tokenStoreProvider = Provider<TokenStore>((ref) => SecureTokenStore());

final exportServiceProvider = Provider<ExportService>(
  (ref) => ShareSheetExportService(),
);

final pushServiceProvider = Provider<PushService>((ref) => NoopPushService());

final biometricServiceProvider = Provider<BiometricService>(
  (ref) => LocalBiometricService(),
);

// ---------------------------------------------------------------- core

final cacheStoreProvider = Provider<CacheStore>(
  (ref) => CacheStore(ref.watch(keyValueStoreProvider)),
);

final accessTokenProvider = Provider<AccessTokenHolder>(
  (ref) => AccessTokenHolder(),
);

final mockBackendProvider = Provider<MockBackend>((ref) {
  final b = MockBackend();
  ref.onDispose(b.dispose);
  return b;
});

final mockGatewayProvider = Provider<MockGateway>(
  (ref) => MockGateway(
    ref.watch(mockBackendProvider),
    ref.watch(accessTokenProvider),
    ref.watch(appConfigProvider),
  ),
);

/// Dio without the auth interceptor, used only for token refresh.
final _refreshDioProvider = Provider<Dio>(
  (ref) => ApiClient.createDio(ref.watch(appConfigProvider)),
);

final dioProvider = Provider<Dio>((ref) {
  final dio = ApiClient.createDio(ref.watch(appConfigProvider));
  final refreshApi = ApiAuthRepository(
    ApiClient(ref.watch(_refreshDioProvider)),
  );
  dio.interceptors.insert(
    0,
    AuthInterceptor(
      dio: dio,
      tokens: ref.watch(accessTokenProvider),
      refresh: () =>
          ref.read(authControllerProvider.notifier).refreshTokens(refreshApi),
      onAuthFailure: () =>
          ref.read(authControllerProvider.notifier).expireSession(),
    ),
  );
  return dio;
});

final apiClientProvider = Provider<ApiClient>(
  (ref) => ApiClient(ref.watch(dioProvider)),
);

bool _mock(Ref ref) => ref.watch(appConfigProvider).isMock;

// ---------------------------------------------------------------- repositories

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => _mock(ref)
      ? MockAuthRepository(ref.watch(mockGatewayProvider))
      : ApiAuthRepository(ref.watch(apiClientProvider)),
);

final sitesRepositoryProvider = Provider<SitesRepository>(
  (ref) => _mock(ref)
      ? MockSitesRepository(ref.watch(mockGatewayProvider))
      : ApiSitesRepository(ref.watch(apiClientProvider)),
);

final dashboardRepositoryProvider = Provider<DashboardRepository>(
  (ref) => _mock(ref)
      ? MockDashboardRepository(ref.watch(mockGatewayProvider))
      : ApiDashboardRepository(ref.watch(apiClientProvider)),
);

final machinesRepositoryProvider = Provider<MachinesRepository>(
  (ref) => _mock(ref)
      ? MockMachinesRepository(ref.watch(mockGatewayProvider))
      : ApiMachinesRepository(ref.watch(apiClientProvider)),
);

final alertsRepositoryProvider = Provider<AlertsRepository>(
  (ref) => _mock(ref)
      ? MockAlertsRepository(ref.watch(mockGatewayProvider))
      : ApiAlertsRepository(ref.watch(apiClientProvider)),
);

final nodesRepositoryProvider = Provider<NodesRepository>(
  (ref) => _mock(ref)
      ? MockNodesRepository(ref.watch(mockGatewayProvider))
      : ApiNodesRepository(ref.watch(apiClientProvider)),
);

final notificationsRepositoryProvider = Provider<NotificationsRepository>(
  (ref) => _mock(ref)
      ? MockNotificationsRepository(ref.watch(mockGatewayProvider))
      : ApiNotificationsRepository(ref.watch(apiClientProvider)),
);

final reportsRepositoryProvider = Provider<ReportsRepository>(
  (ref) => _mock(ref)
      ? MockReportsRepository(ref.watch(mockGatewayProvider))
      : ApiReportsRepository(ref.watch(apiClientProvider)),
);

final usersRepositoryProvider = Provider<UsersRepository>(
  (ref) => _mock(ref)
      ? MockUsersRepository(ref.watch(mockGatewayProvider))
      : ApiUsersRepository(ref.watch(apiClientProvider)),
);

final settingsRepositoryProvider = Provider<SettingsRepository>(
  (ref) => _mock(ref)
      ? MockSettingsRepository(ref.watch(mockGatewayProvider))
      : ApiSettingsRepository(ref.watch(apiClientProvider)),
);

final realtimeChannelProvider = Provider<RealtimeChannel>((ref) {
  final config = ref.watch(appConfigProvider);
  final RealtimeChannel ch = config.isMock
      ? MockRealtimeChannel(ref.watch(mockBackendProvider), config)
      : WebSocketRealtimeChannel(
          uri: config.realtimeUri(),
          accessToken: () => ref.read(accessTokenProvider).token,
        );
  ref.onDispose(ch.close);
  return ch;
});
