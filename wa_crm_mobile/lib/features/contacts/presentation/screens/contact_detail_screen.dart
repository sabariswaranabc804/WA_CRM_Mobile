import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/core/utils/formatters.dart';
import 'package:wa_crm_mobile/features/chat/data/chat_repository.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_params.dart';
import 'package:wa_crm_mobile/features/chat/presentation/screens/chat_thread_screen.dart';
import 'package:wa_crm_mobile/features/contacts/data/contacts_repository.dart';
import 'package:wa_crm_mobile/features/contacts/domain/models/contact.dart';
import 'package:wa_crm_mobile/features/contacts/presentation/controllers/contacts_controller.dart';
import 'package:wa_crm_mobile/features/contacts/presentation/widgets/contact_form_sheet.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class ContactDetailScreen extends ConsumerStatefulWidget {
  final String contactId;

  const ContactDetailScreen({super.key, required this.contactId});

  @override
  ConsumerState<ContactDetailScreen> createState() =>
      _ContactDetailScreenState();
}

class _ContactDetailScreenState extends ConsumerState<ContactDetailScreen> {
  Contact? _contact;
  bool _loading = true;
  bool _openingChat = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadContact();
  }

  Future<void> _loadContact() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final repo = ref.read(contactsRepositoryProvider);
      final contact = await repo.getContact(widget.contactId);
      if (!mounted) return;
      setState(() {
        _contact = contact;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      final msg = e is ApiException ? e.message : e.toString();
      setState(() {
        _error = 'Failed to load contact details: $msg';
        _loading = false;
      });
    }
  }

  Future<void> _deleteContact() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Contact'),
        content: Text(
          'Are you sure you want to delete ${_contact?.displayName}? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.danger),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirm != true || !mounted) return;

    final success = await ref
        .read(contactsControllerProvider.notifier)
        .deleteContact(widget.contactId);

    if (success && mounted) {
      showAppSnack(context, 'Contact deleted');
      Navigator.of(context).pop();
    }
  }

  Future<void> _startChat() async {
    if (_contact == null || _openingChat) return;
    setState(() => _openingChat = true);

    try {
      final chatRepo = ref.read(chatRepositoryProvider);
      final convs = await chatRepo.listConversations(
        params: {'channel': 'whatsapp', 'contact_id': _contact!.id},
      );

      final match =
          convs.data.where((c) => c.contactId == _contact!.id).toList();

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
            contactId: int.tryParse(_contact!.id),
            phone: _contact!.phone,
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
        showAppSnack(context, 'Could not open chat: $msg', isError: true);
      }
    } finally {
      if (mounted) setState(() => _openingChat = false);
    }
  }

  Future<void> _editContact() async {
    if (_contact == null) return;
    final updated = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ContactFormSheet(contact: _contact),
    );

    if (updated == true) {
      _loadContact();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: AppLoader()),
      );
    }

    if (_error != null || _contact == null) {
      return Scaffold(
        appBar: AppBar(),
        body: AppErrorState(
          message: _error ?? 'Contact not found',
          onRetry: _loadContact,
        ),
      );
    }

    final c = _contact!;
    final accent = AppColors.accent(context);
    final subtitleColor = AppColors.subtitle(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final avatarSeed = int.tryParse(c.id) ?? c.displayName.hashCode;
    final createdDt =
        c.createdAt != null ? DateTime.tryParse(c.createdAt!)?.toLocal() : null;

    return Scaffold(
      backgroundColor: AppColors.surface(context),
      appBar: AppBar(
        title: const Text('Contact Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: 'Edit',
            onPressed: _editContact,
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline_rounded, color: AppColors.danger),
            tooltip: 'Delete',
            onPressed: _deleteContact,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          children: [
            Center(
              child: Column(
                children: [
                  AppAvatar(name: c.displayName, id: avatarSeed, radius: 42),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    c.displayName,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    c.isPhoneHidden
                        ? 'Phone restricted'
                        : (c.phone.isNotEmpty ? c.phone : 'No phone'),
                    style: TextStyle(fontSize: 15, color: subtitleColor),
                  ),
                  const SizedBox(height: 8),
                  AppBadge(
                    label: c.optedOut ? 'Opted Out' : 'WhatsApp Active',
                    color: c.optedOut ? AppColors.danger : accent,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _openingChat ? null : _startChat,
                icon: _openingChat
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.chat_bubble_outline_rounded),
                label: Text(
                  _openingChat ? 'Opening chat...' : 'Open WhatsApp Chat',
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: accent,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            AppCard(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Information',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                  const Divider(height: 24),
                  _infoRow(
                    'WhatsApp',
                    c.optedOut ? 'OPTED OUT' : 'ACTIVE',
                  ),
                  _infoRow(
                    'Phone',
                    c.isPhoneHidden
                        ? 'Restricted'
                        : (c.phone.isNotEmpty ? c.phone : '—'),
                  ),
                  if (c.isEmailHidden ||
                      (c.email != null && c.email!.isNotEmpty))
                    _infoRow(
                      'Email',
                      c.isEmailHidden ? 'Restricted' : c.email!,
                    ),
                  if (c.instagramHandle != null &&
                      c.instagramHandle!.isNotEmpty)
                    _infoRow('Instagram', '@${c.instagramHandle!}'),
                  if (createdDt != null)
                    _infoRow('Added', shortDate(createdDt)),
                  if (c.tags.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    const Text(
                      'Tags',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: c.tags.map((tag) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: isDark
                                ? accent.withValues(alpha: 0.16)
                                : AppColors.primary50,
                            borderRadius: BorderRadius.circular(AppRadius.sm),
                          ),
                          child: Text(
                            tag,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: isDark
                                  ? AppColors.primary300
                                  : AppColors.primary700,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 13, color: AppColors.subtitle(context)),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
