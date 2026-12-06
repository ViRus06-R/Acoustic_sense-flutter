import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/application/site_scope.dart';
import '../../../core/domain/permissions.dart';
import '../../../core/models/models.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/security/secure_screen.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/format.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_messenger.dart';
import '../../../core/widgets/async_states.dart';
import '../../../core/widgets/dialogs.dart';
import '../../../core/widgets/misc_widgets.dart';
import '../../../core/widgets/status_pill.dart';
import '../../auth/application/auth_controller.dart';
import '../application/users_controller.dart';

class UsersScreen extends ConsumerStatefulWidget {
  const UsersScreen({super.key});

  @override
  ConsumerState<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends ConsumerState<UsersScreen> {
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final requests = ref.watch(accessRequestsProvider).value?.length ?? 0;
    return SecureScreen(
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Users'),
            actions: [
              IconButton(
                tooltip: 'Audit log',
                icon: const Icon(Icons.history_rounded),
                onPressed: () => context.push('/users/audit'),
              ),
            ],
            bottom: TabBar(
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              labelColor: AppColors.white,
              unselectedLabelColor: const Color(0xFFB8C2D3),
              indicatorColor: AppColors.teal,
              tabs: [
                const Tab(text: 'All'),
                Tab(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('Pending requests'),
                      if (requests > 0) ...[
                        const SizedBox(width: 6),
                        CountBadge(requests, color: AppColors.warning),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton.extended(
            heroTag: null,
            onPressed: () => showModalBottomSheet<void>(
              context: context,
              isScrollControlled: true,
              builder: (_) => const UserFormSheet(),
            ),
            icon: const Icon(Icons.person_add_alt_1),
            label: const Text('Add user'),
          ),
          body: TabBarView(
            children: [
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: TextField(
                      decoration: const InputDecoration(
                        hintText: 'Search by name or email',
                        prefixIcon: Icon(Icons.search),
                        isDense: true,
                      ),
                      onChanged: (v) {
                        _debounce?.cancel();
                        _debounce = Timer(
                          const Duration(milliseconds: 300),
                          () => ref.read(userSearchProvider.notifier).set(v),
                        );
                      },
                    ),
                  ),
                  const Expanded(child: _UserList()),
                ],
              ),
              const _RequestList(),
            ],
          ),
        ),
      ),
    );
  }
}

