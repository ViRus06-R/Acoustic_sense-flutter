import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/domain/permissions.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/status_pill.dart';
import '../../auth/application/auth_controller.dart';
import '../../notifications/application/notifications_controller.dart';

class MoreScreen extends ConsumerWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final perms = Permissions(ref.watch(currentUserProvider));
    final unread = ref.watch(unreadCountProvider);
    Widget tile(
      IconData icon,
      String title,
      String route, {
      Widget? trailing,
    }) => ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: trailing ?? const Icon(Icons.chevron_right),
      onTap: () => context.push(route),
    );
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              tile(Icons.insights_outlined, 'Reports', '/reports'),
              tile(
                Icons.notifications_outlined,
                'Notifications',
                '/notifications',
                trailing: unread > 0 ? CountBadge(unread) : null,
              ),
              if (perms.canManageUsers)
                tile(Icons.group_outlined, 'Users', '/users'),
              if (perms.canManageSettings)
                tile(Icons.settings_outlined, 'Settings', '/settings'),
              tile(Icons.person_outline, 'My profile', '/profile'),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        AppCard(
          padding: EdgeInsets.zero,
          child: ListTile(
            leading: const Icon(Icons.logout, color: AppColors.dangerDark),
            title: Text(
              'Sign out',
              style: AppText.subtitle.copyWith(color: AppColors.dangerDark),
            ),
            onTap: () => ref.read(authControllerProvider.notifier).signOut(),
          ),
        ),
      ],
    );
  }
}
