import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';

part 'queries.freezed.dart';

/// The site / line chosen in the top-bar site selector (null = all).
@freezed
abstract class SiteScope with _$SiteScope {
  const SiteScope._();
  const factory SiteScope({String? siteId, String? lineId}) = _SiteScope;

  bool get isAll => siteId == null;
  String get cacheKey => '${siteId ?? 'all'}.${lineId ?? 'all'}';
}

enum MachineSort { severity, score, name, lastEvent }

extension MachineSortX on MachineSort {
  String get label => switch (this) {
    MachineSort.severity => 'Severity',
    MachineSort.score => 'Score',
    MachineSort.name => 'Name',
    MachineSort.lastEvent => 'Last event',
  };
  String get apiValue => switch (this) {
    MachineSort.severity => 'severity',
    MachineSort.score => 'score',
    MachineSort.name => 'name',
    MachineSort.lastEvent => 'last_event',
  };
}

@freezed
abstract class MachineQuery with _$MachineQuery {
  const MachineQuery._();
  const factory MachineQuery({
    @Default(SiteScope()) SiteScope scope,
    @Default('') String search,
    @Default(<MachineType>{}) Set<MachineType> types,
    @Default(<MachineStatus>{}) Set<MachineStatus> statuses,
    @Default(<String>{}) Set<String> lineIds,
    @Default(MachineSort.severity) MachineSort sort,
  }) = _MachineQuery;

  bool get hasFilters =>
      search.isNotEmpty ||
      types.isNotEmpty ||
      statuses.isNotEmpty ||
      lineIds.isNotEmpty;
}

@freezed
abstract class AlertQuery with _$AlertQuery {
  const AlertQuery._();
  const factory AlertQuery({
    @Default(SiteScope()) SiteScope scope,
    @Default(<AlertStatus>{}) Set<AlertStatus> statuses,
    @Default(<AlertSeverity>{}) Set<AlertSeverity> severities,
    String? machineId,
    String? nodeId,
    DateTime? from,
    DateTime? to,
  }) = _AlertQuery;

  int get filterCount =>
      (statuses.isNotEmpty ? 1 : 0) +
      (severities.isNotEmpty ? 1 : 0) +
      (machineId != null ? 1 : 0) +
      (from != null || to != null ? 1 : 0);
}

@freezed
abstract class NodeQuery with _$NodeQuery {
  const NodeQuery._();
  const factory NodeQuery({
    @Default(SiteScope()) SiteScope scope,
    @Default(<NodeStatus>{}) Set<NodeStatus> statuses,
    String? firmware,
    @Default(false) bool outdatedOnly,
    @Default(false) bool pendingLogsOnly,
  }) = _NodeQuery;

  int get filterCount =>
      (statuses.isNotEmpty ? 1 : 0) +
      (firmware != null ? 1 : 0) +
      (outdatedOnly ? 1 : 0) +
      (pendingLogsOnly ? 1 : 0);
}

@freezed
abstract class AuditQuery with _$AuditQuery {
  const factory AuditQuery({
    @Default('') String search,
    String? action,
    DateTime? from,
    DateTime? to,
  }) = _AuditQuery;
}
