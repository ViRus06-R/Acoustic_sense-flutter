import '../models/models.dart';

/// Events pushed by the backend's real-time channel for the user's sites.
///
/// Wire format: `{"type": "<type>", "data": {...}}`.
sealed class RealtimeEvent {
  const RealtimeEvent();

  static RealtimeEvent? parse(Map<String, dynamic> m) {
    final data = Map<String, dynamic>.from((m['data'] as Map?) ?? const {});
    try {
      return switch (m['type']) {
        'machine.updated' => MachineUpdated(
          machineId: data['machineId'] as String,
          score: (data['score'] as num).toDouble(),
          status: MachineStatus.values.byName(
            _camel(data['status'] as String? ?? 'normal'),
          ),
          threshold: (data['threshold'] as num?)?.toDouble(),
          at: DateTime.tryParse('${data['at']}') ?? DateTime.now(),
        ),
        'alert.created' => AlertRaised(Alert.fromJson(data)),
        'alert.updated' => AlertChanged(Alert.fromJson(data)),
        'node.updated' => NodeUpdated(
          nodeId: data['nodeId'] as String,
          status: NodeStatus.values.byName(data['status'] as String),
          lastHeartbeat: DateTime.tryParse('${data['lastHeartbeat']}'),
          rssi: (data['rssi'] as num?)?.toInt(),
        ),
        'notification.created' => NotificationCreated(
          AppNotification.fromJson(data),
        ),
        'notification.count' => NotificationCount(
          (data['unread'] as num).toInt(),
        ),
        _ => null,
      };
    } catch (_) {
      return null;
    }
  }

  static String _camel(String s) =>
      s.replaceAllMapped(RegExp(r'_([a-z])'), (m) => m[1]!.toUpperCase());
}

class MachineUpdated extends RealtimeEvent {
  const MachineUpdated({
    required this.machineId,
    required this.score,
    required this.status,
    this.threshold,
    required this.at,
  });
  final String machineId;
  final double score;
  final MachineStatus status;
  final double? threshold;
  final DateTime at;
}

class AlertRaised extends RealtimeEvent {
  const AlertRaised(this.alert);
  final Alert alert;
}

class AlertChanged extends RealtimeEvent {
  const AlertChanged(this.alert);
  final Alert alert;
}

class NodeUpdated extends RealtimeEvent {
  const NodeUpdated({
    required this.nodeId,
    required this.status,
    this.lastHeartbeat,
    this.rssi,
  });
  final String nodeId;
  final NodeStatus status;
  final DateTime? lastHeartbeat;
  final int? rssi;
}

class NotificationCreated extends RealtimeEvent {
  const NotificationCreated(this.notification);
  final AppNotification notification;
}

class NotificationCount extends RealtimeEvent {
  const NotificationCount(this.unread);
  final int unread;
}

/// Emitted locally after a reconnect so screens re-fetch missed data.
class Resynced extends RealtimeEvent {
  const Resynced();
}
