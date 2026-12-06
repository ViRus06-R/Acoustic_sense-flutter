import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/misc_widgets.dart';
import '../application/auth_controller.dart';

/// Biometric unlock after the app has been in the background.
class LockScreen extends ConsumerStatefulWidget {
  const LockScreen({super.key});

  @override
  ConsumerState<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends ConsumerState<LockScreen> {
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _unlock());
  }

  Future<void> _unlock() async {
    final ok = await ref
        .read(biometricServiceProvider)
        .authenticate('Unlock Acoustic Sense');
    if (!mounted) return;
    if (ok) {
      ref.read(authControllerProvider.notifier).unlock();
    } else {
      setState(() => _failed = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final name = ref.watch(currentUserProvider)?.name ?? '';
    return Scaffold(
      backgroundColor: AppColors.navy,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const AppLogo(size: 72, light: true),
                const SizedBox(height: AppSpacing.xl),
                Text(
                  'Welcome back${name.isEmpty ? '' : ', ${name.split(' ').first}'}',
                  style: AppText.title.copyWith(color: AppColors.white),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  _failed
                      ? 'Unlock was cancelled or failed.'
                      : 'Confirm it is you to continue.',
                  style: AppText.muted.copyWith(color: const Color(0xFFB8C2D3)),
                ),
                const SizedBox(height: AppSpacing.xl),
                FilledButton.icon(
                  onPressed: _unlock,
                  icon: const Icon(Icons.fingerprint),
                  label: const Text('Unlock'),
                ),
                const SizedBox(height: AppSpacing.md),
                TextButton(
                  style: TextButton.styleFrom(foregroundColor: AppColors.white),
                  onPressed: () =>
                      ref.read(authControllerProvider.notifier).signOut(),
                  child: const Text('Sign out instead'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
