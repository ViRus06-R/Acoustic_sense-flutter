import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/domain/health_rules.dart';
import '../../../core/domain/permissions.dart';
import '../../../core/models/models.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/format.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_messenger.dart';
import '../../../core/widgets/async_states.dart';
import '../../../core/widgets/charts.dart';
import '../../../core/widgets/dialogs.dart';
import '../../../core/widgets/status_pill.dart';
import '../../alerts/presentation/widgets/alert_row.dart';
import '../../auth/application/auth_controller.dart';
import '../../machines/presentation/machine_detail_screen.dart'
    show EdgeNodeInfo;
import '../application/nodes_controller.dart';

class NodeDetailScreen extends ConsumerStatefulWidget {
  const NodeDetailScreen({super.key, required this.id});
  final String id;

  @override
  ConsumerState<NodeDetailScreen> createState() => _NodeDetailScreenState();
}

class _NodeDetailScreenState extends ConsumerState<NodeDetailScreen> {
  TimeRange _range = TimeRange.h24;

  NodeDetailController get _ctrl =>
      ref.read(nodeDetailProvider(widget.id).notifier);

  Future<void> _guard(Future<void> Function() f) async {
    try {
      await f();
    } catch (e) {
      showAppMessage(ApiException.from(e).message, tone: Tone.danger);
    }
  }

  Future<void> _rotate() async {
    final ok = await confirmDialog(
      context,
      title: 'Rotate credentials?',
      message: 'The node will be disconnected until it is re-provisioned with the new MQTT password.',
      confirmLabel: 'Rotate',
      destructive: true,
    );
    if (!ok) return;
    await _guard(() async {
      final creds = await _ctrl.rotateCredentials();
      if (mounted) await showCredentialsDialog(context, creds);
    });
  }

  Future<void> _decommission() async {
    final ok = await typeToConfirmDialog(
      context,
      title: 'Decommission ${widget.id}?',
      message: 'The node is removed and its credentials revoked. Detection history is kept.',
      word: widget.id,
      confirmLabel: 'Decommission',
    );
    if (!ok) return;
    await _guard(() async {
      await _ctrl.decommission();
      showAppMessage('${widget.id} decommissioned.', tone: Tone.success);
      if (mounted) context.pop();
    });
  }

  Future<void> _recalibrate() async {
    final ok = await confirmDialog(
      context,
      title: 'Request recalibration?',
      message: 'This sets a flag on the server. The node picks it up on its next check-in and re-learns its baseline threshold. No live command is sent to the device.',
      confirmLabel: 'Request',
    );
    if (!ok) return;
    await _guard(() async {
      await _ctrl.requestRecalibration();
      showAppMessage('Recalibration requested.', tone: Tone.success);
    });
  }

  @override
  Widget build(BuildContext context) {
    final value = ref.watch(nodeDetailProvider(widget.id));
    final perms = Permissions(ref.watch(currentUserProvider));
    final n = value.value;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Flexible(child: Text(widget.id, overflow: TextOverflow.ellipsis)),
            if (n != null) ...[
              const SizedBox(width: AppSpacing.sm),
              StatusPill.node(n.status),
            ],
          ],
        ),
        actions: [
          if (perms.canRotateCredentials || perms.canDecommissionNode)
            PopupMenuButton<String>(
              tooltip: 'Node actions',
              onSelected: (v) => v == 'rotate' ? _rotate() : _decommission(),
              itemBuilder: (_) => const [
                PopupMenuItem(
                  value: 'rotate',
                  child: Text('Rotate credentials'),
                ),
                PopupMenuItem(
                  value: 'decommission',
                  child: Text('Decommission'),
                ),
              ],
            ),
        ],
      ),
      body: AsyncBody<EdgeNode>(
        value: value,
        onRetry: () => ref.invalidate(nodeDetailProvider(widget.id)),
        data: (n) => RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(nodeDetailProvider(widget.id));
            ref.invalidate(nodeMetricsProvider((widget.id, _range)));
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
                  n.siteName,
                  if (n.lineName.isNotEmpty) n.lineName,
                  n.machineName ?? 'Not mounted',
                  if (n.mountingNote != null) n.mountingNote!,
                ].join(' · '),
                style: AppText.muted,
              ),
              const SizedBox(height: AppSpacing.lg),
              RangeChips(
                selected: _range,
                onChanged: (r) => setState(() => _range = r),
              ),
              const SizedBox(height: AppSpacing.md),
              _MetricsCharts(nodeId: n.id, range: _range),
              const SectionHeader('Edge node'),
              AppCard(child: EdgeNodeInfo(node: n)),
              const SectionHeader('Configuration'),
              _ConfigCard(node: n, editable: perms.canEditNodeConfig),
              const SizedBox(height: AppSpacing.lg),
              if (perms.canRequestRecalibration)
                OutlinedButton.icon(
                  onPressed: n.recalibrationRequested ? null : _recalibrate,
                  icon: const Icon(Icons.tune_rounded),
                  label: Text(
                    n.recalibrationRequested
                        ? 'Recalibration requested'
                        : 'Request recalibration',
                  ),
                ),
              const SectionHeader('Offline log sync history'),
              _SyncHistory(nodeId: n.id),
              const SectionHeader('Recent detection events'),
              _NodeEvents(nodeId: n.id),
            ],
          ),
        ),
      ),
    );
  }
}