class _UserList extends ConsumerWidget {
  const _UserList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final users = ref.watch(usersProvider);
    final sites = ref.watch(sitesProvider).value ?? const <Site>[];
    String siteNames(AppUser u) => u.role == UserRole.admin
        ? 'All sites'
        : u.siteIds
              .map(
                (id) => sites.where((s) => s.id == id).firstOrNull?.name ?? id,
              )
              .join(', ');
    return Refreshable(
      onRefresh: () async => ref.invalidate(usersProvider),
      child: users.when(
        loading: () => const SkeletonList(itemHeight: 64),
        error: (e, _) => ScrollableFill(
          child: ErrorState(
            error: e,
            onRetry: () => ref.invalidate(usersProvider),
          ),
        ),
        data: (list) => list.isEmpty
            ? const ScrollableFill(
                child: EmptyState(
                  icon: Icons.person_search_outlined,
                  title: 'No users found',
                  message: 'Try a different name or email.',
                ),
              )
            : ListView.separated(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  0,
                  AppSpacing.lg,
                  96,
                ),
                itemCount: list.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(height: AppSpacing.sm),
                itemBuilder: (_, i) {
                  final u = list[i];
                  return AppCard(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    onTap: () => showModalBottomSheet<void>(
                      context: context,
                      isScrollControlled: true,
                      builder: (_) => _UserActionsSheet(user: u),
                    ),
                    child: Row(
                      children: [
                        InitialsAvatar(u.initials),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(u.name, style: AppText.subtitle),
                              const SizedBox(height: 4),
                              Wrap(
                                spacing: 6,
                                runSpacing: 4,
                                children: [
                                  RoleChip(u.role),
                                  StatusPill.user(u.status),
                                  if (u.locked)
                                    const StatusPill(
                                      label: 'Locked',
                                      tone: Tone.danger,
                                      icon: Icons.lock_outline,
                                    ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(siteNames(u), style: AppText.caption),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
      ),
    );
  }
}

class _UserActionsSheet extends ConsumerWidget {
  const _UserActionsSheet({required this.user});
  final AppUser user;

  Future<void> _do(
    BuildContext context,
    Future<void> Function() f,
    String ok,
  ) async {
    try {
      await f();
      showAppMessage(ok, tone: Tone.success);
      if (context.mounted) Navigator.pop(context);
    } catch (e) {
      showAppMessage(ApiException.from(e).message, tone: Tone.danger);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(currentUserProvider)!;
    final all = ref.watch(allUsersProvider).value ?? const <AppUser>[];
    final actions = ref.read(userActionsProvider);
    final disableBlock = userActionBlockReason(
      actor: me,
      target: user,
      allUsers: all,
      action: UserAction.disable,
    );
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          0,
          AppSpacing.lg,
          AppSpacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                InitialsAvatar(user.initials, size: 44),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(user.name, style: AppText.title),
                      Text(user.email, style: AppText.muted),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            ListTile(
              leading: const Icon(Icons.edit_outlined),
              title: const Text('Edit role, sites and details'),
              onTap: () {
                Navigator.pop(context);
                showModalBottomSheet<void>(
                  context: context,
                  isScrollControlled: true,
                  builder: (_) => UserFormSheet(user: user),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.mail_outline),
              title: const Text('Send password reset link'),
              onTap: () => _do(
                context,
                () => actions.sendReset(user.id),
                'Password reset link sent to ${user.name}.',
              ),
            ),
            if (user.locked)
              ListTile(
                leading: const Icon(Icons.lock_open_outlined),
                title: const Text('Unlock account'),
                onTap: () => _do(
                  context,
                  () => actions.unlock(user.id),
                  '${user.name} unlocked.',
                ),
              ),
            if (user.status == UserStatus.disabled)
              ListTile(
                leading: const Icon(Icons.check_circle_outline),
                title: const Text('Enable account'),
                onTap: () => _do(
                  context,
                  () => actions.setEnabled(user.id, true),
                  '${user.name} enabled.',
                ),
              )
            else if (user.status == UserStatus.active)
              ListTile(
                enabled: disableBlock == null,
                leading: const Icon(Icons.block, color: AppColors.danger),
                title: const Text('Disable account'),
                subtitle: disableBlock == null ? null : Text(disableBlock),
                onTap: () async {
                  final ok = await confirmDialog(
                    context,
                    title: 'Disable ${user.name}?',
                    message: 'They are signed out everywhere and can no longer sign in.',
                    confirmLabel: 'Disable',
                    destructive: true,
                  );
                  if (ok && context.mounted) {
                    await _do(
                      context,
                      () => actions.setEnabled(user.id, false),
                      '${user.name} disabled.',
                    );
                  }
                },
              ),
          ],
        ),
      ),
    );
  }
}

/// Add (user == null) or edit a user.
class UserFormSheet extends ConsumerStatefulWidget {
  const UserFormSheet({super.key, this.user});
  final AppUser? user;

  @override
  ConsumerState<UserFormSheet> createState() => _UserFormSheetState();
}

class _UserFormSheetState extends ConsumerState<UserFormSheet> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.user?.name);
  late final _email = TextEditingController(text: widget.user?.email);
  late final _phone = TextEditingController(text: widget.user?.phone);
  late UserRole _role = widget.user?.role ?? UserRole.viewer;
  late NotifyVia _notify = widget.user?.notifyVia ?? NotifyVia.push;
  late final Set<String> _sites = {...?widget.user?.siteIds};
  Map<String, String> _errors = {};
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() {
      _errors = {};
      _error = null;
    });
    if (!(_form.currentState?.validate() ?? false)) return;
    if (_role != UserRole.admin && _sites.isEmpty) {
      setState(() => _error = 'Choose at least one site.');
      return;
    }
    final me = ref.read(currentUserProvider)!;
    final all = ref.read(allUsersProvider).value ?? const <AppUser>[];
    if (widget.user != null) {
      final block = userActionBlockReason(
        actor: me,
        target: widget.user!,
        allUsers: all,
        action: UserAction.changeRole,
        newRole: _role,
      );
      if (block != null) {
        setState(() => _error = block);
        return;
      }
    }
    setState(() => _busy = true);
    final draft = UserDraft(
      name: _name.text.trim(),
      email: _email.text.trim(),
      role: _role,
      siteIds: _sites.toList(),
      notifyVia: _notify,
      phone: _phone.text.trim().isEmpty ? null : _phone.text.trim(),
    );
    try {
      final actions = ref.read(userActionsProvider);
      if (widget.user == null) {
        await actions.create(draft);
        showAppMessage(
          'User added. A set-password link was sent to ${draft.email}.',
          tone: Tone.success,
        );
      } else {
        await actions.update(widget.user!.id, draft);
        showAppMessage('User updated.', tone: Tone.success);
      }
      if (mounted) Navigator.pop(context);
    } catch (e) {
      final err = ApiException.from(e);
      setState(() {
        _errors = err.fieldErrors;
        _error = err.fieldErrors.isEmpty ? err.message : null;
      });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final sites = ref.watch(sitesProvider).value ?? const <Site>[];
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            0,
            AppSpacing.xl,
            AppSpacing.xl,
          ),
          child: Form(
            key: _form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  widget.user == null
                      ? 'Add user'
                      : 'Edit ${widget.user!.name}',
                  style: AppText.title,
                ),
                const SizedBox(height: AppSpacing.lg),
                TextFormField(
                  controller: _name,
                  decoration: InputDecoration(
                    labelText: 'Full name',
                    errorText: _errors['name'],
                  ),
                  validator: Validators.name,
                ),
                const SizedBox(height: AppSpacing.lg),
                TextFormField(
                  controller: _email,
                  enabled: widget.user == null,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: 'Work email',
                    errorText: _errors['email'],
                  ),
                  validator: Validators.email,
                ),
                const SizedBox(height: AppSpacing.lg),
                TextFormField(
                  controller: _phone,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    labelText: 'Phone (optional)',
                    errorText: _errors['phone'],
                  ),
                  validator: Validators.phone,
                ),
                const SizedBox(height: AppSpacing.lg),
                RoleAndSitesFields(
                  role: _role,
                  sites: _sites,
                  notifyVia: _notify,
                  allSites: sites,
                  roleError: _errors['role'],
                  onRole: (r) => setState(() => _role = r),
                  onNotify: (n) => setState(() => _notify = n),
                  onToggleSite: (id) => setState(
                    () => _sites.contains(id)
                        ? _sites.remove(id)
                        : _sites.add(id),
                  ),
                ),
                if (_error != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  ErrorBox(_error!),
                ],
                const SizedBox(height: AppSpacing.lg),
                FilledButton(
                  onPressed: _busy ? null : _save,
                  child: Text(
                    widget.user == null ? 'Add user' : 'Save changes',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Role, site access and notify-via fields (user form and approval sheet).
class RoleAndSitesFields extends StatelessWidget {
  const RoleAndSitesFields({
    super.key,
    required this.role,
    required this.sites,
    required this.notifyVia,
    required this.allSites,
    required this.onRole,
    required this.onNotify,
    required this.onToggleSite,
    this.roleError,
  });

  final UserRole role;
  final Set<String> sites;
  final NotifyVia notifyVia;
  final List<Site> allSites;
  final ValueChanged<UserRole> onRole;
  final ValueChanged<NotifyVia> onNotify;
  final ValueChanged<String> onToggleSite;
  final String? roleError;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      DropdownButtonFormField<UserRole>(
        isExpanded: true,
        initialValue: role,
        decoration: InputDecoration(labelText: 'Role', errorText: roleError),
        items: [
          for (final r in UserRole.values)
            DropdownMenuItem(value: r, child: Text(r.label)),
        ],
        onChanged: (v) => v == null ? null : onRole(v),
      ),
      const SizedBox(height: AppSpacing.lg),
      Text(
        role == UserRole.admin ? 'Sites (admins see every site)' : 'Sites',
        style: AppText.subtitle,
      ),
      const SizedBox(height: AppSpacing.sm),
      Wrap(
        spacing: AppSpacing.sm,
        runSpacing: AppSpacing.sm,
        children: [
          for (final s in allSites)
            FilterChip(
              label: Text(s.name),
              selected: role == UserRole.admin || sites.contains(s.id),
              onSelected: role == UserRole.admin
                  ? null
                  : (_) => onToggleSite(s.id),
            ),
        ],
      ),
      const SizedBox(height: AppSpacing.lg),
      DropdownButtonFormField<NotifyVia>(
        isExpanded: true,
        initialValue: notifyVia,
        decoration: const InputDecoration(labelText: 'Notify via'),
        items: [
          for (final n in NotifyVia.values)
            DropdownMenuItem(value: n, child: Text(n.label)),
        ],
        onChanged: (v) => v == null ? null : onNotify(v),
      ),
    ],
  );
}

