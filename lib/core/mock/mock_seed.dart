import 'dart:math' as math;

import '../models/admin_models.dart';
import '../models/auth_models.dart';
import '../models/models.dart';

/// Demo password shared by every MOCK account. DEMO ONLY.
const kDemoPassword = 'Demo@12345';

/// Shape of a machine's simulated score signal.
enum SignalProfile { healthy, rising, anomaly, offline }

class MachineSeed {
  const MachineSeed(
    this.name,
    this.type,
    this.lineId,
    this.node, {
    this.profile = SignalProfile.healthy,
    this.threshold = 0.045,
    this.mount,
  });
  final String name;
  final MachineType type;
  final String lineId;
  final int node;
  final SignalProfile profile;
  final double threshold;
  final String? mount;
}

/// Deterministic pseudo-random value in [0, 1) for (seed, i).
double hashNoise(int seed, int i) {
  var x = (seed * 374761393 + i * 668265263) & 0x7fffffff;
  x = ((x ^ (x >> 13)) * 1274126177) & 0x7fffffff;
  x = x ^ (x >> 16);
  return (x & 0xffffff) / 0x1000000;
}

abstract final class MockSeed {
  static const sites = [
    Site(
      id: 'site-wah',
      name: 'Wah Plant',
      lines: [
        Line(id: 'line-a', name: 'Line A', siteId: 'site-wah'),
        Line(id: 'line-b', name: 'Line B', siteId: 'site-wah'),
      ],
    ),
    Site(
      id: 'site-taxila',
      name: 'Taxila Pumping Station',
      lines: [
        Line(id: 'line-ph1', name: 'Pump House 1', siteId: 'site-taxila'),
        Line(id: 'line-ph2', name: 'Pump House 2', siteId: 'site-taxila'),
      ],
    ),
  ];

  static const machines = [
    // Wah Plant - Line A
    MachineSeed(
      'Pump P-101',
      MachineType.pump,
      'line-a',
      7,
      profile: SignalProfile.anomaly,
      mount: 'mounted on drive-end bearing housing',
    ),
    MachineSeed('Pump P-102', MachineType.pump, 'line-a', 1),
    MachineSeed(
      'Motor M-201',
      MachineType.motor,
      'line-a',
      2,
      threshold: 0.048,
    ),
    MachineSeed(
      'Motor M-204',
      MachineType.motor,
      'line-a',
      3,
      profile: SignalProfile.rising,
      threshold: 0.048,
    ),
    MachineSeed('Fan F-301', MachineType.fan, 'line-a', 4, threshold: 0.040),
    MachineSeed(
      'Gearbox G-12',
      MachineType.gearbox,
      'line-a',
      5,
      profile: SignalProfile.rising,
      threshold: 0.050,
    ),
    MachineSeed(
      'Compressor C-5',
      MachineType.compressor,
      'line-a',
      6,
      threshold: 0.052,
    ),
    MachineSeed(
      'Conveyor CV-1',
      MachineType.conveyor,
      'line-a',
      8,
      threshold: 0.042,
    ),
    // Wah Plant - Line B
    MachineSeed('Pump P-103', MachineType.pump, 'line-b', 9),
    MachineSeed(
      'Motor M-205',
      MachineType.motor,
      'line-b',
      10,
      threshold: 0.048,
    ),
    MachineSeed('Fan F-302', MachineType.fan, 'line-b', 11, threshold: 0.040),
    MachineSeed('Fan F-303', MachineType.fan, 'line-b', 12, threshold: 0.040),
    MachineSeed(
      'Gearbox G-14',
      MachineType.gearbox,
      'line-b',
      13,
      threshold: 0.050,
    ),
    MachineSeed(
      'Compressor C-7',
      MachineType.compressor,
      'line-b',
      14,
      profile: SignalProfile.rising,
      threshold: 0.052,
    ),
    MachineSeed(
      'Conveyor CV-2',
      MachineType.conveyor,
      'line-b',
      19,
      profile: SignalProfile.offline,
      threshold: 0.042,
    ),
    MachineSeed(
      'Conveyor CV-3',
      MachineType.conveyor,
      'line-b',
      15,
      threshold: 0.042,
    ),
    // Taxila Pumping Station
    MachineSeed('Pump P-201', MachineType.pump, 'line-ph1', 16),
    MachineSeed('Pump P-202', MachineType.pump, 'line-ph1', 17),
    MachineSeed('Pump P-203', MachineType.pump, 'line-ph1', 18),
    MachineSeed(
      'Motor M-301',
      MachineType.motor,
      'line-ph1',
      20,
      threshold: 0.048,
    ),
    MachineSeed('Pump P-204', MachineType.pump, 'line-ph2', 21),
    MachineSeed(
      'Motor M-302',
      MachineType.motor,
      'line-ph2',
      22,
      threshold: 0.048,
    ),
    MachineSeed('Fan F-401', MachineType.fan, 'line-ph2', 23, threshold: 0.040),
    MachineSeed(
      'Compressor C-9',
      MachineType.compressor,
      'line-ph2',
      24,
      threshold: 0.052,
    ),
  ];

