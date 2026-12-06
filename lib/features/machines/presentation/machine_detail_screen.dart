import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/domain/permissions.dart';
import '../../../core/models/models.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/csv_builder.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_messenger.dart';
import '../../../core/widgets/async_states.dart';
import '../../../core/widgets/charts.dart';
import '../../../core/widgets/dialogs.dart';
import '../../../core/widgets/misc_widgets.dart';
import '../../../core/widgets/status_pill.dart';
import '../../alerts/application/alerts_controller.dart';
import '../../auth/application/auth_controller.dart';
import '../../nodes/application/nodes_controller.dart';
import '../application/machines_controller.dart';
import 'machine_form_sheet.dart';

class MachineDetailScreen extends ConsumerStatefulWidget {
  const MachineDetailScreen({super.key, required this.id});
  final String id;

  @override
  ConsumerState<MachineDetailScreen> createState() =>
      _MachineDetailScreenState();
}

class _MachineDetailScreenState extends ConsumerState<MachineDetailScreen> {
  TimeRange _range = TimeRange.h24;

  Future<void> _archive(Machine m) async {
    final ok = await confirmDialog(
      context,
      title: 'Archive ${m.name}?',
      message: 'The machine is hidden from lists and dashboards. Its history is kept for reports.',
      confirmLabel: 'Archive',
      destructive: true,
    );
    if (!ok || !mounted) return;
    try {
      await ref.read(machineDetailProvider(widget.id).notifier).archive();
      if (!mounted) return;
      showAppMessage('${m.name} archived.', tone: Tone.success);
      context.pop();
    } catch (e) {
      showAppMessage(ApiException.from(e).message, tone: Tone.danger);
    }
  }

  @override
  Widget build(BuildContext context) {
    final value = ref.watch(machineDetailProvider(widget.id));
    final perms = Permissions(ref.watch(currentUserProvider));
    final m = value.value;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Flexible(
              child: Text(
                m?.name ?? 'Machine',
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (m != null) ...[
              const SizedBox(width: AppSpacing.sm),
              StatusPill.machine(m.status),
            ],
          ],
        ),
        actions: [
          if (m != null && (perms.canEditMachine || perms.canArchiveMachine))
            PopupMenuButton<String>(
              tooltip: 'Machine actions',
              onSelected: (v) => v == 'edit'
                  ? showMachineForm(context, machine: m)
                  : _archive(m),
              itemBuilder: (_) => [
                const PopupMenuItem(value: 'edit', child: Text('Edit')),
                const PopupMenuItem(value: 'archive', child: Text('Archive')),
              ],
            ),
        ],
      ),
      body: AsyncBody<Machine>(
        value: value,
        onRetry: () => ref.invalidate(machineDetailProvider(widget.id)),
        data: (m) => RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(machineDetailProvider(widget.id));
            ref.invalidate(machineScoresProvider((widget.id, _range)));
            ref.invalidate(machineEventsProvider(widget.id));
          },
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.lg,
              AppSpacing.xxl,
            ),
            children: [
              Text(
                [
                  m.lineName,
                  if (m.nodeId != null) 'Node ${m.nodeId}',
                  if (m.mountingNote != null) m.mountingNote!,
                ].join(' · '),
                style: AppText.muted,
              ),
              const SizedBox(height: AppSpacing.lg),
              _ScoreCard(
                machine: m,
                range: _range,
                onRange: (r) => setState(() => _range = r),
              ),
              if (m.nodeId != null) ...[
                const SectionHeader('Edge node'),
                _EdgeNodeCard(nodeId: m.nodeId!),
              ],
              _EventsSection(machine: m, perms: perms),
            ],
          ),
        ),
      ),
    );
  }
}

