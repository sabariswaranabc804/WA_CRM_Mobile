import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/network/realtime_service.dart';
import 'package:wa_crm_mobile/features/campaigns/presentation/screens/campaigns_screen.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/chat_controller.dart';
import 'package:wa_crm_mobile/features/chat/presentation/screens/chats_screen.dart';
import 'package:wa_crm_mobile/features/contacts/presentation/screens/contacts_screen.dart';
import 'package:wa_crm_mobile/features/settings/presentation/controllers/settings_controller.dart';
import 'package:wa_crm_mobile/features/settings/presentation/screens/settings_screen.dart';
import 'package:wa_crm_mobile/features/templates/presentation/screens/templates_screen.dart';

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
  final List<Widget> _destinations = const [
    ChatsScreen(),
    ContactsScreen(),
    CampaignsScreen(),
    TemplatesScreen(),
    SettingsScreen(),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    Future.microtask(() {
      if (!mounted) return;
      ref.read(realtimeServiceProvider).start();
    });
    _startPeriodicSync();
  }

  void _startPeriodicSync() {
    _unreadSyncTimer?.cancel();
    _unreadSyncTimer = Timer.periodic(const Duration(seconds: 20), (_) {
      if (!mounted) return;
      ref.read(chatControllerProvider.notifier).silentRefresh();
    });
  }

  @override
  void dispose() {
    _unreadSyncTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      ref.read(realtimeServiceProvider).ensureConnected();
      ref.read(chatControllerProvider.notifier).silentRefresh();
      ref.read(settingsControllerProvider.notifier).silentRefresh();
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

    return Scaffold(
      body: IndexedStack(index: currentIndex, children: _destinations),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (idx) {
          ref.read(homeTabIndexProvider.notifier).selectTab(idx);
        },
        destinations: [
          NavigationDestination(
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
          const NavigationDestination(
            icon: Icon(Icons.badge_outlined),
            selectedIcon: Icon(Icons.badge_rounded),
            label: 'Contacts',
          ),
          const NavigationDestination(
            icon: Icon(Icons.campaign_outlined),
            selectedIcon: Icon(Icons.campaign_rounded),
            label: 'Campaigns',
          ),
          const NavigationDestination(
            icon: Icon(Icons.description_outlined),
            selectedIcon: Icon(Icons.description_rounded),
            label: 'Templates',
          ),
          NavigationDestination(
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
        ],
      ),
    );
  }
}
