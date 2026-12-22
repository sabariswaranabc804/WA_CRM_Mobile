import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/core/services/app_version_service.dart';
import 'package:wa_crm_mobile/features/crm/crm_hub_screen.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_navigator.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/theme/theme_controller.dart';
import 'package:wa_crm_mobile/core/utils/formatters.dart';
import 'package:wa_crm_mobile/features/auth/presentation/controllers/auth_controller.dart';
import 'package:wa_crm_mobile/features/auth/presentation/screens/login_screen.dart';
import 'package:wa_crm_mobile/features/segments/presentation/screens/segments_screen.dart';
import 'package:wa_crm_mobile/features/settings/presentation/controllers/settings_controller.dart';
import 'package:wa_crm_mobile/features/settings/presentation/screens/change_password_sheet.dart';
import 'package:wa_crm_mobile/features/settings/presentation/screens/channels_screen.dart';
import 'package:wa_crm_mobile/features/settings/presentation/screens/notifications_screen.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _signingOut = false;

  Future<void> _confirmAndSignOut() async {
    if (_signingOut) return;
    final state = ref.read(settingsControllerProvider);
    final email = state.user?.email ?? '';
    final workspace = state.tenant?.name ?? '';

    final confirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
        ),
        icon: Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: AppColors.danger50,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.logout_rounded,
            color: AppColors.danger,
            size: 26,
          ),
        ),
        title: const Text(
          'Sign Out of Bulk Chat?',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'You will stop receiving live chat notifications until you sign back in.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13.5, height: 1.4),
            ),
            if (email.isNotEmpty || workspace.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.md),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: Theme.of(ctx).colorScheme.surfaceContainerHighest
                      .withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Column(
                  children: [
                    if (workspace.isNotEmpty)
                      Text(
                        workspace,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 13.5,
                        ),
                      ),
                    if (email.isNotEmpty)
                      Text(
                        email,
                        style: TextStyle(
                          fontSize: 12.5,
                          color: AppColors.subtitle(ctx),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ],
        ),
        actionsPadding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          0,
          AppSpacing.lg,
          AppSpacing.lg,
        ),
        actions: [
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.of(ctx).pop(false),
                  child: const Text('Cancel'),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.danger,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () => Navigator.of(ctx).pop(true),
                  child: const Text('Sign Out'),
                ),
              ),
            ],
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    final authNotifier = ref.read(authControllerProvider.notifier);
    final rootNavigator =
        appNavigatorKey.currentState ??
        Navigator.of(context, rootNavigator: true);

    setState(() => _signingOut = true);
    try {
      await authNotifier.signOut();
    } catch (_) {
      // Sign out already cleared local tokens cleanly; still exit to Login.
    } finally {
      if (mounted) setState(() => _signingOut = false);
    }

    rootNavigator.pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }

  bool _deletingAccount = false;
  bool _checkingUpdate = false;

  Future<void> _checkForUpdates() async {
    if (_checkingUpdate) return;
    setState(() => _checkingUpdate = true);
    try {
      final info = await AppVersionService.checkForUpdate();
      if (!mounted) return;
      if (info != null) {
        await showAppUpdateDialog(context, info: info);
      } else {
        showAppSnack(context, "You're on the latest version");
      }
    } finally {
      if (mounted) setState(() => _checkingUpdate = false);
    }
  }

  Future<void> _confirmAndDeleteAccount() async {
    if (_deletingAccount || _signingOut) return;

    final s = ref.read(settingsControllerProvider);
    final tenantName = s.tenant?.name.trim().isNotEmpty == true
        ? s.tenant!.name.trim()
        : 'your workspace';
    final tenantSlug = s.tenant?.slug.trim() ?? '';
    final isGoogle =
        (s.user?.authProvider ?? '').toLowerCase() == 'google';

    final creds = await showDialog<({String confirmSlug, String? password})>(
      context: context,
      barrierDismissible: true,
      builder: (_) => _DeleteBusinessAccountDialog(
        tenantName: tenantName,
        tenantSlug: tenantSlug,
        isGoogleAccount: isGoogle,
      ),
    );

    if (creds == null || !mounted) return;

    final authNotifier = ref.read(authControllerProvider.notifier);
    final rootNavigator =
        appNavigatorKey.currentState ??
        Navigator.of(context, rootNavigator: true);

    setState(() => _deletingAccount = true);
    try {
      await ref.read(settingsControllerProvider.notifier).deleteAccount(
            confirmSlug: creds.confirmSlug,
            password: creds.password,
          );
      await authNotifier.signOut();
      if (!mounted) return;
      rootNavigator.pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const LoginScreen()),
        (_) => false,
      );
    } catch (e) {
      if (!mounted) return;
      final msg = apiErrorMessage(e);
      showAppSnack(context, 'Failed to delete account: $msg', isError: true);
    } finally {
      if (mounted) setState(() => _deletingAccount = false);
    }
  }

  void _showAboutDialog(BuildContext context, SettingsState state) {
    final host = Uri.tryParse(ApiEndpoints.baseUrl)?.host ?? ApiEndpoints.baseUrl;
    final accent = AppColors.accent(context);
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
        ),
        title: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Icon(Icons.chat_rounded, color: accent),
            ),
            const SizedBox(width: AppSpacing.md),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppBrand.name,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
                Text(
                  'Version 1.0.0 (Build 1)',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              AppBrand.tagline,
              style: TextStyle(fontSize: 13.5, height: 1.4),
            ),
            const SizedBox(height: AppSpacing.md),
            _AboutRow('Server', host),
            if (state.tenant != null)
              _AboutRow('Workspace', '${state.tenant!.name} (${state.tenant!.slug})'),
            if (state.tenant != null)
              _AboutRow('Timezone', state.tenant!.timezone),
            _AboutRow('Connected Channels', '${state.channels.length}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(settingsControllerProvider);
    final themeMode = ref.watch(themeControllerProvider);
    final user = state.user;
    final tenant = state.tenant;
    final subtitleColor = AppColors.subtitle(context);
    final accent = AppColors.accent(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final connectedCount = state.channels.where((c) => c.isConnected).length;
    final lastLogin = user?.lastLoginAt != null
        ? fullDateTime(DateTime.tryParse(user!.lastLoginAt!)?.toLocal())
        : null;

    return Scaffold(
      backgroundColor: AppColors.background(context),
      appBar: AppBar(
        backgroundColor: AppColors.surface(context),
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text(
          'Settings',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: accent,
            letterSpacing: -0.3,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Sync workspace',
            icon: Icon(
              Icons.sync_rounded,
              color: isDark ? AppColors.neutral200 : AppColors.slate700,
            ),
            onPressed: () =>
                ref.read(settingsControllerProvider.notifier).loadSettings(),
          ),
          const SizedBox(width: AppSpacing.xs),
        ],
      ),
      body: RefreshIndicator(
        color: accent,
        onRefresh: () =>
            ref.read(settingsControllerProvider.notifier).loadSettings(),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.md,
            AppSpacing.lg,
            AppSpacing.xxl,
          ),
          children: [
            // 1. Live User Profile Card
            AppCard(
              margin: EdgeInsets.zero,
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      AppAvatar(
                        name: user?.name ?? 'User',
                        id: int.tryParse(user?.id ?? '0') ?? 0,
                        radius: 28,
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user?.name ??
                                  (state.isLoading
                                      ? 'Loading profile...'
                                      : 'Signed in user'),
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            if ((user?.email ?? '').isNotEmpty) ...[
                              const SizedBox(height: 2),
                              Text(
                                user!.email,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: subtitleColor,
                                ),
                              ),
                            ],
                            if (user != null && user.roles.isNotEmpty) ...[
                              const SizedBox(height: 6),
                              Wrap(
                                spacing: 4,
                                runSpacing: 4,
                                children: user.roles
                                    .map((r) => AppBadge(label: r.toUpperCase()))
                                    .toList(),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                  if (tenant != null || lastLogin != null) ...[
                    const Divider(height: 24),
                    if (tenant != null) ...[
                      Row(
                        children: [
                          Icon(Icons.business_rounded, size: 17, color: accent),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              tenant.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          AppBadge.status(tenant.status),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Workspace: @${tenant.slug} • ${tenant.timezone}',
                        style: TextStyle(fontSize: 12, color: subtitleColor),
                      ),
                    ],
                    if (lastLogin != null && lastLogin.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        'Last login: $lastLogin',
                        style: TextStyle(fontSize: 11.5, color: subtitleColor),
                      ),
                    ],
                  ],
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // 2. Workspace Management
            const _SectionHeader(title: 'Workspace'),
            const SizedBox(height: AppSpacing.xs),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(
                      Icons.notifications_outlined,
                      color: AppColors.info,
                    ),
                    title: const Text('Notifications'),
                    subtitle: Text(
                      state.unreadCount > 0
                          ? '${state.unreadCount} unread'
                          : 'All caught up',
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (state.unreadCount > 0)
                          AppCountBadge(count: state.unreadCount),
                        const SizedBox(width: 4),
                        const Icon(Icons.chevron_right, size: 20),
                      ],
                    ),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const NotificationsScreen(),
                        ),
                      );
                    },
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.hub_outlined, color: accent),
                    title: const Text('WhatsApp Channels'),
                    subtitle: Text(
                      '$connectedCount connected (${state.channels.length} total)',
                    ),
                    trailing: const Icon(Icons.chevron_right, size: 20),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const ChannelsScreen()),
                      );
                    },
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(
                      Icons.groups_outlined,
                      color: AppColors.secondary,
                    ),
                    title: const Text('Audience Segments'),
                    subtitle: const Text('Manage static & dynamic lists'),
                    trailing: const Icon(Icons.chevron_right, size: 20),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const SegmentsScreen()),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // 3. Appearance (System / Light / Dark)
            const _SectionHeader(title: 'Appearance'),
            const SizedBox(height: AppSpacing.xs),
            AppCard(
              margin: EdgeInsets.zero,
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.palette_outlined, color: accent, size: 20),
                      const SizedBox(width: AppSpacing.sm),
                      const Text(
                        'Theme Mode',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14.5,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<ThemeMode>(
                      segments: const [
                        ButtonSegment(
                          value: ThemeMode.system,
                          icon: Icon(Icons.brightness_auto_rounded, size: 17),
                          label: Text('System'),
                        ),
                        ButtonSegment(
                          value: ThemeMode.light,
                          icon: Icon(Icons.light_mode_rounded, size: 17),
                          label: Text('Light'),
                        ),
                        ButtonSegment(
                          value: ThemeMode.dark,
                          icon: Icon(Icons.dark_mode_rounded, size: 17),
                          label: Text('Dark'),
                        ),
                      ],
                      selected: {themeMode},
                      onSelectionChanged: (set) {
                        ref
                            .read(themeControllerProvider.notifier)
                            .setThemeMode(set.first);
                      },
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // 4. Security & About
            const _SectionHeader(title: 'Security & About'),
            const SizedBox(height: AppSpacing.xs),
            Card(
              child: Column(
                children: [
                  // ListTile(
                  //   leading: Icon(
                  //     Icons.hub_outlined,
                  //     color: AppColors.accent(context),
                  //   ),
                  //   title: const Text('CRM Workspace'),
                  //   subtitle: const Text('Dashboard, Leads, Deals & more'),
                  //   trailing: const Icon(Icons.chevron_right, size: 20),
                  //   onTap: () {
                  //     Navigator.of(context).push(
                  //       MaterialPageRoute(
                  //         builder: (_) => const CrmHubScreen(),
                  //       ),
                  //     );
                  //   },
                  // ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(
                      Icons.lock_outline_rounded,
                      color: AppColors.warning,
                    ),
                    title: const Text('Change Password'),
                    trailing: const Icon(Icons.chevron_right, size: 20),
                    onTap: () {
                      showModalBottomSheet<void>(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (_) => const ChangePasswordSheet(),
                      );
                    },
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: Icon(
                      Icons.info_outline_rounded,
                      color: AppColors.subtitle(context),
                    ),
                    title: const Text('About Bulk Chat'),
                    subtitle: Text(
                      ref.watch(packageInfoProvider).when(
                            data: (info) =>
                                'Version ${info.version} (${info.buildNumber}) • Workspace & Server Info',
                            loading: () => 'Workspace & Server Info',
                            error: (_, _) => 'Workspace & Server Info',
                          ),
                    ),
                    trailing: const Icon(Icons.chevron_right, size: 20),
                    onTap: () => _showAboutDialog(context, state),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: Icon(
                      Icons.system_update_rounded,
                      color: AppColors.accent(context),
                    ),
                    title: const Text('Check for Updates'),
                    trailing: _checkingUpdate
                        ? AppLoader.inline(size: 16)
                        : const Icon(Icons.chevron_right, size: 20),
                    onTap: _checkingUpdate ? null : _checkForUpdates,
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // 5. Sign Out
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.danger,
                  side: const BorderSide(color: AppColors.danger),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                ),
                icon: _signingOut
                    ? AppLoader.inline(size: 18, color: AppColors.danger)
                    : const Icon(Icons.logout_rounded),
                label: Text(
                  _signingOut ? 'Signing Out...' : 'Sign Out',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                onPressed: _signingOut || _deletingAccount
                    ? null
                    : _confirmAndSignOut,
              ),
            ),
            // 6. Delete Business Account (Admin / Super Admin only)
            if ((state.user?.roles ?? const []).any((r) {
              final role = r.toLowerCase();
              return role == 'admin' || role == 'super_admin';
            })) ...[
              const SizedBox(height: AppSpacing.md),
              SizedBox(
                width: double.infinity,
                child: TextButton.icon(
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.danger,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  icon: _deletingAccount
                      ? AppLoader.inline(size: 16, color: AppColors.danger)
                      : const Icon(Icons.delete_outline_rounded, size: 20),
                  label: Text(
                    _deletingAccount
                        ? 'Deleting Account...'
                        : 'Delete business account',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  onPressed: _deletingAccount || _signingOut
                      ? null
                      : _confirmAndDeleteAccount,
                ),
              ),
            ],
            const SizedBox(height: AppSpacing.md),
            ref.watch(packageInfoProvider).when(
                  data: (info) => Center(
                    child: Text(
                      'BulkChat360 • v${info.version} (${info.buildNumber})',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.subtitle(context),
                      ),
                    ),
                  ),
                  loading: () => const SizedBox.shrink(),
                  error: (_, _) => const SizedBox.shrink(),
                ),
          ],
        ),
      ),
    );
  }
}

