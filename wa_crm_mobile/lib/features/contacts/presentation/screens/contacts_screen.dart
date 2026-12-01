import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/chat/data/chat_repository.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_params.dart';
import 'package:wa_crm_mobile/features/chat/presentation/screens/chat_thread_screen.dart';
import 'package:wa_crm_mobile/features/contacts/domain/models/contact.dart';
import 'package:wa_crm_mobile/features/contacts/presentation/controllers/contacts_controller.dart';
import 'package:wa_crm_mobile/features/contacts/presentation/controllers/contacts_controller_state.dart';
import 'package:wa_crm_mobile/features/contacts/presentation/screens/contact_detail_screen.dart';
import 'package:wa_crm_mobile/features/contacts/presentation/widgets/contact_form_sheet.dart';
import 'package:wa_crm_mobile/features/contacts/presentation/widgets/contact_tile.dart';
import 'package:wa_crm_mobile/features/segments/domain/models/contact_list.dart';
import 'package:wa_crm_mobile/features/segments/presentation/controllers/segments_controller.dart';
import 'package:wa_crm_mobile/features/segments/presentation/screens/create_segment_screen.dart';
import 'package:wa_crm_mobile/features/segments/presentation/screens/segment_preview_screen.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class ContactsScreen extends ConsumerStatefulWidget {
  const ContactsScreen({super.key});

  @override
  ConsumerState<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends ConsumerState<ContactsScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _segmentSearchController = TextEditingController();

  int _activeTabIndex = 0; // 0 = Contacts, 1 = Segments & Lists
  String _segmentTypeFilter = 'all'; // 'all', 'static', 'dynamic'

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _searchController.dispose();
    _segmentSearchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_activeTabIndex != 0 || !_scrollController.hasClients) return;
    final pos = _scrollController.position;
    if (pos.pixels >= pos.maxScrollExtent - 200) {
      ref.read(contactsControllerProvider.notifier).loadMore();
    }
  }

  Future<void> _openMessage(Contact contact) async {
    try {
      final chatRepo = ref.read(chatRepositoryProvider);
      final convs = await chatRepo.listConversations(
        params: {'channel': 'whatsapp', 'contact_id': contact.id},
      );

      final match = convs.data.where((c) => c.contactId == contact.id).toList();

      if (!mounted) return;
      if (match.isNotEmpty) {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => ChatThreadScreen(conversation: match.first),
          ),
        );
      } else {
        final started = await chatRepo.startConversation(
          StartConversationParams(
            contactId: int.tryParse(contact.id),
            phone: contact.phone,
          ),
        );
        if (!mounted) return;
        final convId = started['conversation_id']?.toString() ??
            started['data']?['conversation_id']?.toString();
        if (convId != null && convId.isNotEmpty) {
          final conv = await chatRepo.getConversation(convId);
          if (!mounted) return;
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => ChatThreadScreen(conversation: conv),
            ),
          );
        } else {
          showAppSnack(context, 'Chat started successfully');
        }
      }
    } catch (e) {
      if (mounted) {
        final msg = e is ApiException ? e.message : e.toString();
        showAppSnack(context, 'Unable to open chat: $msg', isError: true);
      }
    }
  }

  void _showAddContactSheet() {
    showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const ContactFormSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final contactsState = ref.watch(contactsControllerProvider);
    final contactsCtrl = ref.read(contactsControllerProvider.notifier);
    final segmentsState = ref.watch(segmentsControllerProvider);
    final segmentsCtrl = ref.read(segmentsControllerProvider.notifier);

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = AppColors.accent(context);

    ref.listen<ContactsControllerState>(contactsControllerProvider, (prev, next) {
      if (next.errorMessage != null &&
          next.errorMessage != prev?.errorMessage &&
          next.errorMessage!.isNotEmpty) {
        showAppSnack(context, next.errorMessage!, isError: true);
        contactsCtrl.clearError();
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
          'Contacts',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: accent,
            letterSpacing: -0.3,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'New Segment',
            icon: Icon(
              Icons.group_add_outlined,
              color: isDark ? AppColors.neutral200 : AppColors.slate700,
            ),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const CreateSegmentScreen()),
              );
            },
          ),
          IconButton(
            tooltip: 'Refresh',
            icon: Icon(
              Icons.sync_rounded,
              color: isDark ? AppColors.neutral200 : AppColors.slate700,
            ),
            onPressed: () {
              if (_activeTabIndex == 0) {
                contactsCtrl.loadContacts(refresh: true);
                contactsCtrl.loadTags();
              } else {
                segmentsCtrl.loadSegments();
              }
            },
          ),
          const SizedBox(width: AppSpacing.xs),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: _activeTabIndex == 0 ? 'add_contact' : 'add_segment',
        backgroundColor: accent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        tooltip: _activeTabIndex == 0 ? 'Add Contact' : 'New Segment',
        onPressed: () {
          if (_activeTabIndex == 0) {
            _showAddContactSheet();
          } else {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const CreateSegmentScreen()),
            );
          }
        },
        child: Icon(
          _activeTabIndex == 0
              ? Icons.person_add_alt_1_rounded
              : Icons.group_add_rounded,
          color: Colors.white,
        ),
      ),
      body: Column(
        children: [
          // Sub-Tabs: Contacts (N) | Segments & Lists (M)
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.xs,
            ),
            child: Row(
              children: [
                Expanded(
                  child: _SubTabButton(
                    label: 'Contacts (${contactsState.totalCount})',
                    selected: _activeTabIndex == 0,
                    accent: accent,
                    onTap: () => setState(() => _activeTabIndex = 0),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: _SubTabButton(
                    label: 'Segments (${segmentsState.segments.length})',
                    selected: _activeTabIndex == 1,
                    accent: accent,
                    onTap: () => setState(() => _activeTabIndex = 1),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.xs),

          // Active Tab Content
          Expanded(
            child: _activeTabIndex == 0
                ? _buildContactsTab(context, contactsState, contactsCtrl, isDark)
                : _buildSegmentsTab(context, segmentsState, segmentsCtrl, isDark, accent),
          ),
        ],
      ),
    );
  }

  Widget _buildContactsTab(
    BuildContext context,
    ContactsControllerState state,
    ContactsController controller,
    bool isDark,
  ) {
    final tagOptions = [
      const FilterOption(name: 'All Tags', value: ''),
      ...state.tags.map((t) => FilterOption(name: t.name, value: t.name)),
    ];

    return Column(
      children: [
        // Pill Search Bar (matching ChatsScreen)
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
                    onChanged: (v) {
                      setState(() {});
                      controller.search(v);
                    },
                    style: TextStyle(
                      fontSize: 14.5,
                      color: isDark ? Colors.white : AppColors.slate900,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Search by name, phone, or email...',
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
                      setState(() {});
                      controller.search('');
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

        if (state.tags.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xs),
          AppFilterBar(
            options: tagOptions,
            selected: state.selectedTagName ?? '',
            onSelected: (val) => controller.selectTag(val.isEmpty ? null : val),
          ),
        ],

        const SizedBox(height: AppSpacing.xs),

        Expanded(
          child: _buildContactsList(context, state, controller),
        ),
      ],
    );
  }

  Widget _buildContactsList(
    BuildContext context,
    ContactsControllerState state,
    ContactsController controller,
  ) {
    if (state.isLoading && state.contacts.isEmpty) {
      return const Center(child: AppLoader());
    }

    if (state.errorMessage != null && state.contacts.isEmpty) {
      return AppErrorState(
        message: state.errorMessage!,
        onRetry: () => controller.loadContacts(refresh: true),
      );
    }

    if (state.contacts.isEmpty) {
      return AppEmptyState(
        icon: Icons.people_outline_rounded,
        title: 'No Contacts Found',
        message: state.searchQuery.isNotEmpty
            ? 'No contact matched "${state.searchQuery}".'
            : 'Add customer profiles to start WhatsApp conversations.',
      );
    }

    return RefreshIndicator(
      color: AppColors.accent(context),
      onRefresh: () => controller.loadContacts(refresh: true),
      child: ListView.separated(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: state.contacts.length + (state.isLoadingMore ? 1 : 0),
        separatorBuilder: (_, _) => Divider(
          height: 1,
          indent: 76,
          color: AppColors.border(context).withValues(alpha: 0.6),
        ),
        itemBuilder: (context, index) {
          if (index >= state.contacts.length) {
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

          final contact = state.contacts[index];
          return ContactTile(
            contact: contact,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => ContactDetailScreen(contactId: contact.id),
                ),
              );
            },
            onMessage: () => _openMessage(contact),
          );
        },
      ),
    );
  }

  Widget _buildSegmentsTab(
    BuildContext context,
    SegmentsState state,
    SegmentsNotifier controller,
    bool isDark,
    Color accent,
  ) {
    final segSearch = _segmentSearchController.text.trim().toLowerCase();
    final filtered = state.segments.where((s) {
      final matchesSearch =
          segSearch.isEmpty || s.name.toLowerCase().contains(segSearch);
      final matchesType = _segmentTypeFilter == 'all' ||
          (_segmentTypeFilter == 'dynamic' && s.isDynamic) ||
          (_segmentTypeFilter == 'static' && !s.isDynamic);
      return matchesSearch && matchesType;
    }).toList();

    return Column(
      children: [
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
                    controller: _segmentSearchController,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: 'Search segments by name...',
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
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        AppFilterBar(
          options: const [
            FilterOption(name: 'All Types', value: 'all'),
            FilterOption(name: 'Static Lists', value: 'static'),
            FilterOption(name: 'Dynamic Segments', value: 'dynamic'),
          ],
          selected: _segmentTypeFilter,
          onSelected: (val) => setState(() => _segmentTypeFilter = val),
        ),
        const SizedBox(height: AppSpacing.xs),
        Expanded(
          child: RefreshIndicator(
            color: accent,
            onRefresh: () => controller.loadSegments(),
            child: AppAsyncListView<ContactList>(
              isLoading: state.isLoading,
              items: filtered,
              error: state.errorMessage,
              onRetry: () => controller.loadSegments(),
              emptyState: const AppEmptyState(
                icon: Icons.groups_outlined,
                title: 'No Segments Found',
                message:
                    'Create static contact lists or dynamic tag segments for broadcasts.',
              ),
              itemBuilder: (context, segment, index) {
                final isDynamic = segment.isDynamic;
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                    vertical: AppSpacing.xs,
                  ),
                  child: ListTile(
                    leading: Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: isDynamic
                            ? AppColors.info.withValues(alpha: 0.12)
                            : (isDark
                                ? accent.withValues(alpha: 0.16)
                                : AppColors.primary50),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isDynamic
                            ? Icons.filter_alt_outlined
                            : Icons.people_outline,
                        color: isDynamic ? AppColors.info : accent,
                      ),
                    ),
                    title: Row(
                      children: [
                        Expanded(
                          child: Text(
                            segment.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        AppBadge(
                          label: isDynamic ? 'Dynamic' : 'Static',
                          color: isDynamic ? AppColors.info : accent,
                        ),
                      ],
                    ),
                    subtitle: Text(
                      segment.recipientCount == 0
                          ? '0 contacts (campaigns cannot launch)'
                          : '${segment.recipientCount} contacts',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: segment.recipientCount == 0
                            ? AppColors.danger
                            : AppColors.subtitle(context),
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.visibility_outlined, size: 20),
                          tooltip: 'View Recipients',
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => SegmentPreviewScreen(
                                  segmentId: segment.id,
                                  segmentName: segment.name,
                                ),
                              ),
                            );
                          },
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.delete_outline_rounded,
                            size: 20,
                            color: AppColors.danger,
                          ),
                          tooltip: 'Delete list',
                          onPressed: () async {
                            final confirm = await showDialog<bool>(
                              context: context,
                              builder: (ctx) => AlertDialog(
                                title: const Text('Delete List'),
                                content: Text(
                                  'Delete "${segment.name}"? The contacts themselves are kept.',
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.of(ctx).pop(false),
                                    child: const Text('Cancel'),
                                  ),
                                  FilledButton(
                                    style: FilledButton.styleFrom(
                                      backgroundColor: AppColors.danger,
                                    ),
                                    onPressed: () =>
                                        Navigator.of(ctx).pop(true),
                                    child: const Text('Delete'),
                                  ),
                                ],
                              ),
                            );
                            if (confirm == true) {
                              controller.deleteSegment(segment.id);
                            }
                          },
                        ),
                      ],
                    ),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => SegmentPreviewScreen(
                            segmentId: segment.id,
                            segmentName: segment.name,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _SubTabButton extends StatelessWidget {
  final String label;
  final bool selected;
  final Color accent;
  final VoidCallback onTap;

  const _SubTabButton({
    required this.label,
    required this.selected,
    required this.accent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 9),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected
              ? (isDark ? accent.withValues(alpha: 0.22) : AppColors.primary50)
              : (isDark ? AppColors.gray900 : AppColors.slate50),
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(
            color: selected
                ? accent.withValues(alpha: 0.5)
                : AppColors.border(context),
          ),
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 13,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? accent : AppColors.subtitle(context),
          ),
        ),
      ),
    );
  }
}
