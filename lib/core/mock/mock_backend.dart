import 'dart:async';
import 'dart:math' as math;

import '../domain/health_rules.dart';
import '../models/admin_models.dart';
import '../models/auth_models.dart';
import '../models/models.dart';
import '../network/api_client.dart';
import '../network/api_exception.dart';
import '../realtime/realtime_event.dart';
import '../utils/format.dart';
import 'mock_seed.dart';

/// In-memory, deterministic fake backend used in MOCK mode and tests.
///
/// It enforces the same rules the real server is expected to enforce
/// (roles, site access, lockout, last-admin protection, validation) so the
/// UI's error handling is exercised without a network.
class MockBackend {
  MockBackend({DateTime Function()? clock}) : _clock = clock ?? DateTime.now {
    _t0 = _clock();
    _model = ScoreModel(t0: _t0);
    _seed();
  }

  final DateTime Function() _clock;
  late final DateTime _t0;
  late final ScoreModel _model;
  final _rnd = math.Random(42);

  DateTime get now => _clock();

  /// When true every call fails with a network error (demo "offline" switch).
  bool simulateOffline = false;

  // ---------------------------------------------------------------- state
  final List<Site> _sites = [...MockSeed.sites];
  final Map<String, Machine> _machines = {};
  final Map<String, MachineSeed> _machineSeeds = {};
  final Map<String, EdgeNode> _nodes = {};
  final Map<String, int> _heartbeatAge = {};
  final List<Alert> _alerts = [];
  final List<AppUser> _users = [];
  final Map<String, String> _passwords = {};
  final Map<String, int> _failedAttempts = {};
  final Map<String, DateTime> _lockedUntil = {};
  final List<AppNotification> _notifications = [];
  final List<AuditEntry> _audit = [];
  final Map<String, List<ActiveSession>> _sessions = {};
  final Map<String, String> _accessTokens = {};
  final Map<String, String> _refreshTokens = {};
  final Set<String> _devices = {};
  final Map<String, List<OfflineSyncEntry>> _syncHistory = {};
  late OrgSettings _settings;
  var _tokenSeq = 0;
  final int _epoch = DateTime.now().microsecondsSinceEpoch;
  final Set<String> _consumedForeign = {};
  var _alertSeq = 2311;
  var _auditSeq = 1;
  var _tick = 0;
  final Set<String> _sticky = {};

  /// Tokens accepted by the verify-email / reset / set-password deep links.
  static const validLinkToken = 'demo-valid';

  // ---------------------------------------------------------------- seed

  void _seed() {
    final n = now;
    _settings = MockSeed.settings();
    _users.addAll(MockSeed.users(n));
    for (final u in _users) {
      _passwords[u.email] = kDemoPassword;
      _sessions[u.id] = MockSeed.sessions(n);
    }

    // Nodes
    for (var i = 1; i <= 24; i++) {
      final id = MockSeed.nodeId(i);
      _heartbeatAge[id] = 4 + (hashNoise(i, 3) * 20).round();
    }

    // Machines
    for (var i = 0; i < MockSeed.machines.length; i++) {
      final s = MockSeed.machines[i];
      final id = 'm-${s.name.split(' ').last.toLowerCase()}';
      final line = MockSeed.lineById(s.lineId);
      final site = MockSeed.siteById(line.siteId);
      _machineSeeds[id] = s;
      if (s.profile != SignalProfile.healthy) _sticky.add(id);
      final nodeId = MockSeed.nodeId(s.node);
      final offline = s.profile == SignalProfile.offline;
      final lastSeen = offline ? n.subtract(const Duration(hours: 2)) : null;
      final spark = _sparkline(s, end: lastSeen ?? n);
      final hb =
          lastSeen ?? n.subtract(Duration(seconds: _heartbeatAge[nodeId]!));
      final status = evaluateSeverity(
        recentScores: spark,
        threshold: s.threshold,
        lastHeartbeat: hb,
        now: n,
        config: _severityConfig,
      );
      _machines[id] = Machine(
        id: id,
        name: s.name,
        type: s.type,
        siteId: site.id,
        siteName: site.name,
        lineId: line.id,
        lineName: line.name,
        nodeId: nodeId,
        status: status,
        score: spark.last,
        threshold: s.threshold,
        sparkline: spark,
        lastSeenAt: lastSeen,
        mountingNote: s.mount ?? _defaultMount(s.type),
      );
    }

    for (var i = 1; i <= 24; i++) {
      final id = MockSeed.nodeId(i);
      final machine = _machines.values.where((m) => m.nodeId == id).firstOrNull;
      final line = machine == null ? null : MockSeed.lineById(machine.lineId);
      final offline = machine?.status == MachineStatus.offline;
      _nodes[id] = EdgeNode(
        id: id,
        siteId: machine?.siteId ?? 'site-wah',
        siteName: machine?.siteName ?? 'Wah Plant',
        lineId: line?.id,
        lineName: line?.name ?? '',
        machineId: machine?.id,
        machineName: machine?.name,
        status: NodeStatus.online,
        lastHeartbeat: offline ? machine!.lastSeenAt : null,
        firmware: MockSeed.outdatedFirmware[i] ?? MockSeed.latestFirmware,
        latestFirmware: MockSeed.latestFirmware,
        threshold: machine?.threshold ?? 0.045,
        thresholdCalibratedAt: n.subtract(Duration(days: 10 + i * 2)),
        inferenceMs: 11 + (hashNoise(i, 5) * 7).roundToDouble(),
        rssi: MockSeed.weakRssi[i] ?? (-48 - (hashNoise(i, 9) * 16).round()),
        offlineEventsPending: MockSeed.pendingEvents[i] ?? 0,
        mountingNote: machine?.mountingNote,
        uptimePct: offline ? 91.4 : 99.2 + hashNoise(i, 4) * 0.8,
      );
      _syncHistory[id] = [
        for (var k = 0; k < (i % 4) + 1; k++)
          OfflineSyncEntry(
            syncedAt: n.subtract(Duration(days: k * 6 + i % 5, hours: 3)),
            events: 3 + (hashNoise(i, k) * 40).round(),
            from: n.subtract(Duration(days: k * 6 + i % 5, hours: 9)),
            to: n.subtract(Duration(days: k * 6 + i % 5, hours: 4)),
          ),
      ];
    }

    _seedAlerts(n);
    _seedNotifications();
    _seedAudit(n);
  }

  static String _defaultMount(MachineType t) => switch (t) {
    MachineType.pump => 'mounted on drive-end bearing housing',
    MachineType.motor => 'mounted on non-drive-end end shield',
    MachineType.fan => 'mounted on fan bearing pedestal',
    MachineType.gearbox => 'mounted on input shaft housing',
    MachineType.compressor => 'mounted on crankcase',
    MachineType.conveyor => 'mounted on head pulley bearing',
  };

  SeverityConfig get _severityConfig => SeverityConfig(
    persistenceWindows: _settings.detection.persistenceWindows,
    heartbeatTimeout: Duration(seconds: _settings.detection.heartbeatTimeoutS),
  );

  List<double> _sparkline(MachineSeed s, {required DateTime end}) => [
    for (var k = 23; k >= 0; k--)
      _model.scoreAt(s, end.subtract(Duration(minutes: 15 * k))),
  ];

