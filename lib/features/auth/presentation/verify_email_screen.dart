import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/providers.dart';
import '../../../core/theme/app_theme.dart';
import 'widgets/auth_widgets.dart';

/// Opened by the deep link /verify-email?token=...
final _verifyProvider = FutureProvider.autoDispose.family<bool, String>((
  ref,
  token,
) async {
  if (token.isEmpty) return false;
  try {
    await ref.read(authRepositoryProvider).verifyEmail(token);
    return true;
  } catch (_) {
    return false;
  }
});

class VerifyEmailScreen extends ConsumerWidget {
  const VerifyEmailScreen({super.key, required this.token});
  final String token;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final result = ref.watch(_verifyProvider(token));
    return AuthScaffold(
      children: [
        const AuthHeader(title: 'Email verification'),
        ...result.when(
          loading: () => [
            const Center(child: CircularProgressIndicator()),
            const SizedBox(height: AppSpacing.lg),
            const Text('Verifying your email...', textAlign: TextAlign.center),
          ],
          error: (_, _) => _expired(context),
          data: (ok) => ok
              ? [
                  const Icon(
                    Icons.verified_outlined,
                    size: 56,
                    color: AppColors.success,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  const Text('Your email is verified.', style: AppText.title),
                  const SizedBox(height: AppSpacing.sm),
                  const Text(
                    'An administrator will review your request. You can sign in to check its status.',
                    style: AppText.body,
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  FilledButton(
                    onPressed: () => context.go('/sign-in'),
                    child: const Text('Go to sign in'),
                  ),
                ]
              : _expired(context),
        ),
      ],
    );
  }

  List<Widget> _expired(BuildContext context) => [
    const Icon(Icons.link_off_rounded, size: 56, color: AppColors.warning),
    const SizedBox(height: AppSpacing.lg),
    const Text('This link has expired', style: AppText.title),
    const SizedBox(height: AppSpacing.sm),
    const Text(
      'Verification links are valid for a limited time. Sign in or request access again to get a new link.',
      style: AppText.body,
    ),
    const SizedBox(height: AppSpacing.xl),
    FilledButton(
      onPressed: () => context.go('/sign-in'),
      child: const Text('Back to sign in'),
    ),
  ];
}