  static const latestFirmware = '1.4.2';
  static const outdatedFirmware = {
    3: '1.3.0',
    11: '1.2.7',
    19: '1.3.0',
    22: '1.3.0',
  };
  static const pendingEvents = {11: 12, 15: 5, 19: 37};
  static const weakRssi = {11: -84, 15: -71, 19: -78, 23: -69};

  static String nodeId(int n) => 'AS-N-${n.toString().padLeft(3, '0')}';

  static Line lineById(String id) =>
      sites.expand((s) => s.lines).firstWhere((l) => l.id == id);

  static Site siteById(String id) => sites.firstWhere((s) => s.id == id);

  static List<AppUser> users(DateTime now) => [
    AppUser(
      id: 'u-admin',
      name: 'Hamza Ranjha',
      email: 'admin@acoustic.demo',
      role: UserRole.admin,
      siteIds: const ['site-wah', 'site-taxila'],
      notifyVia: NotifyVia.pushAndEmail,
      phone: '+92 300 0000001',
      createdAt: now.subtract(const Duration(days: 220)),
      lastActiveAt: now,
    ),
    AppUser(
      id: 'u-faaiz',
      name: 'Faaiz Khan',
      email: 'faaiz@acoustic.demo',
      role: UserRole.engineer,
      siteIds: const ['site-wah', 'site-taxila'],
      notifyVia: NotifyVia.push,
      createdAt: now.subtract(const Duration(days: 180)),
      lastActiveAt: now.subtract(const Duration(minutes: 12)),
    ),
    AppUser(
      id: 'u-ayesha',
      name: 'Ayesha Tariq',
      email: 'ayesha@acoustic.demo',
      role: UserRole.engineer,
      siteIds: const ['site-wah'],
      notifyVia: NotifyVia.pushAndEmail,
      createdAt: now.subtract(const Duration(days: 150)),
      lastActiveAt: now.subtract(const Duration(hours: 3)),
    ),
    AppUser(
      id: 'u-usman',
      name: 'Usman Ali',
      email: 'usman@acoustic.demo',
      role: UserRole.viewer,
      siteIds: const ['site-wah'],
      notifyVia: NotifyVia.email,
      createdAt: now.subtract(const Duration(days: 90)),
      lastActiveAt: now.subtract(const Duration(days: 1)),
    ),
    AppUser(
      id: 'u-bilal',
      name: 'Bilal Ahmed',
      email: 'bilal@acoustic.demo',
      role: UserRole.engineer,
      siteIds: const ['site-taxila'],
      status: UserStatus.disabled,
      createdAt: now.subtract(const Duration(days: 300)),
      lastActiveAt: now.subtract(const Duration(days: 41)),
    ),
    AppUser(
      id: 'u-hira',
      name: 'Hira Saeed',
      email: 'hira@acoustic.demo',
      role: UserRole.viewer,
      status: UserStatus.pending,
      createdAt: now.subtract(const Duration(days: 2)),
      requestReason:
          'Shift supervisor on Line B; need to see alerts during night shift.',
      requestedSiteIds: const ['site-wah'],
    ),
    AppUser(
      id: 'u-omar',
      name: 'Omar Farooq',
      email: 'omar@acoustic.demo',
      role: UserRole.viewer,
      status: UserStatus.pending,
      createdAt: now.subtract(const Duration(hours: 7)),
      requestReason: 'Reliability engineer for the Taxila pumps.',
      requestedSiteIds: const ['site-taxila'],
    ),
    AppUser(
      id: 'u-zara',
      name: 'Zara Malik',
      email: 'zara@acoustic.demo',
      role: UserRole.viewer,
      status: UserStatus.rejected,
      createdAt: now.subtract(const Duration(days: 12)),
      requestReason: 'Student project.',
    ),
  ];

