import '../../../core/mock/mock_gateway.dart';
import '../../../core/models/models.dart';
import '../../../core/network/api_client.dart';

abstract class SitesRepository {
  /// Sites (with lines) the signed-in user can access.
  Future<List<Site>> sites();
  Future<Site> createSite(String name);
  Future<Site> renameSite(String id, String name);
  Future<void> archiveSite(String id);
  Future<Line> addLine(String siteId, String name);
  Future<void> renameLine(String lineId, String name);
  Future<void> archiveLine(String lineId);
}

class ApiSitesRepository implements SitesRepository {
  ApiSitesRepository(this.api);
  final ApiClient api;

  @override
  Future<List<Site>> sites() =>
      api.get('/api/sites', parse: (d) => asList(d, Site.fromJson));

  @override
  Future<Site> createSite(String name) => api.post(
    '/api/sites',
    body: {'name': name},
    parse: (d) => Site.fromJson(asMap(d)),
  );

  @override
  Future<Site> renameSite(String id, String name) => api.patch(
    '/api/sites/$id',
    body: {'name': name},
    parse: (d) => Site.fromJson(asMap(d)),
  );

  @override
  Future<void> archiveSite(String id) => api.postVoid('/api/sites/$id/archive');

  @override
  Future<Line> addLine(String siteId, String name) => api.post(
    '/api/sites/$siteId/lines',
    body: {'name': name},
    parse: (d) => Line.fromJson(asMap(d)),
  );

  @override
  Future<void> renameLine(String lineId, String name) =>
      api.patch('/api/lines/$lineId', body: {'name': name}, parse: (_) {});

  @override
  Future<void> archiveLine(String lineId) =>
      api.postVoid('/api/lines/$lineId/archive');
}

class MockSitesRepository implements SitesRepository {
  MockSitesRepository(this.gw);
  final MockGateway gw;

  @override
  Future<List<Site>> sites() => gw.call(gw.backend.sitesFor);

  @override
  Future<Site> createSite(String name) =>
      gw.call((u) => gw.backend.createSite(u, name));

  @override
  Future<Site> renameSite(String id, String name) =>
      gw.call((u) => gw.backend.renameSite(u, id, name));

  @override
  Future<void> archiveSite(String id) =>
      gw.call((u) => gw.backend.archiveSite(u, id));

  @override
  Future<Line> addLine(String siteId, String name) =>
      gw.call((u) => gw.backend.addLine(u, siteId, name));

  @override
  Future<void> renameLine(String lineId, String name) =>
      gw.call((u) => gw.backend.updateLine(u, lineId, name: name));

  @override
  Future<void> archiveLine(String lineId) =>
      gw.call((u) => gw.backend.updateLine(u, lineId, archived: true));
}
