import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/auth/permission_guard.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/network/realtime_service.dart';
import 'package:wa_crm_mobile/core/services/app_version_service.dart';
import 'package:wa_crm_mobile/features/auth/presentation/controllers/auth_controller.dart';
import 'package:wa_crm_mobile/features/campaigns/presentation/screens/campaigns_screen.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/chat_controller.dart';
import 'package:wa_crm_mobile/features/chat/presentation/screens/chats_screen.dart';
import 'package:wa_crm_mobile/features/contacts/presentation/screens/contacts_screen.dart';
import 'package:wa_crm_mobile/features/settings/presentation/controllers/settings_controller.dart';
import 'package:wa_crm_mobile/features/settings/presentation/screens/settings_screen.dart';
import 'package:wa_crm_mobile/features/templates/presentation/screens/templates_screen.dart';
import 'package:wa_crm_mobile/shared/widgets/app_update_dialog.dart';

class HomeTabNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void selectTab(int index) {
    if (index >= 0 && index <= 4) state = index;
  }
}

final homeTabIndexProvider = NotifierProvider<HomeTabNotifier, int>(
  HomeTabNotifier.new,
);

class HomeShell extends ConsumerStatefulWidget {
  const HomeShell({super.key});

  @override
  ConsumerState<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends ConsumerState<HomeShell>
    with WidgetsBindingObserver {
  Timer? _unreadSyncTimer;
  DateTime? _lastPermissionSync;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    Future.microtask(() {
      if (!mounted) return;
      ref.read(realtimeServiceProvider).start();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkAppUpdate());
    _startPeriodicSync();
  }

  Future<void> _checkAppUpdate() async {
    final updateInfo = await AppVersionService.checkForUpdate();
    if (!mounted || updateInfo == null) return;
    await showAppUpdateDialog(context, info: updateInfo);
  }

  void _startPeriodicSync() {
    _unreadSyncTimer?.cancel();
    _unreadSyncTimer = Timer.periodic(const Duration(seconds: 20), (_) {
      if (!mounted) return;
      ref.read(chatControllerProvider.notifier).silentRefresh();
      ref.read(authControllerProvider.notifier).refreshPermissions();
    });
  }

  @override
  void dispose() {
    _unreadSyncTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void _syncPermissionsIfNeeded({bool force = false}) {
    final now = DateTime.now();
    if (!force &&
        _lastPermissionSync != null &&
        now.difference(_lastPermissionSync!) < const Duration(seconds: 3)) {
      return;
    }
    _lastPermissionSync = now;
    ref.read(authControllerProvider.notifier).refreshPermissions();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      ref.read(realtimeServiceProvider).ensureConnected();
      ref.read(chatControllerProvider.notifier).silentRefresh();
      ref.read(settingsControllerProvider.notifier).silentRefresh();
      _syncPermissionsIfNeeded(force: true);
      _startPeriodicSync();
    } else if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive ||
        state == AppLifecycleState.detached) {
      _unreadSyncTimer?.cancel();
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = ref.watch(homeTabIndexProvider);
    final chatUnread = ref.watch(chatControllerProvider).unreadCount;
    final notifUnread = ref.watch(settingsControllerProvider).unreadCount;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final badgeBg = isDark ? AppColors.primary600 : AppColors.primary;

    final hasUser = ref.watch(authControllerProvider).authModel != null;

    final tabs = <({Widget screen, NavigationDestination destination})>[
      (
        screen: hasUser
            ? const PermissionGate(
                permission: 'inbox.view',
                fallback: NoAccessView(moduleName: 'Chats'),
                child: ChatsScreen(),
              )
            : const ChatsScreen(),
        destination: NavigationDestination(
          icon: Badge(
            isLabelVisible: chatUnread > 0,
            label: Text(
              chatUnread > 99 ? '99+' : '$chatUnread',
              style: const TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            backgroundColor: badgeBg,
            child: const Icon(Icons.chat_outlined),
          ),
          selectedIcon: Badge(
            isLabelVisible: chatUnread > 0,
            label: Text(
              chatUnread > 99 ? '99+' : '$chatUnread',
              style: const TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            backgroundColor: badgeBg,
            child: const Icon(Icons.chat_rounded),
          ),
          label: 'Chats',
        ),
      ),
      (
        screen: hasUser
            ? const PermissionGate(
                permission: 'contact.view',
                fallback: NoAccessView(moduleName: 'Contacts'),
                child: ContactsScreen(),
              )
            : const ContactsScreen(),
        destination: const NavigationDestination(
          icon: Icon(Icons.badge_outlined),
          selectedIcon: Icon(Icons.badge_rounded),
          label: 'Contacts',
        ),
      ),
      (
        screen: hasUser
            ? const PermissionGate(
                permission: 'campaign.view',
                fallback: NoAccessView(moduleName: 'Campaigns'),
                child: CampaignsScreen(),
              )
            : const CampaignsScreen(),
        destination: const NavigationDestination(
          icon: Icon(Icons.campaign_outlined),
          selectedIcon: Icon(Icons.campaign_rounded),
          label: 'Campaigns',
        ),
      ),
      (
        screen: hasUser
            ? const PermissionGate(
                permission: 'template.view',
                fallback: NoAccessView(moduleName: 'Templates'),
                child: TemplatesScreen(),
              )
            : const TemplatesScreen(),
        destination: const NavigationDestination(
          icon: Icon(Icons.description_outlined),
          selectedIcon: Icon(Icons.description_rounded),
          label: 'Templates',
        ),
      ),
      (
        screen: const SettingsScreen(),
        destination: NavigationDestination(
          icon: Badge(
            isLabelVisible: notifUnread > 0,
            backgroundColor: badgeBg,
            child: const Icon(Icons.settings_outlined),
          ),
          selectedIcon: Badge(
            isLabelVisible: notifUnread > 0,
            backgroundColor: badgeBg,
            child: const Icon(Icons.settings_rounded),
          ),
          label: 'Settings',
        ),
      ),
    ];

    final safeIndex = currentIndex.clamp(0, tabs.length - 1);

    return Scaffold(
      body: IndexedStack(
        index: safeIndex,
        children: tabs.map((t) => t.screen).toList(),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: safeIndex,
        onDestinationSelected: (idx) {
          ref.read(homeTabIndexProvider.notifier).selectTab(idx);
          _syncPermissionsIfNeeded();
        },
        destinations: tabs.map((t) => t.destination).toList(),
      ),
    );
  }
}
