import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/application/site_scope.dart';
import '../../../core/models/admin_models.dart';
import '../../../core/models/models.dart';
import '../../../core/providers.dart';
import '../../../core/utils/csv_builder.dart';
import '../../../core/utils/pdf_builder.dart';
import '../../auth/application/auth_controller.dart';

/// Date range for a period preset, relative to [now].
(DateTime, DateTime) periodRange(
  ReportPeriod p,
  DateTime now, {
  DateTime? from,
  DateTime? to,
}) {
  final end = now;
  return switch (p) {
    ReportPeriod.last7Days => (end.subtract(const Duration(days: 7)), end),
    ReportPeriod.last30Days => (end.subtract(const Duration(days: 30)), end),
    ReportPeriod.thisMonth => (DateTime(now.year, now.month), end),
    ReportPeriod.custom => (
      from ?? end.subtract(const Duration(days: 7)),
      to ?? end,
    ),
  };
}

final reportRequestProvider =
    NotifierProvider<ReportRequestController, ReportRequest>(
      ReportRequestController.new,
    );

class ReportRequestController extends Notifier<ReportRequest> {
  @override
  ReportRequest build() {
    final scope = ref.read(siteScopeProvider);
    final (from, to) = periodRange(ReportPeriod.last7Days, DateTime.now());
    return ReportRequest(
      type: ReportType.alertSummary,
      period: ReportPeriod.last7Days,
      from: from,
      to: to,
      siteId: scope.siteId,
      lineId: scope.lineId,
    );
  }

  void setType(ReportType t) => state = state.copyWith(type: t);

  void setPeriod(ReportPeriod p, {DateTime? from, DateTime? to}) {
    final (f, t) = periodRange(p, DateTime.now(), from: from, to: to);
    state = state.copyWith(period: p, from: f, to: t);
  }

  void setSite(String? siteId) =>
      state = state.copyWith(siteId: siteId, lineId: null, machineIds: []);
  void setLine(String? lineId) =>
      state = state.copyWith(lineId: lineId, machineIds: []);
  void setMachines(List<String> ids) => state = state.copyWith(machineIds: ids);
  void setSeverity(AlertSeverity? s) => state = state.copyWith(severity: s);
}

final reportResultProvider =
    NotifierProvider<ReportResultController, AsyncValue<ReportResult?>>(
      ReportResultController.new,
    );

class ReportResultController extends Notifier<AsyncValue<ReportResult?>> {
  @override
  AsyncValue<ReportResult?> build() => const AsyncData(null);

  Future<void> generate() async {
    final req = ref.read(reportRequestProvider);
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final r = await ref.read(reportsRepositoryProvider).generate(req);
      await ref.read(recentReportsProvider.notifier).add(r);
      return r;
    });
  }

  void open(ReportResult r) => state = AsyncData(r);
  void close() => state = const AsyncData(null);
}

/// The last 20 generated reports, kept on the device for re-opening.
final recentReportsProvider =
    NotifierProvider<RecentReports, List<ReportResult>>(RecentReports.new);

class RecentReports extends Notifier<List<ReportResult>> {
  String get _key => 'reports.recent.${ref.read(currentUserProvider)?.id}';

  @override
  List<ReportResult> build() {
    ref.watch(currentUserProvider);
    final raw = ref.read(keyValueStoreProvider).get(_key);
    if (raw == null) return const [];
    try {
      return [
        for (final e in jsonDecode(raw) as List)
          ReportResult.fromJson(Map<String, dynamic>.from(e as Map)),
      ];
    } catch (_) {
      return const [];
    }
  }

  Future<void> add(ReportResult r) async {
    state = [r, ...state.where((x) => x.id != r.id)].take(20).toList();
    await ref
        .read(keyValueStoreProvider)
        .put(_key, jsonEncode([for (final x in state) x.toJson()]));
  }
}

String reportCsv(ReportResult r) => CsvBuilder.build(r.columns, r.rows);

Future<List<int>> reportPdf(ReportResult r) => PdfBuilder.tableReport(
  title: r.title,
  filters: r.filters,
  summary: [for (final s in r.summary) (s.label, s.value)],
  columns: r.columns,
  rows: r.rows,
  footer: 'Acoustic Sense report ${r.id}',
);

String reportFileName(ReportResult r, String ext) =>
    '${r.title.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '-')}-${r.generatedAt.toIso8601String().substring(0, 10)}.$ext';
