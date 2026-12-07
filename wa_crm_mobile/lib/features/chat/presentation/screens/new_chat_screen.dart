import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/core/utils/debouncer.dart';
import 'package:wa_crm_mobile/features/chat/data/chat_repository.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_params.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/chat_controller.dart';
import 'package:wa_crm_mobile/features/chat/presentation/screens/chat_thread_screen.dart';
import 'package:wa_crm_mobile/features/contacts/data/contacts_repository.dart';
import 'package:wa_crm_mobile/features/contacts/domain/models/contact.dart';
import 'package:wa_crm_mobile/features/contacts/domain/models/contact_params.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class NewChatScreen extends ConsumerStatefulWidget {
  const NewChatScreen({super.key});

  @override
  ConsumerState<NewChatScreen> createState() => _NewChatScreenState();
}

class _NewChatScreenState extends ConsumerState<NewChatScreen> {
  static const int _pageSize = 40;

  final _searchController = TextEditingController();
  final _debouncer = Debouncer(const Duration(milliseconds: 320));
  List<Contact> _contacts = [];
  int _totalContacts = 0;
  int _requestId = 0;
  bool _loading = true;
  bool _loadingMore = false;
  bool _opening = false;
  String? _error;
  String _search = '';

  bool get _hasMore => _contacts.length < _totalContacts;

  @override
  void initState() {
    super.initState();
    _loadContacts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debouncer.dispose();
    super.dispose();
  }

  Future<void> _loadContacts() async {
    final reqId = ++_requestId;
    setState(() {
      _loading = true;
      _loadingMore = false;
      _error = null;
    });

    try {
      final paged = await ref.read(contactsRepositoryProvider).listContacts(
            ListContactsParams(
              limit: _pageSize,
              offset: 0,
              search: _search.isEmpty ? null : _search,
            ),
          );
      if (!mounted || reqId != _requestId) return;
      setState(() {
        _contacts = paged.contacts;
        _totalContacts = paged.total > 0 ? paged.total : paged.contacts.length;
        _loading = false;
      });
    } catch (e) {
      if (!mounted || reqId != _requestId) return;
      setState(() {
        _error = e is ApiException ? e.message : 'Unable to load contacts.';
        _loading = false;
      });
    }
  }

  Future<void> _loadMoreContacts() async {
    if (_loading || _loadingMore || !_hasMore) return;
    final reqId = _requestId;
    setState(() => _loadingMore = true);

    try {
      final paged = await ref.read(contactsRepositoryProvider).listContacts(
            ListContactsParams(
              limit: _pageSize,
              offset: _contacts.length,
              search: _search.isEmpty ? null : _search,
            ),
          );
      if (!mounted || reqId != _requestId) return;

      final existingIds = _contacts.map((c) => c.id).toSet();
      final nextItems =
          paged.contacts.where((c) => !existingIds.contains(c.id)).toList();

      setState(() {
        _contacts = [..._contacts, ...nextItems];
        if (paged.total > 0) _totalContacts = paged.total;
        _loadingMore = false;
      });
    } catch (_) {
      if (!mounted || reqId != _requestId) return;
      setState(() => _loadingMore = false);
    }
  }

  Future<void> _startChatWith(Contact contact) async {
    if (_opening) return;
    setState(() => _opening = true);

    try {
      final chatRepo = ref.read(chatRepositoryProvider);
      final convs = await chatRepo.listConversations(
        params: {'channel': 'whatsapp', 'contact_id': contact.id},
      );
      final match = convs.data.where((c) => c.contactId == contact.id).toList();

      if (match.isNotEmpty) {
        if (!mounted) return;
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (_) => ChatThreadScreen(conversation: match.first),
          ),
        );
        return;
      }

      final started = await chatRepo.startConversation(
        StartConversationParams(
          contactId: int.tryParse(contact.id),
          phone: contact.phone,
        ),
      );
      final convId = started['conversation_id']?.toString() ??
          started['data']?['conversation_id']?.toString() ??
          started['data']?['id']?.toString() ??
          started['id']?.toString();

      if (convId != null && convId.isNotEmpty) {
        final conv = await chatRepo.getConversation(convId);
        ref.read(chatControllerProvider.notifier).silentRefresh();
        if (!mounted) return;
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (_) => ChatThreadScreen(conversation: conv),
          ),
        );
      } else {
        if (!mounted) return;
        showAppSnack(context, 'Conversation created', isError: false);
        ref.read(chatControllerProvider.notifier).silentRefresh();
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (!mounted) return;
      showAppSnack(
        context,
        e is ApiException ? e.message : 'Unable to start chat',
        isError: true,
      );
    } finally {
      if (mounted) setState(() => _opening = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = AppColors.accent(context);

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
            if (!_loading)
              Text(
                '$_totalContacts contacts',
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
                            _debouncer.run(() {
                              if (!mounted) return;
                              setState(() => _search = q.trim());
                              _loadContacts();
                            });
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
                            setState(() => _search = '');
                            _loadContacts();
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
                  isLoading: _loading,
                  items: _contacts,
                  error: _error,
                  onRetry: _loadContacts,
                  onRefresh: _loadContacts,
                  onLoadMore: _hasMore ? _loadMoreContacts : null,
                  isLoadingMore: _loadingMore,
                  emptyState: const AppEmptyState(
                    icon: Icons.person_search_rounded,
                    title: 'No Contacts Found',
                    message: 'Add a contact first or try a different search.',
                  ),
                  itemBuilder: (context, contact, index) {
                    final seed = int.tryParse(contact.id) ??
                        contact.displayName.hashCode;
                    return ListTile(
                      onTap: () => _startChatWith(contact),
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
          if (_opening)
            ColoredBox(
              color: Colors.black26,
              child: const Center(child: AppLoader()),
            ),
        ],
      ),
    );
  }
}
