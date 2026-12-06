import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/domain/permissions.dart';
import '../../../core/models/models.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_messenger.dart';
import '../../../core/widgets/async_states.dart';
import '../../../core/widgets/charts.dart';
import '../../../core/widgets/misc_widgets.dart';
import '../../../core/widgets/status_pill.dart';
import '../../auth/application/auth_controller.dart';
import '../application/alerts_controller.dart';
import 'resolve_form.dart';

class AlertDetailScreen extends ConsumerStatefulWidget {
  const AlertDetailScreen({super.key, required this.id});
  final String id;

  @override
  ConsumerState<AlertDetailScreen> createState() => _AlertDetailScreenState();
}

class _AlertDetailScreenState extends ConsumerState<AlertDetailScreen> {
  bool _busy = false;
  Map<String, String> _resolveErrors = {};
  String? _resolveMessage;

  AlertDetailController get _ctrl =>
      ref.read(alertDetailProvider(widget.id).notifier);

  Future<void> _run(Future<void> Function() f) async {
    setState(() => _busy = true);
    try {
      await f();
    } catch (e) {
      final err = ApiException.from(e);
      showAppMessage(err.message, tone: Tone.danger);
      if (err.kind == ApiErrorKind.conflict) {
        ref.invalidate(alertDetailProvider(widget.id));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _acknowledge() => _run(() async {
    final applied = await _ctrl.acknowledge();
    showAppMessage(
      applied
          ? 'Alert acknowledged.'
          : 'Offline: acknowledgement saved and will sync when you reconnect.',
      tone: applied ? Tone.success : Tone.warning,
    );
  });

  Future<void> _assign(Alert a) async {
    final user = await showModalBottomSheet<AppUser>(
      context: context,
      builder: (_) => _AssignSheet(alertId: a.id, currentId: a.assigneeId),
    );
    if (user == null) return;
    await _run(() async {
      await _ctrl.assign(user.id);
      showAppMessage('Assigned to ${user.name}.', tone: Tone.success);
    });
  }

  Future<void> _resolve(MaintenanceRecord r) async {
    setState(() {
      _busy = true;
      _resolveErrors = {};
      _resolveMessage = null;
    });
    try {
      await _ctrl.resolve(r);
      showAppMessage(
        'Alert resolved. Maintenance record saved.',
        tone: Tone.success,
      );
    } catch (e) {
      final err = ApiException.from(e);
      setState(() {
        _resolveErrors = err.fieldErrors;
        _resolveMessage = err.fieldErrors.isEmpty ? err.message : null;
      });
      if (err.kind == ApiErrorKind.conflict) {
        ref.invalidate(alertDetailProvider(widget.id));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final value = ref.watch(alertDetailProvider(widget.id));
    final perms = Permissions(ref.watch(currentUserProvider));
    final a = value.value;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Flexible(
              child: Text(
                'Alert #${widget.id}',
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (a != null) ...[
              const SizedBox(width: AppSpacing.sm),
              StatusPill.alertStatus(a.status),
            ],
          ],
        ),
      ),
      body: AsyncBody<Alert>(
        value: value,
        onRetry: () => ref.invalidate(alertDetailProvider(widget.id)),
        data: (a) {
          final pending = ref.watch(alertPendingSyncProvider(a.id));
          return ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.lg,
              AppSpacing.lg,
              AppSpacing.xxl,
            ),
            children: [
              Row(
                children: [
                  StatusPill.severity(a.severity),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: InkWell(
                      onTap: () => context.push('/machine/${a.machineId}'),
                      child: Text(
                        '${a.machineName} · ${a.nodeId}',
                        style: AppText.subtitle.copyWith(
                          color: AppColors.tealDark,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ),
                  if (pending) const PendingSyncChip(),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              _Callout(alert: a),
              const SizedBox(height: AppSpacing.lg),
              _MiniChart(alert: a),
              const SizedBox(height: AppSpacing.lg),
              if (a.status != AlertStatus.resolved) ...[
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        key: const Key('alert.acknowledge'),
                        onPressed:
                            perms.canAcknowledge &&
                                a.status == AlertStatus.open &&
                                !_busy
                            ? _acknowledge
                            : null,
                        icon: const Icon(Icons.check_rounded),
                        label: Text(
                          a.status == AlertStatus.acknowledged
                              ? 'Acknowledged'
                              : 'Acknowledge',
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: OutlinedButton.icon(
                        key: const Key('alert.assign'),
                        onPressed: perms.canAssign && !_busy
                            ? () => _assign(a)
                            : null,
                        icon: const Icon(Icons.person_add_alt_1_outlined),
                        label: Text(
                          a.assigneeName == null ? 'Assign to...' : 'Reassign',
                        ),
                      ),
                    ),
                  ],
                ),
                if (a.assigneeName != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Text('Assigned to ${a.assigneeName}', style: AppText.muted),
                ],
                if (!perms.canAcknowledge) ...[
                  const SizedBox(height: AppSpacing.sm),
                  const Text(
                    'Your role has read-only access to alerts.',
                    style: AppText.caption,
                  ),
                ],
                if (perms.canResolve) ...[
                  const SectionHeader('Resolve with maintenance record'),
                  AppCard(
                    child: ResolveForm(
                      busy: _busy,
                      serverErrors: _resolveErrors,
                      serverMessage: _resolveMessage,
                      onSubmit: _resolve,
                    ),
                  ),
                ],
              ] else if (a.maintenanceRecord != null) ...[
                const SectionHeader('Maintenance record'),
                _RecordCard(record: a.maintenanceRecord!),
              ],
              const SectionHeader('Activity'),
              _Timeline(items: a.timeline),
            ],
          );
        },
      ),
    );
  }
}

class _Callout extends StatelessWidget {
  const _Callout({required this.alert});
  final Alert alert;

  @override
  Widget build(BuildContext context) {
    final a = alert;
    final offline = a.severity == AlertSeverity.offline;
    final text = offline
        ? 'No heartbeat from ${a.nodeId}. The node may be powered off or out of Wi-Fi range. '
              'First detected ${Fmt.timeSec(a.detectedAt)} · ${a.deliveredVia.label}.'
        : 'Reconstruction error above threshold. Score ${Fmt.score(a.score)} vs threshold ${Fmt.score(a.threshold)} '
              '(${Fmt.percent(a.percentAbove)}). Sustained for ${a.consecutiveWindows} consecutive window${a.consecutiveWindows == 1 ? '' : 's'}. '
              'First detected ${Fmt.timeSec(a.detectedAt)} · ${a.deliveredVia == DeliveredVia.mqttLive ? 'live via MQTT' : 'via offline log sync'}.';
    final tone = switch (a.severity) {
      AlertSeverity.anomaly => Tone.danger,
      AlertSeverity.warning => Tone.warning,
      AlertSeverity.offline => Tone.neutral,
    };
    return Semantics(
      container: true,
      label: text,
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: tone.background,
          borderRadius: BorderRadius.circular(AppRadii.card),
          border: Border(left: BorderSide(color: tone.color, width: 4)),
        ),
        child: Text(
          text,
          style: AppText.body.copyWith(
            color: tone.textColor,
            fontFeatures: AppText.numeric.fontFeatures,
          ),
        ),
      ),
    );
  }
}

class _MiniChart extends ConsumerWidget {
  const _MiniChart({required this.alert});
  final Alert alert;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(alertScoresProvider(alert.machineId));
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Score · last 24 h', style: AppText.label),
          const SizedBox(height: AppSpacing.sm),
          s.when(
            loading: () => const SizedBox(
              height: 140,
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, _) => const SizedBox(
              height: 60,
              child: Center(
                child: Text('Chart unavailable', style: AppText.muted),
              ),
            ),
            data: (series) => ScoreChart(
              points: series.points,
              threshold: series.threshold,
              range: TimeRange.h24,
              height: 150,
            ),
          ),
        ],
      ),
    );
  }
}