  void _seedAlerts(DateTime n) {
    final r = math.Random(7);
    final ids = _machines.keys.toList();
    final engineers = ['Faaiz Khan', 'Ayesha Tariq', 'Hamza Ranjha'];
    final actions = MaintenanceAction.values;

    Alert make({
      required String id,
      required Machine m,
      required AlertSeverity sev,
      required AlertStatus status,
      required DateTime at,
      required double score,
      int windows = 4,
      DeliveredVia via = DeliveredVia.mqttLive,
      String? assignee,
      String? assigneeId,
      MaintenanceRecord? record,
      String? ackBy,
      String? resolvedBy,
      int durationSec = 120,
    }) {
      final timeline = <AlertActivity>[
        AlertActivity(
          type: AlertActivityType.created,
          at: at,
          detail: 'Detected on ${m.nodeId} · ${via.label}',
        ),
        if (ackBy != null)
          AlertActivity(
            type: AlertActivityType.acknowledged,
            at: at.add(const Duration(minutes: 9)),
            actorName: ackBy,
          ),
        if (assignee != null)
          AlertActivity(
            type: AlertActivityType.assigned,
            at: at.add(const Duration(minutes: 11)),
            actorName: ackBy ?? 'Hamza Ranjha',
            detail: assignee,
          ),
        if (resolvedBy != null)
          AlertActivity(
            type: AlertActivityType.resolved,
            at: at.add(Duration(minutes: 40 + (record?.downtimeMinutes ?? 0))),
            actorName: resolvedBy,
            detail: record?.action.label,
          ),
      ];
      return Alert(
        id: id,
        machineId: m.id,
        machineName: m.name,
        nodeId: m.nodeId ?? '-',
        siteId: m.siteId,
        lineName: m.lineName,
        score: score,
        threshold: m.threshold,
        severity: sev,
        status: status,
        detectedAt: at,
        durationSec: durationSec,
        consecutiveWindows: windows,
        deliveredVia: via,
        assigneeId: assigneeId,
        assigneeName: assignee,
        maintenanceRecord: record,
        timeline: timeline,
      );
    }

    // Resolved history: 128 alerts over the past 30 days.
    for (var i = 0; i < 128; i++) {
      final m = _machines[ids[r.nextInt(ids.length)]]!;
      final roll = r.nextDouble();
      final sev = roll < 0.7
          ? AlertSeverity.warning
          : roll < 0.92
          ? AlertSeverity.anomaly
          : AlertSeverity.offline;
      final at = n.subtract(
        Duration(
          minutes:
              60 * 8 +
              ((30 * 24 * 60 - 60 * 9) * (i / 128)).round() +
              r.nextInt(50),
        ),
      );
      final score = sev == AlertSeverity.offline
          ? 0.0
          : m.threshold *
                (sev == AlertSeverity.anomaly
                    ? 1.3 + r.nextDouble() * 0.5
                    : 1.02 + r.nextDouble() * 0.15);
      final who = engineers[r.nextInt(engineers.length)];
      final record = MaintenanceRecord(
        action: actions[r.nextInt(actions.length - 1)],
        notes: r.nextBool()
            ? 'Checked after alert; vibration normal after fix.'
            : null,
        downtimeMinutes: sev == AlertSeverity.warning
            ? r.nextInt(30)
            : 20 + r.nextInt(160),
        parts: r.nextInt(3) == 0 ? 'SKF 6205 bearing' : null,
        recalibrateAfterFix: r.nextInt(5) == 0,
      );
      _alerts.add(
        make(
          id: 'A-${2180 + (127 - i)}',
          m: m,
          sev: sev,
          status: AlertStatus.resolved,
          at: at,
          score: double.parse(score.toStringAsFixed(3)),
          windows: 2 + r.nextInt(10),
          via: r.nextInt(7) == 0
              ? DeliveredVia.offlineLogSync
              : DeliveredVia.mqttLive,
          assignee: who,
          assigneeId: _userIdByName(who),
          record: record,
          ackBy: who,
          resolvedBy: who,
          durationSec: 30 + r.nextInt(900),
        ),
      );
    }

    // Current alerts.
    final p101 = _machines['m-p-101']!;
    final cv2 = _machines['m-cv-2']!;
    final m204 = _machines['m-m-204']!;
    final g12 = _machines['m-g-12']!;
    final firstDetected = n.subtract(const Duration(minutes: 96, seconds: 53));
    _alerts.addAll([
      make(
        id: 'A-2311',
        m: p101,
        sev: AlertSeverity.anomaly,
        status: AlertStatus.open,
        at: firstDetected,
        score: 0.071,
        windows: 9,
        durationSec: 96 * 60,
      ),
      make(
        id: 'A-2310',
        m: cv2,
        sev: AlertSeverity.offline,
        status: AlertStatus.open,
        at: cv2.lastSeenAt!.add(const Duration(seconds: 120)),
        score: cv2.score,
        windows: 1,
        durationSec: 7080,
      ),
      make(
        id: 'A-2309',
        m: m204,
        sev: AlertSeverity.warning,
        status: AlertStatus.open,
        at: n.subtract(const Duration(minutes: 41)),
        score: m204.score,
        windows: 2,
        durationSec: 140,
      ),
      make(
        id: 'A-2308',
        m: g12,
        sev: AlertSeverity.warning,
        status: AlertStatus.acknowledged,
        at: n.subtract(const Duration(hours: 3, minutes: 5)),
        score: g12.score,
        windows: 3,
        ackBy: 'Faaiz Khan',
        assignee: 'Faaiz Khan',
        assigneeId: 'u-faaiz',
        durationSec: 300,
      ),
    ]);
    _alerts.sort((a, b) => b.detectedAt.compareTo(a.detectedAt));

    for (final m in _machines.values.toList()) {
      final last = _alerts.where((a) => a.machineId == m.id).firstOrNull;
      _machines[m.id] = m.copyWith(lastEventAt: last?.detectedAt);
    }
  }

  String? _userIdByName(String name) =>
      _users.where((u) => u.name == name).firstOrNull?.id;

  void _seedNotifications() {
    final recent = _alerts.take(22).toList();
    for (var i = 0; i < recent.length; i++) {
      final a = recent[i];
      _notifications.add(
        _notificationFor(a, read: a.status != AlertStatus.open),
      );
    }
  }

  AppNotification _notificationFor(
    Alert a, {
    bool read = false,
  }) => AppNotification(
    id: 'N-${a.id}',
    alertId: a.id,
    title: '${a.machineName}: ${a.severity.label}',
    body: a.severity == AlertSeverity.offline
        ? 'No heartbeat from ${a.nodeId} for ${_settings.detection.heartbeatTimeoutS} s'
        : 'Score ${Fmt.score(a.score)} vs ${Fmt.thr(a.threshold)}',
    severity: a.severity,
    createdAt: a.detectedAt,
    read: read,
  );

  void _seedAudit(DateTime n) {
    final entries = [
      (
        'Hamza Ranjha',
        'settings.update',
        'Detection defaults',
        'persistence windows 3',
      ),
      ('Faaiz Khan', 'alert.acknowledge', 'Alert #A-2308', null),
      ('Faaiz Khan', 'alert.resolve', 'Alert #A-2307', 'Bearing replaced'),
      ('Hamza Ranjha', 'user.approve', 'Ayesha Tariq', 'Maintenance Engineer'),
      ('Hamza Ranjha', 'node.register', 'AS-N-024', null),
      ('Ayesha Tariq', 'node.recalibration', 'AS-N-005', null),
      ('Hamza Ranjha', 'user.disable', 'Bilal Ahmed', null),
      ('Usman Ali', 'report.export', 'Alert summary', 'CSV'),
      ('Hamza Ranjha', 'auth.login', 'Hamza Ranjha', 'Android'),
      ('Ayesha Tariq', 'alert.resolve', 'Alert #A-2301', 'Lubricated'),
    ];
    for (var i = 0; i < 42; i++) {
      final e = entries[i % entries.length];
      _audit.add(
        AuditEntry(
          id: 'AU-${_auditSeq++}',
          at: n.subtract(Duration(hours: i * 7 + (i % 3))),
          actorName: e.$1,
          action: e.$2,
          target: e.$3,
          detail: e.$4,
        ),
      );
    }
  }

  void _log(AppUser u, String action, String target, [String? detail]) {
    _audit.insert(
      0,
      AuditEntry(
        id: 'AU-${_auditSeq++}',
        at: now,
        actorName: u.name,
        action: action,
        target: target,
        detail: detail,
      ),
    );
  }

  // ---------------------------------------------------------------- helpers

  Never _forbidden([String? m]) =>
      throw ApiException(ApiErrorKind.forbidden, statusCode: 403, message: m);
  Never _notFound([String? m]) =>
      throw ApiException(ApiErrorKind.notFound, statusCode: 404, message: m);
  Never _validation(Map<String, String> fields, [String? m]) =>
      throw ApiException(
        ApiErrorKind.validation,
        statusCode: 422,
        fieldErrors: fields,
        message: m,
      );
  Never _conflict(String m) =>
      throw ApiException(ApiErrorKind.conflict, statusCode: 409, message: m);

  bool _sees(AppUser u, String siteId) =>
      u.role == UserRole.admin || u.siteIds.contains(siteId);

  void _requireOperator(AppUser u) {
    if (u.role == UserRole.viewer) {
      _forbidden('Viewers have read-only access.');
    }
  }

  void _requireAdmin(AppUser u) {
    if (u.role != UserRole.admin) {
      _forbidden('Only administrators can do this.');
    }
  }

  bool _inScope(SiteScope s, String siteId, String? lineId) =>
      (s.siteId == null || s.siteId == siteId) &&
      (s.lineId == null || s.lineId == lineId);

  Paged<T> _page<T>(List<T> all, int page, int size) {
    final start = (page - 1) * size;
    final items = start >= all.length
        ? <T>[]
        : all.sublist(start, math.min(all.length, start + size));
    return Paged(items: items, total: all.length, page: page, pageSize: size);
  }

  EdgeNode _liveNode(EdgeNode n) {
    final hb = n.status == NodeStatus.offline && _heartbeatAge[n.id] == null
        ? n.lastHeartbeat
        : (n.machineId != null &&
              _machines[n.machineId]?.status == MachineStatus.offline)
        ? n.lastHeartbeat
        : now.subtract(Duration(seconds: _heartbeatAge[n.id] ?? 10));
    final status = deriveNodeStatus(
      lastHeartbeat: hb,
      now: now,
      rssi: n.rssi,
      offlineEventsPending: n.offlineEventsPending,
      heartbeatIntervalS: n.heartbeatIntervalS,
      heartbeatTimeout: Duration(
        seconds: _settings.detection.heartbeatTimeoutS,
      ),
    );
    return n.copyWith(lastHeartbeat: hb, status: status);
  }

