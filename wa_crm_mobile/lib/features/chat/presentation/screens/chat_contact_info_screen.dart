import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wa_crm_mobile/core/auth/permission_guard.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/utils/formatters.dart';
import 'package:wa_crm_mobile/features/auth/presentation/controllers/auth_controller.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_conversation.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_message.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/chat_thread_controller.dart';
import 'package:wa_crm_mobile/features/chat/presentation/screens/chat_media_gallery_screen.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class ChatContactInfoScreen extends ConsumerStatefulWidget {
  final ChatConversationDataItem initialConversation;

  const ChatContactInfoScreen({
    super.key,
    required this.initialConversation,
  });

  @override
  ConsumerState<ChatContactInfoScreen> createState() =>
      _ChatContactInfoScreenState();
}

class _ChatContactInfoScreenState extends ConsumerState<ChatContactInfoScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (!mounted) return;
      ref
          .read(
            chatThreadControllerProvider(widget.initialConversation.id).notifier,
          )
          .loadContactInfo();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = chatThreadControllerProvider(widget.initialConversation.id);
    final state = ref.watch(provider);
    final controller = ref.read(provider.notifier);

    final conv = state.conversation ?? widget.initialConversation;
    final info = state.contactInfo;
    final accent = AppColors.accent(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final displayName = info?.fullName?.trim().isNotEmpty == true
        ? info!.fullName!
        : (info?.name?.trim().isNotEmpty == true
            ? info!.name!
            : (conv.contactName?.trim().isNotEmpty == true
                ? conv.contactName!
                : (conv.contactPhone ?? 'Unknown')));

    final phone = info?.phone ?? conv.contactPhone ?? '';
    final email = info?.email ?? conv.contactEmail;
    final tags = info?.tags ?? const <String>[];
    final notes = state.entries.where((e) => e.isNote).toList();
    final avatarSeed =
        int.tryParse(conv.contactId) ?? displayName.hashCode;

    final canEditContact = can(ref, 'inbox.contact.edit');
    final canAssign = can(ref, 'inbox.assign');
    final currentUserName =
        ref.read(authControllerProvider).authModel?.data.user.name;

    final sessionState = conv.sessionWindow?.state;
    final secondsRemaining = conv.sessionWindow?.secondsRemaining ?? 0;
    final isSessionOpen =
        sessionState == 'open' || (sessionState == null && conv.withinSessionWindow);

    return Scaffold(
      backgroundColor: isDark ? AppColors.gray950 : AppColors.slate100,
      appBar: AppBar(
        backgroundColor: AppColors.surface(context),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Contact info',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        actions: [
          if (canEditContact)
            IconButton(
              tooltip: 'Edit name',
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => _showEditNameDialog(displayName, controller),
            ),
        ],
      ),
      body: RefreshIndicator(
        color: accent,
        onRefresh: () => controller.loadContactInfo(),
        child: ListView(
          padding: const EdgeInsets.only(bottom: AppSpacing.xxl),
          children: [
            // 1. WhatsApp Hero Profile Header
            Container(
              color: AppColors.surface(context),
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.lg,
                AppSpacing.lg,
                AppSpacing.xl,
              ),
              child: Column(
                children: [
                  AppAvatar(name: displayName, id: avatarSeed, radius: 44),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    displayName,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (phone.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      phone,
                      style: TextStyle(
                        fontSize: 15,
                        color: AppColors.subtitle(context),
                      ),
                    ),
                  ],
                  if (email != null && email.trim().isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      email,
                      style: TextStyle(
                        fontSize: 13.5,
                        color: AppColors.subtitle(context),
                      ),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.lg),

                  // Quick WhatsApp Action Tiles
                  Row(
                    children: [
                      Expanded(
                        child: _QuickActionBox(
                          icon: Icons.call_rounded,
                          label: 'Call',
                          color: accent,
                          enabled: phone.isNotEmpty && !phone.contains('*'),
                          onTap: () => launchUrl(
                            Uri.parse('tel:$phone'),
                            mode: LaunchMode.externalApplication,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: _QuickActionBox(
                          icon: Icons.copy_rounded,
                          label: 'Copy No.',
                          color: accent,
                          enabled: phone.isNotEmpty && !phone.contains('*'),
                          onTap: () async {
                            await Clipboard.setData(ClipboardData(text: phone));
                            if (context.mounted) {
                              showAppSnack(context, 'Phone number copied');
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: _QuickActionBox(
                          icon: Icons.sync_rounded,
                          label: 'Refresh',
                          color: accent,
                          enabled: !state.isLoadingContact,
                          onTap: () => controller.loadContactInfo(),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.sm),

            // 2. WhatsApp Media, Links, and Docs Gallery Preview
            _MediaLinksDocsCard(
              entries: state.entries,
              onOpenGallery: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ChatMediaGalleryScreen(
                      conversationId: conv.id,
                      contactId: conv.contactId,
                      contactName: displayName,
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: AppSpacing.sm),

            // 3. Labels / Tags Section
            _SectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.label_outline_rounded, size: 18, color: accent),
                          const SizedBox(width: 8),
                          const Text(
                            'Tags & Labels',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      TextButton.icon(
                        onPressed: state.isSavingContact
                            ? null
                            : () => _showAddTagSheet(
                                  tags,
                                  state.availableTags
                                      .map((t) => t.name)
                                      .toList(),
                                  controller,
                                ),
                        icon: const Icon(Icons.add_rounded, size: 18),
                        label: const Text('Add tag'),
                        style: TextButton.styleFrom(
                          visualDensity: VisualDensity.compact,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  if (state.isLoadingContact && info == null)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: Center(
                        child: SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ),
                    )
                  else if (tags.isEmpty)
                    Text(
                      'No tags applied yet',
                      style: TextStyle(
                        fontSize: 13.5,
                        color: AppColors.subtitle(context),
                      ),
                    )
                  else
                    Wrap(
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.xs,
                      children: tags.map((tag) {
                        return Chip(
                          label: Text(
                            tag,
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: accent,
                            ),
                          ),
                          backgroundColor: isDark
                              ? accent.withValues(alpha: 0.18)
                              : AppColors.primary50,
                          side: BorderSide(
                            color: accent.withValues(alpha: 0.35),
                          ),
                          deleteIcon: Icon(Icons.close_rounded, size: 16, color: accent),
                          onDeleted: state.isSavingContact
                              ? null
                              : () {
                                  final next = tags.where((t) => t != tag).toList();
                                  controller.updateContactTags(next);
                                },
                        );
                      }).toList(),
                    ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.sm),

            // 3. Conversation Details Section
            _SectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Conversation Details',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _InfoRow(
                    icon: Icons.chat_bubble_outline_rounded,
                    label: 'Status',
                    trailing: AppBadge.status(conv.status),
                  ),
                  const Divider(height: 20),
                  _InfoRow(
                    icon: Icons.person_outline_rounded,
                    label: 'Assigned to',
                    value: conv.assignedToName ?? 'Unassigned',
                  ),
                  const Divider(height: 20),
                  _InfoRow(
                    icon: Icons.access_time_rounded,
                    label: '24h Session Window',
                    value: isSessionOpen
                        ? _formatSessionRemaining(secondsRemaining)
                        : 'Closed (Template only)',
                    valueColor: isSessionOpen ? AppColors.success : AppColors.warning,
                  ),
                  const Divider(height: 20),
                  _InfoRow(
                    icon: Icons.forum_outlined,
                    label: 'Total Entries',
                    value: '${state.totalCount > 0 ? state.totalCount : state.entries.length}',
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.sm),

            // 4. Internal Notes Section
            _SectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.sticky_note_2_outlined,
                        size: 18,
                        color: AppColors.warning,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Internal Notes (${notes.length})',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  if (notes.isEmpty)
                    Text(
                      'No internal notes in loaded messages',
                      style: TextStyle(
                        fontSize: 13.5,
                        color: AppColors.subtitle(context),
                      ),
                    )
                  else
                    Column(
                      children: notes.map((note) {
                        final canDelete = canAssign ||
                            (currentUserName != null &&
                                note.authorName == currentUserName);
                        final dt = note.createdAt != null
                            ? DateTime.tryParse(note.createdAt!)?.toLocal()
                            : null;

                        return Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(top: AppSpacing.sm),
                          padding: const EdgeInsets.all(AppSpacing.md),
                          decoration: BoxDecoration(
                            color: AppColors.noteBg(context),
                            borderRadius: BorderRadius.circular(AppRadius.md),
                            border: Border.all(
                              color: AppColors.noteBorder(context),
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${note.displayAuthor} • ${fullDateTime(dt)}',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.noteText(context),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      note.displayBody,
                                      style: TextStyle(
                                        fontSize: 13.5,
                                        color: AppColors.noteText(context),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (canDelete && !note.isOptimistic)
                                IconButton(
                                  tooltip: 'Delete note',
                                  icon: Icon(
                                    Icons.delete_outline_rounded,
                                    size: 19,
                                    color: AppColors.noteText(context),
                                  ),
                                  onPressed: () =>
                                      _confirmDeleteNote(note.id, controller),
                                ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                ],
              ),
            ),

            if (canAssign && conv.status.toLowerCase() != 'closed') ...[
              const SizedBox(height: AppSpacing.sm),
              _SectionCard(
                padding: EdgeInsets.zero,
                child: ListTile(
                  leading: const Icon(
                    Icons.block_rounded,
                    color: AppColors.danger,
                  ),
                  title: const Text(
                    'Close Conversation',
                    style: TextStyle(
                      color: AppColors.danger,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onTap: () => _confirmCloseConversation(controller),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _formatSessionRemaining(int seconds) {
    if (seconds <= 0) return 'Open — free text allowed';
    final hours = seconds ~/ 3600;
    final mins = (seconds % 3600) ~/ 60;
    return 'Open — ${hours}h ${mins.toString().padLeft(2, '0')}m left';
  }

  Future<void> _showEditNameDialog(
    String currentName,
    ChatThreadController controller,
  ) async {
    final nameController = TextEditingController(text: currentName);
    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit Contact Name'),
        content: TextField(
          controller: nameController,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(
            labelText: 'Full name',
            hintText: 'Enter contact name',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (saved == true && mounted) {
      final ok = await controller.updateContactName(nameController.text);
      if (ok && mounted) {
        showAppSnack(context, 'Contact name updated');
      }
    }
    nameController.dispose();
  }

  Future<void> _showAddTagSheet(
    List<String> currentTags,
    List<String> availableTags,
    ChatThreadController controller,
  ) async {
    final tagController = TextEditingController();
    final suggestions = availableTags
        .where((t) => !currentTags.contains(t))
        .toList();

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetCtx) => Padding(
        padding: EdgeInsets.only(
          left: AppSpacing.lg,
          right: AppSpacing.lg,
          top: AppSpacing.lg,
          bottom: MediaQuery.of(sheetCtx).viewInsets.bottom + AppSpacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Add Tag',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: tagController,
                    autofocus: suggestions.isEmpty,
                    decoration: const InputDecoration(
                      labelText: 'Tag name',
                      hintText: 'e.g. vip, follow-up',
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                FilledButton(
                  onPressed: () async {
                    final value = tagController.text.trim();
                    if (value.isEmpty) return;
                    Navigator.of(sheetCtx).pop();
                    await controller.updateContactTags([...currentTags, value]);
                  },
                  child: const Text('Add'),
                ),
              ],
            ),
            if (suggestions.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.md),
              Text(
                'Suggested tags',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.subtitle(context),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.xs,
                children: suggestions.map((tag) {
                  return ActionChip(
                    label: Text(tag),
                    onPressed: () async {
                      Navigator.of(sheetCtx).pop();
                      await controller.updateContactTags([...currentTags, tag]);
                    },
                  );
                }).toList(),
              ),
            ],
          ],
        ),
      ),
    );
    tagController.dispose();
  }

  Future<void> _confirmDeleteNote(
    String noteId,
    ChatThreadController controller,
  ) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Internal Note'),
        content: const Text('Are you sure you want to delete this internal note?'),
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
    if (confirm == true && mounted) {
      final ok = await controller.deleteNote(noteId);
      if (ok && mounted) {
        showAppSnack(context, 'Internal note deleted');
      }
    }
  }

  Future<void> _confirmCloseConversation(ChatThreadController controller) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Close Conversation'),
        content: const Text(
          'Mark this conversation as closed? You can still view history later.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.danger),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Close Chat'),
          ),
        ],
      ),
    );
    if (confirm == true && mounted) {
      final ok = await controller.closeConversation();
      if (ok && mounted) {
        showAppSnack(context, 'Conversation closed');
        Navigator.of(context).pop();
      }
    }
  }
}

class _SectionCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const _SectionCard({
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface(context),
      padding: padding,
      child: child,
    );
  }
}

class _QuickActionBox extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final bool enabled;
  final VoidCallback onTap;

  const _QuickActionBox({
    required this.icon,
    required this.label,
    required this.color,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return InkWell(
      onTap: enabled ? onTap : null,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isDark ? AppColors.gray800 : AppColors.slate50,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: AppColors.border(context)),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 20,
              color: enabled ? color : AppColors.subtitle(context),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: enabled ? color : AppColors.subtitle(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? value;
  final Color? valueColor;
  final Widget? trailing;

  const _InfoRow({
    required this.icon,
    required this.label,
    this.value,
    this.valueColor,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.subtitle(context)),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13.5,
              color: AppColors.subtitle(context),
            ),
          ),
        ),
        if (trailing != null)
          trailing!
        else if (value != null)
          Flexible(
            child: Text(
              value!,
              textAlign: TextAlign.end,
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: valueColor ?? Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
      ],
    );
  }
}

class _MediaLinksDocsCard extends StatelessWidget {
  final List<ChatThreadEntry> entries;
  final VoidCallback onOpenGallery;

  const _MediaLinksDocsCard({
    required this.entries,
    required this.onOpenGallery,
  });

  @override
  Widget build(BuildContext context) {
    final mediaAndDocs = entries
        .where(
          (e) =>
              !e.isNote &&
              (e.contentType.toLowerCase() == 'image' ||
                  e.contentType.toLowerCase() == 'video' ||
                  e.contentType.toLowerCase() == 'document'),
        )
        .toList()
        .reversed
        .toList();

    final linkRegex = RegExp(r'https?://[^\s<>"\]\)]+', caseSensitive: false);
    final linkCount = entries.fold<int>(
      0,
      (sum, e) => sum + linkRegex.allMatches(e.displayBody).length,
    );
    final totalCount = mediaAndDocs.length + linkCount;
    final accent = AppColors.accent(context);

    return InkWell(
      onTap: onOpenGallery,
      child: Container(
        color: AppColors.surface(context),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Media, links, and docs',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.subtitle(context),
                  ),
                ),
                const Spacer(),
                Text(
                  '$totalCount',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: accent,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 20,
                  color: AppColors.subtitle(context),
                ),
              ],
            ),
            if (mediaAndDocs.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.sm),
              SizedBox(
                height: 62,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: mediaAndDocs.length.clamp(0, 8),
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, idx) {
                    final e = mediaAndDocs[idx];
                    final type = e.contentType.toLowerCase();
                    final icon = switch (type) {
                      'image' => Icons.image_rounded,
                      'video' => Icons.videocam_rounded,
                      _ => Icons.insert_drive_file_rounded,
                    };
                    final label = type == 'document'
                        ? (e.mediaFilename ?? 'Doc')
                        : type.toUpperCase();

                    return Container(
                      width: 62,
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: accent.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(AppRadius.md),
                        border: Border.all(
                          color: accent.withValues(alpha: 0.2),
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(icon, size: 22, color: accent),
                          const SizedBox(height: 3),
                          Text(
                            label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: AppColors.subtitle(context),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
