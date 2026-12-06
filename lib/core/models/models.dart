import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';

export 'enums.dart';
export 'queries.dart';

part 'models.freezed.dart';
part 'models.g.dart';

// ---------------------------------------------------------------- Sites

@freezed
abstract class Line with _$Line {
  const factory Line({
    required String id,
    required String name,
    required String siteId,
    @Default(false) bool archived,
  }) = _Line;

  factory Line.fromJson(Map<String, dynamic> json) => _$LineFromJson(json);
}

@freezed
abstract class Site with _$Site {
  const factory Site({
    required String id,
    required String name,
    @Default(<Line>[]) List<Line> lines,
    @Default(false) bool archived,
  }) = _Site;

  factory Site.fromJson(Map<String, dynamic> json) => _$SiteFromJson(json);
}

// ---------------------------------------------------------------- Machines

@freezed
abstract class Machine with _$Machine {
  const Machine._();

  const factory Machine({
    required String id,
    required String name,
    required MachineType type,
    required String siteId,
    @Default('') String siteName,
    required String lineId,
    @Default('') String lineName,
    String? nodeId,
    required MachineStatus status,
    required double score,
    required double threshold,
    DateTime? lastEventAt,
    DateTime? lastSeenAt,
    @Default(<double>[]) List<double> sparkline,
    String? mountingNote,
    String? notes,
    @Default(false) bool archived,
  }) = _Machine;

  factory Machine.fromJson(Map<String, dynamic> json) =>
      _$MachineFromJson(json);

  bool get aboveThreshold => score > threshold;
}

@freezed
abstract class ScorePoint with _$ScorePoint {
  const factory ScorePoint({required DateTime t, required double score}) =
      _ScorePoint;

  factory ScorePoint.fromJson(Map<String, dynamic> json) =>
      _$ScorePointFromJson(json);
}

@freezed
abstract class ScoreSeries with _$ScoreSeries {
  const factory ScoreSeries({
    required double threshold,
    @Default(<ScorePoint>[]) List<ScorePoint> points,
  }) = _ScoreSeries;

  factory ScoreSeries.fromJson(Map<String, dynamic> json) =>
      _$ScoreSeriesFromJson(json);
}

@freezed
abstract class MachineDraft with _$MachineDraft {
  const factory MachineDraft({
    required String name,
    required MachineType type,
    required String siteId,
    required String lineId,
    String? nodeId,
    String? notes,
  }) = _MachineDraft;

  factory MachineDraft.fromJson(Map<String, dynamic> json) =>
      _$MachineDraftFromJson(json);
}

// ---------------------------------------------------------------- Nodes

@freezed
abstract class EdgeNode with _$EdgeNode {
  const EdgeNode._();

  const factory EdgeNode({
    required String id,
    required String siteId,
    @Default('') String siteName,
    String? lineId,
    @Default('') String lineName,
    String? machineId,
    String? machineName,
    required NodeStatus status,
    DateTime? lastHeartbeat,
    required String firmware,
    @Default('') String latestFirmware,
    @Default('AE-MFCC v3 · int8 · 58 KB') String model,
    required double threshold,
    DateTime? thresholdCalibratedAt,
    @Default(0) double inferenceMs,
    @Default(-60) int rssi,
    @Default(0) int offlineEventsPending,
    String? mountingNote,
    @Default(false) bool recalibrationRequested,
    @Default(3) int persistenceWindows,
    @Default(30) int heartbeatIntervalS,
    @Default(100) double uptimePct,
  }) = _EdgeNode;

  factory EdgeNode.fromJson(Map<String, dynamic> json) =>
      _$EdgeNodeFromJson(json);

  bool get firmwareOutdated =>
      latestFirmware.isNotEmpty && firmware != latestFirmware;
}

@freezed
abstract class NodeSummary with _$NodeSummary {
  const factory NodeSummary({
    @Default(0) int total,
    @Default(0) int online,
    @Default(0) int offline,
    @Default(0) int degraded,
    @Default(0) int offlineLogsPending,
    @Default(0) int firmwareOutdated,
  }) = _NodeSummary;

  factory NodeSummary.fromJson(Map<String, dynamic> json) =>
      _$NodeSummaryFromJson(json);
}

@freezed
abstract class NodeMetricPoint with _$NodeMetricPoint {
  const factory NodeMetricPoint({
    required DateTime t,
    required int rssi,
    @Default(100) double uptimePct,
    @Default(0) int heartbeats,
  }) = _NodeMetricPoint;

  factory NodeMetricPoint.fromJson(Map<String, dynamic> json) =>
      _$NodeMetricPointFromJson(json);
}

@freezed
abstract class OfflineSyncEntry with _$OfflineSyncEntry {
  const factory OfflineSyncEntry({
    required DateTime syncedAt,
    required int events,
    required DateTime from,
    required DateTime to,
  }) = _OfflineSyncEntry;

  factory OfflineSyncEntry.fromJson(Map<String, dynamic> json) =>
      _$OfflineSyncEntryFromJson(json);
}

@freezed
abstract class NodeConfig with _$NodeConfig {
  const factory NodeConfig({
    required double threshold,
    required int persistenceWindows,
    required int heartbeatIntervalS,
  }) = _NodeConfig;

  factory NodeConfig.fromJson(Map<String, dynamic> json) =>
      _$NodeConfigFromJson(json);
}

@freezed
abstract class NodeDraft with _$NodeDraft {
  const factory NodeDraft({
    required String id,
    required String siteId,
    String? lineId,
    String? machineId,
    String? mountingNote,
  }) = _NodeDraft;

  factory NodeDraft.fromJson(Map<String, dynamic> json) =>
      _$NodeDraftFromJson(json);
}