  // ================================================================ AUTH

  AppUser userForToken(String? token) {
    final id = token == null ? null : _accessTokens[token];
    final u = id == null ? null : _users.where((u) => u.id == id).firstOrNull;
    if (u == null || u.status != UserStatus.active) {
      throw const ApiException(ApiErrorKind.unauthorized, statusCode: 401);
    }
    return u;
  }

  AuthTokens _issue(AppUser u) {
    final seq = ++_tokenSeq;
    final at = 'mock-at-${u.id}-$_epoch-$seq';
    final rt = 'mock-rt-${u.id}-$_epoch-$seq';
    _accessTokens[at] = u.id;
    _refreshTokens[rt] = u.id;
    return AuthTokens(accessToken: at, refreshToken: rt);
  }

  LoginResponse login(String email, String password) {
    final key = email.trim().toLowerCase();
    final sec = _settings.security;
    final locked = _lockedUntil[key];
    if (locked != null && locked.isAfter(now)) {
      throw ApiException(
        ApiErrorKind.locked,
        statusCode: 423,
        code: 'account_locked',
        data: {'retryAfterSeconds': locked.difference(now).inSeconds},
      );
    }
    final u = _users.where((u) => u.email == key).firstOrNull;
    if (u == null || _passwords[key] != password) {
      final fails = (_failedAttempts[key] ?? 0) + 1;
      _failedAttempts[key] = fails;
      final left = sec.lockoutAttempts - fails;
      if (left <= 0) {
        _failedAttempts.remove(key);
        _lockedUntil[key] = now.add(Duration(minutes: sec.lockoutMinutes));
        throw ApiException(
          ApiErrorKind.locked,
          statusCode: 423,
          code: 'account_locked',
          data: {'retryAfterSeconds': sec.lockoutMinutes * 60},
        );
      }
      throw ApiException(
        ApiErrorKind.unauthorized,
        statusCode: 401,
        code: 'invalid_credentials',
        data: {'attemptsLeft': left},
      );
    }
    _failedAttempts.remove(key);
    // Account state is revealed only after a correct password.
    switch (u.status) {
      case UserStatus.pending:
        throw ApiException(
          ApiErrorKind.forbidden,
          statusCode: 403,
          code: 'pending_approval',
          data: {'submittedAt': u.createdAt?.toIso8601String(), 'name': u.name},
        );
      case UserStatus.rejected:
        throw const ApiException(
          ApiErrorKind.forbidden,
          statusCode: 403,
          code: 'account_rejected',
          message: 'Your access request was not approved. Contact your administrator if you think this is a mistake.',
        );
      case UserStatus.disabled:
        throw const ApiException(
          ApiErrorKind.forbidden,
          statusCode: 403,
          code: 'account_disabled',
          message:
              'This account has been disabled. Contact your administrator.',
        );
      case UserStatus.active:
        break;
    }
    if (u.locked) {
      throw const ApiException(
        ApiErrorKind.locked,
        statusCode: 423,
        code: 'account_locked',
        data: {'retryAfterSeconds': 600},
      );
    }
    final t = _issue(u);
    final updated = u.copyWith(lastActiveAt: now);
    _replaceUser(updated);
    _log(updated, 'auth.login', u.name, 'Mobile app');
    return LoginResponse(
      accessToken: t.accessToken,
      refreshToken: t.refreshToken,
      user: updated,
      sessionTimeoutMinutes: sec.sessionTimeoutMinutes,
    );
  }

  AuthTokens refresh(String refreshToken) {
    var id = _refreshTokens.remove(refreshToken); // rotating
    // The mock is in-memory; accept a token issued by a previous app run
    // (different epoch) once, so "Remember me" behaves like a persistent
    // server session.
    final m = RegExp(r'^mock-rt-(u-[a-z]+)-(\d+)-\d+$')
        .firstMatch(refreshToken);
    if (id == null &&
        m != null &&
        m.group(2) != '$_epoch' &&
        _consumedForeign.add(refreshToken)) {
      id = m.group(1);
    }
    final u = id == null ? null : _users.where((u) => u.id == id).firstOrNull;
    if (u == null || u.status != UserStatus.active) {
      throw const ApiException(
        ApiErrorKind.unauthorized,
        statusCode: 401,
        code: 'invalid_refresh_token',
      );
    }
    return _issue(u);
  }

  /// Test hook: invalidate every access token (forces a refresh).
  void expireAccessTokens() => _accessTokens.clear();

  MeResponse me(AppUser u) => MeResponse(
    user: u,
    sessionTimeoutMinutes: _settings.security.sessionTimeoutMinutes,
  );

  void logout(String? refreshToken) {
    if (refreshToken != null) {
      final id = _refreshTokens.remove(refreshToken);
      if (id != null) _accessTokens.removeWhere((_, v) => v == id);
    }
  }

  void register(RegistrationRequest r) {
    final email = r.email.trim().toLowerCase();
    if (_settings.security.selfRegistration != SelfRegistration.requestAccess) {
      _forbidden(
        'Self-registration is turned off. Ask an administrator for an invite.',
      );
    }
    if (!r.acknowledged) {
      _validation({'acknowledged': 'Please confirm you understand.'});
    }
    if (_users.any((u) => u.email == email)) {
      // Do not reveal whether the account exists: behave as success.
      return;
    }
    final u = AppUser(
      id: 'u-${_users.length + 1}',
      name: r.name.trim(),
      email: email,
      role: UserRole.viewer,
      status: UserStatus.pending,
      createdAt: now,
      requestReason: r.reason,
      requestedSiteIds: r.requestedSiteIds,
    );
    _users.add(u);
    _passwords[email] = r.password;
  }

  void resendVerification(String email) {}

  void verifyEmail(String token) {
    if (token != validLinkToken) {
      throw const ApiException(
        ApiErrorKind.validation,
        statusCode: 410,
        code: 'link_expired',
        message: 'This link has expired.',
      );
    }
  }

  void forgotPassword(String email) {}

  void resetPassword(String token, String password) {
    if (token != validLinkToken) {
      throw const ApiException(
        ApiErrorKind.validation,
        statusCode: 410,
        code: 'link_expired',
        message: 'This link has expired.',
      );
    }
  }

  void changePassword(AppUser u, String current, String next) {
    if (_passwords[u.email] != current) {
      _validation({'currentPassword': 'Current password is incorrect.'});
    }
    if (current == next) {
      _validation({
        'newPassword': 'Choose a password you have not used before.',
      });
    }
    _passwords[u.email] = next;
    _log(u, 'auth.password_change', u.name);
  }

  List<PublicSite> publicSites() => [
    for (final s in _sites.where((s) => !s.archived))
      PublicSite(id: s.id, name: s.name),
  ];

  PasswordPolicy get passwordPolicy => _settings.security.passwordPolicy;

  List<ActiveSession> sessions(AppUser u) => _sessions[u.id] ?? const [];

  void revokeSession(AppUser u, String id) {
    final list = _sessions[u.id] ?? [];
    final s = list.where((s) => s.id == id).firstOrNull;
    if (s == null) _notFound();
    if (s.current) _validation({}, 'Use Sign out to end this session.');
    _sessions[u.id] = list.where((s) => s.id != id).toList();
  }

  void revokeAllSessions(AppUser u) {
    _sessions[u.id] = const [];
    _accessTokens.removeWhere((_, v) => v == u.id);
    _refreshTokens.removeWhere((_, v) => v == u.id);
  }

  AppUser updateProfile(AppUser u, ProfileUpdate p) {
    if (p.name.trim().length < 2) _validation({'name': 'Name is too short.'});
    final updated = u.copyWith(
      name: p.name.trim(),
      phone: p.phone,
      notifyVia: p.notifyVia,
    );
    _replaceUser(updated);
    return updated;
  }

  void _replaceUser(AppUser u) {
    final i = _users.indexWhere((x) => x.id == u.id);
    if (i >= 0) _users[i] = u;
  }

  void registerDevice(AppUser u, String token, String platform) =>
      _devices.add('${u.id}:$token');

  void unregisterDevice(AppUser u, String token) =>
      _devices.remove('${u.id}:$token');

  // ================================================================ SITES

  List<Site> sitesFor(AppUser u) => [
    for (final s in _sites.where((s) => !s.archived && _sees(u, s.id)))
      s.copyWith(lines: s.lines.where((l) => !l.archived).toList()),
  ];

  Site createSite(AppUser u, String name) {
    _requireAdmin(u);
    if (_sites.any((s) => s.name.toLowerCase() == name.trim().toLowerCase())) {
      _validation({'name': 'A site with this name already exists.'});
    }
    final s = Site(id: 'site-${_sites.length + 1}', name: name.trim());
    _sites.add(s);
    _log(u, 'site.create', s.name);
    return s;
  }

