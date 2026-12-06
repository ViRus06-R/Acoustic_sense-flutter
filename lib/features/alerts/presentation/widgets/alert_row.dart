import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/models/models.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/format.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/misc_widgets.dart';
import '../../../../core/widgets/status_pill.dart';
import '../../application/alerts_controller.dart';

/// Short reason, e.g. "Score 0.071 > thr 0.045".
String alertReason(Alert a) => a.severity == AlertSeverity.offline
    ? 'No heartbeat from ${a.nodeId}'
    : 'Score ${Fmt.score(a.score)} ${a.score > a.threshold ? '>' : '≤'} ${Fmt.thr(a.threshold)}';

class AlertRow extends ConsumerWidget {
  const AlertRow({super.key, required this.alert, this.compact = false});
  final Alert alert;
  final bool compact;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final a = alert;
    final pending = ref.watch(alertPendingSyncProvider(a.id));
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      semanticLabel:
          '${a.severity.label} alert ${a.displayId} on ${a.machineName}, node ${a.nodeId}. ${alertReason(a)}. Detected ${Fmt.relative(a.detectedAt)}. Status ${a.status.label}${pending ? ', pending sync' : ''}.',
      onTap: () => context.push('/alert/${a.id}'),
      child: ExcludeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    a.machineName,
                    style: AppText.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Text(Fmt.relative(a.detectedAt), style: AppText.caption),
              ],
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: [
                StatusPill.severity(a.severity),
                StatusPill.alertStatus(a.status),
                if (pending) const PendingSyncChip(label: 'Pending sync'),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              compact ? alertReason(a) : '${a.nodeId} · ${alertReason(a)}',
              style: AppText.muted.copyWith(
                fontFeatures: AppText.numeric.fontFeatures,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            if (!compact &&
                a.assigneeName != null &&
                a.status != AlertStatus.resolved) ...[
              const SizedBox(height: 4),
              Text('Assigned to ${a.assigneeName}', style: AppText.caption),
            ],
          ],
        ),
      ),
    );
  }
}
