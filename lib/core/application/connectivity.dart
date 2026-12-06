import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers.dart';

/// Raw device connectivity. Overridden in tests.
final deviceConnectivityProvider = StreamProvider<bool>((ref) async* {
  final c = Connectivity();
  bool online(List<ConnectivityResult> r) =>
      r.any((x) => x != ConnectivityResult.none);
  try {
    yield online(await c.checkConnectivity());
  } catch (_) {
    yield true;
  }
  yield* c.onConnectivityChanged.map(online);
});

/// Demo switch (MOCK mode only): pretend the network is down.
final simulateOfflineProvider = NotifierProvider<SimulateOffline, bool>(
  SimulateOffline.new,
);

class SimulateOffline extends Notifier<bool> {
  @override
  bool build() => false;

  void set(bool value) {
    if (ref.read(appConfigProvider).isMock) {
      ref.read(mockBackendProvider).simulateOffline = value;
    }
    state = value;
  }
}

/// True when the app believes it can reach the backend.
final isOnlineProvider = Provider<bool>((ref) {
  final device = ref.watch(deviceConnectivityProvider).value ?? true;
  return device && !ref.watch(simulateOfflineProvider);
});