class _RequestList extends ConsumerWidget {
  const _RequestList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reqs = ref.watch(accessRequestsProvider);
    final sites = ref.watch(sitesProvider).value ?? const <Site>[];
    return Refreshable(
      onRefresh: () async => ref.invalidate(accessRequestsProvider),
      child: reqs.when(
        loading: () => const SkeletonList(itemHeight: 100),
        error: (e, _) => ScrollableFill(
          child: ErrorState(
            error: e,
            onRetry: () => ref.invalidate(accessRequestsProvider),
          ),
        ),
        data: (list) => list.isEmpty
            ? const ScrollableFill(
                child: EmptyState(
                  icon: Icons.how_to_reg_outlined,
                  title: 'No pending requests',
                  message: 'New access requests appear here for approval.',
                ),
              )
            : ListView.separated(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(AppSpacing.lg),
                itemCount: list.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(height: AppSpacing.md),
                itemBuilder: (_, i) {
                  final u = list[i];
                  final wanted = u.requestedSiteIds
                      .map(
                        (id) =>
                            sites.where((s) => s.id == id).firstOrNull?.name ??
                            id,
                      )
                      .join(', ');
                  return AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            InitialsAvatar(u.initials),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(u.name, style: AppText.subtitle),
                                  Text(u.email, style: AppText.caption),
                                ],
                              ),
                            ),
                            if (u.createdAt != null)
                              Text(
                                Fmt.relative(u.createdAt!),
                                style: AppText.caption,
                              ),
                          ],
                        ),
                        if (wanted.isNotEmpty) ...[
                          const SizedBox(height: AppSpacing.sm),
                          Text('Requested: $wanted', style: AppText.muted),
                        ],
                        if (u.requestReason != null) ...[
                          const SizedBox(height: AppSpacing.sm),
                          Text('"${u.requestReason}"', style: AppText.body),
                        ],
                        const SizedBox(height: AppSpacing.md),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: AppColors.dangerDark,
                                ),
                                onPressed: () => _reject(context, ref, u),
                                child: const Text('Reject'),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: FilledButton(
                                onPressed: () => showModalBottomSheet<void>(
                                  context: context,
                                  isScrollControlled: true,
                                  builder: (_) => _ApproveSheet(user: u),
                                ),
                                child: const Text('Approve'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
      ),
    );
  }

  Future<void> _reject(BuildContext context, WidgetRef ref, AppUser u) async {
    final reason = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Reject ${u.name}?', style: AppText.title),
        content: TextField(
          controller: reason,
          maxLength: 300,
          maxLines: 3,
          decoration: const InputDecoration(labelText: 'Reason (optional)'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.danger),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Reject'),
          ),
        ],
      ),
    );
    final text = reason.text.trim();
    reason.dispose();
    if (ok != true) return;
    try {
      await ref
          .read(userActionsProvider)
          .reject(u.id, text.isEmpty ? null : text);
      showAppMessage('Request from ${u.name} rejected.');
    } catch (e) {
      showAppMessage(ApiException.from(e).message, tone: Tone.danger);
    }
  }
}

