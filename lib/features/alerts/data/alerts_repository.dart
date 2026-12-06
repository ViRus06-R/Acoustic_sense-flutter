import '../../../core/mock/mock_gateway.dart';
import '../../../core/models/models.dart';
import '../../../core/network/api_client.dart';

abstract class AlertsRepository {
  static const pageSize = 30;

  Future<Paged<Alert>> list(
    AlertQuery query, {
    int page = 1,
    int pageSize = AlertsRepository.pageSize,
  });
  Future<AlertCounts> counts(SiteScope scope);
  Future<Alert> get(String id);
  Future<Alert> acknowledge(String id);
  Future<Alert> assign(String id, String userId);
  Future<Alert> resolve(String id, MaintenanceRecord record);
  Future<List<AppUser>> assignees(String id);
}

class ApiAlertsRepository implements AlertsRepository {
  ApiAlertsRepository(this.api);
  final ApiClient api;

  @override
  Future<Paged<Alert>> list(
    AlertQuery q, {
    int page = 1,
    int pageSize = AlertsRepository.pageSize,
  }) => api.get(
    '/api/alerts',
    query: {
      'siteId': q.scope.siteId,
      'lineId': q.scope.lineId,
      'status': q.statuses.map((s) => s.name),
      'severity': q.severities.map((s) => s.name),
      'machineId': q.machineId,
      'nodeId': q.nodeId,
      'from': q.from,
      'to': q.to,
      'page': page,
      'pageSize': pageSize,
    },
    parse: (d) => Paged.parse(d, Alert.fromJson),
  );

  @override
  Future<AlertCounts> counts(SiteScope scope) => api.get(
    '/api/alerts/counts',
    query: {'siteId': scope.siteId, 'lineId': scope.lineId},
    parse: (d) => AlertCounts.fromJson(asMap(d)),
  );

  @override
  Future<Alert> get(String id) =>
      api.get('/api/alerts/$id', parse: (d) => Alert.fromJson(asMap(d)));

  @override
  Future<Alert> acknowledge(String id) => api.post(
    '/api/alerts/$id/acknowledge',
    parse: (d) => Alert.fromJson(asMap(d)),
  );

  @override
  Future<Alert> assign(String id, String userId) => api.post(
    '/api/alerts/$id/assign',
    body: {'userId': userId},
    parse: (d) => Alert.fromJson(asMap(d)),
  );

  @override
  Future<Alert> resolve(String id, MaintenanceRecord r) => api.post(
    '/api/alerts/$id/resolve',
    body: r.toJson(),
    parse: (d) => Alert.fromJson(asMap(d)),
  );

  @override
  Future<List<AppUser>> assignees(String id) => api.get(
    '/api/alerts/$id/assignees',
    parse: (d) => asList(d, AppUser.fromJson),
  );
}

class MockAlertsRepository implements AlertsRepository {
  MockAlertsRepository(this.gw);
  final MockGateway gw;

  @override
  Future<Paged<Alert>> list(
    AlertQuery q, {
    int page = 1,
    int pageSize = AlertsRepository.pageSize,
  }) => gw.call((u) => gw.backend.alerts(u, q, page, pageSize));

  @override
  Future<AlertCounts> counts(SiteScope scope) =>
      gw.call((u) => gw.backend.alertCounts(u, scope));

  @override
  Future<Alert> get(String id) => gw.call((u) => gw.backend.alert(u, id));

  @override
  Future<Alert> acknowledge(String id) =>
      gw.call((u) => gw.backend.acknowledge(u, id));

  @override
  Future<Alert> assign(String id, String userId) =>
      gw.call((u) => gw.backend.assign(u, id, userId));

  @override
  Future<Alert> resolve(String id, MaintenanceRecord r) =>
      gw.call((u) => gw.backend.resolve(u, id, r));

  @override
  Future<List<AppUser>> assignees(String id) =>
      gw.call((u) => gw.backend.assignees(u, id));
}
