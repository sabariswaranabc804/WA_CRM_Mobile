import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/utils/debouncer.dart';
import 'package:wa_crm_mobile/features/chat/data/chat_repository.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_params.dart';
import 'package:wa_crm_mobile/features/contacts/domain/models/contact.dart';
import 'package:wa_crm_mobile/features/contacts/presentation/controllers/contacts_controller.dart';
import 'package:wa_crm_mobile/features/contacts/presentation/screens/contact_detail_screen.dart';
import 'package:wa_crm_mobile/features/contacts/presentation/widgets/contact_form_sheet.dart';
import 'package:wa_crm_mobile/features/contacts/presentation/widgets/contact_tile.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class ContactsScreen extends ConsumerStatefulWidget {
  const ContactsScreen({super.key});

  @override
  ConsumerState<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends ConsumerState<ContactsScreen> {
  final _scrollController = ScrollController();
  final _searchController = TextEditingController();
  final _debouncer = Debouncer(kSearchDebounce);

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    _debouncer.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      ref.read(contactsControllerProvider.notifier).loadMore();
    }
  }

  void _onSearchChanged(String query) {
    _debouncer.run(() {
      ref.read(contactsControllerProvider.notifier).search(query.trim());
    });
  }

  Future<void> _openMessage(Contact contact) async {
    try {
      final chatRepo = ref.read(chatRepositoryProvider);
      final convs = await chatRepo.listConversations(
        params:{"channel":"whatsapp"} ,
      );

      final match = convs.data.where((c) => c.contactId == contact.id.toString());

      if (!mounted) return;
      if (match.isNotEmpty) {
        showAppSnack(context, 'Conversation already open');
      } else {
        await chatRepo.startConversation(
          StartConversationParams(contactId: contact.id, phone: contact.phone),
        );
        if (!mounted) return;
        showAppSnack(context, 'Chat started successfully');
      }
    } catch (e) {
      if (mounted) {
        showAppSnack(context, 'Unable to start chat: $e', isError: true);
      }
    }
  }

  void _showAddContactSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const ContactFormSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(contactsControllerProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    ref.listen(contactsControllerProvider, (previous, next) {
      if (next.errorMessage != null &&
          next.errorMessage != previous?.errorMessage &&
          next.errorMessage!.isNotEmpty) {
        showAppSnack(context, next.errorMessage!, isError: true);
        ref.read(contactsControllerProvider.notifier).clearError();
      }
    });

    return Scaffold(
      backgroundColor: AppColors.surface(context),
      appBar: AppBar(
        title: const Text(
          'Contacts',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Refresh',
            onPressed: () {
              ref
                  .read(contactsControllerProvider.notifier)
                  .loadContacts(refresh: true);
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add Contact',
        onPressed: _showAddContactSheet,
        child: const Icon(Icons.person_add_alt_1_rounded),
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.sm,
            ),
            child: Container(
              height: 44,
              decoration: BoxDecoration(
                color: isDark ? AppColors.gray900 : AppColors.slate100,
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
              child: TextField(
                controller: _searchController,
                onChanged: _onSearchChanged,
                decoration: InputDecoration(
                  hintText: 'Search by name, phone, or email...',
                  hintStyle: TextStyle(
                    fontSize: 14,
                    color: AppColors.subtitle(context),
                  ),
                  prefixIcon: const Icon(Icons.search_rounded, size: 20),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 10),
                ),
              ),
            ),
          ),

          // Tag Filter Bar
          if (state.tags.isNotEmpty)
            SizedBox(
              height: 38,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: const Text('All'),
                      selected: state.selectedTagId == null,
                      onSelected: (_) {
                        ref
                            .read(contactsControllerProvider.notifier)
                            .selectTag(null);
                      },
                    ),
                  ),
                  ...state.tags.map(
                    (t) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(t.name),
                        selected: state.selectedTagId == t.id,
                        onSelected: (_) {
                          ref
                              .read(contactsControllerProvider.notifier)
                              .selectTag(t.id);
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),

          const SizedBox(height: AppSpacing.xs),

          // Contacts List
          Expanded(
            child: AppAsyncListView<Contact>(
              isLoading: state.isLoading,
              items: state.contacts,
              error: state.errorMessage,
              onRetry: () {
                ref
                    .read(contactsControllerProvider.notifier)
                    .loadContacts(refresh: true);
              },
              emptyState: AppEmptyState(
                icon: Icons.people_outline_rounded,
                title: 'No Contacts Found',
                message: state.searchQuery.isNotEmpty
                    ? 'No contact matched "${state.searchQuery}".'
                    : 'Add customer profiles to start conversations.',
              ),
              itemBuilder: (context, contact, index) {
                return ContactTile(
                  contact: contact,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) =>
                            ContactDetailScreen(contactId: contact.id),
                      ),
                    );
                  },
                  onMessage: () => _openMessage(contact),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
