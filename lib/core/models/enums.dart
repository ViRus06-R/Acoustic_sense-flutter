import 'package:json_annotation/json_annotation.dart';

@JsonEnum(fieldRename: FieldRename.snake)
enum UserRole { admin, engineer, viewer }

extension UserRoleX on UserRole {
  String get label => switch (this) {
    UserRole.admin => 'Admin',
    UserRole.engineer => 'Maintenance Engineer',
    UserRole.viewer => 'Viewer',
  };
}

@JsonEnum(fieldRename: FieldRename.snake)
enum UserStatus { active, disabled, pending, rejected }

extension UserStatusX on UserStatus {
  String get label => switch (this) {
    UserStatus.active => 'Active',
    UserStatus.disabled => 'Disabled',
    UserStatus.pending => 'Pending',
    UserStatus.rejected => 'Rejected',
  };
}

@JsonEnum(fieldRename: FieldRename.snake)
enum NotifyVia { push, email, pushAndEmail }

extension NotifyViaX on NotifyVia {
  String get label => switch (this) {
    NotifyVia.push => 'Push',
    NotifyVia.email => 'Email',
    NotifyVia.pushAndEmail => 'Push + email',
  };
  bool get includesPush => this != NotifyVia.email;
}

/// Machine health status. "normal" is displayed as Healthy.
@JsonEnum(fieldRename: FieldRename.snake)
enum MachineStatus { normal, warning, anomaly, offline }

extension MachineStatusX on MachineStatus {
  String get label => switch (this) {
    MachineStatus.normal => 'Healthy',
    MachineStatus.warning => 'Warning',
    MachineStatus.anomaly => 'Anomaly',
    MachineStatus.offline => 'Offline',
  };

  /// Higher = more urgent. Used by the "severity" sort.
  int get rank => switch (this) {
    MachineStatus.anomaly => 3,
    MachineStatus.offline => 2,
    MachineStatus.warning => 1,
    MachineStatus.normal => 0,
  };

  bool get needsAttention => this != MachineStatus.normal;
}

@JsonEnum(fieldRename: FieldRename.snake)
enum MachineType { pump, fan, motor, gearbox, compressor, conveyor }

extension MachineTypeX on MachineType {
  String get label => switch (this) {
    MachineType.pump => 'Pump',
    MachineType.fan => 'Fan',
    MachineType.motor => 'Motor',
    MachineType.gearbox => 'Gearbox',
    MachineType.compressor => 'Compressor',
    MachineType.conveyor => 'Conveyor',
  };
}

@JsonEnum(fieldRename: FieldRename.snake)
enum NodeStatus { online, offline, degraded }

extension NodeStatusX on NodeStatus {
  String get label => switch (this) {
    NodeStatus.online => 'Online',
    NodeStatus.offline => 'Offline',
    NodeStatus.degraded => 'Degraded',
  };
}

@JsonEnum(fieldRename: FieldRename.snake)
enum AlertSeverity { warning, anomaly, offline }

extension AlertSeverityX on AlertSeverity {
  String get label => switch (this) {
    AlertSeverity.warning => 'Warning',
    AlertSeverity.anomaly => 'Anomaly',
    AlertSeverity.offline => 'Offline',
  };
  int get rank => switch (this) {
    AlertSeverity.anomaly => 3,
    AlertSeverity.offline => 2,
    AlertSeverity.warning => 1,
  };
}

@JsonEnum(fieldRename: FieldRename.snake)
enum AlertStatus { open, acknowledged, resolved }

extension AlertStatusX on AlertStatus {
  String get label => switch (this) {
    AlertStatus.open => 'Open',
    AlertStatus.acknowledged => 'Acknowledged',
    AlertStatus.resolved => 'Resolved',
  };
}

@JsonEnum(fieldRename: FieldRename.snake)
enum DeliveredVia { mqttLive, offlineLogSync }

extension DeliveredViaX on DeliveredVia {
  String get label => switch (this) {
    DeliveredVia.mqttLive => 'MQTT live',
    DeliveredVia.offlineLogSync => 'Offline log sync',
  };
}

@JsonEnum(fieldRename: FieldRename.snake)
enum AlertActivityType { created, acknowledged, assigned, resolved, note }

/// Chart time ranges.
enum TimeRange { h1, h24, d7, d30 }

extension TimeRangeX on TimeRange {
  String get label => switch (this) {
    TimeRange.h1 => '1h',
    TimeRange.h24 => '24h',
    TimeRange.d7 => '7d',
    TimeRange.d30 => '30d',
  };
  String get spoken => switch (this) {
    TimeRange.h1 => 'last hour',
    TimeRange.h24 => 'last 24 hours',
    TimeRange.d7 => 'last 7 days',
    TimeRange.d30 => 'last 30 days',
  };
  Duration get duration => switch (this) {
    TimeRange.h1 => const Duration(hours: 1),
    TimeRange.h24 => const Duration(hours: 24),
    TimeRange.d7 => const Duration(days: 7),
    TimeRange.d30 => const Duration(days: 30),
  };
  Duration get step => switch (this) {
    TimeRange.h1 => const Duration(minutes: 1),
    TimeRange.h24 => const Duration(minutes: 15),
    TimeRange.d7 => const Duration(hours: 1),
    TimeRange.d30 => const Duration(hours: 4),
  };
  String get apiValue => label;
}

@JsonEnum(fieldRename: FieldRename.snake)
enum MaintenanceAction {
  bearingReplaced,
  lubricated,
  realigned,
  rebalanced,
  beltReplaced,
  sealReplaced,
  tightened,
  cleaned,
  inspectedNoFault,
  sensorRemounted,
  other,
}

extension MaintenanceActionX on MaintenanceAction {
  String get label => switch (this) {
    MaintenanceAction.bearingReplaced => 'Bearing replaced',
    MaintenanceAction.lubricated => 'Lubricated',
    MaintenanceAction.realigned => 'Shaft realigned',
    MaintenanceAction.rebalanced => 'Rotor rebalanced',
    MaintenanceAction.beltReplaced => 'Belt replaced',
    MaintenanceAction.sealReplaced => 'Seal replaced',
    MaintenanceAction.tightened => 'Fasteners tightened',
    MaintenanceAction.cleaned => 'Cleaned / debris removed',
    MaintenanceAction.inspectedNoFault => 'Inspected, no fault found',
    MaintenanceAction.sensorRemounted => 'Sensor node remounted',
    MaintenanceAction.other => 'Other',
  };
}
