import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../theme/app_theme.dart';

/// Small rounded pill with a coloured dot AND text - never colour alone.
class StatusPill extends StatelessWidget {
  const StatusPill({
    super.key,
    required this.label,
    required this.tone,
    this.outlined = false,
    this.showDot = true,
    this.icon,
  });

  final String label;
  final Tone tone;
  final bool outlined;
  final bool showDot;
  final IconData? icon;

  factory StatusPill.machine(MachineStatus s) =>
      StatusPill(label: s.label, tone: machineTone(s));

  factory StatusPill.node(NodeStatus s) => StatusPill(
    label: s.label,
    tone: switch (s) {
      NodeStatus.online => Tone.success,
      NodeStatus.degraded => Tone.warning,
      NodeStatus.offline => Tone.neutral,
    },
  );

  factory StatusPill.severity(AlertSeverity s) => StatusPill(
    label: s.label,
    tone: switch (s) {
      AlertSeverity.anomaly => Tone.danger,
      AlertSeverity.warning => Tone.warning,
      AlertSeverity.offline => Tone.neutral,
    },
  );

  factory StatusPill.alertStatus(AlertStatus s) => switch (s) {
    AlertStatus.open => const StatusPill(
      label: 'Open',
      tone: Tone.danger,
      outlined: true,
    ),
    AlertStatus.acknowledged => const StatusPill(
      label: 'Acknowledged',
      tone: Tone.warning,
      outlined: true,
    ),
    AlertStatus.resolved => const StatusPill(
      label: 'Resolved',
      tone: Tone.success,
    ),
  };

  factory StatusPill.user(UserStatus s) => StatusPill(
    label: s.label,
    tone: switch (s) {
      UserStatus.active => Tone.success,
      UserStatus.pending => Tone.warning,
      UserStatus.disabled => Tone.neutral,
      UserStatus.rejected => Tone.danger,
    },
  );

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Status: $label',
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: outlined ? AppColors.white : tone.background,
          borderRadius: BorderRadius.circular(AppRadii.pill),
          border: Border.all(
            color: outlined ? tone.color : tone.background,
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null)
              Icon(icon, size: 12, color: tone.textColor)
            else if (showDot)
              Container(
                width: 7,
                height: 7,
                decoration: BoxDecoration(
                  color: tone.color,
                  shape: BoxShape.circle,
                ),
              ),
            if (showDot || icon != null) const SizedBox(width: 5),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppText.label.copyWith(
                  color: tone.textColor,
                  fontSize: 11.5,
                  height: 1.2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Tone machineTone(MachineStatus s) => switch (s) {
  MachineStatus.anomaly => Tone.danger,
  MachineStatus.warning => Tone.warning,
  MachineStatus.normal => Tone.success,
  MachineStatus.offline => Tone.neutral,
};

class RoleChip extends StatelessWidget {
  const RoleChip(this.role, {super.key});
  final UserRole role;

  @override
  Widget build(BuildContext context) => StatusPill(
    label: role.label,
    showDot: false,
    tone: switch (role) {
      UserRole.admin => Tone.info,
      UserRole.engineer => Tone.brand,
      UserRole.viewer => Tone.neutral,
    },
  );
}

class CountBadge extends StatelessWidget {
  const CountBadge(this.count, {super.key, this.color = AppColors.danger});
  final int count;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    constraints: const BoxConstraints(minWidth: 20),
    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(AppRadii.pill),
    ),
    child: Text(
      count > 99 ? '99+' : '$count',
      textAlign: TextAlign.center,
      style: AppText.label.copyWith(color: AppColors.white, fontSize: 11),
    ),
  );
}
