import '../../../core/mock/mock_gateway.dart';
import '../../../core/models/models.dart';
import '../../../core/network/api_client.dart';

abstract class NodesRepository {
  Future<List<EdgeNode>> list(NodeQuery query);
  Future<NodeSummary> summary(SiteScope scope);
  Future<List<String>> firmwareVersions();
  Future<EdgeNode> get(String id);
  Future<List<NodeMetricPoint>> metrics(String id, TimeRange range);
  Future<List<OfflineSyncEntry>> syncHistory(String id);
  Future<EdgeNode> updateConfig(String id, NodeConfig config);

  /// Sets the recalibration flag only - never a live command to the device.
  Future<EdgeNode> requestRecalibration(String id);
  Future<NodeCredentials> register(NodeDraft draft);
  Future<NodeCredentials> rotateCredentials(String id);
  Future<void> decommission(String id);
}

class ApiNodesRepository implements NodesRepository {
  ApiNodesRepository(this.api);
  final ApiClient api;

  @override
  Future<List<EdgeNode>> list(NodeQuery q) => api.get(
    '/api/nodes',
    query: {
      'siteId': q.scope.siteId,
      'lineId': q.scope.lineId,
      'status': q.statuses.map((s) => s.name),
      'firmware': q.firmware,
      'outdated': q.outdatedOnly ? true : null,
      'pendingLogs': q.pendingLogsOnly ? true : null,
    },
    parse: (d) => asList(d, EdgeNode.fromJson),
  );

  @override
  Future<NodeSummary> summary(SiteScope scope) => api.get(
    '/api/nodes/summary',
    query: {'siteId': scope.siteId, 'lineId': scope.lineId},
    parse: (d) => NodeSummary.fromJson(asMap(d)),
  );

  @override
  Future<List<String>> firmwareVersions() => api.get(
    '/api/nodes/firmware',
    parse: (d) => [for (final v in (d as List)) '$v'],
  );

  @override
  Future<EdgeNode> get(String id) =>
      api.get('/api/nodes/$id', parse: (d) => EdgeNode.fromJson(asMap(d)));

  @override
  Future<List<NodeMetricPoint>> metrics(String id, TimeRange range) => api.get(
    '/api/nodes/$id/metrics',
    query: {'range': range.apiValue},
    parse: (d) => asList(d, NodeMetricPoint.fromJson),
  );

  @override
  Future<List<OfflineSyncEntry>> syncHistory(String id) => api.get(
    '/api/nodes/$id/sync-history',
    parse: (d) => asList(d, OfflineSyncEntry.fromJson),
  );

  @override
  Future<EdgeNode> updateConfig(String id, NodeConfig c) => api.patch(
    '/api/nodes/$id/config',
    body: c.toJson(),
    parse: (d) => EdgeNode.fromJson(asMap(d)),
  );

  @override
  Future<EdgeNode> requestRecalibration(String id) => api.post(
    '/api/nodes/$id/recalibration',
    parse: (d) => EdgeNode.fromJson(asMap(d)),
  );

  @override
  Future<NodeCredentials> register(NodeDraft d) => api.post(
    '/api/nodes',
    body: d.toJson(),
    parse: (r) => NodeCredentials.fromJson(asMap(r)),
  );

  @override
  Future<NodeCredentials> rotateCredentials(String id) => api.post(
    '/api/nodes/$id/rotate-credentials',
    parse: (d) => NodeCredentials.fromJson(asMap(d)),
  );

  @override
  Future<void> decommission(String id) =>
      api.postVoid('/api/nodes/$id/decommission');
}

class MockNodesRepository implements NodesRepository {
  MockNodesRepository(this.gw);
  final MockGateway gw;

  @override
  Future<List<EdgeNode>> list(NodeQuery q) =>
      gw.call((u) => gw.backend.nodes(u, q));

  @override
  Future<NodeSummary> summary(SiteScope scope) =>
      gw.call((u) => gw.backend.nodeSummary(u, scope));

  @override
  Future<List<String>> firmwareVersions() =>
      gw.call(gw.backend.firmwareVersions);

  @override
  Future<EdgeNode> get(String id) => gw.call((u) => gw.backend.node(u, id));

  @override
  Future<List<NodeMetricPoint>> metrics(String id, TimeRange range) =>
      gw.call((u) => gw.backend.nodeMetrics(u, id, range));

  @override
  Future<List<OfflineSyncEntry>> syncHistory(String id) =>
      gw.call((u) => gw.backend.syncHistory(u, id));

  @override
  Future<EdgeNode> updateConfig(String id, NodeConfig c) =>
      gw.call((u) => gw.backend.updateNodeConfig(u, id, c));

  @override
  Future<EdgeNode> requestRecalibration(String id) =>
      gw.call((u) => gw.backend.requestRecalibration(u, id));

  @override
  Future<NodeCredentials> register(NodeDraft d) =>
      gw.call((u) => gw.backend.registerNode(u, d));

  @override
  Future<NodeCredentials> rotateCredentials(String id) =>
      gw.call((u) => gw.backend.rotateCredentials(u, id));

  @override
  Future<void> decommission(String id) =>
      gw.call((u) => gw.backend.decommission(u, id));
}