  Site renameSite(AppUser u, String id, String name) {
    _requireAdmin(u);
    final i = _sites.indexWhere((s) => s.id == id);
    if (i < 0) _notFound();
    if (_sites.any(
      (s) => s.id != id && s.name.toLowerCase() == name.trim().toLowerCase(),
    )) {
      _validation({'name': 'A site with this name already exists.'});
    }
    _sites[i] = _sites[i].copyWith(name: name.trim());
    _log(u, 'site.rename', name);
    return _sites[i];
  }

  void archiveSite(AppUser u, String id) {
    _requireAdmin(u);
    final i = _sites.indexWhere((s) => s.id == id);
    if (i < 0) _notFound();
    if (_machines.values.any((m) => m.siteId == id && !m.archived)) {
      _conflict('Archive or move this site\'s machines first.');
    }
    _sites[i] = _sites[i].copyWith(archived: true);
    _log(u, 'site.archive', _sites[i].name);
  }

  Line addLine(AppUser u, String siteId, String name) {
    _requireAdmin(u);
    final i = _sites.indexWhere((s) => s.id == siteId);
    if (i < 0) _notFound();
    final site = _sites[i];
    if (site.lines.any(
      (l) => l.name.toLowerCase() == name.trim().toLowerCase(),
    )) {
      _validation({'name': 'This site already has a line with that name.'});
    }
    final line = Line(
      id: 'line-${now.microsecondsSinceEpoch}',
      name: name.trim(),
      siteId: siteId,
    );
    _sites[i] = site.copyWith(lines: [...site.lines, line]);
    _log(u, 'line.create', '${site.name} / ${line.name}');
    return line;
  }

  void updateLine(AppUser u, String lineId, {String? name, bool? archived}) {
    _requireAdmin(u);
    for (var i = 0; i < _sites.length; i++) {
      final s = _sites[i];
      final j = s.lines.indexWhere((l) => l.id == lineId);
      if (j < 0) continue;
      if (archived == true &&
          _machines.values.any((m) => m.lineId == lineId && !m.archived)) {
        _conflict('Move or archive the machines on this line first.');
      }
      final lines = [...s.lines];
      lines[j] = lines[j].copyWith(
        name: name?.trim() ?? lines[j].name,
        archived: archived ?? lines[j].archived,
      );
      _sites[i] = s.copyWith(lines: lines);
      _log(u, archived == true ? 'line.archive' : 'line.rename', lines[j].name);
      return;
    }
    _notFound();
  }

  // ================================================================ DASHBOARD

  DashboardData dashboard(AppUser u, SiteScope scope) {
    final ms = _visibleMachines(u, scope);
    final kpis = FleetKpis(
      monitored: ms.length,
      healthy: ms.where((m) => m.status == MachineStatus.normal).length,
      warning: ms.where((m) => m.status == MachineStatus.warning).length,
      anomaly: ms.where((m) => m.status == MachineStatus.anomaly).length,
      offline: ms.where((m) => m.status == MachineStatus.offline).length,
    );
    final attention = ms.where((m) => m.status.needsAttention).toList()
      ..sort(
        (a, b) => b.status.rank.compareTo(a.status.rank) != 0
            ? b.status.rank.compareTo(a.status.rank)
            : b.score.compareTo(a.score),
      );
    final ids = ms.map((m) => m.id).toSet();
    final recent = _alerts
        .where((a) => ids.contains(a.machineId))
        .take(5)
        .toList();
    return DashboardData(
      kpis: kpis,
      attention: attention,
      recentAlerts: recent,
      fleetSeries: fleetScores(u, scope, TimeRange.h24),
      updatedAt: now,
    );
  }

  List<Machine> _visibleMachines(AppUser u, SiteScope scope) => _machines.values
      .where(
        (m) =>
            !m.archived &&
            _sees(u, m.siteId) &&
            _inScope(scope, m.siteId, m.lineId),
      )
      .toList();

  ScoreSeries fleetScores(AppUser u, SiteScope scope, TimeRange range) {
    final ms = _visibleMachines(
      u,
      scope,
    ).where((m) => m.status != MachineStatus.offline).toList();
    final pts = <ScorePoint>[];
    final end = now;
    final steps = range.duration.inMinutes ~/ range.step.inMinutes;
    for (var k = steps; k >= 0; k--) {
      final t = end.subtract(range.step * k);
      if (ms.isEmpty) break;
      var sum = 0.0;
      for (final m in ms) {
        sum += k == 0 ? m.score : _model.scoreAt(_machineSeeds[m.id]!, t);
      }
      pts.add(ScorePoint(t: t, score: sum / ms.length));
    }
    final thr = ms.isEmpty
        ? 0.045
        : ms.map((m) => m.threshold).reduce((a, b) => a + b) / ms.length;
    return ScoreSeries(threshold: thr, points: pts);
  }

  // ================================================================ MACHINES

  Paged<Machine> machines(AppUser u, MachineQuery q, int page, int size) {
    final s = q.search.trim().toLowerCase();
    final list = _visibleMachines(u, q.scope).where((m) {
      if (s.isNotEmpty &&
          !m.name.toLowerCase().contains(s) &&
          !(m.nodeId ?? '').toLowerCase().contains(s)) {
        return false;
      }
      if (q.types.isNotEmpty && !q.types.contains(m.type)) return false;
      if (q.statuses.isNotEmpty && !q.statuses.contains(m.status)) return false;
      if (q.lineIds.isNotEmpty && !q.lineIds.contains(m.lineId)) return false;
      return true;
    }).toList();
    int byName(Machine a, Machine b) => a.name.compareTo(b.name);
    switch (q.sort) {
      case MachineSort.severity:
        list.sort((a, b) {
          final c = b.status.rank.compareTo(a.status.rank);
          return c != 0
              ? c
              : (b.score / b.threshold).compareTo(a.score / a.threshold);
        });
      case MachineSort.score:
        list.sort((a, b) => b.score.compareTo(a.score));
      case MachineSort.name:
        list.sort(byName);
      case MachineSort.lastEvent:
        list.sort(
          (a, b) => (b.lastEventAt ?? DateTime(2000)).compareTo(
            a.lastEventAt ?? DateTime(2000),
          ),
        );
    }
    return _page(list, page, size);
  }

  Machine machine(AppUser u, String id) {
    final m = _machines[id];
    if (m == null || m.archived) _notFound('This machine no longer exists.');
    if (!_sees(u, m.siteId)) _forbidden();
    return m;
  }

  ScoreSeries machineScores(AppUser u, String id, TimeRange range) {
    final m = machine(u, id);
    final seed = _machineSeeds[id];
    if (seed == null) return ScoreSeries(threshold: m.threshold);
    final spikes = [
      for (final a in _alerts.where(
        (a) => a.machineId == id && a.severity != AlertSeverity.offline,
      ))
        (a.detectedAt, a.score),
    ];
    final end = m.lastSeenAt ?? now;
    final start = now.subtract(range.duration);
    final pts = <ScorePoint>[];
    final steps = range.duration.inMinutes ~/ range.step.inMinutes;
    for (var k = steps; k >= 0; k--) {
      final t = now.subtract(range.step * k);
      if (t.isBefore(start) || t.isAfter(end)) continue;
      final isLast = k == 0 && m.lastSeenAt == null;
      pts.add(
        ScorePoint(
          t: t,
          score: isLast ? m.score : _model.scoreAt(seed, t, spikes: spikes),
        ),
      );
    }
    return ScoreSeries(threshold: m.threshold, points: pts);
  }

  void _validateMachine(MachineDraft d, {String? excludeId}) {
    final errors = <String, String>{};
    if (d.name.trim().length < 2) errors['name'] = 'Name is required.';
    final dup = _machines.values.any(
      (m) =>
          m.id != excludeId &&
          !m.archived &&
          m.siteId == d.siteId &&
          m.name.toLowerCase() == d.name.trim().toLowerCase(),
    );
    if (dup) {
      errors['name'] = 'A machine with this name already exists at this site.';
    }
    if (d.nodeId != null && d.nodeId!.isNotEmpty) {
      final node = _nodes[d.nodeId];
      if (node == null) {
        errors['nodeId'] = 'Unknown node.';
      } else if (node.machineId != null && node.machineId != excludeId) {
        errors['nodeId'] =
            '${d.nodeId} is already assigned to ${node.machineName}.';
      }
    }
    if (errors.isNotEmpty) _validation(errors);
  }

  Machine createMachine(AppUser u, MachineDraft d) {
    _requireAdmin(u);
    _validateMachine(d);
    final site = _sites.firstWhere((s) => s.id == d.siteId);
    final line = site.lines.firstWhere((l) => l.id == d.lineId);
    final id = 'm-${now.microsecondsSinceEpoch}';
    final seed = MachineSeed(
      d.name,
      d.type,
      d.lineId,
      int.tryParse(d.nodeId?.split('-').last ?? '') ?? 99,
    );
    _machineSeeds[id] = seed;
    final spark = _sparkline(seed, end: now);
    final m = Machine(
      id: id,
      name: d.name.trim(),
      type: d.type,
      siteId: site.id,
      siteName: site.name,
      lineId: line.id,
      lineName: line.name,
      nodeId: (d.nodeId?.isEmpty ?? true) ? null : d.nodeId,
      status: MachineStatus.normal,
      score: spark.last,
      threshold: 0.045,
      sparkline: spark,
      notes: d.notes,
      mountingNote: _defaultMount(d.type),
    );
    _machines[id] = m;
    if (m.nodeId != null) {
      _nodes[m.nodeId!] = _nodes[m.nodeId!]!.copyWith(
        machineId: id,
        machineName: m.name,
        lineId: line.id,
        lineName: line.name,
      );
    }
    _log(u, 'machine.create', m.name);
    return m;
  }

