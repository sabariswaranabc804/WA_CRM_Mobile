import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/chat/data/chat_repository.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_params.dart';
import 'package:wa_crm_mobile/features/chat/presentation/screens/chat_thread_screen.dart';
import 'package:wa_crm_mobile/features/contacts/data/contacts_repository.dart';
import 'package:wa_crm_mobile/features/contacts/domain/models/contact.dart';
import 'package:wa_crm_mobile/features/contacts/presentation/controllers/contacts_controller.dart';
import 'package:wa_crm_mobile/features/contacts/presentation/widgets/contact_form_sheet.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class ContactDetailScreen extends ConsumerStatefulWidget {
  final int contactId;

  const ContactDetailScreen({super.key, required this.contactId});

  @override
  ConsumerState<ContactDetailScreen> createState() => _ContactDetailScreenState();
}

class _ContactDetailScreenState extends ConsumerState<ContactDetailScreen> {
  Contact? _contact;
  bool _loading = true;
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
      setState(() {
        _error = 'Failed to load contact details: $e';
        _loading = false;
      });
    }
  }

  Future<void> _deleteContact() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Contact'),
        content: Text('Are you sure you want to delete ${_contact?.displayName}? This action cannot be undone.'),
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
    if (_contact == null) return;
    try {
      final chatRepo = ref.read(chatRepositoryProvider);
      final convs = await chatRepo.listConversations(
        ListConversationsParams(search: _contact!.phone, limit: 10),
      );

      final match = convs.data.where((c) => c.contactId == _contact!.id);

      if (!mounted) return;
      if (match.isNotEmpty) {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => ChatThreadScreen(conversation: match.first),
          ),
        );
      } else {
        final newConv = await chatRepo.startConversation(
          StartConversationParams(
            contactId: _contact!.id,
            phone: _contact!.phone,
          ),
        );
        if (!mounted) return;
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => ChatThreadScreen(conversation: newConv),
          ),
        );
      }
    } catch (e) {
      if (mounted) showAppSnack(context, 'Could not start chat: $e', isError: true);
    }
  }

  void _editContact() async {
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
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(_error ?? 'Contact not found'),
              const SizedBox(height: 12),
              FilledButton(onPressed: _loadContact, child: const Text('Retry')),
            ],
          ),
        ),
      );
    }

    final c = _contact!;
    final subtitleColor = AppColors.subtitle(context);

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
            // Header card
            Center(
              child: Column(
                children: [
                  AppAvatar(name: c.displayName, id: c.id, radius: 42),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    c.displayName,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Text(c.phone, style: TextStyle(fontSize: 15, color: subtitleColor)),
                  if (c.optedOut) ...[
                    const SizedBox(height: 8),
                    const AppBadge(
                      label: 'Customer Opted Out of Marketing',
                      color: AppColors.danger,
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // Message action button
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _startChat,
                icon: const Icon(Icons.chat_bubble_outline_rounded),
                label: const Text('Send WhatsApp Message'),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary500,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                  ),
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // Details card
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
                  _infoRow('Status', c.status.toUpperCase()),
                  _infoRow('Phone', c.phone),
                  if (c.email != null && c.email!.isNotEmpty)
                    _infoRow('Email', c.email!),
                  if (c.tags.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    const Text('Tags', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: c.tags.map((t) {
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppColors.primary50,
                            borderRadius: BorderRadius.circular(AppRadius.sm),
                          ),
                          child: Text(
                            t.name,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary700,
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
          Text(label, style: TextStyle(fontSize: 13, color: AppColors.subtitle(context))),
          Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
