import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/application/connectivity.dart';
import '../../../core/application/realtime.dart';
import '../../../core/application/site_scope.dart';
import '../../../core/application/sync.dart';
import '../../../core/models/models.dart';
import '../../../core/realtime/realtime_channel.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/misc_widgets.dart';
import '../../alerts/application/alerts_controller.dart';
import '../../auth/application/auth_controller.dart';
import '../../notifications/application/notifications_controller.dart';

const _tabs = [
  (
    icon: Icons.space_dashboard_outlined,
    active: Icons.space_dashboard_rounded,
    label: 'Dashboard',
    title: 'Dashboard',
  ),
  (
    icon: Icons.precision_manufacturing_outlined,
    active: Icons.precision_manufacturing,
    label: 'Machines',
    title: 'Machines',
  ),
  (
    icon: Icons.notifications_active_outlined,
    active: Icons.notifications_active,
    label: 'Alerts',
    title: 'Alerts',
  ),
  (
    icon: Icons.sensors_outlined,
    active: Icons.sensors,
    label: 'Nodes',
    title: 'Edge nodes',
  ),
  (
    icon: Icons.menu_rounded,
    active: Icons.menu_open_rounded,
    label: 'More',
    title: 'More',
  ),
];

class MainShell extends ConsumerWidget {
  const MainShell({super.key, required this.shell});
  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final openAlerts = ref.watch(openAlertsBadgeProvider);
    // Keep the site selection valid for the user's current access.
    ref.listen<AsyncValue<List<Site>>>(sitesProvider, (_, next) {
      final sites = next.value;
      if (sites != null) ref.read(siteScopeProvider.notifier).validate(sites);
    });
    final tab = _tabs[shell.currentIndex];
    return Scaffold(
      appBar: AppBar(
        titleSpacing: AppSpacing.lg,
        title: Text(tab.title, overflow: TextOverflow.ellipsis),
        actions: const [
          _SiteChip(),
          _Bell(),
          _AvatarButton(),
          SizedBox(width: AppSpacing.xs),
        ],
      ),
      body: Column(
        children: [
          const ConnectionBanner(),
          Expanded(child: shell),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: (i) =>
            shell.goBranch(i, initialLocation: i == shell.currentIndex),
        destinations: [
          for (var i = 0; i < _tabs.length; i++)
            NavigationDestination(
              icon: i == 2 && openAlerts > 0
                  ? Badge(
                      label: Text('$openAlerts'),
                      child: Icon(_tabs[i].icon),
                    )
                  : Icon(_tabs[i].icon),
              selectedIcon: i == 2 && openAlerts > 0
                  ? Badge(
                      label: Text('$openAlerts'),
                      child: Icon(_tabs[i].active),
                    )
                  : Icon(_tabs[i].active),
              label: _tabs[i].label,
              tooltip: i == 2 && openAlerts > 0
                  ? 'Alerts, $openAlerts open'
                  : _tabs[i].label,
            ),
        ],
      ),
    );
  }
}

/// Offline / live-updates-paused banner under the app bar.
class ConnectionBanner extends ConsumerWidget {
  const ConnectionBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final online = ref.watch(isOnlineProvider);
    final rt = ref.watch(realtimeStatusProvider);
    final last = ref.watch(lastSyncProvider);
    final pending = ref.watch(pendingSyncProvider);

