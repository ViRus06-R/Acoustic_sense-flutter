import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/auth_models.dart';
import '../../../core/providers.dart';
import '../../auth/application/auth_controller.dart';

final sessionsProvider = FutureProvider.autoDispose<List<ActiveSession>>(
  (ref) => ref.read(authRepositoryProvider).sessions(),
);

/// Biometric unlock preference (stored on this device only).
final biometricEnabledProvider = NotifierProvider<BiometricEnabled, bool>(
  BiometricEnabled.new,
);

class BiometricEnabled extends Notifier<bool> {
  static const key = 'security.biometric_unlock';

  @override
  bool build() => ref.read(keyValueStoreProvider).get(key) == '1';

  Future<void> set(bool v) async {
    state = v;
    await ref.read(keyValueStoreProvider).put(key, v ? '1' : '0');
  }
}

final profileActionsProvider = Provider<ProfileActions>(
  (ref) => ProfileActions(ref),
);

class ProfileActions {
  ProfileActions(this.ref);
  final Ref ref;

  Future<void> update(ProfileUpdate u) async {
    final user = await ref.read(authRepositoryProvider).updateProfile(u);
    ref.read(authControllerProvider.notifier).updateUser(user);
  }

  Future<void> changePassword(String current, String next) =>
      ref.read(authRepositoryProvider).changePassword(current, next);

  Future<void> revokeSession(String id) async {
    await ref.read(authRepositoryProvider).revokeSession(id);
    ref.invalidate(sessionsProvider);
  }

  Future<void> signOutEverywhere() async {
    await ref.read(authRepositoryProvider).revokeAllSessions();
    await ref.read(authControllerProvider.notifier).signOut();
  }
}