class _ApproveSheet extends ConsumerStatefulWidget {
  const _ApproveSheet({required this.user});
  final AppUser user;

  @override
  ConsumerState<_ApproveSheet> createState() => _ApproveSheetState();
}

class _ApproveSheetState extends ConsumerState<_ApproveSheet> {
  UserRole _role = UserRole.viewer;
  NotifyVia _notify = NotifyVia.push;
  late final Set<String> _sites = {...widget.user.requestedSiteIds};
  String? _error;
  bool _busy = false;

  Future<void> _approve() async {
    if (_role != UserRole.admin && _sites.isEmpty) {
      setState(() => _error = 'Choose at least one site.');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref
          .read(userActionsProvider)
          .approve(
            widget.user.id,
            role: _role,
            siteIds: _sites.toList(),
            notifyVia: _notify,
          );
      showAppMessage(
        '${widget.user.name} approved as ${_role.label}.',
        tone: Tone.success,
      );
      if (mounted) Navigator.pop(context);
    } catch (e) {
      final err = ApiException.from(e);
      setState(
        () => _error = err.fieldErrors.values.firstOrNull ?? err.message,
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final sites = ref.watch(sitesProvider).value ?? const <Site>[];
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl,
          0,
          AppSpacing.xl,
          AppSpacing.xl,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Approve ${widget.user.name}', style: AppText.title),
            const SizedBox(height: AppSpacing.lg),
            RoleAndSitesFields(
              role: _role,
              sites: _sites,
              notifyVia: _notify,
              allSites: sites,
              onRole: (r) => setState(() => _role = r),
              onNotify: (n) => setState(() => _notify = n),
              onToggleSite: (id) => setState(
                () => _sites.contains(id) ? _sites.remove(id) : _sites.add(id),
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: AppSpacing.md),
              ErrorBox(_error!),
            ],
            const SizedBox(height: AppSpacing.lg),
            FilledButton(
              onPressed: _busy ? null : _approve,
              child: const Text('Approve access'),
            ),
          ],
        ),
      ),
    );
  }
}
