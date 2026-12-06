// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Line _$LineFromJson(Map<String, dynamic> json) => _Line(
  id: json['id'] as String,
  name: json['name'] as String,
  siteId: json['siteId'] as String,
  archived: json['archived'] as bool? ?? false,
);

Map<String, dynamic> _$LineToJson(_Line instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'siteId': instance.siteId,
  'archived': instance.archived,
};

_Site _$SiteFromJson(Map<String, dynamic> json) => _Site(
  id: json['id'] as String,
  name: json['name'] as String,
  lines:
      (json['lines'] as List<dynamic>?)
          ?.map((e) => Line.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <Line>[],
  archived: json['archived'] as bool? ?? false,
);

Map<String, dynamic> _$SiteToJson(_Site instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'lines': instance.lines.map((e) => e.toJson()).toList(),
  'archived': instance.archived,
};

_Machine _$MachineFromJson(Map<String, dynamic> json) => _Machine(
  id: json['id'] as String,
  name: json['name'] as String,
  type: $enumDecode(_$MachineTypeEnumMap, json['type']),
  siteId: json['siteId'] as String,
  siteName: json['siteName'] as String? ?? '',
  lineId: json['lineId'] as String,
  lineName: json['lineName'] as String? ?? '',
  nodeId: json['nodeId'] as String?,
  status: $enumDecode(_$MachineStatusEnumMap, json['status']),
  score: (json['score'] as num).toDouble(),
  threshold: (json['threshold'] as num).toDouble(),
  lastEventAt: json['lastEventAt'] == null
      ? null
      : DateTime.parse(json['lastEventAt'] as String),
  lastSeenAt: json['lastSeenAt'] == null
      ? null
      : DateTime.parse(json['lastSeenAt'] as String),
  sparkline:
      (json['sparkline'] as List<dynamic>?)
          ?.map((e) => (e as num).toDouble())
          .toList() ??
      const <double>[],
  mountingNote: json['mountingNote'] as String?,
  notes: json['notes'] as String?,
  archived: json['archived'] as bool? ?? false,
);

Map<String, dynamic> _$MachineToJson(_Machine instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'type': _$MachineTypeEnumMap[instance.type]!,
  'siteId': instance.siteId,
  'siteName': instance.siteName,
  'lineId': instance.lineId,
  'lineName': instance.lineName,
  'nodeId': ?instance.nodeId,
  'status': _$MachineStatusEnumMap[instance.status]!,
  'score': instance.score,
  'threshold': instance.threshold,
  'lastEventAt': ?instance.lastEventAt?.toIso8601String(),
  'lastSeenAt': ?instance.lastSeenAt?.toIso8601String(),
  'sparkline': instance.sparkline,
  'mountingNote': ?instance.mountingNote,
  'notes': ?instance.notes,
  'archived': instance.archived,
};

const _$MachineTypeEnumMap = {
  MachineType.pump: 'pump',
  MachineType.fan: 'fan',
  MachineType.motor: 'motor',
  MachineType.gearbox: 'gearbox',
  MachineType.compressor: 'compressor',
  MachineType.conveyor: 'conveyor',
};

const _$MachineStatusEnumMap = {
  MachineStatus.normal: 'normal',
  MachineStatus.warning: 'warning',
  MachineStatus.anomaly: 'anomaly',
  MachineStatus.offline: 'offline',
};

_ScorePoint _$ScorePointFromJson(Map<String, dynamic> json) => _ScorePoint(
  t: DateTime.parse(json['t'] as String),
  score: (json['score'] as num).toDouble(),
);

Map<String, dynamic> _$ScorePointToJson(_ScorePoint instance) =>
    <String, dynamic>{
      't': instance.t.toIso8601String(),
      'score': instance.score,
    };

_ScoreSeries _$ScoreSeriesFromJson(Map<String, dynamic> json) => _ScoreSeries(
  threshold: (json['threshold'] as num).toDouble(),
  points:
      (json['points'] as List<dynamic>?)
          ?.map((e) => ScorePoint.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ScorePoint>[],
);

Map<String, dynamic> _$ScoreSeriesToJson(_ScoreSeries instance) =>
    <String, dynamic>{
      'threshold': instance.threshold,
      'points': instance.points.map((e) => e.toJson()).toList(),
    };

_MachineDraft _$MachineDraftFromJson(Map<String, dynamic> json) =>
    _MachineDraft(
      name: json['name'] as String,
      type: $enumDecode(_$MachineTypeEnumMap, json['type']),
      siteId: json['siteId'] as String,
      lineId: json['lineId'] as String,
      nodeId: json['nodeId'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$MachineDraftToJson(_MachineDraft instance) =>
    <String, dynamic>{
      'name': instance.name,
      'type': _$MachineTypeEnumMap[instance.type]!,
      'siteId': instance.siteId,
      'lineId': instance.lineId,
      'nodeId': ?instance.nodeId,
      'notes': ?instance.notes,
    };

_EdgeNode _$EdgeNodeFromJson(Map<String, dynamic> json) => _EdgeNode(
  id: json['id'] as String,
  siteId: json['siteId'] as String,
  siteName: json['siteName'] as String? ?? '',
  lineId: json['lineId'] as String?,
  lineName: json['lineName'] as String? ?? '',
  machineId: json['machineId'] as String?,
  machineName: json['machineName'] as String?,
  status: $enumDecode(_$NodeStatusEnumMap, json['status']),
  lastHeartbeat: json['lastHeartbeat'] == null
      ? null
      : DateTime.parse(json['lastHeartbeat'] as String),
  firmware: json['firmware'] as String,
  latestFirmware: json['latestFirmware'] as String? ?? '',
  model: json['model'] as String? ?? 'AE-MFCC v3 · int8 · 58 KB',
  threshold: (json['threshold'] as num).toDouble(),
  thresholdCalibratedAt: json['thresholdCalibratedAt'] == null
      ? null
      : DateTime.parse(json['thresholdCalibratedAt'] as String),
  inferenceMs: (json['inferenceMs'] as num?)?.toDouble() ?? 0,
  rssi: (json['rssi'] as num?)?.toInt() ?? -60,
  offlineEventsPending: (json['offlineEventsPending'] as num?)?.toInt() ?? 0,
  mountingNote: json['mountingNote'] as String?,
  recalibrationRequested: json['recalibrationRequested'] as bool? ?? false,
  persistenceWindows: (json['persistenceWindows'] as num?)?.toInt() ?? 3,
  heartbeatIntervalS: (json['heartbeatIntervalS'] as num?)?.toInt() ?? 30,
  uptimePct: (json['uptimePct'] as num?)?.toDouble() ?? 100,
);

Map<String, dynamic> _$EdgeNodeToJson(_EdgeNode instance) => <String, dynamic>{
  'id': instance.id,
  'siteId': instance.siteId,
  'siteName': instance.siteName,
  'lineId': ?instance.lineId,
  'lineName': instance.lineName,
  'machineId': ?instance.machineId,
  'machineName': ?instance.machineName,
  'status': _$NodeStatusEnumMap[instance.status]!,
  'lastHeartbeat': ?instance.lastHeartbeat?.toIso8601String(),
  'firmware': instance.firmware,
  'latestFirmware': instance.latestFirmware,
  'model': instance.model,
  'threshold': instance.threshold,
  'thresholdCalibratedAt': ?instance.thresholdCalibratedAt?.toIso8601String(),
  'inferenceMs': instance.inferenceMs,
  'rssi': instance.rssi,
  'offlineEventsPending': instance.offlineEventsPending,
  'mountingNote': ?instance.mountingNote,
  'recalibrationRequested': instance.recalibrationRequested,
  'persistenceWindows': instance.persistenceWindows,
  'heartbeatIntervalS': instance.heartbeatIntervalS,
  'uptimePct': instance.uptimePct,
};

const _$NodeStatusEnumMap = {
  NodeStatus.online: 'online',
  NodeStatus.offline: 'offline',
  NodeStatus.degraded: 'degraded',
};

_NodeSummary _$NodeSummaryFromJson(Map<String, dynamic> json) => _NodeSummary(
  total: (json['total'] as num?)?.toInt() ?? 0,
  online: (json['online'] as num?)?.toInt() ?? 0,
  offline: (json['offline'] as num?)?.toInt() ?? 0,
  degraded: (json['degraded'] as num?)?.toInt() ?? 0,
  offlineLogsPending: (json['offlineLogsPending'] as num?)?.toInt() ?? 0,
  firmwareOutdated: (json['firmwareOutdated'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$NodeSummaryToJson(_NodeSummary instance) =>
    <String, dynamic>{
      'total': instance.total,
      'online': instance.online,
      'offline': instance.offline,
      'degraded': instance.degraded,
      'offlineLogsPending': instance.offlineLogsPending,
      'firmwareOutdated': instance.firmwareOutdated,
    };

_NodeMetricPoint _$NodeMetricPointFromJson(Map<String, dynamic> json) =>
    _NodeMetricPoint(
      t: DateTime.parse(json['t'] as String),
      rssi: (json['rssi'] as num).toInt(),
      uptimePct: (json['uptimePct'] as num?)?.toDouble() ?? 100,
      heartbeats: (json['heartbeats'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$NodeMetricPointToJson(_NodeMetricPoint instance) =>
    <String, dynamic>{
      't': instance.t.toIso8601String(),
      'rssi': instance.rssi,
      'uptimePct': instance.uptimePct,
      'heartbeats': instance.heartbeats,
    };

_OfflineSyncEntry _$OfflineSyncEntryFromJson(Map<String, dynamic> json) =>
    _OfflineSyncEntry(
      syncedAt: DateTime.parse(json['syncedAt'] as String),
      events: (json['events'] as num).toInt(),
      from: DateTime.parse(json['from'] as String),
      to: DateTime.parse(json['to'] as String),
    );

Map<String, dynamic> _$OfflineSyncEntryToJson(_OfflineSyncEntry instance) =>
    <String, dynamic>{
      'syncedAt': instance.syncedAt.toIso8601String(),
      'events': instance.events,
      'from': instance.from.toIso8601String(),
      'to': instance.to.toIso8601String(),
    };

_NodeConfig _$NodeConfigFromJson(Map<String, dynamic> json) => _NodeConfig(
  threshold: (json['threshold'] as num).toDouble(),
  persistenceWindows: (json['persistenceWindows'] as num).toInt(),
  heartbeatIntervalS: (json['heartbeatIntervalS'] as num).toInt(),
);

Map<String, dynamic> _$NodeConfigToJson(_NodeConfig instance) =>
    <String, dynamic>{
      'threshold': instance.threshold,
      'persistenceWindows': instance.persistenceWindows,
      'heartbeatIntervalS': instance.heartbeatIntervalS,
    };

_NodeDraft _$NodeDraftFromJson(Map<String, dynamic> json) => _NodeDraft(
  id: json['id'] as String,
  siteId: json['siteId'] as String,
  lineId: json['lineId'] as String?,
  machineId: json['machineId'] as String?,
  mountingNote: json['mountingNote'] as String?,
);

Map<String, dynamic> _$NodeDraftToJson(_NodeDraft instance) =>
    <String, dynamic>{
      'id': instance.id,
      'siteId': instance.siteId,
      'lineId': ?instance.lineId,
      'machineId': ?instance.machineId,
      'mountingNote': ?instance.mountingNote,
    };

_NodeCredentials _$NodeCredentialsFromJson(Map<String, dynamic> json) =>
    _NodeCredentials(
      nodeId: json['nodeId'] as String,
      username: json['username'] as String,
      password: json['password'] as String,
      brokerHost: json['brokerHost'] as String? ?? '',
    );

Map<String, dynamic> _$NodeCredentialsToJson(_NodeCredentials instance) =>
    <String, dynamic>{
      'nodeId': instance.nodeId,
      'username': instance.username,
      'password': instance.password,
      'brokerHost': instance.brokerHost,
    };

_MaintenanceRecord _$MaintenanceRecordFromJson(Map<String, dynamic> json) =>
    _MaintenanceRecord(
      action: $enumDecode(_$MaintenanceActionEnumMap, json['action']),
      notes: json['notes'] as String?,
      downtimeMinutes: (json['downtimeMinutes'] as num?)?.toInt(),
      parts: json['parts'] as String?,
      recalibrateAfterFix: json['recalibrateAfterFix'] as bool? ?? false,
    );

Map<String, dynamic> _$MaintenanceRecordToJson(_MaintenanceRecord instance) =>
    <String, dynamic>{
      'action': _$MaintenanceActionEnumMap[instance.action]!,
      'notes': ?instance.notes,
      'downtimeMinutes': ?instance.downtimeMinutes,
      'parts': ?instance.parts,
      'recalibrateAfterFix': instance.recalibrateAfterFix,
    };

const _$MaintenanceActionEnumMap = {
  MaintenanceAction.bearingReplaced: 'bearing_replaced',
  MaintenanceAction.lubricated: 'lubricated',
  MaintenanceAction.realigned: 'realigned',
  MaintenanceAction.rebalanced: 'rebalanced',
  MaintenanceAction.beltReplaced: 'belt_replaced',
  MaintenanceAction.sealReplaced: 'seal_replaced',
  MaintenanceAction.tightened: 'tightened',
  MaintenanceAction.cleaned: 'cleaned',
  MaintenanceAction.inspectedNoFault: 'inspected_no_fault',
  MaintenanceAction.sensorRemounted: 'sensor_remounted',
  MaintenanceAction.other: 'other',
};

_AlertActivity _$AlertActivityFromJson(Map<String, dynamic> json) =>
    _AlertActivity(
      type: $enumDecode(_$AlertActivityTypeEnumMap, json['type']),
      at: DateTime.parse(json['at'] as String),
      actorName: json['actorName'] as String?,
      detail: json['detail'] as String?,
    );

Map<String, dynamic> _$AlertActivityToJson(_AlertActivity instance) =>
    <String, dynamic>{
      'type': _$AlertActivityTypeEnumMap[instance.type]!,
      'at': instance.at.toIso8601String(),
      'actorName': ?instance.actorName,
      'detail': ?instance.detail,
    };

const _$AlertActivityTypeEnumMap = {
  AlertActivityType.created: 'created',
  AlertActivityType.acknowledged: 'acknowledged',
  AlertActivityType.assigned: 'assigned',
  AlertActivityType.resolved: 'resolved',
  AlertActivityType.note: 'note',
};

_Alert _$AlertFromJson(Map<String, dynamic> json) => _Alert(
  id: json['id'] as String,
  machineId: json['machineId'] as String,
  machineName: json['machineName'] as String,
  nodeId: json['nodeId'] as String,
  siteId: json['siteId'] as String,
  lineName: json['lineName'] as String? ?? '',
  score: (json['score'] as num).toDouble(),
  threshold: (json['threshold'] as num).toDouble(),
  severity: $enumDecode(_$AlertSeverityEnumMap, json['severity']),
  status: $enumDecode(_$AlertStatusEnumMap, json['status']),
  detectedAt: DateTime.parse(json['detectedAt'] as String),
  durationSec: (json['durationSec'] as num?)?.toInt() ?? 0,
  consecutiveWindows: (json['consecutiveWindows'] as num?)?.toInt() ?? 1,
  deliveredVia:
      $enumDecodeNullable(_$DeliveredViaEnumMap, json['deliveredVia']) ??
      DeliveredVia.mqttLive,
  assigneeId: json['assigneeId'] as String?,
  assigneeName: json['assigneeName'] as String?,
  maintenanceRecord: json['maintenanceRecord'] == null
      ? null
      : MaintenanceRecord.fromJson(
          json['maintenanceRecord'] as Map<String, dynamic>,
        ),
  timeline:
      (json['timeline'] as List<dynamic>?)
          ?.map((e) => AlertActivity.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AlertActivity>[],
);

Map<String, dynamic> _$AlertToJson(_Alert instance) => <String, dynamic>{
  'id': instance.id,
  'machineId': instance.machineId,
  'machineName': instance.machineName,
  'nodeId': instance.nodeId,
  'siteId': instance.siteId,
  'lineName': instance.lineName,
  'score': instance.score,
  'threshold': instance.threshold,
  'severity': _$AlertSeverityEnumMap[instance.severity]!,
  'status': _$AlertStatusEnumMap[instance.status]!,
  'detectedAt': instance.detectedAt.toIso8601String(),
  'durationSec': instance.durationSec,
  'consecutiveWindows': instance.consecutiveWindows,
  'deliveredVia': _$DeliveredViaEnumMap[instance.deliveredVia]!,
  'assigneeId': ?instance.assigneeId,
  'assigneeName': ?instance.assigneeName,
  'maintenanceRecord': ?instance.maintenanceRecord?.toJson(),
  'timeline': instance.timeline.map((e) => e.toJson()).toList(),
};

const _$AlertSeverityEnumMap = {
  AlertSeverity.warning: 'warning',
  AlertSeverity.anomaly: 'anomaly',
  AlertSeverity.offline: 'offline',
};

const _$AlertStatusEnumMap = {
  AlertStatus.open: 'open',
  AlertStatus.acknowledged: 'acknowledged',
  AlertStatus.resolved: 'resolved',
};

const _$DeliveredViaEnumMap = {
  DeliveredVia.mqttLive: 'mqtt_live',
  DeliveredVia.offlineLogSync: 'offline_log_sync',
};

_AlertCounts _$AlertCountsFromJson(Map<String, dynamic> json) => _AlertCounts(
  open: (json['open'] as num?)?.toInt() ?? 0,
  acknowledged: (json['acknowledged'] as num?)?.toInt() ?? 0,
  resolvedThisMonth: (json['resolvedThisMonth'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$AlertCountsToJson(_AlertCounts instance) =>
    <String, dynamic>{
      'open': instance.open,
      'acknowledged': instance.acknowledged,
      'resolvedThisMonth': instance.resolvedThisMonth,
    };

_AppUser _$AppUserFromJson(Map<String, dynamic> json) => _AppUser(
  id: json['id'] as String,
  name: json['name'] as String,
  email: json['email'] as String,
  role: $enumDecode(_$UserRoleEnumMap, json['role']),
  siteIds:
      (json['siteIds'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  notifyVia:
      $enumDecodeNullable(_$NotifyViaEnumMap, json['notifyVia']) ??
      NotifyVia.push,
  status:
      $enumDecodeNullable(_$UserStatusEnumMap, json['status']) ??
      UserStatus.active,
  phone: json['phone'] as String?,
  locked: json['locked'] as bool? ?? false,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  lastActiveAt: json['lastActiveAt'] == null
      ? null
      : DateTime.parse(json['lastActiveAt'] as String),
  requestReason: json['requestReason'] as String?,
  requestedSiteIds:
      (json['requestedSiteIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
);

Map<String, dynamic> _$AppUserToJson(_AppUser instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'email': instance.email,
  'role': _$UserRoleEnumMap[instance.role]!,
  'siteIds': instance.siteIds,
  'notifyVia': _$NotifyViaEnumMap[instance.notifyVia]!,
  'status': _$UserStatusEnumMap[instance.status]!,
  'phone': ?instance.phone,
  'locked': instance.locked,
  'createdAt': ?instance.createdAt?.toIso8601String(),
  'lastActiveAt': ?instance.lastActiveAt?.toIso8601String(),
  'requestReason': ?instance.requestReason,
  'requestedSiteIds': instance.requestedSiteIds,
};

const _$UserRoleEnumMap = {
  UserRole.admin: 'admin',
  UserRole.engineer: 'engineer',
  UserRole.viewer: 'viewer',
};

const _$NotifyViaEnumMap = {
  NotifyVia.push: 'push',
  NotifyVia.email: 'email',
  NotifyVia.pushAndEmail: 'push_and_email',
};

const _$UserStatusEnumMap = {
  UserStatus.active: 'active',
  UserStatus.disabled: 'disabled',
  UserStatus.pending: 'pending',
  UserStatus.rejected: 'rejected',
};

_UserDraft _$UserDraftFromJson(Map<String, dynamic> json) => _UserDraft(
  name: json['name'] as String,
  email: json['email'] as String,
  role: $enumDecode(_$UserRoleEnumMap, json['role']),
  siteIds:
      (json['siteIds'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  notifyVia:
      $enumDecodeNullable(_$NotifyViaEnumMap, json['notifyVia']) ??
      NotifyVia.push,
  phone: json['phone'] as String?,
);

Map<String, dynamic> _$UserDraftToJson(_UserDraft instance) =>
    <String, dynamic>{
      'name': instance.name,
      'email': instance.email,
      'role': _$UserRoleEnumMap[instance.role]!,
      'siteIds': instance.siteIds,
      'notifyVia': _$NotifyViaEnumMap[instance.notifyVia]!,
      'phone': ?instance.phone,
    };

_AuditEntry _$AuditEntryFromJson(Map<String, dynamic> json) => _AuditEntry(
  id: json['id'] as String,
  at: DateTime.parse(json['at'] as String),
  actorName: json['actorName'] as String,
  action: json['action'] as String,
  target: json['target'] as String,
  detail: json['detail'] as String?,
);

Map<String, dynamic> _$AuditEntryToJson(_AuditEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'at': instance.at.toIso8601String(),
      'actorName': instance.actorName,
      'action': instance.action,
      'target': instance.target,
      'detail': ?instance.detail,
    };

_AppNotification _$AppNotificationFromJson(Map<String, dynamic> json) =>
    _AppNotification(
      id: json['id'] as String,
      alertId: json['alertId'] as String?,
      title: json['title'] as String,
      body: json['body'] as String,
      severity: $enumDecode(_$AlertSeverityEnumMap, json['severity']),
      createdAt: DateTime.parse(json['createdAt'] as String),
      read: json['read'] as bool? ?? false,
    );

Map<String, dynamic> _$AppNotificationToJson(_AppNotification instance) =>
    <String, dynamic>{
      'id': instance.id,
      'alertId': ?instance.alertId,
      'title': instance.title,
      'body': instance.body,
      'severity': _$AlertSeverityEnumMap[instance.severity]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'read': instance.read,
    };

_FleetKpis _$FleetKpisFromJson(Map<String, dynamic> json) => _FleetKpis(
  monitored: (json['monitored'] as num?)?.toInt() ?? 0,
  healthy: (json['healthy'] as num?)?.toInt() ?? 0,
  warning: (json['warning'] as num?)?.toInt() ?? 0,
  anomaly: (json['anomaly'] as num?)?.toInt() ?? 0,
  offline: (json['offline'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$FleetKpisToJson(_FleetKpis instance) =>
    <String, dynamic>{
      'monitored': instance.monitored,
      'healthy': instance.healthy,
      'warning': instance.warning,
      'anomaly': instance.anomaly,
      'offline': instance.offline,
    };

_DashboardData _$DashboardDataFromJson(Map<String, dynamic> json) =>
    _DashboardData(
      kpis: FleetKpis.fromJson(json['kpis'] as Map<String, dynamic>),
      attention:
          (json['attention'] as List<dynamic>?)
              ?.map((e) => Machine.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <Machine>[],
      recentAlerts:
          (json['recentAlerts'] as List<dynamic>?)
              ?.map((e) => Alert.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <Alert>[],
      fleetSeries: ScoreSeries.fromJson(
        json['fleetSeries'] as Map<String, dynamic>,
      ),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$DashboardDataToJson(_DashboardData instance) =>
    <String, dynamic>{
      'kpis': instance.kpis.toJson(),
      'attention': instance.attention.map((e) => e.toJson()).toList(),
      'recentAlerts': instance.recentAlerts.map((e) => e.toJson()).toList(),
      'fleetSeries': instance.fleetSeries.toJson(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
