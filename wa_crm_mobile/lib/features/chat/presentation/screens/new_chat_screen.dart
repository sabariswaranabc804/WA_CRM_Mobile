import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/new_chat_controller.dart';
import 'package:wa_crm_mobile/features/chat/presentation/screens/chat_thread_screen.dart';
import 'package:wa_crm_mobile/features/contacts/domain/models/contact.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class NewChatScreen extends ConsumerStatefulWidget {
  const NewChatScreen({super.key});

  @override
  ConsumerState<NewChatScreen> createState() => _NewChatScreenState();
}

class _NewChatScreenState extends ConsumerState<NewChatScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _onContactTap(Contact contact) async {
    final outcome =
        await ref.read(newChatControllerProvider.notifier).startChat(contact);
    if (!mounted || !outcome.succeeded) return;

    if (outcome.conversation != null) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => ChatThreadScreen(conversation: outcome.conversation!),
        ),
      );
    } else {
      showAppSnack(context, 'Conversation created', isError: false);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(newChatControllerProvider);
    final controller = ref.read(newChatControllerProvider.notifier);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = AppColors.accent(context);

    ref.listen<NewChatState>(newChatControllerProvider, (prev, next) {
      final err = next.errorMessage;
      if (err != null && err.isNotEmpty && err != prev?.errorMessage) {
        if (state.contacts.isNotEmpty) {
          showAppSnack(context, err, isError: true);
          controller.clearError();
        }
      }
    });

    return Scaffold(
      backgroundColor: AppColors.surface(context),
      appBar: AppBar(
        backgroundColor: AppColors.surface(context),
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Select contact',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            if (!state.isLoading)
              Text(
                '${state.totalCount} contacts',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.subtitle(context),
                ),
              ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.xs,
                  AppSpacing.lg,
                  AppSpacing.sm,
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
                          onChanged: (q) {
                            setState(() {});
                            controller.search(q);
                          },
                          decoration: const InputDecoration(
                            hintText: 'Search contact name or phone...',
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
                            setState(() {});
                            controller.search('', immediate: true);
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
              Expanded(
                child: AppAsyncListView<Contact>(
                  isLoading: state.isLoading,
                  items: state.contacts,
                  error: state.errorMessage,
                  onRetry: controller.loadContacts,
                  onRefresh: controller.loadContacts,
                  onLoadMore: state.hasMore ? controller.loadMore : null,
                  isLoadingMore: state.isLoadingMore,
                  emptyState: const AppEmptyState(
                    icon: Icons.person_search_rounded,
                    title: 'No Contacts Found',
                    message: 'Add a contact first or try a different search.',
                  ),
                  itemBuilder: (context, contact, index) {
                    final seed =
                        int.tryParse(contact.id) ?? contact.displayName.hashCode;
                    return ListTile(
                      onTap: () => _onContactTap(contact),
                      leading: AppAvatar(
                        name: contact.displayName,
                        id: seed,
                        radius: 22,
                      ),
                      title: Text(
                        contact.displayName,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(
                        contact.phone.isNotEmpty
                            ? contact.phone
                            : (contact.email ?? 'WhatsApp contact'),
                        style: TextStyle(color: AppColors.subtitle(context)),
                      ),
                      trailing: Icon(
                        Icons.chat_bubble_outline_rounded,
                        color: accent,
                        size: 20,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          if (state.isOpening)
            const ColoredBox(
              color: Colors.black26,
              child: Center(child: AppLoader()),
            ),
        ],
      ),
    );
  }
}
