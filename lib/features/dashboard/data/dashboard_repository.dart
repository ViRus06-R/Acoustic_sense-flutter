import '../../../core/mock/mock_gateway.dart';
import '../../../core/models/models.dart';
import '../../../core/network/api_client.dart';

abstract class DashboardRepository {
  Future<DashboardData> dashboard(SiteScope scope);
}

class ApiDashboardRepository implements DashboardRepository {
  ApiDashboardRepository(this.api);
  final ApiClient api;

  @override
  Future<DashboardData> dashboard(SiteScope scope) => api.get(
    '/api/dashboard',
    query: {'siteId': scope.siteId, 'lineId': scope.lineId},
    parse: (d) => DashboardData.fromJson(asMap(d)),
  );
}

class MockDashboardRepository implements DashboardRepository {
  MockDashboardRepository(this.gw);
  final MockGateway gw;

  @override
  Future<DashboardData> dashboard(SiteScope scope) =>
      gw.call((u) => gw.backend.dashboard(u, scope));
}