class _RecordCard extends StatelessWidget {
  const _RecordCard({required this.record});
  final MaintenanceRecord record;

  @override
  Widget build(BuildContext context) => AppCard(
    child: Column(
      children: [
        InfoRow('Action taken', record.action.label),
        if (record.downtimeMinutes != null)
          InfoRow('Downtime', '${record.downtimeMinutes} min'),
        if (record.parts != null) InfoRow('Parts used', record.parts!),
        if (record.notes != null) InfoRow('Notes', record.notes!),
        InfoRow(
          'Recalibrate after fix',
          record.recalibrateAfterFix ? 'Yes' : 'No',
        ),
      ],
    ),
  );
}

class _Timeline extends StatelessWidget {
  const _Timeline({required this.items});
  final List<AlertActivity> items;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const Text('No activity yet.', style: AppText.muted);
    }
    return AppCard(
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++)
            _TimelineItem(item: items[i], last: i == items.length - 1),
        ],
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  const _TimelineItem({required this.item, required this.last});
  final AlertActivity item;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final (icon, color, text) = switch (item.type) {
      AlertActivityType.created => (Icons.sensors, AppColors.danger, 'Created'),
      AlertActivityType.acknowledged => (
        Icons.check_rounded,
        AppColors.warning,
        'Acknowledged by ${item.actorName ?? 'someone'}',
      ),
      AlertActivityType.assigned => (
        Icons.person_outline,
        AppColors.admin,
        'Assigned to ${item.detail ?? '-'}${item.actorName == null ? '' : ' by ${item.actorName}'}',
      ),
      AlertActivityType.resolved => (
        Icons.task_alt_rounded,
        AppColors.success,
        'Resolved by ${item.actorName ?? 'someone'}',
      ),
      AlertActivityType.note => (Icons.notes, AppColors.muted, 'Note'),
    };
    return MergeSemantics(
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 14, color: color),
                ),
                if (!last)
                  Expanded(
                    child: Container(width: 1.5, color: AppColors.border),
                  ),
              ],
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(bottom: last ? 0 : AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      text,
                      style: AppText.body.copyWith(fontWeight: FontWeight.w600),
                    ),
                    if (item.detail != null &&
                        item.type != AlertActivityType.assigned)
                      Text(item.detail!, style: AppText.muted),
                    Text(Fmt.dateTime(item.at), style: AppText.caption),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AssignSheet extends ConsumerWidget {
  const _AssignSheet({required this.alertId, this.currentId});
  final String alertId;
  final String? currentId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final users = ref.watch(alertAssigneesProvider(alertId));
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.lg,
              0,
              AppSpacing.lg,
              AppSpacing.sm,
            ),
            child: Text('Assign to...', style: AppText.title),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: Text(
              'People with access to this site',
              style: AppText.muted,
            ),
          ),
          Flexible(
            child: users.when(
              loading: () => const Padding(
                padding: EdgeInsets.all(AppSpacing.xl),
                child: CircularProgressIndicator(),
              ),
              error: (e, _) => ErrorState(
                error: e,
                onRetry: () => ref.invalidate(alertAssigneesProvider(alertId)),
              ),
              data: (list) => ListView(
                shrinkWrap: true,
                children: [
                  for (final u in list)
                    ListTile(
                      leading: InitialsAvatar(u.initials),
                      title: Text(u.name),
                      subtitle: Text(u.role.label),
                      trailing: u.id == currentId
                          ? const Icon(Icons.check, color: AppColors.tealDark)
                          : null,
                      onTap: () => Navigator.pop(context, u),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
