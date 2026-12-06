import 'dart:convert';

import '../network/api_exception.dart';
import '../storage/key_value_store.dart';

/// Only simple, idempotent-ish writes can be queued while offline.
/// Destructive admin actions are deliberately NOT representable here.
enum PendingActionType {
  acknowledgeAlert,
  markNotificationRead,
  markAllNotificationsRead,
}

extension PendingActionTypeX on PendingActionType {
  String describe(String? targetId) => switch (this) {
    PendingActionType.acknowledgeAlert => 'Acknowledge alert #$targetId',
    PendingActionType.markNotificationRead => 'Mark notification read',
    PendingActionType.markAllNotificationsRead => 'Mark all notifications read',
  };
}

class PendingAction {
  const PendingAction({
    required this.id,
    required this.type,
    this.targetId,
    required this.createdAt,
  });

  final String id;
  final PendingActionType type;
  final String? targetId;
  final DateTime createdAt;

  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type.name,
    'targetId': targetId,
    'createdAt': createdAt.toUtc().toIso8601String(),
  };

  static PendingAction? fromJson(Map<String, dynamic> m) {
    final type = PendingActionType.values
        .where((t) => t.name == m['type'])
        .firstOrNull;
    if (type == null) return null;
    return PendingAction(
      id: m['id'] as String,
      type: type,
      targetId: m['targetId'] as String?,
      createdAt: DateTime.parse(m['createdAt'] as String),
    );
  }
}

class RejectedAction {
  const RejectedAction(this.action, this.message);
  final PendingAction action;
  final String message;
}

class ReplayReport {
  const ReplayReport({
    this.succeeded = const [],
    this.rejected = const [],
    this.remaining = 0,
  });
  final List<PendingAction> succeeded;
  final List<RejectedAction> rejected;
  final int remaining;
}

/// Persistent FIFO of offline write actions.
class ActionQueue {
  ActionQueue(this._store, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final KeyValueStore _store;
  final DateTime Function() _clock;
  static const _key = 'offline_action_queue';
  var _seq = 0;
  bool _replaying = false;

  List<PendingAction> get pending {
    final raw = _store.get(_key);
    if (raw == null) return const [];
    try {
      final list = jsonDecode(raw) as List;
      return [
        for (final e in list)
          ?PendingAction.fromJson(Map<String, dynamic>.from(e as Map)),
      ];
    } catch (_) {
      return const [];
    }
  }

  int get length => pending.length;

  Future<void> _save(List<PendingAction> list) =>
      _store.put(_key, jsonEncode([for (final a in list) a.toJson()]));

  /// Adds an action. Duplicates (same type and target) are collapsed, and
  /// "mark all read" supersedes individual "mark read" entries.
  Future<PendingAction> enqueue(
    PendingActionType type, {
    String? targetId,
  }) async {
    final list = [...pending];
    final dup = list.where((a) => a.type == type && a.targetId == targetId);
    if (dup.isNotEmpty) return dup.first;
    if (type == PendingActionType.markAllNotificationsRead) {
      list.removeWhere((a) => a.type == PendingActionType.markNotificationRead);
    }
    final action = PendingAction(
      id: '${_clock().microsecondsSinceEpoch}-${_seq++}',
      type: type,
      targetId: targetId,
      createdAt: _clock(),
    );
    list.add(action);
    await _save(list);
    return action;
  }

  /// Replays actions in order.
  /// * success                -> removed
  /// * server rejection (4xx) -> removed and reported with a clear message
  /// * network failure        -> stop; the rest stay queued
  Future<ReplayReport> replay(
    Future<void> Function(PendingAction action) execute,
  ) async {
    if (_replaying) return ReplayReport(remaining: length);
    _replaying = true;
    final succeeded = <PendingAction>[];
    final rejected = <RejectedAction>[];
    try {
      final queue = [...pending];
      while (queue.isNotEmpty) {
        final action = queue.first;
        try {
          await execute(action);
          succeeded.add(action);
        } catch (e) {
          final err = ApiException.from(e);
          if (err.isNetwork || !err.isRejection) {
            break; // keep this and the rest for the next attempt
          }
          rejected.add(RejectedAction(action, rejectionMessage(action, err)));
        }
        queue.removeAt(0);
        await _save(queue);
      }
      return ReplayReport(
        succeeded: succeeded,
        rejected: rejected,
        remaining: queue.length,
      );
    } finally {
      _replaying = false;
    }
  }

  Future<void> clear() => _store.remove(_key);

  static String rejectionMessage(PendingAction a, ApiException e) {
    final what = a.type.describe(a.targetId);
    return switch (e.kind) {
      ApiErrorKind.conflict =>
        '$what was not applied: someone else already updated it. Showing the latest state.',
      ApiErrorKind.notFound => '$what was not applied: it no longer exists.',
      ApiErrorKind.forbidden =>
        '$what was not applied: you no longer have access.',
      _ => '$what was not applied: ${e.message}',
    };
  }
}