  Machine updateMachine(AppUser u, String id, MachineDraft d) {
    _requireAdmin(u);
    final m = machine(u, id);
    _validateMachine(d, excludeId: id);
    final site = _sites.firstWhere((s) => s.id == d.siteId);
    final line = site.lines.firstWhere((l) => l.id == d.lineId);
    final updated = m.copyWith(
      name: d.name.trim(),
      type: d.type,
      siteId: site.id,
      siteName: site.name,
      lineId: line.id,
      lineName: line.name,
      nodeId: (d.nodeId?.isEmpty ?? true) ? null : d.nodeId,
      notes: d.notes,
    );
    _machines[id] = updated;
    _log(u, 'machine.update', updated.name);
    return updated;
  }

  void archiveMachine(AppUser u, String id) {
    _requireAdmin(u);
    final m = machine(u, id);
    _machines[id] = m.copyWith(archived: true);
    if (m.nodeId != null && _nodes[m.nodeId!] != null) {
      _nodes[m.nodeId!] = _nodes[m.nodeId!]!.copyWith(
        machineId: null,
        machineName: null,
      );
    }
    _log(u, 'machine.archive', m.name);
  }

  // ================================================================ ALERTS

  Iterable<Alert> _visibleAlerts(AppUser u, SiteScope scope) =>
      _alerts.where((a) {
        if (!_sees(u, a.siteId)) return false;
        final m = _machines[a.machineId];
        return _inScope(scope, a.siteId, m?.lineId);
      });

  Paged<Alert> alerts(AppUser u, AlertQuery q, int page, int size) {
    final list = _visibleAlerts(u, q.scope).where((a) {
      if (q.statuses.isNotEmpty && !q.statuses.contains(a.status)) return false;
      if (q.severities.isNotEmpty && !q.severities.contains(a.severity)) {
        return false;
      }
      if (q.machineId != null && a.machineId != q.machineId) return false;
      if (q.nodeId != null && a.nodeId != q.nodeId) return false;
      if (q.from != null && a.detectedAt.isBefore(q.from!)) return false;
      if (q.to != null && a.detectedAt.isAfter(q.to!)) return false;
      return true;
    }).toList();
    return _page(list, page, size);
  }

  AlertCounts alertCounts(AppUser u, SiteScope scope) {
    final list = _visibleAlerts(u, scope).toList();
    final monthStart = DateTime(now.year, now.month);
    return AlertCounts(
      open: list.where((a) => a.status == AlertStatus.open).length,
      acknowledged: list
          .where((a) => a.status == AlertStatus.acknowledged)
          .length,
      resolvedThisMonth: list
          .where(
            (a) =>
                a.status == AlertStatus.resolved &&
                !a.detectedAt.isBefore(monthStart),
          )
          .length,
    );
  }

  Alert alert(AppUser u, String id) {
    final a = _alerts.where((a) => a.id == id).firstOrNull;
    if (a == null) _notFound('This alert no longer exists.');
    if (!_sees(u, a.siteId)) _forbidden();
    return a;
  }

  Alert _update(Alert a) {
    final i = _alerts.indexWhere((x) => x.id == a.id);
    _alerts[i] = a;
    _pendingEvents.add(AlertChanged(a));
    return a;
  }

  Alert acknowledge(AppUser u, String id) {
    _requireOperator(u);
    final a = alert(u, id);
    if (a.status == AlertStatus.resolved) {
      _conflict('Alert #$id was already resolved.');
    }
    if (a.status == AlertStatus.acknowledged) return a;
    _log(u, 'alert.acknowledge', 'Alert #$id');
    _markNotificationReadFor(id);
    return _update(
      a.copyWith(
        status: AlertStatus.acknowledged,
        timeline: [
          ...a.timeline,
          AlertActivity(
            type: AlertActivityType.acknowledged,
            at: now,
            actorName: u.name,
          ),
        ],
      ),
    );
  }

  List<AppUser> assignees(AppUser u, String id) {
    final a = alert(u, id);
    return _users
        .where(
          (x) =>
              x.status == UserStatus.active &&
              x.role != UserRole.viewer &&
              (x.role == UserRole.admin || x.siteIds.contains(a.siteId)),
        )
        .toList();
  }

  Alert assign(AppUser u, String id, String userId) {
    _requireOperator(u);
    final a = alert(u, id);
    if (a.status == AlertStatus.resolved) {
      _conflict('Alert #$id was already resolved.');
    }
    final target = assignees(u, id).where((x) => x.id == userId).firstOrNull;
    if (target == null) {
      _validation({'assignee': 'This person has no access to the site.'});
    }
    _log(u, 'alert.assign', 'Alert #$id', target.name);
    return _update(
      a.copyWith(
        assigneeId: target.id,
        assigneeName: target.name,
        timeline: [
          ...a.timeline,
          AlertActivity(
            type: AlertActivityType.assigned,
            at: now,
            actorName: u.name,
            detail: target.name,
          ),
        ],
      ),
    );
  }

  Alert resolve(AppUser u, String id, MaintenanceRecord r) {
    _requireOperator(u);
    final a = alert(u, id);
    if (a.status == AlertStatus.resolved) {
      _conflict('Alert #$id was already resolved.');
    }
    if ((r.downtimeMinutes ?? 0) < 0) {
      _validation({'downtimeMinutes': 'Downtime cannot be negative.'});
    }
    _log(u, 'alert.resolve', 'Alert #$id', r.action.label);
    _markNotificationReadFor(id);
    final resolved = _update(
      a.copyWith(
        status: AlertStatus.resolved,
        maintenanceRecord: r,
        timeline: [
          ...a.timeline,
          AlertActivity(
            type: AlertActivityType.resolved,
            at: now,
            actorName: u.name,
            detail: r.action.label,
          ),
        ],
      ),
    );
    if (r.recalibrateAfterFix) {
      final node = _nodes[a.nodeId];
      if (node != null) {
        _nodes[a.nodeId] = node.copyWith(recalibrationRequested: true);
      }
    }
    return resolved;
  }

  /// Test/demo hook: resolve an alert as another user ("someone else").
  void resolveAsSomeoneElse(String id) {
    final other = _users.firstWhere((u) => u.id == 'u-ayesha');
    resolve(
      other,
      id,
      const MaintenanceRecord(action: MaintenanceAction.inspectedNoFault),
    );
  }

  // ================================================================ NODES

  List<EdgeNode> nodes(AppUser u, NodeQuery q) {
    final list =
        _nodes.values
            .where(
              (n) =>
                  _sees(u, n.siteId) && _inScope(q.scope, n.siteId, n.lineId),
            )
            .map(_liveNode)
            .where((n) {
              if (q.statuses.isNotEmpty && !q.statuses.contains(n.status)) {
                return false;
              }
              if (q.firmware != null && n.firmware != q.firmware) return false;
              if (q.outdatedOnly && !n.firmwareOutdated) return false;
              if (q.pendingLogsOnly && n.offlineEventsPending == 0) {
                return false;
              }
              return true;
            })
            .toList()
          ..sort((a, b) => a.id.compareTo(b.id));
    return list;
  }

  NodeSummary nodeSummary(AppUser u, SiteScope scope) {
    final list = nodes(u, NodeQuery(scope: scope));
    return NodeSummary(
      total: list.length,
      online: list.where((n) => n.status == NodeStatus.online).length,
      offline: list.where((n) => n.status == NodeStatus.offline).length,
      degraded: list.where((n) => n.status == NodeStatus.degraded).length,
      offlineLogsPending: list.where((n) => n.offlineEventsPending > 0).length,
      firmwareOutdated: list.where((n) => n.firmwareOutdated).length,
    );
  }

  List<String> firmwareVersions(AppUser u) =>
      nodes(u, const NodeQuery()).map((n) => n.firmware).toSet().toList()
        ..sort((a, b) => b.compareTo(a));

  EdgeNode node(AppUser u, String id) {
    final n = _nodes[id];
    if (n == null) _notFound('This node no longer exists.');
    if (!_sees(u, n.siteId)) _forbidden();
    return _liveNode(n);
  }

