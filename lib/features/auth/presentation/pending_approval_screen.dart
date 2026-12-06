import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/format.dart';
import '../application/auth_controller.dart';
import 'widgets/auth_widgets.dart';

class PendingApprovalScreen extends ConsumerWidget {
  const PendingApprovalScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(authControllerProvider);
    return AuthScaffold(
      children: [
        const AuthHeader(title: 'Waiting for approval'),
        const Icon(
          Icons.hourglass_top_rounded,
          size: 56,
          color: AppColors.warning,
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(
          '${s.pendingName == null ? 'Your' : '${s.pendingName}, your'} email is verified and your request is with an administrator. '
          'You will be able to sign in once it is approved.',
          style: AppText.body,
        ),
        if (s.pendingSubmittedAt != null) ...[
          const SizedBox(height: AppSpacing.md),
          Text(
            'Submitted ${Fmt.date(s.pendingSubmittedAt!)}',
            style: AppText.muted,
          ),
        ],
        const SizedBox(height: AppSpacing.xl),
        OutlinedButton(
          onPressed: () => ref.read(authControllerProvider.notifier).signOut(),
          child: const Text('Sign out'),
        ),
      ],
    );
  }
}