  static OrgSettings settings() => const OrgSettings(
    general: GeneralSettings(
      organisation: 'Demo Industries (Pvt) Ltd',
      timezone: 'Asia/Karachi',
    ),
  );

  static List<ActiveSession> sessions(DateTime now) => [
    ActiveSession(
      id: 'sess-current',
      device: 'This phone',
      location: 'Wah Cantt',
      lastActiveAt: now,
      current: true,
    ),
    ActiveSession(
      id: 'sess-laptop',
      device: 'Chrome on Windows',
      location: 'Wah Cantt',
      lastActiveAt: now.subtract(const Duration(hours: 5)),
    ),
    ActiveSession(
      id: 'sess-tablet',
      device: 'Android tablet',
      location: 'Taxila',
      lastActiveAt: now.subtract(const Duration(days: 3)),
    ),
  ];
}

/// Deterministic score model shared by the series endpoints and the seed.
class ScoreModel {
  ScoreModel({required this.t0});

  /// Reference "now" when the mock backend was created.
  final DateTime t0;

  double base(MachineSeed s) =>
      s.threshold * (0.36 + 0.1 * hashNoise(s.node, 7));

  double target(MachineSeed s) => switch (s.profile) {
    SignalProfile.anomaly => 0.071,
    SignalProfile.rising => s.threshold * 0.93,
    _ => base(s),
  };

  /// Simulated score of machine [s] at [t]. [spikes] are past alert times and
  /// scores that show up as bumps in long-range charts.
  double scoreAt(
    MachineSeed s,
    DateTime t, {
    List<(DateTime, double)> spikes = const [],
  }) {
    final b = base(s);
    final minute = t.millisecondsSinceEpoch ~/ 60000;
    final quiet =
        s.profile == SignalProfile.rising || s.profile == SignalProfile.anomaly;
    final noiseAmp = quiet ? 0.012 : 0.30;
    final noise = (hashNoise(s.node * 31, minute) - 0.5) * b * noiseAmp;
    final hourOfDay = t.toUtc().hour + t.toUtc().minute / 60;
    final daily =
        math.sin(2 * math.pi * hourOfDay / 24) * b * (quiet ? 0.0 : 0.06);
    var v = b + noise + daily;

    final hours = t.difference(t0).inMinutes / 60.0; // negative = past
    switch (s.profile) {
      case SignalProfile.anomaly:
        if (hours > -3) {
          final k = ((hours + 3) / 2.6).clamp(0.0, 1.0);
          v = b + (0.071 - b) * k + noise;
        }
      case SignalProfile.rising:
        if (hours > -8) {
          final k = ((hours + 8) / 8).clamp(0.0, 1.0);
          v = b + (target(s) - b) * k + noise;
        }
      case SignalProfile.healthy:
      case SignalProfile.offline:
        break;
    }

    for (final (at, peak) in spikes) {
      final dm = t.difference(at).inMinutes.abs();
      if (dm < 50) {
        final w = 1 - dm / 50;
        v = math.max(v, b + (peak - b) * w);
      }
    }
    return math.max(0.001, v);
  }
}
