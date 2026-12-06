import '../../../core/mock/mock_gateway.dart';
import '../../../core/models/models.dart';
import '../../../core/network/api_client.dart';

abstract class MachinesRepository {
  static const pageSize = 24;

  Future<Paged<Machine>> list(
    MachineQuery query, {
    int page = 1,
    int pageSize = MachinesRepository.pageSize,
  });
  Future<Machine> get(String id);
  Future<ScoreSeries> scores(String id, TimeRange range);
  Future<Machine> create(MachineDraft draft);
  Future<Machine> update(String id, MachineDraft draft);
  Future<void> archive(String id);
}

class ApiMachinesRepository implements MachinesRepository {
  ApiMachinesRepository(this.api);
  final ApiClient api;

  @override
  Future<Paged<Machine>> list(
    MachineQuery q, {
    int page = 1,
    int pageSize = MachinesRepository.pageSize,
  }) => api.get(
    '/api/machines',
    query: {
      'siteId': q.scope.siteId,
      'lineId': q.lineIds.isNotEmpty ? q.lineIds : q.scope.lineId,
      'q': q.search,
      'type': q.types.map((t) => t.name),
      'status': q.statuses.map((s) => s.name),
      'sort': q.sort.apiValue,
      'page': page,
      'pageSize': pageSize,
    },
    parse: (d) => Paged.parse(d, Machine.fromJson),
  );

  @override
  Future<Machine> get(String id) =>
      api.get('/api/machines/$id', parse: (d) => Machine.fromJson(asMap(d)));

  @override
  Future<ScoreSeries> scores(String id, TimeRange range) => api.get(
    '/api/machines/$id/scores',
    query: {'range': range.apiValue},
    parse: (d) => ScoreSeries.fromJson(asMap(d)),
  );

  @override
  Future<Machine> create(MachineDraft d) => api.post(
    '/api/machines',
    body: d.toJson(),
    parse: (r) => Machine.fromJson(asMap(r)),
  );

  @override
  Future<Machine> update(String id, MachineDraft d) => api.patch(
    '/api/machines/$id',
    body: d.toJson(),
    parse: (r) => Machine.fromJson(asMap(r)),
  );

  @override
  Future<void> archive(String id) => api.postVoid('/api/machines/$id/archive');
}

class MockMachinesRepository implements MachinesRepository {
  MockMachinesRepository(this.gw);
  final MockGateway gw;

  @override
  Future<Paged<Machine>> list(
    MachineQuery q, {
    int page = 1,
    int pageSize = MachinesRepository.pageSize,
  }) => gw.call((u) => gw.backend.machines(u, q, page, pageSize));

  @override
  Future<Machine> get(String id) => gw.call((u) => gw.backend.machine(u, id));

  @override
  Future<ScoreSeries> scores(String id, TimeRange range) =>
      gw.call((u) => gw.backend.machineScores(u, id, range));

  @override
  Future<Machine> create(MachineDraft d) =>
      gw.call((u) => gw.backend.createMachine(u, d));

  @override
  Future<Machine> update(String id, MachineDraft d) =>
      gw.call((u) => gw.backend.updateMachine(u, id, d));

  @override
  Future<void> archive(String id) =>
      gw.call((u) => gw.backend.archiveMachine(u, id));
}