    String? text;
    IconData icon = Icons.wifi_off_rounded;
    var bg = AppColors.offlineLight;
    var fg = AppColors.offlineDark;
    if (!online) {
      text = last == null
          ? 'Offline. Showing last saved data'
          : 'Offline. Showing last saved data (updated ${Fmt.time(last)})';
    } else if (rt == RealtimeStatus.disconnected) {
      text = 'Live updates paused. Reconnecting...';
      icon = Icons.sync_problem_rounded;
      bg = AppColors.warningLight;
      fg = AppColors.warningDark;
    }
    if (text == null && pending == 0) return const SizedBox.shrink();
    return Semantics(
      liveRegion: true,
      child: Material(
        color: text == null ? AppColors.warningLight : bg,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: 8,
          ),
          child: Row(
            children: [
              if (text != null) ...[
                Icon(icon, size: 18, color: fg),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(text, style: AppText.label.copyWith(color: fg)),
                ),
              ] else
                const Spacer(),
              if (pending > 0) ...[
                const SizedBox(width: AppSpacing.sm),
                PendingSyncChip(label: 'Pending sync · $pending'),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _SiteChip extends ConsumerWidget {
  const _SiteChip();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final label = ref.watch(siteScopeLabelProvider);
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.sizeOf(context).width * 0.34,
      ),
      child: Semantics(
        button: true,
        label: 'Site: $label. Change site',
        excludeSemantics: true,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadii.pill),
          onTap: () => showModalBottomSheet<void>(
            context: context,
            isScrollControlled: true,
            builder: (_) => const SiteSelectorSheet(),
          ),
          child: Container(
            constraints: const BoxConstraints(minHeight: 36),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0x1FFFFFFF),
              borderRadius: BorderRadius.circular(AppRadii.pill),
              border: Border.all(color: const Color(0x33FFFFFF)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.factory_outlined,
                  size: 16,
                  color: AppColors.white,
                ),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.label.copyWith(color: AppColors.white),
                  ),
                ),
                const Icon(
                  Icons.arrow_drop_down,
                  size: 18,
                  color: AppColors.white,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SiteSelectorSheet extends ConsumerWidget {
  const SiteSelectorSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sites = ref.watch(sitesProvider);
    final scope = ref.watch(siteScopeProvider);
    void pick(SiteScope s) {
      ref.read(siteScopeProvider.notifier).select(s);
      Navigator.pop(context);
    }

    Widget option(String title, SiteScope s, {bool indent = false}) {
      final selected = s == scope;
      return ListTile(
        contentPadding: EdgeInsets.only(
          left: indent ? 48 : AppSpacing.lg,
          right: AppSpacing.lg,
        ),
        title: Text(title, style: indent ? AppText.body : AppText.subtitle),
        trailing: selected
            ? const Icon(Icons.check, color: AppColors.tealDark)
            : null,
        selected: selected,
        onTap: () => pick(s),
      );
    }

    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.7,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.lg,
                0,
                AppSpacing.lg,
                AppSpacing.sm,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text('Choose site', style: AppText.title),
              ),
            ),
            Flexible(
              child: sites.when(
                loading: () => const Padding(
                  padding: EdgeInsets.all(AppSpacing.xl),
                  child: CircularProgressIndicator(),
                ),
                error: (e, _) => const Padding(
                  padding: EdgeInsets.all(AppSpacing.xl),
                  child: Text('Could not load sites.'),
                ),
                data: (list) => ListView(
                  shrinkWrap: true,
                  children: [
                    option('All sites', const SiteScope()),
                    for (final s in list) ...[
                      const Divider(height: 1),
                      option(s.name, SiteScope(siteId: s.id)),
                      for (final l in s.lines)
                        option(
                          l.name,
                          SiteScope(siteId: s.id, lineId: l.id),
                          indent: true,
                        ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Bell extends ConsumerWidget {
  const _Bell();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unread = ref.watch(unreadCountProvider);
    return IconButton(
      tooltip: unread > 0 ? 'Notifications, $unread unread' : 'Notifications',
      onPressed: () => context.push('/notifications'),
      icon: Badge(
        isLabelVisible: unread > 0,
        label: Text(unread > 99 ? '99+' : '$unread'),
        child: const Icon(Icons.notifications_none_rounded),
      ),
    );
  }
}

class _AvatarButton extends ConsumerWidget {
  const _AvatarButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    return IconButton(
      tooltip: 'My profile',
      onPressed: () => context.push('/profile'),
      icon: InitialsAvatar(user?.initials ?? '?', size: 30),
    );
  }
}
