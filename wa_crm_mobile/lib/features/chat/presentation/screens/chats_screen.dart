import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/chat_controller.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/chat_controller_state.dart';
import 'package:wa_crm_mobile/features/chat/presentation/widgets/chat_tile.dart';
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

  // Load next page near the bottom.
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
      const FilterOption(name: 'Unassigned', value: 'unassigned'),
      const FilterOption(name: 'Mine', value: 'mine'),
      FilterOption(
        name: chatState.unreadCount > 0
            ? 'Unread ${chatState.unreadCount}'
            : 'Unread',
        value: 'unread',
      ),
    ];

    ref.listen(chatControllerProvider, (previous, next) {
      if (next.errorMessage != null &&
          next.errorMessage != previous?.errorMessage &&
          next.errorMessage!.isNotEmpty) {
        log("conversations response: ${next.errorMessage}");

        showAppSnack(
          context,
          next.errorMessage!,
          isError: true,
        );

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
          'BulkChat',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: accent,
            letterSpacing: -0.3,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Payments',
            icon: Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isDark ? AppColors.gray400 : AppColors.slate700,
                  width: 1.5,
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                '₹',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: isDark ? AppColors.neutral200 : AppColors.slate900,
                ),
              ),
            ),
            onPressed: () {},
          ),
          IconButton(
            tooltip: 'Camera',
            icon: Icon(
              Icons.camera_alt_outlined,
              color: isDark ? AppColors.neutral200 : AppColors.slate700,
            ),
            onPressed: () {},
          ),
          PopupMenuButton<String>(
            icon: Icon(
              Icons.more_vert_rounded,
              color: isDark ? AppColors.neutral200 : AppColors.slate700,
            ),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'refresh',
                child: Text('Refresh chats'),
              ),
              const PopupMenuItem(
                value: 'new_broadcast',
                child: Text('New broadcast'),
              ),
              const PopupMenuItem(
                value: 'starred',
                child: Text('Starred messages'),
              ),
              const PopupMenuItem(
                value: 'settings',
                child: Text('Settings'),
              ),
            ],
            onSelected: (value) {
              if (value == 'refresh') {
                controller.loadConversations(refresh: true);
              }
            },
          ),
          const SizedBox(width: AppSpacing.xs),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.xs,
            ),
            child: Container(
              height: 44,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
              ),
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
                      onChanged: (value) =>
                          controller.search(_searchController.text.trim()),
                      style: TextStyle(
                        fontSize: 14.5,
                        color: isDark ? Colors.white : AppColors.slate900,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Ask Meta AI or Search',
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

          // Filter tabs
          AppFilterBar(
            options: filterOptions,
            selected: chatState.selectedTab,
            onSelected: controller.changeTab,
          ),

          const SizedBox(height: AppSpacing.xs),

          // Conversations List
          Expanded(
            child: _buildBody(context, chatState),
          ),
        ],
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          FloatingActionButton.small(
            heroTag: 'refresh_chats',
            backgroundColor: isDark ? AppColors.gray800 : Colors.white,
            onPressed: () {
              controller.loadConversations(refresh: true);
            },
            child: Icon(
              Icons.sync_rounded,
              color: accent,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          FloatingActionButton(
            heroTag: 'new_chat',
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            backgroundColor: accent,
            onPressed: () {
              // Action for starting new chat
            },
            child: const Icon(
              Icons.add_comment_rounded,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    ChatControllerState chatState,
  ) {
    // Initial loading
    if (chatState.isLoading && chatState.conversations.isEmpty) {
      return const Center(child: AppLoader());
    }

    // Initial error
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

    // Filter list if 'unread' tab selected
    final conversations = chatState.selectedTab == 'unread'
        ? chatState.conversations.where((c) => c.unreadCount > 0).toList()
        : chatState.conversations;

    // Empty state
    if (conversations.isEmpty) {
      return AppEmptyState(
        icon: Icons.chat_bubble_outline_rounded,
        title: chatState.selectedTab == 'unread'
            ? 'No unread conversations'
            : 'No conversations found',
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
        itemCount: conversations.length + (chatState.isLoadingMore ? 1 : 0),
        separatorBuilder: (_, _) => Divider(
          height: 1,
          indent: 76,
          color: AppColors.border(context).withValues(alpha: 0.6),
        ),
        itemBuilder: (context, index) {
          // Bottom pagination loader
          if (index >= conversations.length) {
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
              child: Center(
                child: SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            );
          }

          final conversation = conversations[index];

          return ChatTile(
            conversation: conversation,
            onTap: () {
              // Action on selecting conversation
            },
          );
        },
      ),
    );
  }
}

class FilterOption {
  final String name;
  final String value;

  const FilterOption({
    required this.name,
    required this.value,
  });
}