class _DeleteBusinessAccountDialog extends StatefulWidget {
  final String tenantName;
  final String tenantSlug;
  final bool isGoogleAccount;

  const _DeleteBusinessAccountDialog({
    required this.tenantName,
    required this.tenantSlug,
    required this.isGoogleAccount,
  });

  @override
  State<_DeleteBusinessAccountDialog> createState() =>
      _DeleteBusinessAccountDialogState();
}

class _DeleteBusinessAccountDialogState
    extends State<_DeleteBusinessAccountDialog> {
  final TextEditingController _slugController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _slugController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  bool get _canConfirm {
    final slugMatches = widget.tenantSlug.isEmpty
        ? _slugController.text.trim().isNotEmpty
        : _slugController.text.trim() == widget.tenantSlug;
    final passwordOk = widget.isGoogleAccount ||
        _passwordController.text.isNotEmpty;
    return slugMatches && passwordOk;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      title: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.danger50,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.warning_amber_rounded,
              color: AppColors.danger,
              size: 22,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Delete business account?',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 4),
                Text(
                  'This permanently deletes ${widget.tenantName} and every member. This action cannot be undone.',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.normal,
                    color: AppColors.subtitle(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.tenantSlug.isNotEmpty
                ? 'Type the workspace slug "${widget.tenantSlug}" to confirm'
                : 'Type the workspace slug to confirm',
            style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          TextField(
            controller: _slugController,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: widget.tenantSlug.isNotEmpty
                  ? widget.tenantSlug
                  : 'workspace-slug',
              isDense: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          const Text(
            'Current password',
            style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          TextField(
            controller: _passwordController,
            obscureText: true,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              isDense: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Leave blank only if you sign in with Google.',
            style: TextStyle(
              fontSize: 11.5,
              color: AppColors.subtitle(context),
            ),
          ),
        ],
      ),
      actions: [
        OutlinedButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.danger,
            foregroundColor: Colors.white,
          ),
          onPressed: _canConfirm
              ? () => Navigator.of(context).pop((
                    confirmSlug: _slugController.text.trim(),
                    password: _passwordController.text.isEmpty
                        ? null
                        : _passwordController.text,
                  ))
              : null,
          child: const Text('Permanently delete'),
        ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.6,
          color: AppColors.subtitle(context),
        ),
      ),
    );
  }
}

class _AboutRow extends StatelessWidget {
  final String label;
  final String value;
  const _AboutRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 12.5, color: AppColors.subtitle(context)),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
