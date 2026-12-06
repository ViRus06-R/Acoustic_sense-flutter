import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/models/models.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/app_messenger.dart';
import '../../../core/widgets/async_states.dart';
import '../application/notifications_controller.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(notificationsProvider);
    final unread = ref.watch(unreadCountProvider);
    final ctrl = ref.read(notificationsProvider.notifier);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          TextButton(
            style: TextButton.styleFrom(foregroundColor: AppColors.white),
            onPressed: unread == 0
                ? null
                : () async {
                    try {
                      await ctrl.markAllRead();
                    } catch (e) {
                      showAppMessage(
                        ApiException.from(e).message,
                        tone: Tone.danger,
                      );
                    }
                  },
            child: const Text('Mark all as read'),
          ),
        ],
      ),
      body: Refreshable(
        onRefresh: ctrl.refresh,
        child: value.when(
          skipLoadingOnRefresh: true,
          skipLoadingOnReload: true,
          loading: () => const SkeletonList(itemHeight: 64),
          error: (e, _) => ScrollableFill(
            child: ErrorState(error: e, onRetry: ctrl.refresh),
          ),
          data: (page) {
            if (page.items.isEmpty) {
              return const ScrollableFill(
                child: EmptyState(
                  icon: Icons.notifications_none_rounded,
                  title: 'You are all caught up',
                  message:
                      'Alert notifications for your sites will appear here.',
                ),
              );
            }
            final rows = <Object>[];
            String? day;
            for (final n in page.items) {
              final d = Fmt.dayHeader(n.createdAt);
              if (d != day) {
                rows.add(d);
                day = d;
              }
              rows.add(n);
            }
            return NotificationListener<ScrollNotification>(
              onNotification: (s) {
                if (s.metrics.extentAfter < 300) ctrl.loadMore();
                return false;
              },
              child: ListView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.only(bottom: AppSpacing.xxl),
                itemCount: rows.length,
                itemBuilder: (context, i) {
                  final r = rows[i];
                  if (r is String) {
                    return Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.lg,
                        AppSpacing.lg,
                        AppSpacing.lg,
                        AppSpacing.xs,
                      ),
                      child: Semantics(
                        header: true,
                        child: Text(r, style: AppText.label),
                      ),
                    );
                  }
                  final n = r as AppNotification;
                  return _NotificationTile(
                    n: n,
                    onTap: () {
                      ctrl.markRead(n);
                      if (n.alertId != null) {
                        context.push('/alert/${n.alertId}');
                      }
                    },
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({required this.n, required this.onTap});
  final AppNotification n;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (n.severity) {
      AlertSeverity.anomaly => (Icons.error_rounded, AppColors.danger),
      AlertSeverity.warning => (Icons.warning_amber_rounded, AppColors.warning),
      AlertSeverity.offline => (
        Icons.portable_wifi_off_rounded,
        AppColors.offline,
      ),
    };
    return Semantics(
      button: true,
      label:
          '${n.read ? '' : 'Unread. '}${n.title}. ${n.body}. ${Fmt.relative(n.createdAt)}',
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        child: Container(
          color: n.read ? null : AppColors.tealLight.withValues(alpha: 0.35),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: color),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      n.title,
                      style: AppText.subtitle.copyWith(
                        fontWeight: n.read ? FontWeight.w500 : FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      n.body,
                      style: AppText.muted.copyWith(
                        fontFeatures: AppText.numeric.fontFeatures,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(Fmt.relative(n.createdAt), style: AppText.caption),
                  const SizedBox(height: 6),
                  if (!n.read)
                    Container(
                      width: 9,
                      height: 9,
                      decoration: const BoxDecoration(
                        color: AppColors.teal,
                        shape: BoxShape.circle,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
