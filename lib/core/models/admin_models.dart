import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';

part 'admin_models.freezed.dart';
part 'admin_models.g.dart';

// ---------------------------------------------------------------- Settings

@freezed
abstract class GeneralSettings with _$GeneralSettings {
  const factory GeneralSettings({
    required String organisation,
    @Default('Asia/Karachi') String timezone,
  }) = _GeneralSettings;

  factory GeneralSettings.fromJson(Map<String, dynamic> json) =>
      _$GeneralSettingsFromJson(json);
}

@JsonEnum(fieldRename: FieldRename.snake)
enum ThresholdMethod { meanKStd, percentile }

extension ThresholdMethodX on ThresholdMethod {
  String get label => switch (this) {
    ThresholdMethod.meanKStd => 'Mean + k·σ of baseline',
    ThresholdMethod.percentile => '99th percentile of baseline',
  };
}

@JsonEnum(fieldRename: FieldRename.snake)
enum WarningRule { risingTrend, briefExceedance, both }

extension WarningRuleX on WarningRule {
  String get label => switch (this) {
    WarningRule.risingTrend => 'Rising trend',
    WarningRule.briefExceedance => 'Briefly above threshold',
    WarningRule.both => 'Rising trend or briefly above',
  };
}

@freezed
abstract class DetectionSettings with _$DetectionSettings {
  const factory DetectionSettings({
    @Default(ThresholdMethod.meanKStd) ThresholdMethod thresholdMethod,
    @Default(3.0) double k,
    @Default(3) int persistenceWindows,
    @Default(120) int heartbeatTimeoutS,
    @Default(WarningRule.both) WarningRule warningRule,
  }) = _DetectionSettings;

  factory DetectionSettings.fromJson(Map<String, dynamic> json) =>
      _$DetectionSettingsFromJson(json);
}

@freezed
abstract class ChannelSet with _$ChannelSet {
  const factory ChannelSet({
    @Default(true) bool inApp,
    @Default(true) bool push,
    @Default(false) bool email,
  }) = _ChannelSet;

  factory ChannelSet.fromJson(Map<String, dynamic> json) =>
      _$ChannelSetFromJson(json);
}

@freezed
abstract class NotificationMatrix with _$NotificationMatrix {
  const NotificationMatrix._();

  const factory NotificationMatrix({
    @Default(ChannelSet(inApp: true, push: true, email: true))
    ChannelSet anomaly,
    @Default(ChannelSet(inApp: true, push: true, email: false))
    ChannelSet warning,
    @Default(ChannelSet(inApp: true, push: true, email: true))
    ChannelSet offline,
  }) = _NotificationMatrix;

  factory NotificationMatrix.fromJson(Map<String, dynamic> json) =>
      _$NotificationMatrixFromJson(json);

  ChannelSet forSeverity(AlertSeverity s) => switch (s) {
    AlertSeverity.anomaly => anomaly,
    AlertSeverity.warning => warning,
    AlertSeverity.offline => offline,
  };
}

@JsonEnum(fieldRename: FieldRename.snake)
enum SelfRegistration { off, requestAccess, inviteOnly }

extension SelfRegistrationX on SelfRegistration {
  String get label => switch (this) {
    SelfRegistration.off => 'Off',
    SelfRegistration.requestAccess => 'Request access',
    SelfRegistration.inviteOnly => 'Invite only',
  };
}

@freezed
abstract class PasswordPolicy with _$PasswordPolicy {
  const factory PasswordPolicy({
    @Default(10) int minLength,
    @Default(true) bool requireUpper,
    @Default(true) bool requireNumber,
    @Default(true) bool requireSymbol,
  }) = _PasswordPolicy;

  factory PasswordPolicy.fromJson(Map<String, dynamic> json) =>
      _$PasswordPolicyFromJson(json);
}

@freezed
abstract class SecuritySettings with _$SecuritySettings {
  const factory SecuritySettings({
    @Default(PasswordPolicy()) PasswordPolicy passwordPolicy,
    @Default(5) int lockoutAttempts,
    @Default(15) int lockoutMinutes,
    @Default(30) int sessionTimeoutMinutes,
    @Default(SelfRegistration.requestAccess) SelfRegistration selfRegistration,
  }) = _SecuritySettings;

