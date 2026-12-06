// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GeneralSettings _$GeneralSettingsFromJson(Map<String, dynamic> json) =>
    _GeneralSettings(
      organisation: json['organisation'] as String,
      timezone: json['timezone'] as String? ?? 'Asia/Karachi',
    );

Map<String, dynamic> _$GeneralSettingsToJson(_GeneralSettings instance) =>
    <String, dynamic>{
      'organisation': instance.organisation,
      'timezone': instance.timezone,
    };

_DetectionSettings _$DetectionSettingsFromJson(Map<String, dynamic> json) =>
    _DetectionSettings(
      thresholdMethod:
          $enumDecodeNullable(
            _$ThresholdMethodEnumMap,
            json['thresholdMethod'],
          ) ??
          ThresholdMethod.meanKStd,
      k: (json['k'] as num?)?.toDouble() ?? 3.0,
      persistenceWindows: (json['persistenceWindows'] as num?)?.toInt() ?? 3,
      heartbeatTimeoutS: (json['heartbeatTimeoutS'] as num?)?.toInt() ?? 120,
      warningRule:
          $enumDecodeNullable(_$WarningRuleEnumMap, json['warningRule']) ??
          WarningRule.both,
    );

Map<String, dynamic> _$DetectionSettingsToJson(_DetectionSettings instance) =>
    <String, dynamic>{
      'thresholdMethod': _$ThresholdMethodEnumMap[instance.thresholdMethod]!,
      'k': instance.k,
      'persistenceWindows': instance.persistenceWindows,
      'heartbeatTimeoutS': instance.heartbeatTimeoutS,
      'warningRule': _$WarningRuleEnumMap[instance.warningRule]!,
    };

const _$ThresholdMethodEnumMap = {
  ThresholdMethod.meanKStd: 'mean_k_std',
  ThresholdMethod.percentile: 'percentile',
};

const _$WarningRuleEnumMap = {
  WarningRule.risingTrend: 'rising_trend',
  WarningRule.briefExceedance: 'brief_exceedance',
  WarningRule.both: 'both',
};

_ChannelSet _$ChannelSetFromJson(Map<String, dynamic> json) => _ChannelSet(
  inApp: json['inApp'] as bool? ?? true,
  push: json['push'] as bool? ?? true,
  email: json['email'] as bool? ?? false,
);

Map<String, dynamic> _$ChannelSetToJson(_ChannelSet instance) =>
    <String, dynamic>{
      'inApp': instance.inApp,
      'push': instance.push,
      'email': instance.email,
    };