/// MQTT credentials returned exactly once by the server.
@freezed
abstract class NodeCredentials with _$NodeCredentials {
  const factory NodeCredentials({
    required String nodeId,
    required String username,
    required String password,
    @Default('') String brokerHost,
  }) = _NodeCredentials;

  factory NodeCredentials.fromJson(Map<String, dynamic> json) =>
      _$NodeCredentialsFromJson(json);
}

// ---------------------------------------------------------------- Alerts

@freezed
abstract class MaintenanceRecord with _$MaintenanceRecord {
  const factory MaintenanceRecord({
    required MaintenanceAction action,
    String? notes,
    int? downtimeMinutes,
    String? parts,
    @Default(false) bool recalibrateAfterFix,
  }) = _MaintenanceRecord;

  factory MaintenanceRecord.fromJson(Map<String, dynamic> json) =>
      _$MaintenanceRecordFromJson(json);
}

@freezed
abstract class AlertActivity with _$AlertActivity {
  const factory AlertActivity({
    required AlertActivityType type,
    required DateTime at,
    String? actorName,
    String? detail,
  }) = _AlertActivity;

  factory AlertActivity.fromJson(Map<String, dynamic> json) =>
      _$AlertActivityFromJson(json);
}

@freezed
abstract class Alert with _$Alert {
  const Alert._();

  const factory Alert({
    required String id,
    required String machineId,
    required String machineName,
    required String nodeId,
    required String siteId,
    @Default('') String lineName,
    required double score,
    required double threshold,
    required AlertSeverity severity,
    required AlertStatus status,
    required DateTime detectedAt,
    @Default(0) int durationSec,
    @Default(1) int consecutiveWindows,
    @Default(DeliveredVia.mqttLive) DeliveredVia deliveredVia,
    String? assigneeId,
    String? assigneeName,
    MaintenanceRecord? maintenanceRecord,
    @Default(<AlertActivity>[]) List<AlertActivity> timeline,
  }) = _Alert;

  factory Alert.fromJson(Map<String, dynamic> json) => _$AlertFromJson(json);

  /// Percentage above threshold, e.g. +58 for 0.071 vs 0.045.
  double get percentAbove =>
      threshold <= 0 ? 0 : ((score - threshold) / threshold) * 100;

  String get displayId => '#$id';
}

@freezed
abstract class AlertCounts with _$AlertCounts {
  const factory AlertCounts({
    @Default(0) int open,
    @Default(0) int acknowledged,
    @Default(0) int resolvedThisMonth,
  }) = _AlertCounts;

  factory AlertCounts.fromJson(Map<String, dynamic> json) =>
      _$AlertCountsFromJson(json);
}

// ---------------------------------------------------------------- Users

@freezed
abstract class AppUser with _$AppUser {
  const AppUser._();

  const factory AppUser({
    required String id,
    required String name,
    required String email,
    required UserRole role,
    @Default(<String>[]) List<String> siteIds,
    @Default(NotifyVia.push) NotifyVia notifyVia,
    @Default(UserStatus.active) UserStatus status,
    String? phone,
    @Default(false) bool locked,
    DateTime? createdAt,
    DateTime? lastActiveAt,
    String? requestReason,
    @Default(<String>[]) List<String> requestedSiteIds,
  }) = _AppUser;

  factory AppUser.fromJson(Map<String, dynamic> json) =>
      _$AppUserFromJson(json);

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return '?';
    final first = parts.first[0];
    final last = parts.length > 1 ? parts.last[0] : '';
    return (first + last).toUpperCase();
  }
}

@freezed
abstract class UserDraft with _$UserDraft {
  const factory UserDraft({
    required String name,
    required String email,
    required UserRole role,
    @Default(<String>[]) List<String> siteIds,
    @Default(NotifyVia.push) NotifyVia notifyVia,
    String? phone,
  }) = _UserDraft;

  factory UserDraft.fromJson(Map<String, dynamic> json) =>
      _$UserDraftFromJson(json);
}

@freezed
abstract class AuditEntry with _$AuditEntry {
  const factory AuditEntry({
    required String id,
    required DateTime at,
    required String actorName,
    required String action,
    required String target,
    String? detail,
  }) = _AuditEntry;

  factory AuditEntry.fromJson(Map<String, dynamic> json) =>
      _$AuditEntryFromJson(json);
}

// ---------------------------------------------------------------- Notifications

@freezed
abstract class AppNotification with _$AppNotification {
  const factory AppNotification({
    required String id,
    String? alertId,
    required String title,
    required String body,
    required AlertSeverity severity,
    required DateTime createdAt,
    @Default(false) bool read,
  }) = _AppNotification;

  factory AppNotification.fromJson(Map<String, dynamic> json) =>
      _$AppNotificationFromJson(json);
}

// ---------------------------------------------------------------- Dashboard

@freezed
abstract class FleetKpis with _$FleetKpis {
  const factory FleetKpis({
    @Default(0) int monitored,
    @Default(0) int healthy,
    @Default(0) int warning,
    @Default(0) int anomaly,
    @Default(0) int offline,
  }) = _FleetKpis;

  factory FleetKpis.fromJson(Map<String, dynamic> json) =>
      _$FleetKpisFromJson(json);
}

@freezed
abstract class DashboardData with _$DashboardData {
  const factory DashboardData({
    required FleetKpis kpis,
    @Default(<Machine>[]) List<Machine> attention,
    @Default(<Alert>[]) List<Alert> recentAlerts,
    required ScoreSeries fleetSeries,
    required DateTime updatedAt,
  }) = _DashboardData;

  factory DashboardData.fromJson(Map<String, dynamic> json) =>
      _$DashboardDataFromJson(json);
}
