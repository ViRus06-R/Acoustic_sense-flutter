import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../utils/log.dart';
import 'realtime_event.dart';

enum RealtimeStatus { idle, connecting, connected, disconnected, paused }

/// Real-time connection to the backend. The app never talks to the MQTT
/// broker or the nodes directly.
abstract class RealtimeChannel {
  Stream<RealtimeEvent> get events;
  Stream<RealtimeStatus> get statusChanges;
  RealtimeStatus get status;

  /// Connects with the given access token provider.
  Future<void> connect();

  /// Temporarily disconnect (app in background).
  void pause();

  /// Reconnect after [pause].
  void resume();

  Future<void> close();
}

/// Exponential backoff: 1 s, 2 s, 4 s ... capped at 30 s, with jitter.
Duration backoffDelay(int attempt, {math.Random? random}) {
  final base = math.min(30, math.pow(2, attempt).toInt());
  final jitter = (random ?? math.Random()).nextDouble() * 0.3 * base;
  return Duration(milliseconds: ((base + jitter) * 1000).round());
}

/// WebSocket implementation. Authenticates with `Authorization: Bearer`.
class WebSocketRealtimeChannel implements RealtimeChannel {
  WebSocketRealtimeChannel({required this.uri, required this.accessToken});

  final Uri uri;
  final String? Function() accessToken;

  final _events = StreamController<RealtimeEvent>.broadcast();
  final _status = StreamController<RealtimeStatus>.broadcast();
  RealtimeStatus _current = RealtimeStatus.idle;
  WebSocketChannel? _ws;
  StreamSubscription<dynamic>? _sub;
  Timer? _retry;
  int _attempt = 0;
  bool _wanted = false;
  bool _hadConnection = false;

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
    _wanted = true;
    await _open();
  }

  Future<void> _open() async {
    if (!_wanted) return;
    final token = accessToken();
    if (token == null) {
      _set(RealtimeStatus.disconnected);
      return;
    }
    _set(RealtimeStatus.connecting);
    try {
      final ws = IOWebSocketChannel.connect(
        uri,
        headers: {'Authorization': 'Bearer $token'},
        pingInterval: const Duration(seconds: 20),
        connectTimeout: const Duration(seconds: 10),
      );
      await ws.ready;
      _ws = ws;
      _attempt = 0;
      _set(RealtimeStatus.connected);
      if (_hadConnection) _events.add(const Resynced());
      _hadConnection = true;
      _sub = ws.stream.listen(
        _onMessage,
        onError: (Object e) => _scheduleReconnect(e),
        onDone: () => _scheduleReconnect(null),
        cancelOnError: true,
      );
    } catch (e) {
      _scheduleReconnect(e);
    }
  }

  void _onMessage(dynamic raw) {
    try {
      final m = jsonDecode(raw as String) as Map<String, dynamic>;
      final e = RealtimeEvent.parse(m);
      if (e != null) _events.add(e);
    } catch (e) {
      Log.w('bad realtime message', e);
    }
  }

  void _scheduleReconnect(Object? error) {
    _sub?.cancel();
    _sub = null;
    _ws = null;
    if (!_wanted) return;
    _set(RealtimeStatus.disconnected);
    final delay = backoffDelay(_attempt++);
    Log.d('realtime reconnect in ${delay.inSeconds}s');
    _retry?.cancel();
    _retry = Timer(delay, _open);
  }

  @override
  void pause() {
    _wanted = false;
    _retry?.cancel();
    _sub?.cancel();
    _ws?.sink.close();
    _ws = null;
    _set(RealtimeStatus.paused);
  }

  @override
  void resume() {
    if (_wanted) return;
    _wanted = true;
    _attempt = 0;
    _open();
  }

  @override
  Future<void> close() async {
    pause();
    _set(RealtimeStatus.idle);
    await _events.close();
    await _status.close();
  }
}