class _ScoreCard extends ConsumerWidget {
  const _ScoreCard({
    required this.machine,
    required this.range,
    required this.onRange,
  });
  final Machine machine;
  final TimeRange range;
  final ValueChanged<TimeRange> onRange;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final series = ref.watch(machineScoresProvider((machine.id, range)));
    final tone = machineTone(machine.status);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: AppSpacing.md,
            crossAxisAlignment: WrapCrossAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Anomaly score', style: AppText.caption),
                  FlashOnChange(
                    value: machine.score,
                    child: Text(
                      machine.status == MachineStatus.offline
                          ? '—'
                          : Fmt.score(machine.score),
                      semanticsLabel:
                          'Current score ${Fmt.score(machine.score)}',
                      style: AppText.scoreLarge.copyWith(
                        color: machine.status == MachineStatus.normal
                            ? AppColors.text
                            : tone.textColor,
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(Fmt.thr(machine.threshold), style: AppText.muted),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          RangeChips(selected: range, onChanged: onRange),
          const SizedBox(height: AppSpacing.md),
          series.when(
            loading: () => const SizedBox(
              height: 200,
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, _) => SizedBox(
              height: 200,
              child: ErrorState(
                error: e,
                onRetry: () =>
                    ref.invalidate(machineScoresProvider((machine.id, range))),
              ),
            ),
            data: (s) => ScoreChart(
              points: s.points,
              threshold: s.threshold,
              range: range,
            ),
          ),
        ],
      ),
    );
  }
}

class _EdgeNodeCard extends ConsumerWidget {
  const _EdgeNodeCard({required this.nodeId});
  final String nodeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final node = ref.watch(nodeDetailProvider(nodeId));
    return AppCard(
      child: node.when(
        loading: () => const SizedBox(
          height: 120,
          child: Center(child: CircularProgressIndicator()),
        ),
        error: (e, _) => ErrorState(
          error: e,
          onRetry: () => ref.invalidate(nodeDetailProvider(nodeId)),
        ),
        data: (n) => EdgeNodeInfo(
          node: n,
          footer: Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: () => context.push('/node/${n.id}'),
              icon: const Icon(Icons.arrow_forward_rounded, size: 18),
              label: const Text('View node'),
            ),
          ),
        ),
      ),
    );
  }
}

/// Shared "Edge node" info rows (machine detail and node detail).
class EdgeNodeInfo extends StatelessWidget {
  const EdgeNodeInfo({super.key, required this.node, this.footer});
  final EdgeNode node;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final n = node;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InfoRow(
          'Status',
          n.status.label,
          valueWidget: Align(
            alignment: Alignment.centerRight,
            child: StatusPill.node(n.status),
          ),
        ),
        InfoRow(
          'Last heartbeat',
          n.lastHeartbeat == null ? 'Never' : Fmt.relative(n.lastHeartbeat!),
        ),
        InfoRow(
          'Firmware',
          '${n.firmware}${n.firmwareOutdated ? ' (latest ${n.latestFirmware})' : ''}',
        ),
        InfoRow('Model', n.model),
        InfoRow(
          'Threshold calibrated',
          '${Fmt.score(n.threshold)}${n.thresholdCalibratedAt == null ? '' : ' · ${Fmt.date(n.thresholdCalibratedAt!)}'}',
        ),
        InfoRow(
          'Inference time',
          '${n.inferenceMs.toStringAsFixed(0)} ms per window',
        ),
        InfoRow(
          'Wi-Fi RSSI',
          '${n.rssi} dBm',
          valueWidget: Align(
            alignment: Alignment.centerRight,
            child: RssiIndicator(n.rssi),
          ),
        ),
        InfoRow('Offline log events pending', '${n.offlineEventsPending}'),
        if (n.recalibrationRequested)
          const Padding(
            padding: EdgeInsets.only(top: AppSpacing.sm),
            child: StatusPill(
              label: 'Recalibration requested',
              tone: Tone.info,
              icon: Icons.tune_rounded,
            ),
          ),
        ?footer,
      ],
    );
  }
}

class _EventsSection extends ConsumerWidget {
  const _EventsSection({required this.machine, required this.perms});
  final Machine machine;
  final Permissions perms;

