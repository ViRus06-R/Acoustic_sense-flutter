import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/models/models.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/format.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/misc_widgets.dart';
import '../../../../core/widgets/status_pill.dart';

class NodeRow extends StatelessWidget {
  const NodeRow({super.key, required this.node});
  final EdgeNode node;

  @override
  Widget build(BuildContext context) {
    final n = node;
    final hb = n.lastHeartbeat == null
        ? 'never'
        : Fmt.relative(n.lastHeartbeat!);
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      semanticLabel:
          'Node ${n.id}, ${n.status.label}, on ${n.machineName ?? 'no machine'}. Last heartbeat $hb. Firmware ${n.firmware}${n.firmwareOutdated ? ', outdated' : ''}. ${n.offlineEventsPending} offline events pending.',
      onTap: () => context.push('/node/${n.id}'),
      child: ExcludeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        n.id,
                        style: AppText.subtitle.copyWith(
                          fontFeatures: AppText.numeric.fontFeatures,
                        ),
                      ),
                      Text(
                        n.machineName ?? 'Unassigned',
                        style: AppText.muted,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                StatusPill.node(n.status),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.md,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                _Meta(icon: Icons.favorite_border_rounded, text: hb),
                _Meta(
                  icon: Icons.memory_rounded,
                  text:
                      'v${n.firmware}${n.firmwareOutdated ? ' (outdated)' : ''}',
                  color: n.firmwareOutdated ? AppColors.warningDark : null,
                ),
                RssiIndicator(n.rssi, showLabel: false),
                Text('${n.rssi} dBm', style: AppText.caption),
                if (n.offlineEventsPending > 0)
                  _Meta(
                    icon: Icons.cloud_upload_outlined,
                    text: '${n.offlineEventsPending} pending',
                    color: AppColors.warningDark,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta({required this.icon, required this.text, this.color});
  final IconData icon;
  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 14, color: color ?? AppColors.muted),
      const SizedBox(width: 4),
      Flexible(
        child: Text(
          text,
          style: AppText.caption.copyWith(color: color),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    ],
  );
}
