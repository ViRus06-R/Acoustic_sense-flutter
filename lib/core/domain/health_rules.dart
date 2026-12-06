import 'dart:math' as math;

import '../models/models.dart';

/// Parameters of the shared severity rule. Mirrors the server's
/// "Detection defaults" settings.
class SeverityConfig {
  const SeverityConfig({
    this.persistenceWindows = 3,
    this.heartbeatTimeout = const Duration(seconds: 120),
    this.trendWindows = 6,
    this.trendFloorRatio = 0.75,
  });

  /// Consecutive windows above threshold needed for an Anomaly.
  final int persistenceWindows;

  /// No heartbeat within this time = Offline.
  final Duration heartbeatTimeout;

  /// How many recent windows are inspected for a rising trend.
  final int trendWindows;

  /// A rising trend only counts once the latest score reaches this share of
  /// the threshold (avoids flagging noise near zero).
  final double trendFloorRatio;
}

/// THE severity rule, shared by every screen, the mock backend and tests.
///
/// * no heartbeat within the timeout             -> Offline
/// * score above threshold for N consecutive windows -> Anomaly
/// * briefly above threshold, or a rising trend   -> Warning
/// * otherwise                                    -> Normal (Healthy)
///
/// [recentScores] are ordered oldest -> newest.
MachineStatus evaluateSeverity({
  required List<double> recentScores,
  required double threshold,
  required DateTime? lastHeartbeat,
  required DateTime now,
  SeverityConfig config = const SeverityConfig(),
}) {
  if (lastHeartbeat == null ||
      now.difference(lastHeartbeat) > config.heartbeatTimeout) {
    return MachineStatus.offline;
  }
  if (recentScores.isEmpty) return MachineStatus.normal;

  final trailing = consecutiveAbove(recentScores, threshold);
  if (trailing >= config.persistenceWindows) return MachineStatus.anomaly;

  final window = recentScores.length > config.trendWindows
      ? recentScores.sublist(recentScores.length - config.trendWindows)
      : recentScores;
  if (window.any((s) => s > threshold)) return MachineStatus.warning;

  if (isRisingTrend(window) &&
      window.last >= threshold * config.trendFloorRatio) {
    return MachineStatus.warning;
  }
  return MachineStatus.normal;
}

/// Number of trailing windows strictly above [threshold].
int consecutiveAbove(List<double> scores, double threshold) {
  var n = 0;
  for (var i = scores.length - 1; i >= 0; i--) {
    if (scores[i] > threshold) {
      n++;
    } else {
      break;
    }
  }
  return n;
}

/// Least-squares slope > 0 with at least 3 points and the last point the
/// highest of the first half (filters single spikes).
bool isRisingTrend(List<double> scores) {
  if (scores.length < 3) return false;
  final n = scores.length;
  final meanX = (n - 1) / 2;
  final meanY = scores.reduce((a, b) => a + b) / n;
  var num = 0.0;
  var den = 0.0;
  for (var i = 0; i < n; i++) {
    num += (i - meanX) * (scores[i] - meanY);
    den += (i - meanX) * (i - meanX);
  }
  if (den == 0) return false;
  final slope = num / den;
  final firstHalfMax = scores.sublist(0, n ~/ 2).reduce(math.max);
  return slope > 0 && scores.last > firstHalfMax;
}

AlertSeverity? alertSeverityFor(MachineStatus status) => switch (status) {
  MachineStatus.anomaly => AlertSeverity.anomaly,
  MachineStatus.warning => AlertSeverity.warning,
  MachineStatus.offline => AlertSeverity.offline,
  MachineStatus.normal => null,
};

/// Edge node status derivation.
///
/// * no heartbeat within [heartbeatTimeout]                      -> Offline
/// * heartbeat late (missed > 2 intervals), weak RSSI (< -80 dBm)
///   or offline log events still waiting to sync                -> Degraded
/// * otherwise                                                  -> Online
NodeStatus deriveNodeStatus({
  required DateTime? lastHeartbeat,
  required DateTime now,
  required int rssi,
  required int offlineEventsPending,
  int heartbeatIntervalS = 30,
  Duration heartbeatTimeout = const Duration(seconds: 120),
}) {
  if (lastHeartbeat == null) return NodeStatus.offline;
  final age = now.difference(lastHeartbeat);
  if (age > heartbeatTimeout) return NodeStatus.offline;
  final late = age > Duration(seconds: heartbeatIntervalS * 2);
  if (late || rssiBucket(rssi) == RssiBucket.weak || offlineEventsPending > 0) {
    return NodeStatus.degraded;
  }
  return NodeStatus.online;
}

enum RssiBucket { excellent, good, fair, weak }

extension RssiBucketX on RssiBucket {
  String get label => switch (this) {
    RssiBucket.excellent => 'Excellent',
    RssiBucket.good => 'Good',
    RssiBucket.fair => 'Fair',
    RssiBucket.weak => 'Weak',
  };

  /// Number of filled signal bars (1-4).
  int get bars => switch (this) {
    RssiBucket.excellent => 4,
    RssiBucket.good => 3,
    RssiBucket.fair => 2,
    RssiBucket.weak => 1,
  };
}

/// Wi-Fi RSSI buckets: excellent > -55 dBm, good -55..-67, fair -67..-80,
/// weak < -80.
RssiBucket rssiBucket(int dbm) {
  if (dbm > -55) return RssiBucket.excellent;
  if (dbm >= -67) return RssiBucket.good;
  if (dbm >= -80) return RssiBucket.fair;
  return RssiBucket.weak;
}
