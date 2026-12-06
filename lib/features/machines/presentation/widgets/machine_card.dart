import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/models/models.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/format.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/charts.dart';
import '../../../../core/widgets/misc_widgets.dart';
import '../../../../core/widgets/status_pill.dart';

String machineSemantics(Machine m) => m.status == MachineStatus.offline
    ? '${m.name}, ${m.status.label}. Last seen ${m.lastSeenAt == null ? 'unknown' : Fmt.relative(m.lastSeenAt!)}. Node ${m.nodeId ?? 'none'}.'
    : '${m.name}, ${m.status.label}. Score ${Fmt.score(m.score)}, threshold ${Fmt.score(m.threshold)}.';

/// Machine card: name, status pill, large coloured score, "thr", sparkline.
class MachineCard extends StatelessWidget {
  const MachineCard({super.key, required this.machine});
  final Machine machine;

  @override
  Widget build(BuildContext context) {
    final m = machine;
    final tone = machineTone(m.status);
    return AppCard(
      semanticLabel: machineSemantics(m),
      onTap: () => context.push('/machine/${m.id}'),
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
                        m.name,
                        style: AppText.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${m.type.label} · ${m.lineName}',
                        style: AppText.caption,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                StatusPill.machine(m.status),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            if (m.status == MachineStatus.offline)
              Row(
                children: [
                  const Icon(
                    Icons.portable_wifi_off_rounded,
                    size: 18,
                    color: AppColors.offline,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'Last seen ${m.lastSeenAt == null ? '-' : Fmt.relative(m.lastSeenAt!)} · Node ${m.nodeId ?? '-'}',
                      style: AppText.muted,
                    ),
                  ),
                ],
              )
            else
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FlashOnChange(
                        value: m.score,
                        child: Text(
                          Fmt.score(m.score),
                          style: AppText.scoreLarge.copyWith(
                            color: m.status == MachineStatus.normal
                                ? AppColors.text
                                : tone.textColor,
                          ),
                        ),
                      ),
                      Text(Fmt.thr(m.threshold), style: AppText.caption),
                    ],
                  ),
                  const SizedBox(width: AppSpacing.lg),
                  Expanded(
                    child: Sparkline(
                      values: m.sparkline,
                      threshold: m.threshold,
                      color: m.status == MachineStatus.normal
                          ? AppColors.teal
                          : tone.color,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

/// Compact list row variant.
class MachineTile extends StatelessWidget {
  const MachineTile({super.key, required this.machine});
  final Machine machine;

  @override
  Widget build(BuildContext context) {
    final m = machine;
    final tone = machineTone(m.status);
    return AppCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: 10,
      ),
      semanticLabel: machineSemantics(m),
      onTap: () => context.push('/machine/${m.id}'),
      child: ExcludeSemantics(
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    m.name,
                    style: AppText.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    '${m.lineName} · ${m.nodeId ?? 'no node'}',
                    style: AppText.caption,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            if (m.status != MachineStatus.offline)
              Padding(
                padding: const EdgeInsets.only(right: AppSpacing.md),
                child: FlashOnChange(
                  value: m.score,
                  child: Text(
                    Fmt.score(m.score),
                    style: AppText.numeric.copyWith(
                      color: m.status == MachineStatus.normal
                          ? AppColors.text
                          : tone.textColor,
                    ),
                  ),
                ),
              ),
            StatusPill.machine(m.status),
          ],
        ),
      ),
    );
  }
}
