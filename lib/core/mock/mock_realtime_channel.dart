import 'dart:async';

import '../config/app_config.dart';
import '../realtime/realtime_channel.dart';
import '../realtime/realtime_event.dart';
import 'mock_backend.dart';

/// Real-time channel for MOCK mode: a ticker drives [MockBackend.tick] every
/// few seconds so scores move and new alerts appear during a demo.
class MockRealtimeChannel implements RealtimeChannel {
  MockRealtimeChannel(this.backend, this.config);

  final MockBackend backend;
  final AppConfig config;

  final _status = StreamController<RealtimeStatus>.broadcast();
  final _events = StreamController<RealtimeEvent>.broadcast();
  StreamSubscription<RealtimeEvent>? _sub;
  Timer? _timer;
  RealtimeStatus _current = RealtimeStatus.idle;
  bool _wasOffline = false;

  @override
  Stream<RealtimeEvent> get events => _events.stream;
  @override
  Stream<RealtimeStatus> get statusChanges => _status.stream;
  @override
  RealtimeStatus get status => _current;

  void _set(RealtimeStatus s) {
    if (_current == s) return;
    _current = s;
    if (!_status.isClosed) _status.add(s);
  }

  @override
  Future<void> connect() async {
    _sub ??= backend.events.listen((e) {
      if (!_events.isClosed) _events.add(e);
    });
    _start();
  }

  void _start() {
    _set(RealtimeStatus.connected);
    _timer?.cancel();
    if (!config.mockTicker) return;
    _timer = Timer.periodic(config.mockTickInterval, (_) {
      if (backend.simulateOffline) {
        _wasOffline = true;
        _set(RealtimeStatus.disconnected);
        return;
      }
      if (_wasOffline) {
        _wasOffline = false;
        _set(RealtimeStatus.connected);
        _events.add(const Resynced());
      }
      backend.tick();
    });
  }

  @override
  void pause() {
    _timer?.cancel();
    _set(RealtimeStatus.paused);
  }

  @override
  void resume() {
    if (_current != RealtimeStatus.paused) return;
    _start();
    _events.add(const Resynced());
  }

  @override
  Future<void> close() async {
    _timer?.cancel();
    await _sub?.cancel();
    _sub = null;
    _set(RealtimeStatus.idle);
  }
}
