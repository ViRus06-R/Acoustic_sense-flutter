import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/application/site_scope.dart';
import '../../../core/models/admin_models.dart';
import '../../../core/models/models.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_messenger.dart';
import '../../../core/widgets/async_states.dart';
import '../../../core/widgets/charts.dart';
import '../../machines/application/machines_controller.dart';
import '../application/reports_controller.dart';

class ReportsScreen extends ConsumerWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final result = ref.watch(reportResultProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(result.value == null ? 'Reports' : result.value!.title),
        leading: result.value == null
            ? null
            : IconButton(
                tooltip: 'Back to report builder',
                icon: const Icon(Icons.arrow_back),
                onPressed: ref.read(reportResultProvider.notifier).close,
              ),
      ),
      body: result.when(
        loading: () => const SkeletonList(count: 4),
        error: (e, _) => ErrorState(
          error: e,
          onRetry: ref.read(reportResultProvider.notifier).generate,
        ),
        data: (r) => r == null ? const _Builder() : _ResultView(report: r),
      ),
    );
  }
}

class _Builder extends ConsumerWidget {
  const _Builder();

  Future<void> _custom(BuildContext context, WidgetRef ref) async {
    final now = DateTime.now();
    final r = await showDateRangePicker(
      context: context,
      firstDate: now.subtract(const Duration(days: 365)),
      lastDate: now,
    );
    if (r != null) {
      ref
          .read(reportRequestProvider.notifier)
          .setPeriod(
            ReportPeriod.custom,
            from: r.start,
            to: DateTime(r.end.year, r.end.month, r.end.day, 23, 59, 59),
          );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final req = ref.watch(reportRequestProvider);
    final n = ref.read(reportRequestProvider.notifier);
    final sites = ref.watch(sitesProvider).value ?? const <Site>[];
    final lines =
        sites.where((s) => s.id == req.siteId).firstOrNull?.lines ??
        const <Line>[];
    final machines =
        (ref.watch(machinesListProvider).value?.items ?? const <Machine>[])
            .where(
              (m) =>
                  (req.siteId == null || m.siteId == req.siteId) &&
                  (req.lineId == null || m.lineId == req.lineId),
            )
            .toList();
    final recent = ref.watch(recentReportsProvider);

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.xxl,
      ),
      children: [
        const Text('Report type', style: AppText.subtitle),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final t in ReportType.values)
              ChoiceChip(
                label: Text(t.label),
                selected: req.type == t,
                showCheckmark: false,
                onSelected: (_) => n.setType(t),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        const Text('Date range', style: AppText.subtitle),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final p in ReportPeriod.values)
              ChoiceChip(
                label: Text(
                  p == ReportPeriod.custom && req.period == p
                      ? '${Fmt.shortDate(req.from)} - ${Fmt.shortDate(req.to)}'
                      : p.label,
                ),
                selected: req.period == p,
                showCheckmark: false,
                onSelected: (_) => p == ReportPeriod.custom
                    ? _custom(context, ref)
                    : n.setPeriod(p),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        const Text('Scope', style: AppText.subtitle),
        const SizedBox(height: AppSpacing.sm),
        DropdownButtonFormField<String?>(
          isExpanded: true,
          initialValue: req.siteId,
          decoration: const InputDecoration(labelText: 'Site'),
          items: [
            const DropdownMenuItem<String?>(
              value: null,
              child: Text('All my sites'),
            ),
            for (final s in sites)
              DropdownMenuItem<String?>(value: s.id, child: Text(s.name)),
          ],
          onChanged: n.setSite,
        ),
        const SizedBox(height: AppSpacing.md),
        DropdownButtonFormField<String?>(
          isExpanded: true,
          key: ValueKey('rline-${req.siteId}'),
          initialValue: req.lineId,
          decoration: const InputDecoration(labelText: 'Line'),
          items: [
            const DropdownMenuItem<String?>(
              value: null,
              child: Text('All lines'),
            ),
            for (final l in lines)
              DropdownMenuItem<String?>(value: l.id, child: Text(l.name)),
          ],
          onChanged: req.siteId == null ? null : n.setLine,
        ),
        const SizedBox(height: AppSpacing.md),
        OutlinedButton.icon(
          icon: const Icon(Icons.precision_manufacturing_outlined),
          label: Text(
            req.machineIds.isEmpty
                ? 'All machines'
                : '${req.machineIds.length} machine${req.machineIds.length == 1 ? '' : 's'} selected',
          ),
          onPressed: () => showModalBottomSheet<void>(
            context: context,
            isScrollControlled: true,
            builder: (_) => _MachinePicker(machines: machines),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        DropdownButtonFormField<AlertSeverity?>(
          isExpanded: true,
          initialValue: req.severity,
          decoration: const InputDecoration(labelText: 'Severity'),
          items: [
            const DropdownMenuItem<AlertSeverity?>(
              value: null,
              child: Text('All severities'),
            ),
            for (final s in AlertSeverity.values)
              DropdownMenuItem<AlertSeverity?>(value: s, child: Text(s.label)),
          ],
          onChanged: n.setSeverity,
        ),
        const SizedBox(height: AppSpacing.xl),
        FilledButton.icon(
          onPressed: ref.read(reportResultProvider.notifier).generate,
          icon: const Icon(Icons.insights_rounded),
          label: const Text('Generate'),
        ),
        const SectionHeader('Recent reports'),
        if (recent.isEmpty)
          const Text(
            'Reports you generate are kept here for quick re-opening.',
            style: AppText.muted,
          )
        else
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                for (final r in recent)
                  ListTile(
                    leading: const Icon(Icons.description_outlined),
                    title: Text(r.title),
                    subtitle: Text(
                      '${r.filters.firstOrNull ?? ''} · generated ${Fmt.relative(r.generatedAt)}',
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () =>
                        ref.read(reportResultProvider.notifier).open(r),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _MachinePicker extends ConsumerWidget {
  const _MachinePicker({required this.machines});
  final List<Machine> machines;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(reportRequestProvider).machineIds.toSet();
    final n = ref.read(reportRequestProvider.notifier);
    return SafeArea(
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.6,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Row(
                children: [
                  const Expanded(child: Text('Machines', style: AppText.title)),
                  TextButton(
                    onPressed: () => n.setMachines([]),
                    child: const Text('All'),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                children: [
                  for (final m in machines)
                    CheckboxListTile(
                      value: selected.contains(m.id),
                      title: Text(m.name),
                      subtitle: Text(m.lineName),
                      onChanged: (v) => n.setMachines(
                        v == true
                            ? [...selected, m.id]
                            : (selected..remove(m.id)).toList(),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ResultView extends ConsumerStatefulWidget {
  const _ResultView({required this.report});
  final ReportResult report;

  @override
  ConsumerState<_ResultView> createState() => _ResultViewState();
}

class _ResultViewState extends ConsumerState<_ResultView> {
  static const _pageSize = 15;
  int _page = 0;
  bool _exporting = false;

  Future<void> _export(bool pdf) async {
    setState(() => _exporting = true);
    final r = widget.report;
    try {
      final svc = ref.read(exportServiceProvider);
      if (pdf) {
        await svc.sharePdf(
          reportFileName(r, 'pdf'),
          await reportPdf(r),
          subject: r.title,
        );
      } else {
        await svc.shareCsv(
          reportFileName(r, 'csv'),
          reportCsv(r),
          subject: r.title,
        );
      }
    } catch (e) {
      showAppMessage(
        'Export failed: ${ApiException.from(e).message}',
        tone: Tone.danger,
      );
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.report;
    final pages = math.max(1, (r.rows.length / _pageSize).ceil());
    final page = _page.clamp(0, pages - 1);
    final rows = r.rows.skip(page * _pageSize).take(_pageSize).toList();
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.xxl,
      ),
      children: [
        Text(r.filters.join(' · '), style: AppText.muted),
        Text(
          'Generated ${Fmt.dateTime(r.generatedAt)}',
          style: AppText.caption,
        ),
        const SizedBox(height: AppSpacing.lg),
        LayoutBuilder(
          builder: (context, c) {
            final w = (c.maxWidth - AppSpacing.sm) / 2;
            return Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                for (final s in r.summary)
                  SizedBox(
                    width: w,
                    child: AppCard(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: MergeSemantics(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(s.label, style: AppText.caption),
                            const SizedBox(height: 4),
                            Text(
                              s.value,
                              style: AppText.kpi.copyWith(fontSize: 20),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: AppSpacing.lg),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(r.chartTitle, style: AppText.label),
              const SizedBox(height: AppSpacing.md),
              SimpleBarChart(
                labels: [for (final b in r.chart) b.label],
                values: [for (final b in r.chart) b.value],
                decimals: r.type == ReportType.machineHealth ? 3 : 0,
                semanticLabel:
                    '${r.chartTitle}: ${[for (final b in r.chart.take(5)) '${b.label} ${b.value.toStringAsFixed(r.type == ReportType.machineHealth ? 3 : 0)}'].join(', ')}',
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _exporting ? null : () => _export(false),
                icon: const Icon(Icons.table_view_outlined),
                label: const Text('Export CSV'),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: FilledButton.icon(
                onPressed: _exporting ? null : () => _export(true),
                icon: const Icon(Icons.picture_as_pdf_outlined),
                label: const Text('Share as PDF'),
              ),
            ),
          ],
        ),
        SectionHeader('Rows (${r.rows.length})'),
        if (r.rows.isEmpty)
          const AppCard(
            child: Text('No rows for these filters.', style: AppText.muted),
          )
        else ...[
          AppCard(
            padding: EdgeInsets.zero,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                headingRowHeight: 40,
                dataRowMinHeight: 40,
                columnSpacing: 18,
                headingTextStyle: AppText.label,
                dataTextStyle: AppText.body.copyWith(
                  fontSize: 13,
                  fontFeatures: AppText.numeric.fontFeatures,
                ),
                columns: [
                  for (final c in r.columns) DataColumn(label: Text(c)),
                ],
                rows: [
                  for (final row in rows)
                    DataRow(
                      cells: [for (final cell in row) DataCell(Text(cell))],
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                tooltip: 'Previous page',
                onPressed: page == 0
                    ? null
                    : () => setState(() => _page = page - 1),
                icon: const Icon(Icons.chevron_left),
              ),
              Text('Page ${page + 1} of $pages', style: AppText.label),
              IconButton(
                tooltip: 'Next page',
                onPressed: page >= pages - 1
                    ? null
                    : () => setState(() => _page = page + 1),
                icon: const Icon(Icons.chevron_right),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

extension on ReportResult {
  ReportType get type => request.type;
}