  List<NodeMetricPoint> nodeMetrics(AppUser u, String id, TimeRange range) {
    final n = node(u, id);
    final idx = int.tryParse(id.split('-').last) ?? 1;
    final steps = range.duration.inMinutes ~/ range.step.inMinutes;
    final offlineSince = n.status == NodeStatus.offline
        ? n.lastHeartbeat
        : null;
    final perStep = (range.step.inSeconds / n.heartbeatIntervalS).round();
    return [
      for (var k = steps; k >= 0; k--)
        () {
          final t = now.subtract(range.step * k);
          final down = offlineSince != null && t.isAfter(offlineSince);
          final jitter = hashNoise(idx * 17, t.millisecondsSinceEpoch ~/ 60000);
          final dropout = !down && jitter > 0.985;
          return NodeMetricPoint(
            t: t,
            rssi: down ? n.rssi : n.rssi + ((jitter - 0.5) * 8).round(),
            uptimePct: down ? 0 : (dropout ? 75 : 100),
            heartbeats: down
                ? 0
                : (dropout ? (perStep * 0.75).round() : perStep),
          );
        }(),
    ];
  }

  List<OfflineSyncEntry> syncHistory(AppUser u, String id) {
    node(u, id);
    return _syncHistory[id] ?? const [];
  }

  EdgeNode updateNodeConfig(AppUser u, String id, NodeConfig c) {
    _requireOperator(u);
    final n = node(u, id);
    final errors = <String, String>{};
    if (c.threshold <= 0 || c.threshold >= 1) {
      errors['threshold'] = 'Threshold must be between 0 and 1.';
    }
    if (c.persistenceWindows < 1 || c.persistenceWindows > 20) {
      errors['persistenceWindows'] = 'Use 1 to 20 windows.';
    }
    if (c.heartbeatIntervalS < 5 || c.heartbeatIntervalS > 300) {
      errors['heartbeatIntervalS'] = 'Use 5 to 300 seconds.';
    }
    if (errors.isNotEmpty) _validation(errors);
    final updated = _nodes[id]!.copyWith(
      threshold: c.threshold,
      persistenceWindows: c.persistenceWindows,
      heartbeatIntervalS: c.heartbeatIntervalS,
    );
    _nodes[id] = updated;
    if (n.machineId != null && _machines[n.machineId!] != null) {
      _machines[n.machineId!] = _machines[n.machineId!]!.copyWith(
        threshold: c.threshold,
      );
    }
    _log(
      u,
      'node.config',
      id,
      'thr ${Fmt.score(c.threshold)}, ${c.persistenceWindows} windows, ${c.heartbeatIntervalS}s',
    );
    return _liveNode(updated);
  }

  EdgeNode requestRecalibration(AppUser u, String id) {
    _requireOperator(u);
    node(u, id);
    _nodes[id] = _nodes[id]!.copyWith(recalibrationRequested: true);
    _log(u, 'node.recalibration', id);
    return _liveNode(_nodes[id]!);
  }

  NodeCredentials _credentials(String id) {
    final chars = 'ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnpqrstuvwxyz23456789';
    final pw = List.generate(
      20,
      (_) => chars[_rnd.nextInt(chars.length)],
    ).join();
    return NodeCredentials(
      nodeId: id,
      username: 'node-${id.toLowerCase()}',
      password: pw,
      brokerHost: 'mqtts://broker.acoustic.demo:8883',
    );
  }

  NodeCredentials registerNode(AppUser u, NodeDraft d) {
    _requireAdmin(u);
    final id = d.id.trim().toUpperCase();
    if (!RegExp(r'^AS-N-\d{3,}$').hasMatch(id)) {
      _validation({'id': 'Use the format AS-N-001.'});
    }
    if (_nodes.containsKey(id)) {
      _validation({'id': '$id is already registered.'});
    }
    final site = _sites.firstWhere((s) => s.id == d.siteId);
    final line = site.lines.where((l) => l.id == d.lineId).firstOrNull;
    final m = d.machineId == null ? null : _machines[d.machineId!];
    _nodes[id] = EdgeNode(
      id: id,
      siteId: site.id,
      siteName: site.name,
      lineId: line?.id,
      lineName: line?.name ?? '',
      machineId: m?.id,
      machineName: m?.name,
      status: NodeStatus.offline,
      firmware: MockSeed.latestFirmware,
      latestFirmware: MockSeed.latestFirmware,
      threshold: 0.045,
      mountingNote: d.mountingNote,
    );
    _heartbeatAge.remove(id);
    _log(u, 'node.register', id);
    return _credentials(id);
  }

  NodeCredentials rotateCredentials(AppUser u, String id) {
    _requireAdmin(u);
    node(u, id);
    _log(u, 'node.rotate_credentials', id);
    return _credentials(id);
  }

  void decommission(AppUser u, String id) {
    _requireAdmin(u);
    final n = node(u, id);
    _nodes.remove(id);
    if (n.machineId != null && _machines[n.machineId!] != null) {
      _machines[n.machineId!] = _machines[n.machineId!]!.copyWith(nodeId: null);
    }
    _log(u, 'node.decommission', id);
  }

  // ================================================================ NOTIFICATIONS

  Iterable<AppNotification> _visibleNotifications(AppUser u) =>
      _notifications.where((n) {
        final a = _alerts.where((a) => a.id == n.alertId).firstOrNull;
        return a == null || _sees(u, a.siteId);
      });

  Paged<AppNotification> notifications(AppUser u, int page, int size) {
    final list = _visibleNotifications(u).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return _page(list, page, size);
  }

  int unreadCount(AppUser u) =>
      _visibleNotifications(u).where((n) => !n.read).length;

  void markRead(AppUser u, String id) {
    final i = _notifications.indexWhere((n) => n.id == id);
    if (i < 0) _notFound();
    _notifications[i] = _notifications[i].copyWith(read: true);
    _pendingEvents.add(NotificationCount(unreadCount(u)));
  }

  void markAllRead(AppUser u) {
    for (var i = 0; i < _notifications.length; i++) {
      _notifications[i] = _notifications[i].copyWith(read: true);
    }
    _pendingEvents.add(NotificationCount(unreadCount(u)));
  }

  void _markNotificationReadFor(String alertId) {
    final i = _notifications.indexWhere((n) => n.alertId == alertId);
    if (i >= 0) _notifications[i] = _notifications[i].copyWith(read: true);
  }

  // ================================================================ USERS

  List<AppUser> users(AppUser u, {String search = ''}) {
    _requireAdmin(u);
    final s = search.trim().toLowerCase();
    return _users
        .where(
          (x) =>
              x.status != UserStatus.pending &&
              (s.isEmpty ||
                  x.name.toLowerCase().contains(s) ||
                  x.email.contains(s)),
        )
        .toList()
      ..sort((a, b) => a.name.compareTo(b.name));
  }

  List<AppUser> accessRequests(AppUser u) {
    _requireAdmin(u);
    return _users.where((x) => x.status == UserStatus.pending).toList()
      ..sort((a, b) => (b.createdAt ?? now).compareTo(a.createdAt ?? now));
  }

  AppUser _user(String id) {
    final x = _users.where((x) => x.id == id).firstOrNull;
    if (x == null) _notFound('This user no longer exists.');
    return x;
  }

  String? _blockReason(
    AppUser actor,
    AppUser target, {
    bool disabling = false,
    UserRole? newRole,
  }) {
    final activeAdmins = _users
        .where((x) => x.role == UserRole.admin && x.status == UserStatus.active)
        .length;
    final lastAdmin =
        target.role == UserRole.admin &&
        target.status == UserStatus.active &&
        activeAdmins <= 1;
    if (disabling && actor.id == target.id) {
      return 'You cannot disable your own account.';
    }
    if (disabling && lastAdmin) {
      return 'This is the last active Admin. Promote another user to Admin first.';
    }
    if (newRole != null && newRole != UserRole.admin && lastAdmin) {
      return 'The last remaining Admin cannot be demoted.';
    }
    return null;
  }

  AppUser createUser(AppUser u, UserDraft d) {
    _requireAdmin(u);
    final email = d.email.trim().toLowerCase();
    if (_users.any((x) => x.email == email)) {
      _validation({'email': 'A user with this email already exists.'});
    }
    final created = AppUser(
      id: 'u-${now.microsecondsSinceEpoch}',
      name: d.name.trim(),
      email: email,
      role: d.role,
      siteIds: d.role == UserRole.admin
          ? _sites.map((s) => s.id).toList()
          : d.siteIds,
      notifyVia: d.notifyVia,
      phone: d.phone,
      createdAt: now,
    );
    _users.add(created);
    _log(
      u,
      'user.create',
      created.name,
      '${created.role.label}; set-password link sent',
    );
    return created;
  }

  AppUser updateUser(AppUser u, String id, UserDraft d) {
    _requireAdmin(u);
    final target = _user(id);
    final block = _blockReason(u, target, newRole: d.role);
    if (block != null) _validation({'role': block}, block);
    final updated = target.copyWith(
      name: d.name.trim(),
      role: d.role,
      siteIds: d.siteIds,
      notifyVia: d.notifyVia,
      phone: d.phone,
    );
    _replaceUser(updated);
    _log(u, 'user.update', updated.name, updated.role.label);
    return updated;
  }

  void sendPasswordReset(AppUser u, String id) {
    _requireAdmin(u);
    final t = _user(id);
    _log(u, 'user.password_reset', t.name);
  }

