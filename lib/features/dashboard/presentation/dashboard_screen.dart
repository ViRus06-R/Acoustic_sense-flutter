import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/models/models.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/async_states.dart';
import '../../../core/widgets/charts.dart';
import '../../../core/widgets/kpi_tile.dart';
import '../../alerts/application/alerts_controller.dart';
import '../../alerts/presentation/widgets/alert_row.dart';
import '../../machines/application/machines_controller.dart';
import '../../machines/presentation/widgets/machine_card.dart';
import '../application/dashboard_controller.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(dashboardProvider);
    final notifier = ref.read(dashboardProvider.notifier);
    return Refreshable(
      onRefresh: notifier.refresh,
      child: value.when(
        skipLoadingOnRefresh: true,
        skipLoadingOnReload: true,
        loading: () => const _DashboardSkeleton(),
        error: (e, _) => ScrollableFill(
          child: ErrorState(error: e, onRetry: notifier.refresh),
        ),
        data: (cached) => _DashboardBody(
          data: cached.data,
          updatedAt: cached.updatedAt,
          fromCache: cached.fromCache,
        ),
      ),
    );
  }
}

class _DashboardSkeleton extends StatelessWidget {
  const _DashboardSkeleton();

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(AppSpacing.lg),
    children: const [
      SkeletonBox(height: 28, width: 200),
      SizedBox(height: AppSpacing.lg),
      SizedBox(
        height: 180,
        child: SkeletonList(count: 2, itemHeight: 76, padding: EdgeInsets.zero),
      ),
      SizedBox(
        height: 300,
        child: SkeletonList(count: 3, padding: EdgeInsets.zero),
      ),
    ],
  );
}

class _DashboardBody extends ConsumerWidget {
  const _DashboardBody({
    required this.data,
    required this.updatedAt,
    required this.fromCache,
  });

  final DashboardData data;
  final DateTime updatedAt;
  final bool fromCache;

  void _openMachines(BuildContext context, WidgetRef ref, MachineStatus? s) {
    ref.read(machineQueryProvider.notifier).showOnlyStatus(s);
    context.go('/machines');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final k = data.kpis;
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.xxl,
      ),
      children: [
        Semantics(
          header: true,
          child: const Text('Fleet overview', style: AppText.headline),
        ),
        const SizedBox(height: 4),
        _UpdatedAgo(updatedAt: updatedAt, fromCache: fromCache),
        const SizedBox(height: AppSpacing.lg),
        LayoutBuilder(
          builder: (context, c) {
            final cols = c.maxWidth < 330 ? 2 : 3;
            final w = (c.maxWidth - AppSpacing.sm * (cols - 1)) / cols;
            Widget tile(
              String label,
              int v,
              Tone tone,
              MachineStatus? s, {
              bool all = false,
            }) => SizedBox(
              width: w,
              child: KpiTile(
                label: label,
                value: v,
                tone: tone,
                onTap: () => _openMachines(context, ref, all ? null : s),
              ),
            );
            return Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                tile('Monitored', k.monitored, Tone.brand, null, all: true),
                tile('Healthy', k.healthy, Tone.success, MachineStatus.normal),
                tile('Warning', k.warning, Tone.warning, MachineStatus.warning),
                tile('Anomaly', k.anomaly, Tone.danger, MachineStatus.anomaly),
                tile('Offline', k.offline, Tone.neutral, MachineStatus.offline),
                SizedBox(
                  width: w,
                  child: KpiTile(
                    label: 'Open alerts',
                    value: ref.watch(openAlertsBadgeProvider),
                    tone: Tone.danger,
                    onTap: () => context.go('/alerts'),
                  ),
                ),
              ],
            );
          },
        ),
        const SectionHeader('Needs attention'),
        if (data.attention.isEmpty)
          const AppCard(
            child: Row(
              children: [
                Icon(Icons.check_circle_outline, color: AppColors.success),
                SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Text(
                    'All machines are healthy right now.',
                    style: AppText.body,
                  ),
                ),
              ],
            ),
          )
        else
          for (final m in data.attention) ...[
            MachineCard(machine: m),
            const SizedBox(height: AppSpacing.md),
          ],
        SectionHeader(
          'Recent alerts',
          action: 'View all',
          onAction: () => context.go('/alerts'),
        ),
        if (data.recentAlerts.isEmpty)
          const AppCard(
            child: Text('No alerts yet for this scope.', style: AppText.muted),
          )
        else
          for (final a in data.recentAlerts) ...[
            AlertRow(alert: a, compact: true),
            const SizedBox(height: AppSpacing.sm),
          ],
        const SectionHeader('Fleet anomaly score · last 24 h'),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Mean score across ${k.monitored - k.offline} reporting machines',
                style: AppText.muted,
              ),
              const SizedBox(height: AppSpacing.md),
              ScoreChart(
                points: data.fleetSeries.points,
                threshold: data.fleetSeries.threshold,
                range: TimeRange.h24,
                height: 190,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// "Live machine health · updated 4 s ago", ticking every second.
class _UpdatedAgo extends StatefulWidget {
  const _UpdatedAgo({required this.updatedAt, required this.fromCache});
  final DateTime updatedAt;
  final bool fromCache;

  @override
  State<_UpdatedAgo> createState() => _UpdatedAgoState();
}

class _UpdatedAgoState extends State<_UpdatedAgo> {
  Timer? _t;

  @override
  void initState() {
    super.initState();
    _t = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = DateTime.now().difference(widget.updatedAt).inSeconds;
    final ago = s < 60
        ? '${s < 0 ? 0 : s} s ago'
        : s < 3600
        ? '${s ~/ 60} min ago'
        : 'at ${Fmt.time(widget.updatedAt)}';
    return Text(
      widget.fromCache
          ? 'Saved data · updated $ago'
          : 'Live machine health · updated $ago',
      style: AppText.muted,
    );
  }
}
