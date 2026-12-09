import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/auth/permission_guard.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/chat_controller.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/state/chat_controller_state.dart';
import 'package:wa_crm_mobile/features/chat/presentation/screens/chat_thread_screen.dart';
import 'package:wa_crm_mobile/features/chat/presentation/screens/new_chat_screen.dart';
import 'package:wa_crm_mobile/features/chat/presentation/widgets/chat_tile.dart';
import 'package:wa_crm_mobile/features/home/presentation/screens/home_shell.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class ChatsScreen extends ConsumerStatefulWidget {
  const ChatsScreen({super.key});

  @override
  ConsumerState<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends ConsumerState<ChatsScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 200) {
      ref.read(chatControllerProvider.notifier).loadMore();
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final chatState = ref.watch(chatControllerProvider);
    final controller = ref.read(chatControllerProvider.notifier);

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = AppColors.accent(context);

    final filterOptions = [
      const FilterOption(name: 'All', value: 'all'),
      FilterOption(
        name: chatState.unreadCount > 0
            ? 'Unread (${chatState.unreadCount})'
            : 'Unread',
        value: 'unread',
      ),
      const FilterOption(name: 'Mine', value: 'mine'),
      const FilterOption(name: 'Unassigned', value: 'unassigned'),
    ];

    ref.listen(chatControllerProvider, (previous, next) {
      if (next.errorMessage != null &&
          next.errorMessage != previous?.errorMessage &&
          next.errorMessage!.isNotEmpty) {
        showAppSnack(context, next.errorMessage!, isError: true);
        controller.clearError();
      }
    });

    return Scaffold(
      backgroundColor: AppColors.surface(context),
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.surface(context),
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text(
          AppBrand.name,
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.w800,
            color: accent,
            letterSpacing: -0.4,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Sync chats',
            icon: Icon(
              Icons.sync_rounded,
              color: isDark ? AppColors.neutral200 : AppColors.slate700,
            ),
            onPressed: () => controller.loadConversations(refresh: true),
          ),
          PopupMenuButton<String>(
            icon: Icon(
              Icons.more_vert_rounded,
              color: isDark ? AppColors.neutral200 : AppColors.slate700,
            ),
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: 'unread',
                child: Text('Unread chats'),
              ),
              PopupMenuItem(
                value: 'refresh',
                child: Text('Refresh chats'),
              ),
              PopupMenuItem(
                value: 'settings',
                child: Text('Settings'),
              ),
            ],
            onSelected: (value) {
              if (value == 'refresh') {
                controller.loadConversations(refresh: true);
              } else if (value == 'unread') {
                controller.changeTab('unread');
              } else if (value == 'settings') {
                ref.read(homeTabIndexProvider.notifier).selectTab(4);
              }
            },
          ),
          const SizedBox(width: AppSpacing.xs),
        ],
      ),
      body: Column(
        children: [
          // WhatsApp Pill Search Bar
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.xs,
            ),
            child: Container(
              height: 44,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              decoration: BoxDecoration(
                color: isDark ? AppColors.gray800 : AppColors.slate100,
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.search_rounded,
                    size: 20,
                    color: AppColors.subtitle(context),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      onChanged: (value) {
                        setState(() {});
                        controller.search(value.trim());
                      },
                      style: TextStyle(
                        fontSize: 14.5,
                        color: isDark ? Colors.white : AppColors.slate900,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Ask or search contacts...',
                        hintStyle: TextStyle(
                          fontSize: 14.5,
                          color: AppColors.subtitle(context),
                        ),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        filled: false,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                  if (_searchController.text.isNotEmpty)
                    GestureDetector(
                      onTap: () {
                        _searchController.clear();
                        controller.search('');
                        setState(() {});
                      },
                      child: Icon(
                        Icons.close_rounded,
                        size: 18,
                        color: AppColors.subtitle(context),
                      ),
                    ),
                ],
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.xs),

          // Filter Chips
          AppFilterBar(
            options: filterOptions,
            selected: chatState.selectedTab,
            onSelected: controller.changeTab,
          ),

          const SizedBox(height: AppSpacing.xs),

          // Conversations List
          Expanded(child: _buildBody(context, chatState)),
        ],
      ),
      floatingActionButton: PermissionGate(
        permission: 'inbox.reply',
        child: FloatingActionButton(
        heroTag: 'new_chat',
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        backgroundColor: accent,
        tooltip: 'New chat',
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const NewChatScreen()),
          );
        },
        child: const Icon(Icons.add_comment_rounded, color: Colors.white),
      ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, ChatControllerState chatState) {
    if (chatState.isLoading && chatState.conversations.isEmpty) {
      return const Center(child: AppLoader());
    }

    if (chatState.errorMessage != null && chatState.conversations.isEmpty) {
      return AppErrorState(
        message: chatState.errorMessage!,
        onRetry: () {
          ref
              .read(chatControllerProvider.notifier)
              .loadConversations(refresh: true);
        },
      );
    }

    final conversations = chatState.selectedTab == 'unread'
        ? chatState.conversations.where((c) => c.unreadCount > 0).toList()
        : chatState.conversations;

    if (conversations.isEmpty) {
      return RefreshIndicator(
        color: AppColors.accent(context),
        onRefresh: () => ref
            .read(chatControllerProvider.notifier)
            .loadConversations(refresh: true),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            SizedBox(height: MediaQuery.of(context).size.height * 0.16),
            AppEmptyState(
              icon: Icons.chat_bubble_outline_rounded,
              title: chatState.selectedTab == 'unread'
                  ? 'No unread conversations'
                  : 'No conversations found',
              message: chatState.selectedTab == 'unread'
                  ? 'All messages are caught up.'
                  : 'Tap New chat below to start messaging a contact.',
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      color: AppColors.accent(context),
      onRefresh: () {
        return ref
            .read(chatControllerProvider.notifier)
            .loadConversations(refresh: true);
      },
      child: ListView.separated(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 84),
        itemCount: conversations.length + (chatState.isLoadingMore ? 1 : 0),
        separatorBuilder: (_, _) => Divider(
          height: 1,
          indent: 80,
          color: AppColors.border(context).withValues(alpha: 0.55),
        ),
        itemBuilder: (context, index) {
          if (index >= conversations.length) {
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
              child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
            );
          }

          final conversation = conversations[index];

          return ChatTile(
            conversation: conversation,
            onTap: () async {
              ref
                  .read(chatControllerProvider.notifier)
                  .markConversationReadOptimistic(conversation.id);
              await Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => ChatThreadScreen(conversation: conversation),
                ),
              );
              if (mounted) {
                ref.read(chatControllerProvider.notifier).silentRefresh();
              }
            },
          );
        },
      ),
    );
  }
}
