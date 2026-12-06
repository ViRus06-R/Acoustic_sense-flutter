import 'package:acoustic_sense/core/domain/health_rules.dart';
import 'package:acoustic_sense/core/mock/mock_backend.dart';
import 'package:acoustic_sense/core/models/models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime(2026, 12, 5, 10, 42);
  final fresh = now.subtract(const Duration(seconds: 10));
  const thr = 0.045;

  group('evaluateSeverity (shared severity rule)', () {
    MachineStatus eval(
      List<double> s, {
      DateTime? hb,
      SeverityConfig c = const SeverityConfig(),
    }) => evaluateSeverity(
      recentScores: s,
      threshold: thr,
      lastHeartbeat: hb ?? fresh,
      now: now,
      config: c,
    );

    test('no heartbeat within timeout is Offline (even with high scores)', () {
      expect(
        eval([0.08, 0.09, 0.1], hb: now.subtract(const Duration(seconds: 121))),
        MachineStatus.offline,
      );
      expect(
        evaluateSeverity(
          recentScores: const [0.01],
          threshold: thr,
          lastHeartbeat: null,
          now: now,
        ),
        MachineStatus.offline,
      );
    });

    test('heartbeat exactly at the timeout is not offline', () {
      expect(
        eval([0.02, 0.02], hb: now.subtract(const Duration(seconds: 120))),
        MachineStatus.normal,
      );
    });

    test('above threshold for N consecutive windows is Anomaly', () {
      expect(eval([0.02, 0.03, 0.05, 0.06, 0.071]), MachineStatus.anomaly);
    });

    test('persistence windows are configurable', () {
      const c = SeverityConfig(persistenceWindows: 5);
      expect(
        eval([0.02, 0.05, 0.06, 0.07, 0.071], c: c),
        MachineStatus.warning,
      );
      expect(
        eval([0.05, 0.05, 0.06, 0.07, 0.071], c: c),
        MachineStatus.anomaly,
      );
    });

    test('briefly above threshold is Warning', () {
      expect(eval([0.02, 0.02, 0.05, 0.02, 0.02]), MachineStatus.warning);
      expect(
        eval([0.02, 0.02, 0.02, 0.05, 0.05]),
        MachineStatus.warning,
        reason: '2 windows < 3 required for anomaly',
      );
    });

    test('rising trend near the threshold is Warning', () {
      expect(
        eval([0.030, 0.033, 0.036, 0.039, 0.041, 0.043]),
        MachineStatus.warning,
      );
    });

    test('rising trend far below the threshold stays Healthy', () {
      expect(
        eval([0.010, 0.011, 0.012, 0.013, 0.014, 0.015]),
        MachineStatus.normal,
      );
    });

    test('flat low scores are Healthy; empty is Healthy', () {
      expect(eval([0.02, 0.021, 0.019, 0.02]), MachineStatus.normal);
      expect(eval(const []), MachineStatus.normal);
    });

    test('a spike that has left the trend window no longer warns', () {
      expect(
        eval([0.06, 0.02, 0.02, 0.02, 0.02, 0.02, 0.02, 0.02]),
        MachineStatus.normal,
      );
    });

    test('consecutiveAbove counts trailing windows strictly above', () {
      expect(consecutiveAbove([0.05, 0.01, 0.05, 0.06], thr), 2);
      expect(consecutiveAbove([0.045, 0.05], thr), 1);
      expect(consecutiveAbove([], thr), 0);
    });
  });

  group('deriveNodeStatus', () {
    NodeStatus d({
      int age = 10,
      int rssi = -60,
      int pending = 0,
      int interval = 30,
      bool none = false,
    }) => deriveNodeStatus(
      lastHeartbeat: none ? null : now.subtract(Duration(seconds: age)),
      now: now,
      rssi: rssi,
      offlineEventsPending: pending,
      heartbeatIntervalS: interval,
    );

    test('Online when heartbeat is fresh, signal ok, nothing pending', () {
      expect(d(), NodeStatus.online);
    });
    test('Offline with no heartbeat or past the timeout', () {
      expect(d(none: true), NodeStatus.offline);
      expect(d(age: 121), NodeStatus.offline);
    });
    test('Degraded when heartbeats are late (> 2 intervals)', () {
      expect(d(age: 61), NodeStatus.degraded);
      expect(d(age: 60), NodeStatus.online);
    });
    test('Degraded with weak RSSI or offline events pending', () {
      expect(d(rssi: -81), NodeStatus.degraded);
      expect(d(pending: 3), NodeStatus.degraded);
    });
  });

  group('rssiBucket', () {
    test(
      'boundaries: excellent > -55, good -55..-67, fair -67..-80, weak < -80',
      () {
        expect(rssiBucket(-40), RssiBucket.excellent);
        expect(rssiBucket(-54), RssiBucket.excellent);
        expect(rssiBucket(-55), RssiBucket.good);
        expect(rssiBucket(-67), RssiBucket.good);
        expect(rssiBucket(-68), RssiBucket.fair);
        expect(rssiBucket(-80), RssiBucket.fair);
        expect(rssiBucket(-81), RssiBucket.weak);
        expect(rssiBucket(-95), RssiBucket.weak);
      },
    );
    test('bars decrease with signal', () {
      expect([for (final b in RssiBucket.values) b.bars], [4, 3, 2, 1]);
    });
  });

  group('mock seed uses the shared rule', () {
    test('fleet totals are 24 / 19 / 3 / 1 / 1 with P-101 in anomaly', () {
      final b = MockBackend();
      final admin = b.login('admin@acoustic.demo', 'Demo@12345').user;
      final d = b.dashboard(admin, const SiteScope());
      expect(d.kpis.monitored, 24);
      expect(d.kpis.healthy, 19);
      expect(d.kpis.warning, 3);
      expect(d.kpis.anomaly, 1);
      expect(d.kpis.offline, 1);
      final p101 = d.attention.firstWhere((m) => m.name == 'Pump P-101');
      expect(p101.status, MachineStatus.anomaly);
      expect(p101.score, closeTo(0.071, 0.0005));
      expect(p101.threshold, 0.045);
      expect(p101.lineName, 'Line A');
      final cv2 = d.attention.firstWhere((m) => m.name == 'Conveyor CV-2');
      expect(cv2.status, MachineStatus.offline);
      expect(cv2.nodeId, 'AS-N-019');
      expect(
        d.attention
            .where((m) => m.status == MachineStatus.warning)
            .map((m) => m.name),
        containsAll(['Motor M-204', 'Gearbox G-12']),
      );
    });

    test('24 nodes AS-N-001..024 and ~130 alerts across statuses', () {
      final b = MockBackend();
      final admin = b.login('admin@acoustic.demo', 'Demo@12345').user;
      final nodes = b.nodes(admin, const NodeQuery());
      expect(nodes.length, 24);
      expect(nodes.first.id, 'AS-N-001');
      expect(nodes.last.id, 'AS-N-024');
      expect(nodes.where((n) => n.firmwareOutdated), isNotEmpty);
      expect(nodes.where((n) => n.offlineEventsPending > 0), isNotEmpty);
      final all = b.alerts(admin, const AlertQuery(), 1, 500);
      expect(all.total, 132);
      final c = b.alertCounts(admin, const SiteScope());
      expect(c.open, 3);
      expect(c.acknowledged, 1);
    });
  });

  test('mock refresh tokens survive an app restart (Remember me)', () {
    final first = MockBackend();
    final rt = first.login('faaiz@acoustic.demo', 'Demo@12345').refreshToken;
    final restarted = MockBackend();
    final tokens = restarted.refresh(rt);
    expect(restarted.userForToken(tokens.accessToken).name, 'Faaiz Khan');
    expect(
      () => restarted.refresh(rt),
      throwsA(anything),
      reason: 'refresh tokens rotate',
    );
  });
}
