import '../../../core/mock/mock_gateway.dart';
import '../../../core/models/admin_models.dart';
import '../../../core/network/api_client.dart';

abstract class ReportsRepository {
  Future<ReportResult> generate(ReportRequest request);
}

class ApiReportsRepository implements ReportsRepository {
  ApiReportsRepository(this.api);
  final ApiClient api;

  @override
  Future<ReportResult> generate(ReportRequest r) => api.post(
    '/api/reports/generate',
    body: r.toJson(),
    parse: (d) => ReportResult.fromJson(asMap(d)),
  );
}

class MockReportsRepository implements ReportsRepository {
  MockReportsRepository(this.gw);
  final MockGateway gw;

  @override
  Future<ReportResult> generate(ReportRequest r) =>
      gw.call((u) => gw.backend.report(u, r));
}