  AppUser setUserEnabled(AppUser u, String id, bool enabled) {
    _requireAdmin(u);
    final t = _user(id);
    if (!enabled) {
      final block = _blockReason(u, t, disabling: true);
      if (block != null) _conflict(block);
    }
    final updated = t.copyWith(
      status: enabled ? UserStatus.active : UserStatus.disabled,
    );
    _replaceUser(updated);
    if (!enabled) {
      _accessTokens.removeWhere((_, v) => v == id);
      _refreshTokens.removeWhere((_, v) => v == id);
    }
    _log(u, enabled ? 'user.enable' : 'user.disable', t.name);
    return updated;
  }

  AppUser unlockUser(AppUser u, String id) {
    _requireAdmin(u);
    final t = _user(id);
    _lockedUntil.remove(t.email);
    _failedAttempts.remove(t.email);
    final updated = t.copyWith(locked: false);
    _replaceUser(updated);
    _log(u, 'user.unlock', t.name);
    return updated;
  }

  AppUser approve(
    AppUser u,
    String id,
    UserRole role,
    List<String> siteIds,
    NotifyVia notifyVia,
  ) {
    _requireAdmin(u);
    final t = _user(id);
    if (t.status != UserStatus.pending) {
      _conflict('This request was already handled.');
    }
    if (role != UserRole.admin && siteIds.isEmpty) {
      _validation({'siteIds': 'Choose at least one site.'});
    }
    final updated = t.copyWith(
      status: UserStatus.active,
      role: role,
      siteIds: role == UserRole.admin
          ? _sites.map((s) => s.id).toList()
          : siteIds,
      notifyVia: notifyVia,
    );
    _replaceUser(updated);
    _log(u, 'user.approve', t.name, role.label);
    return updated;
  }

  void reject(AppUser u, String id, String? reason) {
    _requireAdmin(u);
    final t = _user(id);
    if (t.status != UserStatus.pending) {
      _conflict('This request was already handled.');
    }
    _replaceUser(t.copyWith(status: UserStatus.rejected));
    _log(u, 'user.reject', t.name, reason);
  }

  Paged<AuditEntry> audit(AppUser u, AuditQuery q, int page, int size) {
    _requireAdmin(u);
    final s = q.search.trim().toLowerCase();
    final list = _audit.where((e) {
      if (s.isNotEmpty &&
          !e.actorName.toLowerCase().contains(s) &&
          !e.target.toLowerCase().contains(s)) {
        return false;
      }
      if (q.action != null && !e.action.startsWith(q.action!)) return false;
      if (q.from != null && e.at.isBefore(q.from!)) return false;
      if (q.to != null && e.at.isAfter(q.to!)) return false;
      return true;
    }).toList();
    return _page(list, page, size);
  }

  // ================================================================ SETTINGS

  OrgSettings settings(AppUser u) {
    _requireAdmin(u);
    return _settings;
  }

  NotificationMatrix notificationMatrix(AppUser u) => _settings.notifications;

  OrgSettings saveSettings(AppUser u, OrgSettings s, String section) {
    _requireAdmin(u);
    final errors = <String, String>{};
    if (s.general.organisation.trim().length < 2) {
      errors['organisation'] = 'Organisation name is required.';
    }
    final d = s.detection;
    if (d.k < 1 || d.k > 10) errors['k'] = 'k must be between 1 and 10.';
    if (d.persistenceWindows < 1 || d.persistenceWindows > 20) {
      errors['persistenceWindows'] = 'Use 1 to 20 windows.';
    }
    if (d.heartbeatTimeoutS < 30 || d.heartbeatTimeoutS > 3600) {
      errors['heartbeatTimeoutS'] = 'Use 30 to 3600 seconds.';
    }
    final sec = s.security;
    if (sec.passwordPolicy.minLength < 8 || sec.passwordPolicy.minLength > 64) {
      errors['minLength'] = 'Minimum length must be 8 to 64.';
    }
    if (sec.lockoutAttempts < 3 || sec.lockoutAttempts > 20) {
      errors['lockoutAttempts'] = 'Use 3 to 20 attempts.';
    }
    if (sec.sessionTimeoutMinutes < 5 || sec.sessionTimeoutMinutes > 720) {
      errors['sessionTimeoutMinutes'] = 'Use 5 to 720 minutes.';
    }
    if (s.retention.retentionDays < 30 || s.retention.retentionDays > 3650) {
      errors['retentionDays'] = 'Keep data for 30 to 3650 days.';
    }
    if (errors.isNotEmpty) _validation(errors);
    _settings = s;
    _log(u, 'settings.update', section);
    return _settings;
  }

  BrokerStatus brokerStatus(AppUser u) {
    _requireAdmin(u);
    final ns = nodes(u, const NodeQuery());
    return BrokerStatus(
      connected: true,
      uptimeSec: 86400 * 12 + now.difference(_t0).inSeconds + 4380,
      nodesOnline: ns.where((n) => n.status != NodeStatus.offline).length,
      nodesTotal: ns.length,
      host: 'mqtts://broker.acoustic.demo:8883',
      checkedAt: now,
    );
  }

  BrokerStatus testBroker(AppUser u) =>
      brokerStatus(u).copyWith(latencyMs: 38 + _rnd.nextInt(30));

  int purge(AppUser u, String confirm, int olderThanDays) {
    _requireAdmin(u);
    if (confirm != 'PURGE') {
      _validation({'confirm': 'Type PURGE to confirm.'});
    }
    final cutoff = now.subtract(Duration(days: olderThanDays));
    final before = _alerts.length;
    _alerts.removeWhere(
      (a) => a.status == AlertStatus.resolved && a.detectedAt.isBefore(cutoff),
    );
    final removed = before - _alerts.length;
    _log(
      u,
      'data.purge',
      'Resolved alerts',
      '$removed removed (older than $olderThanDays d)',
    );
    return removed;
  }

  // ================================================================ REPORTS