  Future<void> _export(WidgetRef ref, List<Alert> events) async {
    final csv = CsvBuilder.build(
      [
        'Alert',
        'Detected',
        'Severity',
        'Score',
        'Threshold',
        'Duration (s)',
        'Delivered via',
        'Status',
      ],
      [
        for (final a in events)
          [
            a.displayId,
            Fmt.dateTime(a.detectedAt),
            a.severity.label,
            Fmt.score(a.score),
            Fmt.score(a.threshold),
            a.durationSec,
            a.deliveredVia.label,
            a.status.label,
          ],
      ],
    );
    try {
      await ref
          .read(exportServiceProvider)
          .shareCsv(
            '${machine.name}-events.csv',
            csv,
            subject: '${machine.name} detection events',
          );
    } catch (e) {
      showAppMessage(
        'Could not export: ${ApiException.from(e).message}',
        tone: Tone.danger,
      );
    }
  }

  Future<void> _ackAll(WidgetRef ref, List<Alert> events) async {
    final open = events.where((a) => a.status == AlertStatus.open).toList();
    if (open.isEmpty) {
      showAppMessage('No open events to acknowledge.');
      return;
    }
    var queued = false;
    try {
      for (final a in open) {
        final r = await ref.read(alertActionsProvider).acknowledge(a);
        queued = queued || r.queued;
      }
      ref.invalidate(machineEventsProvider(machine.id));
      showAppMessage(
        queued
            ? 'Offline: acknowledgement saved and will sync when you reconnect.'
            : 'Acknowledged ${open.length} event${open.length == 1 ? '' : 's'}.',
        tone: queued ? Tone.warning : Tone.success,
      );
    } catch (e) {
      showAppMessage(ApiException.from(e).message, tone: Tone.danger);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final events = ref.watch(machineEventsProvider(machine.id));
    final list = events.value ?? const <Alert>[];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(
            top: AppSpacing.xl,
            bottom: AppSpacing.sm,
          ),
          child: Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: const Text('Detection events', style: AppText.title),
                ),
              ),
              PopupMenuButton<String>(
                tooltip: 'Event actions',
                enabled: list.isNotEmpty,
                onSelected: (v) =>
                    v == 'csv' ? _export(ref, list) : _ackAll(ref, list),
                itemBuilder: (_) => [
                  const PopupMenuItem(value: 'csv', child: Text('Export CSV')),
                  PopupMenuItem(
                    value: 'ack',
                    enabled: perms.canAcknowledge,
                    child: const Text('Acknowledge open events'),
                  ),
                ],
              ),
            ],
          ),
        ),
        events.when(
          loading: () => const SizedBox(
            height: 160,
            child: SkeletonList(count: 2, itemHeight: 64),
          ),
          error: (e, _) => ErrorState(
            error: e,
            onRetry: () => ref.invalidate(machineEventsProvider(machine.id)),
          ),
          data: (items) => items.isEmpty
              ? const AppCard(
                  child: Text(
                    'No detection events recorded.',
                    style: AppText.muted,
                  ),
                )
              : Column(
                  children: [
                    for (final a in items.take(20)) ...[
                      _EventTile(alert: a),
                      const SizedBox(height: AppSpacing.sm),
                    ],
                  ],
                ),
        ),
      ],
    );
  }
}

class _EventTile extends StatelessWidget {
  const _EventTile({required this.alert});
  final Alert alert;

  @override
  Widget build(BuildContext context) {
    final a = alert;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      semanticLabel:
          '${a.severity.label} event detected ${Fmt.dateTime(a.detectedAt)}. Score ${Fmt.score(a.score)} versus threshold ${Fmt.score(a.threshold)}. Duration ${Fmt.duration(a.durationSec)}. ${a.deliveredVia.label}. ${a.status.label}.',
      onTap: () => context.push('/alert/${a.id}'),
      child: ExcludeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                StatusPill.severity(a.severity),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(Fmt.dateTime(a.detectedAt), style: AppText.label),
                ),
                StatusPill.alertStatus(a.status),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              '${Fmt.score(a.score)} vs ${Fmt.thr(a.threshold)} · ${Fmt.duration(a.durationSec)} · ${a.deliveredVia.label}',
              style: AppText.muted.copyWith(
                fontFeatures: AppText.numeric.fontFeatures,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
