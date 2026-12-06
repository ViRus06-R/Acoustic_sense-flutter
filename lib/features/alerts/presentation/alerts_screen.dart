import 'package:flutter/semantics.dart' show CustomSemanticsAction;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/domain/permissions.dart';
import '../../../core/models/models.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/app_messenger.dart';
import '../../../core/widgets/async_states.dart';
import '../../auth/application/auth_controller.dart';
import '../application/alerts_controller.dart';
import 'alert_filter_sheet.dart';
import 'widgets/alert_row.dart';

class AlertsScreen extends ConsumerWidget {
  const AlertsScreen({super.key});

  Future<void> _ack(WidgetRef ref, Alert a) async {
    try {
      final r = await ref.read(alertActionsProvider).acknowledge(a);
      showAppMessage(
        r.queued
            ? 'Offline: ${a.displayId} will be acknowledged when you reconnect.'
            : '${a.displayId} acknowledged.',
        tone: r.queued ? Tone.warning : Tone.success,
      );
    } catch (e) {
      showAppMessage(ApiException.from(e).message, tone: Tone.danger);
      ref.invalidate(alertsListProvider);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counts = ref.watch(alertCountsProvider).value;
    final q = ref.watch(alertQueryProvider);
    final list = ref.watch(alertsListProvider);
    final perms = Permissions(ref.watch(currentUserProvider));
    final notifier = ref.read(alertsListProvider.notifier);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.md,
            AppSpacing.sm,
            AppSpacing.sm,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  counts == null
                      ? 'Loading counts...'
                      : '${counts.open} open · ${counts.acknowledged} acknowledged · ${counts.resolvedThisMonth} resolved this month',
                  style: AppText.label.copyWith(
                    color: AppColors.muted,
                    fontFeatures: AppText.numeric.fontFeatures,
                  ),
                ),
              ),
              Badge(
                isLabelVisible: q.filterCount > 0,
                label: Text('${q.filterCount}'),
                backgroundColor: AppColors.teal,
                child: IconButton(
                  tooltip: 'Filter alerts',
                  icon: const Icon(Icons.tune_rounded),
                  onPressed: () => showAlertFilterSheet(context),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Refreshable(
            onRefresh: () async {
              ref.invalidate(alertCountsProvider);
              await notifier.refresh();
            },
            child: list.when(
              skipLoadingOnRefresh: true,
              skipLoadingOnReload: true,
              loading: () => const SkeletonList(itemHeight: 76),
              error: (e, _) => ScrollableFill(
                child: ErrorState(error: e, onRetry: notifier.refresh),
              ),
              data: (page) {
                if (page.items.isEmpty) {
                  return ScrollableFill(
                    child: EmptyState(
                      icon: Icons.notifications_off_outlined,
                      title: q.filterCount > 0
                          ? 'No alerts match these filters'
                          : 'No alerts',
                      message: q.filterCount > 0
                          ? 'Try widening the date range or clearing filters.'
                          : 'When a node detects an anomaly it will appear here.',
                      actionLabel: q.filterCount > 0 ? 'Clear filters' : null,
                      onAction: q.filterCount > 0
                          ? ref.read(alertQueryProvider.notifier).clear
                          : null,
                    ),
                  );
                }
                return NotificationListener<ScrollNotification>(
                  onNotification: (n) {
                    if (n.metrics.extentAfter < 400) notifier.loadMore();
                    return false;
                  },
                  child: ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.lg,
                      0,
                      AppSpacing.lg,
                      AppSpacing.xxl,
                    ),
                    itemCount: page.items.length + 1,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: AppSpacing.sm),
                    itemBuilder: (context, i) {
                      if (i == page.items.length) {
                        return Padding(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: page.loadingMore
                              ? const Center(child: CircularProgressIndicator())
                              : Text(
                                  'Showing ${page.items.length} of ${Fmt.count(page.total)}',
                                  textAlign: TextAlign.center,
                                  style: AppText.caption,
                                ),
                        );
                      }
                      final a = page.items[i];
                      final row = AlertRow(key: ValueKey(a.id), alert: a);
                      final canSwipe =
                          perms.canAcknowledge && a.status == AlertStatus.open;
                      if (!canSwipe) return row;
                      return Dismissible(
                        key: ValueKey('swipe-${a.id}'),
                        direction: DismissDirection.startToEnd,
                        confirmDismiss: (_) async {
                          await _ack(ref, a);
                          return false; // keep the row; it updates in place
                        },
                        background: Container(
                          alignment: Alignment.centerLeft,
                          padding: const EdgeInsets.only(left: AppSpacing.xl),
                          decoration: BoxDecoration(
                            color: AppColors.warningLight,
                            borderRadius: BorderRadius.circular(AppRadii.card),
                          ),
                          child: const Row(
                            children: [
                              Icon(
                                Icons.check_rounded,
                                color: AppColors.warningDark,
                              ),
                              SizedBox(width: AppSpacing.sm),
                              Text(
                                'Acknowledge',
                                style: TextStyle(
                                  color: AppColors.warningDark,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        child: Semantics(
                          customSemanticsActions: {
                            const CustomSemanticsAction(
                              label: 'Acknowledge',
                            ): () =>
                                _ack(ref, a),
                          },
                          child: row,
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