  ReportResult report(AppUser u, ReportRequest req) {
    final scope = SiteScope(siteId: req.siteId, lineId: req.lineId);
    final ms = _visibleMachines(u, scope)
        .where((m) => req.machineIds.isEmpty || req.machineIds.contains(m.id))
        .toList();
    final ids = ms.map((m) => m.id).toSet();
    final alerts = _visibleAlerts(u, scope)
        .where(
          (a) =>
              ids.contains(a.machineId) &&
              !a.detectedAt.isBefore(req.from) &&
              !a.detectedAt.isAfter(req.to) &&
              (req.severity == null || a.severity == req.severity),
        )
        .toList();
    final filters = <String>[
      '${Fmt.date(req.from)} - ${Fmt.date(req.to)}',
      req.siteId == null
          ? 'All sites'
          : _sites.firstWhere((s) => s.id == req.siteId).name,
      if (req.lineId != null) MockSeed.lineById(req.lineId!).name,
      if (req.machineIds.isNotEmpty) '${req.machineIds.length} machines',
      if (req.severity != null) req.severity!.label,
    ];
    final id = 'R-${now.millisecondsSinceEpoch}';
    switch (req.type) {
      case ReportType.alertSummary:
        final byMachine = <String, int>{};
        for (final a in alerts) {
          byMachine[a.machineName] = (byMachine[a.machineName] ?? 0) + 1;
        }
        final top = byMachine.entries.toList()
          ..sort((a, b) => b.value.compareTo(a.value));
        return ReportResult(
          id: id,
          title: 'Alert summary',
          request: req,
          generatedAt: now,
          filters: filters,
          summary: [
            ReportStat(label: 'Total alerts', value: '${alerts.length}'),
            ReportStat(
              label: 'Anomaly',
              value:
                  '${alerts.where((a) => a.severity == AlertSeverity.anomaly).length}',
            ),
            ReportStat(
              label: 'Warning',
              value:
                  '${alerts.where((a) => a.severity == AlertSeverity.warning).length}',
            ),
            ReportStat(
              label: 'Offline',
              value:
                  '${alerts.where((a) => a.severity == AlertSeverity.offline).length}',
            ),
            ReportStat(
              label: 'Still open',
              value:
                  '${alerts.where((a) => a.status != AlertStatus.resolved).length}',
            ),
          ],
          chartTitle: 'Alerts by machine (top 8)',
          chart: [
            for (final e in top.take(8))
              ReportBar(
                label: e.key.split(' ').last,
                value: e.value.toDouble(),
              ),
          ],
          columns: const [
            'Alert',
            'Machine',
            'Severity',
            'Score',
            'Threshold',
            'Detected',
            'Status',
          ],
          rows: [
            for (final a in alerts)
              [
                a.displayId,
                a.machineName,
                a.severity.label,
                Fmt.score(a.score),
                Fmt.score(a.threshold),
                Fmt.dateTime(a.detectedAt),
                a.status.label,
              ],
          ],
        );
      case ReportType.machineHealth:
        final sorted = [...ms]..sort((a, b) => b.score.compareTo(a.score));
        final avg = ms.isEmpty
            ? 0.0
            : ms.map((m) => m.score).reduce((a, b) => a + b) / ms.length;
        return ReportResult(
          id: id,
          title: 'Machine health',
          request: req,
          generatedAt: now,
          filters: filters,
          summary: [
            ReportStat(label: 'Machines', value: '${ms.length}'),
            ReportStat(
              label: 'Healthy',
              value:
                  '${ms.where((m) => m.status == MachineStatus.normal).length}',
            ),
            ReportStat(
              label: 'Need attention',
              value: '${ms.where((m) => m.status.needsAttention).length}',
            ),
            ReportStat(label: 'Mean score', value: Fmt.score(avg)),
          ],
          chartTitle: 'Current score by machine (top 8)',
          chart: [
            for (final m in sorted.take(8))
              ReportBar(label: m.name.split(' ').last, value: m.score),
          ],
          columns: const [
            'Machine',
            'Type',
            'Line',
            'Status',
            'Score',
            'Threshold',
            'Alerts in period',
          ],
          rows: [
            for (final m in sorted)
              [
                m.name,
                m.type.label,
                m.lineName,
                m.status.label,
                Fmt.score(m.score),
                Fmt.score(m.threshold),
                '${alerts.where((a) => a.machineId == m.id).length}',
              ],
          ],
        );
      case ReportType.downtime:
        final resolved = alerts
            .where((a) => a.maintenanceRecord != null)
            .toList();
        final total = resolved.fold<int>(
          0,
          (s, a) => s + (a.maintenanceRecord!.downtimeMinutes ?? 0),
        );
        final byMachine = <String, double>{};
        for (final a in resolved) {
          byMachine[a.machineName] =
              (byMachine[a.machineName] ?? 0) +
              (a.maintenanceRecord!.downtimeMinutes ?? 0);
        }
        final top = byMachine.entries.toList()
          ..sort((a, b) => b.value.compareTo(a.value));
        return ReportResult(
          id: id,
          title: 'Downtime and maintenance',
          request: req,
          generatedAt: now,
          filters: filters,
          summary: [
            ReportStat(
              label: 'Maintenance records',
              value: '${resolved.length}',
            ),
            ReportStat(label: 'Total downtime', value: '$total min'),
            ReportStat(
              label: 'Mean downtime',
              value: resolved.isEmpty
                  ? '0 min'
                  : '${(total / resolved.length).round()} min',
            ),
            ReportStat(
              label: 'Parts used',
              value:
                  '${resolved.where((a) => (a.maintenanceRecord!.parts ?? '').isNotEmpty).length}',
            ),
          ],
          chartTitle: 'Downtime minutes by machine (top 8)',
          chart: [
            for (final e in top.take(8))
              ReportBar(label: e.key.split(' ').last, value: e.value),
          ],
          columns: const [
            'Alert',
            'Machine',
            'Action',
            'Downtime (min)',
            'Parts',
            'Resolved by',
            'Date',
          ],
          rows: [
            for (final a in resolved)
              [
                a.displayId,
                a.machineName,
                a.maintenanceRecord!.action.label,
                '${a.maintenanceRecord!.downtimeMinutes ?? 0}',
                a.maintenanceRecord!.parts ?? '',
                a.timeline
                        .where((t) => t.type == AlertActivityType.resolved)
                        .firstOrNull
                        ?.actorName ??
                    '',
                Fmt.date(a.detectedAt),
              ],
          ],
        );
      case ReportType.nodeAvailability:
        final ns =
            nodes(u, NodeQuery(scope: scope))
                .where(
                  (n) =>
                      req.machineIds.isEmpty ||
                      req.machineIds.contains(n.machineId),
                )
                .toList()
              ..sort((a, b) => a.uptimePct.compareTo(b.uptimePct));
        final avg = ns.isEmpty
            ? 0.0
            : ns.map((n) => n.uptimePct).reduce((a, b) => a + b) / ns.length;
        return ReportResult(
          id: id,
          title: 'Node availability',
          request: req,
          generatedAt: now,
          filters: filters,
          summary: [
            ReportStat(label: 'Nodes', value: '${ns.length}'),
            ReportStat(
              label: 'Mean uptime',
              value: '${avg.toStringAsFixed(1)}%',
            ),
            ReportStat(
              label: 'Offline now',
              value:
                  '${ns.where((n) => n.status == NodeStatus.offline).length}',
            ),
            ReportStat(
              label: 'Logs pending',
              value: '${ns.where((n) => n.offlineEventsPending > 0).length}',
            ),
          ],
          chartTitle: 'Uptime % (lowest 8)',
          chart: [
            for (final n in ns.take(8))
              ReportBar(label: n.id.substring(5), value: n.uptimePct),
          ],
          columns: const [
            'Node',
            'Machine',
            'Status',
            'Uptime %',
            'Firmware',
            'RSSI dBm',
            'Pending events',
          ],
          rows: [
            for (final n in ns)
              [
                n.id,
                n.machineName ?? '-',
                n.status.label,
                n.uptimePct.toStringAsFixed(1),
                n.firmware,
                '${n.rssi}',
                '${n.offlineEventsPending}',
              ],
          ],
        );
    }
  }

  // ================================================================ REAL-TIME TICKER

  final _events = StreamController<RealtimeEvent>.broadcast();
  final List<RealtimeEvent> _pendingEvents = [];
  Stream<RealtimeEvent> get events => _events.stream;

  /// Flushes events produced by mutations (alert updates, counts).
  void flushEvents() {
    for (final e in _pendingEvents) {
      if (!_events.isClosed) _events.add(e);
    }
    _pendingEvents.clear();
  }

  /// Advances the simulation one step: jitters scores, keeps heartbeats
  /// fresh, and every ~20 ticks raises a new Warning on a healthy machine.
  void tick() {
    _tick++;
    final n = now;
    final out = <RealtimeEvent>[];
    final spikeEvery = 20;
    String? spiked;
    if (_tick % spikeEvery == 0) {
      final candidates = _machines.values
          .where(
            (m) =>
                !m.archived &&
                m.status == MachineStatus.normal &&
                !_sticky.contains(m.id),
          )
          .toList();
      if (candidates.isNotEmpty) {
        spiked = candidates[_rnd.nextInt(candidates.length)].id;
      }
    }

    for (final m in _machines.values.toList()) {
      if (m.archived || m.status == MachineStatus.offline) continue;
      final seed = _machineSeeds[m.id]!;
      double next;
      if (m.id == spiked) {
        next = m.threshold * (1.12 + _rnd.nextDouble() * 0.1);
      } else if (m.status == MachineStatus.anomaly) {
        next = (m.score + (_rnd.nextDouble() - 0.5) * 0.004).clamp(
          0.064,
          0.078,
        );
      } else if (_sticky.contains(m.id)) {
        next = (m.score + (_rnd.nextDouble() - 0.5) * 0.0008).clamp(
          m.threshold * 0.88,
          m.threshold * 0.97,
        );
      } else {
        final b = _model.base(seed);
        next = (b + (_rnd.nextDouble() - 0.5) * b * 0.3);
      }
      next = double.parse(next.toStringAsFixed(4));
      final spark = [
        ...m.sparkline.skip(m.sparkline.length >= 24 ? 1 : 0),
        next,
      ];
      final status = _sticky.contains(m.id)
          ? m.status
          : evaluateSeverity(
              recentScores: spark,
              threshold: m.threshold,
              lastHeartbeat: n,
              now: n,
              config: _severityConfig,
            );
      _machines[m.id] = m.copyWith(
        score: next,
        sparkline: spark,
        status: status,
      );
      out.add(
        MachineUpdated(
          machineId: m.id,
          score: next,
          status: status,
          threshold: m.threshold,
          at: n,
        ),
      );

      if (m.id == spiked) {
        final a = Alert(
          id: 'A-${++_alertSeq}',
          machineId: m.id,
          machineName: m.name,
          nodeId: m.nodeId ?? '-',
          siteId: m.siteId,
          lineName: m.lineName,
          score: next,
          threshold: m.threshold,
          severity: AlertSeverity.warning,
          status: AlertStatus.open,
          detectedAt: n,
          durationSec: 3,
          consecutiveWindows: 1,
          timeline: [
            AlertActivity(
              type: AlertActivityType.created,
              at: n,
              detail: 'Detected on ${m.nodeId} · MQTT live',
            ),
          ],
        );
        _alerts.insert(0, a);
        _machines[m.id] = _machines[m.id]!.copyWith(lastEventAt: n);
        final note = _notificationFor(a);
        _notifications.insert(0, note);
        out
          ..add(AlertRaised(a))
          ..add(NotificationCreated(note))
          ..add(NotificationCount(_notifications.where((x) => !x.read).length));
      }
    }

    for (final id in _heartbeatAge.keys.toList()) {
      _heartbeatAge[id] = 2 + _rnd.nextInt(18);
    }
    for (final e in out) {
      if (!_events.isClosed) _events.add(e);
    }
    flushEvents();
  }

  Future<void> dispose() => _events.close();
}