_NotificationMatrix _$NotificationMatrixFromJson(Map<String, dynamic> json) =>
    _NotificationMatrix(
      anomaly: json['anomaly'] == null
          ? const ChannelSet(inApp: true, push: true, email: true)
          : ChannelSet.fromJson(json['anomaly'] as Map<String, dynamic>),
      warning: json['warning'] == null
          ? const ChannelSet(inApp: true, push: true, email: false)
          : ChannelSet.fromJson(json['warning'] as Map<String, dynamic>),
      offline: json['offline'] == null
          ? const ChannelSet(inApp: true, push: true, email: true)
          : ChannelSet.fromJson(json['offline'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$NotificationMatrixToJson(_NotificationMatrix instance) =>
    <String, dynamic>{
      'anomaly': instance.anomaly.toJson(),
      'warning': instance.warning.toJson(),
      'offline': instance.offline.toJson(),
    };

_PasswordPolicy _$PasswordPolicyFromJson(Map<String, dynamic> json) =>
    _PasswordPolicy(
      minLength: (json['minLength'] as num?)?.toInt() ?? 10,
      requireUpper: json['requireUpper'] as bool? ?? true,
      requireNumber: json['requireNumber'] as bool? ?? true,
      requireSymbol: json['requireSymbol'] as bool? ?? true,
    );

Map<String, dynamic> _$PasswordPolicyToJson(_PasswordPolicy instance) =>
    <String, dynamic>{
      'minLength': instance.minLength,
      'requireUpper': instance.requireUpper,
      'requireNumber': instance.requireNumber,
      'requireSymbol': instance.requireSymbol,
    };

_SecuritySettings _$SecuritySettingsFromJson(
  Map<String, dynamic> json,
) => _SecuritySettings(
  passwordPolicy: json['passwordPolicy'] == null
      ? const PasswordPolicy()
      : PasswordPolicy.fromJson(json['passwordPolicy'] as Map<String, dynamic>),
  lockoutAttempts: (json['lockoutAttempts'] as num?)?.toInt() ?? 5,
  lockoutMinutes: (json['lockoutMinutes'] as num?)?.toInt() ?? 15,
  sessionTimeoutMinutes: (json['sessionTimeoutMinutes'] as num?)?.toInt() ?? 30,
  selfRegistration:
      $enumDecodeNullable(
        _$SelfRegistrationEnumMap,
        json['selfRegistration'],
      ) ??
      SelfRegistration.requestAccess,
);

Map<String, dynamic> _$SecuritySettingsToJson(_SecuritySettings instance) =>
    <String, dynamic>{
      'passwordPolicy': instance.passwordPolicy.toJson(),
      'lockoutAttempts': instance.lockoutAttempts,
      'lockoutMinutes': instance.lockoutMinutes,
      'sessionTimeoutMinutes': instance.sessionTimeoutMinutes,
      'selfRegistration': _$SelfRegistrationEnumMap[instance.selfRegistration]!,
    };

const _$SelfRegistrationEnumMap = {
  SelfRegistration.off: 'off',
  SelfRegistration.requestAccess: 'request_access',
  SelfRegistration.inviteOnly: 'invite_only',
};

_RetentionSettings _$RetentionSettingsFromJson(Map<String, dynamic> json) =>
    _RetentionSettings(
      retentionDays: (json['retentionDays'] as num?)?.toInt() ?? 365,
    );

Map<String, dynamic> _$RetentionSettingsToJson(_RetentionSettings instance) =>
    <String, dynamic>{'retentionDays': instance.retentionDays};

_OrgSettings _$OrgSettingsFromJson(Map<String, dynamic> json) => _OrgSettings(
  general: GeneralSettings.fromJson(json['general'] as Map<String, dynamic>),
  detection: json['detection'] == null
      ? const DetectionSettings()
      : DetectionSettings.fromJson(json['detection'] as Map<String, dynamic>),
  notifications: json['notifications'] == null
      ? const NotificationMatrix()
      : NotificationMatrix.fromJson(
          json['notifications'] as Map<String, dynamic>,
        ),
  security: json['security'] == null
      ? const SecuritySettings()
      : SecuritySettings.fromJson(json['security'] as Map<String, dynamic>),
  retention: json['retention'] == null
      ? const RetentionSettings()
      : RetentionSettings.fromJson(json['retention'] as Map<String, dynamic>),
);

Map<String, dynamic> _$OrgSettingsToJson(_OrgSettings instance) =>
    <String, dynamic>{
      'general': instance.general.toJson(),
      'detection': instance.detection.toJson(),
      'notifications': instance.notifications.toJson(),
      'security': instance.security.toJson(),
      'retention': instance.retention.toJson(),
    };

_BrokerStatus _$BrokerStatusFromJson(Map<String, dynamic> json) =>
    _BrokerStatus(
      connected: json['connected'] as bool,
      uptimeSec: (json['uptimeSec'] as num).toInt(),
      nodesOnline: (json['nodesOnline'] as num).toInt(),
      nodesTotal: (json['nodesTotal'] as num).toInt(),
      host: json['host'] as String? ?? '',
      checkedAt: json['checkedAt'] == null
          ? null
          : DateTime.parse(json['checkedAt'] as String),
      latencyMs: (json['latencyMs'] as num?)?.toInt(),
    );

Map<String, dynamic> _$BrokerStatusToJson(_BrokerStatus instance) =>
    <String, dynamic>{
      'connected': instance.connected,
      'uptimeSec': instance.uptimeSec,
      'nodesOnline': instance.nodesOnline,
      'nodesTotal': instance.nodesTotal,
      'host': instance.host,
      'checkedAt': ?instance.checkedAt?.toIso8601String(),
      'latencyMs': ?instance.latencyMs,
    };

_ReportRequest _$ReportRequestFromJson(Map<String, dynamic> json) =>
    _ReportRequest(
      type: $enumDecode(_$ReportTypeEnumMap, json['type']),
      period: $enumDecode(_$ReportPeriodEnumMap, json['period']),
      from: DateTime.parse(json['from'] as String),
      to: DateTime.parse(json['to'] as String),
      siteId: json['siteId'] as String?,
      lineId: json['lineId'] as String?,
      machineIds:
          (json['machineIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      severity: $enumDecodeNullable(_$AlertSeverityEnumMap, json['severity']),
    );

Map<String, dynamic> _$ReportRequestToJson(_ReportRequest instance) =>
    <String, dynamic>{
      'type': _$ReportTypeEnumMap[instance.type]!,
      'period': _$ReportPeriodEnumMap[instance.period]!,
      'from': instance.from.toIso8601String(),
      'to': instance.to.toIso8601String(),
      'siteId': ?instance.siteId,
      'lineId': ?instance.lineId,
      'machineIds': instance.machineIds,
      'severity': ?_$AlertSeverityEnumMap[instance.severity],
    };

const _$ReportTypeEnumMap = {
  ReportType.alertSummary: 'alert_summary',
  ReportType.machineHealth: 'machine_health',
  ReportType.downtime: 'downtime',
  ReportType.nodeAvailability: 'node_availability',
};

const _$ReportPeriodEnumMap = {
  ReportPeriod.last7Days: 'last7_days',
  ReportPeriod.last30Days: 'last30_days',
  ReportPeriod.thisMonth: 'this_month',
  ReportPeriod.custom: 'custom',
};

const _$AlertSeverityEnumMap = {
  AlertSeverity.warning: 'warning',
  AlertSeverity.anomaly: 'anomaly',
  AlertSeverity.offline: 'offline',
};

_ReportStat _$ReportStatFromJson(Map<String, dynamic> json) =>
    _ReportStat(label: json['label'] as String, value: json['value'] as String);

Map<String, dynamic> _$ReportStatToJson(_ReportStat instance) =>
    <String, dynamic>{'label': instance.label, 'value': instance.value};

_ReportBar _$ReportBarFromJson(Map<String, dynamic> json) => _ReportBar(
  label: json['label'] as String,
  value: (json['value'] as num).toDouble(),
);

Map<String, dynamic> _$ReportBarToJson(_ReportBar instance) =>
    <String, dynamic>{'label': instance.label, 'value': instance.value};

_ReportResult _$ReportResultFromJson(
  Map<String, dynamic> json,
) => _ReportResult(
  id: json['id'] as String,
  title: json['title'] as String,
  request: ReportRequest.fromJson(json['request'] as Map<String, dynamic>),
  generatedAt: DateTime.parse(json['generatedAt'] as String),
  filters:
      (json['filters'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  summary:
      (json['summary'] as List<dynamic>?)
          ?.map((e) => ReportStat.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ReportStat>[],
  chartTitle: json['chartTitle'] as String? ?? '',
  chart:
      (json['chart'] as List<dynamic>?)
          ?.map((e) => ReportBar.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ReportBar>[],
  columns:
      (json['columns'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  rows:
      (json['rows'] as List<dynamic>?)
          ?.map((e) => (e as List<dynamic>).map((e) => e as String).toList())
          .toList() ??
      const <List<String>>[],
);

Map<String, dynamic> _$ReportResultToJson(_ReportResult instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'request': instance.request.toJson(),
      'generatedAt': instance.generatedAt.toIso8601String(),
      'filters': instance.filters,
      'summary': instance.summary.map((e) => e.toJson()).toList(),
      'chartTitle': instance.chartTitle,
      'chart': instance.chart.map((e) => e.toJson()).toList(),
      'columns': instance.columns,
      'rows': instance.rows,
    };