  factory SecuritySettings.fromJson(Map<String, dynamic> json) =>
      _$SecuritySettingsFromJson(json);
}

@freezed
abstract class RetentionSettings with _$RetentionSettings {
  const factory RetentionSettings({@Default(365) int retentionDays}) =
      _RetentionSettings;

  factory RetentionSettings.fromJson(Map<String, dynamic> json) =>
      _$RetentionSettingsFromJson(json);
}

@freezed
abstract class OrgSettings with _$OrgSettings {
  const factory OrgSettings({
    required GeneralSettings general,
    @Default(DetectionSettings()) DetectionSettings detection,
    @Default(NotificationMatrix()) NotificationMatrix notifications,
    @Default(SecuritySettings()) SecuritySettings security,
    @Default(RetentionSettings()) RetentionSettings retention,
  }) = _OrgSettings;

  factory OrgSettings.fromJson(Map<String, dynamic> json) =>
      _$OrgSettingsFromJson(json);
}

@freezed
abstract class BrokerStatus with _$BrokerStatus {
  const factory BrokerStatus({
    required bool connected,
    required int uptimeSec,
    required int nodesOnline,
    required int nodesTotal,
    @Default('') String host,
    DateTime? checkedAt,
    int? latencyMs,
  }) = _BrokerStatus;

  factory BrokerStatus.fromJson(Map<String, dynamic> json) =>
      _$BrokerStatusFromJson(json);
}

// ---------------------------------------------------------------- Reports

@JsonEnum(fieldRename: FieldRename.snake)
enum ReportType { alertSummary, machineHealth, downtime, nodeAvailability }

extension ReportTypeX on ReportType {
  String get label => switch (this) {
    ReportType.alertSummary => 'Alert summary',
    ReportType.machineHealth => 'Machine health',
    ReportType.downtime => 'Downtime and maintenance',
    ReportType.nodeAvailability => 'Node availability',
  };
}

@JsonEnum(fieldRename: FieldRename.snake)
enum ReportPeriod { last7Days, last30Days, thisMonth, custom }

extension ReportPeriodX on ReportPeriod {
  String get label => switch (this) {
    ReportPeriod.last7Days => '7 days',
    ReportPeriod.last30Days => '30 days',
    ReportPeriod.thisMonth => 'This month',
    ReportPeriod.custom => 'Custom',
  };
}

@freezed
abstract class ReportRequest with _$ReportRequest {
  const factory ReportRequest({
    required ReportType type,
    required ReportPeriod period,
    required DateTime from,
    required DateTime to,
    String? siteId,
    String? lineId,
    @Default(<String>[]) List<String> machineIds,
    AlertSeverity? severity,
  }) = _ReportRequest;

  factory ReportRequest.fromJson(Map<String, dynamic> json) =>
      _$ReportRequestFromJson(json);
}

@freezed
abstract class ReportStat with _$ReportStat {
  const factory ReportStat({required String label, required String value}) =
      _ReportStat;

  factory ReportStat.fromJson(Map<String, dynamic> json) =>
      _$ReportStatFromJson(json);
}

@freezed
abstract class ReportBar with _$ReportBar {
  const factory ReportBar({required String label, required double value}) =
      _ReportBar;

  factory ReportBar.fromJson(Map<String, dynamic> json) =>
      _$ReportBarFromJson(json);
}

@freezed
abstract class ReportResult with _$ReportResult {
  const factory ReportResult({
    required String id,
    required String title,
    required ReportRequest request,
    required DateTime generatedAt,
    @Default(<String>[]) List<String> filters,
    @Default(<ReportStat>[]) List<ReportStat> summary,
    @Default('') String chartTitle,
    @Default(<ReportBar>[]) List<ReportBar> chart,
    @Default(<String>[]) List<String> columns,
    @Default(<List<String>>[]) List<List<String>> rows,
  }) = _ReportResult;

  factory ReportResult.fromJson(Map<String, dynamic> json) =>
      _$ReportResultFromJson(json);
}