class _MetricsCharts extends ConsumerWidget {
  const _MetricsCharts({required this.nodeId, required this.range});
  final String nodeId;
  final TimeRange range;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final m = ref.watch(nodeMetricsProvider((nodeId, range)));
    return m.when(
      loading: () => const SizedBox(
        height: 360,
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => ErrorState(
        error: e,
        onRetry: () => ref.invalidate(nodeMetricsProvider((nodeId, range))),
      ),
      data: (pts) {
        final times = [for (final p in pts) p.t];
        final rssi = [for (final p in pts) p.rssi.toDouble()];
        final up = [for (final p in pts) p.uptimePct];
        final avgRssi = rssi.isEmpty
            ? 0
            : rssi.reduce((a, b) => a + b) / rssi.length;
        final avgUp = up.isEmpty ? 0 : up.reduce((a, b) => a + b) / up.length;
        return Column(
          children: [
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Wi-Fi RSSI (dBm) · mean ${avgRssi.round()} dBm, ${rssiBucket(avgRssi.round()).label.toLowerCase()}',
                    style: AppText.label,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  MetricLineChart(
                    times: times,
                    values: rssi,
                    range: range,
                    minY: -95,
                    maxY: -35,
                    referenceY: -80,
                    referenceLabel: 'weak < -80',
                    semanticLabel:
                        'Wi-Fi signal over the ${range.spoken}: mean ${avgRssi.round()} dBm.',
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Heartbeat uptime (%) · mean ${avgUp.toStringAsFixed(1)}%',
                    style: AppText.label,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  MetricLineChart(
                    times: times,
                    values: up,
                    range: range,
                    minY: 0,
                    maxY: 105,
                    unit: '%',
                    step: true,
                    color: AppColors.success,
                    semanticLabel:
                        'Heartbeat uptime over the ${range.spoken}: mean ${avgUp.toStringAsFixed(1)} percent.',
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ConfigCard extends ConsumerWidget {
  const _ConfigCard({required this.node, required this.editable});
  final EdgeNode node;
  final bool editable;

  @override
  Widget build(BuildContext context, WidgetRef ref) => AppCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InfoRow('Threshold', Fmt.score(node.threshold)),
        InfoRow('Persistence windows', '${node.persistenceWindows}'),
        InfoRow('Heartbeat interval', '${node.heartbeatIntervalS} s'),
        const SizedBox(height: AppSpacing.sm),
        if (editable)
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: () => showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                builder: (_) => _ConfigForm(node: node),
              ),
              icon: const Icon(Icons.edit_outlined, size: 18),
              label: const Text('Edit configuration'),
            ),
          )
        else
          const Text('Read-only for your role.', style: AppText.caption),
      ],
    ),
  );
}

class _ConfigForm extends ConsumerStatefulWidget {
  const _ConfigForm({required this.node});
  final EdgeNode node;

  @override
  ConsumerState<_ConfigForm> createState() => _ConfigFormState();
}

class _ConfigFormState extends ConsumerState<_ConfigForm> {
  final _form = GlobalKey<FormState>();
  late final _thr = TextEditingController(
    text: Fmt.score(widget.node.threshold),
  );
  late final _win = TextEditingController(
    text: '${widget.node.persistenceWindows}',
  );
  late final _hb = TextEditingController(
    text: '${widget.node.heartbeatIntervalS}',
  );
  Map<String, String> _errors = {};
  bool _busy = false;

  @override
  void dispose() {
    _thr.dispose();
    _win.dispose();
    _hb.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _errors = {});
    if (!(_form.currentState?.validate() ?? false)) return;
    setState(() => _busy = true);
    try {
      await ref
          .read(nodeDetailProvider(widget.node.id).notifier)
          .updateConfig(
            NodeConfig(
              threshold: double.parse(_thr.text.trim()),
              persistenceWindows: int.parse(_win.text.trim()),
              heartbeatIntervalS: int.parse(_hb.text.trim()),
            ),
          );
      if (!mounted) return;
      Navigator.pop(context);
      showAppMessage(
        'Configuration saved. The node applies it on its next check-in.',
        tone: Tone.success,
      );
    } catch (e) {
      final err = ApiException.from(e);
      setState(() => _errors = err.fieldErrors);
      if (err.fieldErrors.isEmpty) {
        showAppMessage(err.message, tone: Tone.danger);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
    child: SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl,
          0,
          AppSpacing.xl,
          AppSpacing.xl,
        ),
        child: Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Configure ${widget.node.id}', style: AppText.title),
              const SizedBox(height: AppSpacing.lg),
              TextFormField(
                controller: _thr,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: 'Threshold',
                  errorText: _errors['threshold'],
                ),
                validator: (v) => Validators.doubleInRange(
                  v,
                  0.001,
                  0.999,
                  field: 'Threshold',
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              TextFormField(
                controller: _win,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Persistence windows',
                  errorText: _errors['persistenceWindows'],
                ),
                validator: (v) => Validators.intInRange(
                  v,
                  1,
                  20,
                  field: 'Persistence windows',
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              TextFormField(
                controller: _hb,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Heartbeat interval (s)',
                  errorText: _errors['heartbeatIntervalS'],
                ),
                validator: (v) => Validators.intInRange(
                  v,
                  5,
                  300,
                  field: 'Heartbeat interval',
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              FilledButton(
                onPressed: _busy ? null : _save,
                child: const Text('Save configuration'),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _SyncHistory extends ConsumerWidget {
  const _SyncHistory({required this.nodeId});
  final String nodeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final h = ref.watch(nodeSyncHistoryProvider(nodeId));
    return h.when(
      loading: () => const SizedBox(
        height: 60,
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => ErrorState(
        error: e,
        onRetry: () => ref.invalidate(nodeSyncHistoryProvider(nodeId)),
      ),
      data: (list) => list.isEmpty
          ? const AppCard(
              child: Text('No offline log syncs yet.', style: AppText.muted),
            )
          : AppCard(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.sm,
              ),
              child: Column(
                children: [
                  for (final s in list)
                    MergeSemantics(
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.cloud_sync_outlined),
                        title: Text('${s.events} events synced'),
                        subtitle: Text(
                          'Buffered ${Fmt.dateTime(s.from)} - ${Fmt.time(s.to)} · synced ${Fmt.relative(s.syncedAt)}',
                        ),
                      ),
                    ),
                ],
              ),
            ),
    );
  }
}

class _NodeEvents extends ConsumerWidget {
  const _NodeEvents({required this.nodeId});
  final String nodeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ev = ref.watch(nodeEventsProvider(nodeId));
    return ev.when(
      loading: () => const SizedBox(
        height: 60,
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => ErrorState(
        error: e,
        onRetry: () => ref.invalidate(nodeEventsProvider(nodeId)),
      ),
      data: (list) => list.isEmpty
          ? const AppCard(
              child: Text('No detection events.', style: AppText.muted),
            )
          : Column(
              children: [
                for (final a in list) ...[
                  AlertRow(alert: a, compact: true),
                  const SizedBox(height: AppSpacing.sm),
                ],
              ],
            ),
    );
  }
}
