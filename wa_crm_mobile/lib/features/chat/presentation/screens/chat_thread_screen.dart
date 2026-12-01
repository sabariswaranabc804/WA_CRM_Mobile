import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:wa_crm_mobile/core/auth/permission_guard.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/utils/formatters.dart';
import 'package:wa_crm_mobile/features/auth/presentation/controllers/auth_controller.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_conversation.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_message.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/chat_thread_controller.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/chat_thread_state.dart';
import 'package:wa_crm_mobile/features/chat/presentation/screens/chat_contact_info_screen.dart';
import 'package:wa_crm_mobile/features/chat/presentation/widgets/chat_message_bubble.dart';
import 'package:wa_crm_mobile/features/chat/presentation/widgets/chat_template_send_sheet.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class ChatThreadScreen extends ConsumerStatefulWidget {
  final ChatConversationDataItem conversation;

  const ChatThreadScreen({super.key, required this.conversation});

  @override
  ConsumerState<ChatThreadScreen> createState() => _ChatThreadScreenState();
}

class _ChatThreadScreenState extends ConsumerState<ChatThreadScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _composerController = TextEditingController();
  final ImagePicker _imagePicker = ImagePicker();

  bool _didInitialScroll = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    Future.microtask(() {
      if (!mounted) return;
      ref
          .read(chatThreadControllerProvider(widget.conversation.id).notifier)
          .setInitialConversation(widget.conversation);
    });
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    // Load older messages when scrolled near top (ascending chronological order).
    if (_scrollController.position.pixels <= 120) {
      ref
          .read(chatThreadControllerProvider(widget.conversation.id).notifier)
          .loadOlderMessages();
    }
  }

  void _scrollToBottom({bool animate = true}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      final maxExtent = _scrollController.position.maxScrollExtent;
      if (animate) {
        _scrollController.animateTo(
          maxExtent,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
        );
      } else {
        _scrollController.jumpTo(maxExtent);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _composerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = chatThreadControllerProvider(widget.conversation.id);
    final threadState = ref.watch(provider);
    final controller = ref.read(provider.notifier);

    ref.listen<ChatThreadState>(provider, (previous, next) {
      if (next.errorMessage != null &&
          next.errorMessage != previous?.errorMessage &&
          next.errorMessage!.isNotEmpty) {
        showAppSnack(context, next.errorMessage!, isError: true);
        controller.clearError();
      }

      // Initial load finished -> jump straight to bottom (latest message).
      if (!_didInitialScroll && !next.isLoading && next.entries.isNotEmpty) {
        _didInitialScroll = true;
        _scrollToBottom(animate: false);
      } else if (previous != null &&
          next.entries.length > previous.entries.length &&
          !next.isLoadingOlder &&
          !previous.isLoadingOlder) {
        // New message appended at bottom.
        _scrollToBottom();
      }
    });

    final conv = threadState.conversation ?? widget.conversation;
    final contactName = conv.contactName?.trim().isNotEmpty == true
        ? conv.contactName!
        : (conv.contactPhone?.trim().isNotEmpty == true
            ? conv.contactPhone!
            : 'Unknown');
    final avatarSeed =
        int.tryParse(conv.contactId) ?? conv.contactName?.hashCode ?? conv.id.hashCode;

    final isSessionClosed = conv.sessionWindow?.state == 'closed' ||
        (conv.sessionWindow == null && !conv.withinSessionWindow);
    final secondsRemaining = conv.sessionWindow?.secondsRemaining ?? 0;

    return Scaffold(
      backgroundColor: AppColors.chatBackground(context),
      appBar: AppBar(
        backgroundColor: AppColors.surface(context),
        surfaceTintColor: Colors.transparent,
        elevation: 0.5,
        titleSpacing: 0,
        title: InkWell(
          onTap: () => _openContactInfo(conv),
          borderRadius: BorderRadius.circular(AppRadius.md),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
            child: Row(
              children: [
                AppAvatar(name: contactName, id: avatarSeed, radius: 19),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        contactName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        _buildHeaderSubtitle(
                          conv.contactPhone,
                          isSessionClosed,
                          secondsRemaining,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11.5,
                          color: AppColors.subtitle(context),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.xs),
            child: Center(child: AppBadge.status(conv.status)),
          ),
          IconButton(
            tooltip: 'Contact info & tags',
            icon: const Icon(Icons.info_outline_rounded),
            onPressed: () => _openContactInfo(conv),
          ),
          IconButton(
            tooltip: 'Refresh thread',
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () => controller.loadThread(refresh: true),
          ),
        ],
      ),
      body: Column(
        children: [
          if (isSessionClosed) _buildSessionClosedBanner(context, controller),
          Expanded(
            child: _buildThreadList(context, threadState, controller),
          ),
          _buildComposer(context, threadState, controller, isSessionClosed),
        ],
      ),
    );
  }

  Widget _buildSessionClosedBanner(
    BuildContext context,
    ChatThreadController controller,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      color: isDark ? AppColors.warning900.withValues(alpha: 0.35) : AppColors.warning50,
      child: Row(
        children: [
          const Icon(
            Icons.access_time_filled_rounded,
            color: AppColors.warning,
            size: 18,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              '24h WhatsApp window closed. Send a template to re-open chat.',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
          TextButton(
            onPressed: () => _openTemplatePicker(controller),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
              visualDensity: VisualDensity.compact,
            ),
            child: Text(
              'Template',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: AppColors.accent(context),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildThreadList(
    BuildContext context,
    ChatThreadState state,
    ChatThreadController controller,
  ) {
    if (state.isLoading && state.entries.isEmpty) {
      return const Center(child: AppLoader());
    }

    if (state.errorMessage != null && state.entries.isEmpty) {
      return AppErrorState(
        message: state.errorMessage!,
        onRetry: () => controller.loadThread(refresh: true),
      );
    }

    if (state.entries.isEmpty) {
      return const AppEmptyState(
        icon: Icons.chat_outlined,
        title: 'No messages yet',
        message: 'Send a message or template to start this conversation.',
      );
    }

    // Lookup map for quoted reply context matching (provider_message_id -> entry).
    final byProviderId = <String, ChatThreadEntry>{
      for (final e in state.entries)
        if (e.providerMessageId != null && e.providerMessageId!.isNotEmpty)
          e.providerMessageId!: e,
    };

    return RefreshIndicator(
      color: AppColors.accent(context),
      onRefresh: () => controller.loadThread(refresh: true),
      child: ListView.builder(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        itemCount: state.entries.length + (state.isLoadingOlder ? 1 : 0),
        itemBuilder: (context, index) {
          if (state.isLoadingOlder && index == 0) {
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
              child: Center(
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            );
          }

          final entryIdx = state.isLoadingOlder ? index - 1 : index;
          final entry = state.entries[entryIdx];
          final prevEntry = entryIdx > 0 ? state.entries[entryIdx - 1] : null;

          final showDayDivider = _shouldShowDayDivider(prevEntry, entry);
          final quotedId = entry.quotedProviderMessageId;
          final quotedEntry = quotedId != null ? byProviderId[quotedId] : null;
          final canAssign = can(ref, 'inbox.assign');
          final currentUserName =
              ref.read(authControllerProvider).authModel?.data.user.name;
          final canDeleteThisNote = entry.isNote &&
              !entry.isOptimistic &&
              (canAssign ||
                  (currentUserName != null &&
                      entry.authorName == currentUserName));

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (showDayDivider) _buildDayPill(context, entry.createdAt),
              ChatMessageBubble(
                entry: entry,
                quotedEntry: quotedEntry,
                onRetry: entry.hasFailed
                    ? () => controller.retryFailedEntry(entry)
                    : null,
                onDeleteNote: canDeleteThisNote
                    ? () => _confirmDeleteNote(entry.id, controller)
                    : null,
              ),
            ],
          );
        },
      ),
    );
  }

  bool _shouldShowDayDivider(
    ChatThreadEntry? prev,
    ChatThreadEntry current,
  ) {
    final currentDt = current.createdAt != null
        ? DateTime.tryParse(current.createdAt!)?.toLocal()
        : null;
    if (currentDt == null) return false;
    if (prev == null || prev.createdAt == null) return true;
    final prevDt = DateTime.tryParse(prev.createdAt!)?.toLocal();
    if (prevDt == null) return true;

    return prevDt.year != currentDt.year ||
        prevDt.month != currentDt.month ||
        prevDt.day != currentDt.day;
  }

  Widget _buildDayPill(BuildContext context, String? isoDate) {
    final dt = isoDate != null ? DateTime.tryParse(isoDate)?.toLocal() : null;
    if (dt == null) return const SizedBox.shrink();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: isDark ? AppColors.gray800 : Colors.white.withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(AppRadius.pill),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 2,
              ),
            ],
          ),
          child: Text(
            dayDivider(dt),
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppColors.subtitle(context),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildComposer(
    BuildContext context,
    ChatThreadState state,
    ChatThreadController controller,
    bool isSessionClosed,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = AppColors.accent(context);
    final isNote = state.isNoteMode;
    final disableFreeText = isSessionClosed && !isNote;

    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: isNote ? AppColors.noteBg(context) : AppColors.surface(context),
          border: Border(
            top: BorderSide(
              color: isNote ? AppColors.noteBorder(context) : AppColors.border(context),
            ),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // Internal Note toggle
            IconButton(
              tooltip: isNote ? 'Switch to Reply' : 'Switch to Internal Note',
              icon: Icon(
                isNote ? Icons.edit_note_rounded : Icons.sticky_note_2_outlined,
                color: isNote ? AppColors.noteText(context) : AppColors.subtitle(context),
              ),
              onPressed: controller.toggleNoteMode,
            ),

            // Attachment & Template Picker
            if (!isNote)
              IconButton(
                tooltip: 'Attach or Template',
                icon: Icon(
                  Icons.add_circle_outline_rounded,
                  color: accent,
                ),
                onPressed: () =>
                    _showAttachmentOptions(context, controller, isSessionClosed),
              ),

            // Input Field
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.gray950 : AppColors.slate100,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: isNote
                        ? AppColors.noteBorder(context)
                        : AppColors.border(context),
                  ),
                ),
                child: TextField(
                  controller: _composerController,
                  enabled: !disableFreeText,
                  textCapitalization: TextCapitalization.sentences,
                  keyboardType: TextInputType.multiline,
                  maxLines: 4,
                  minLines: 1,
                  decoration: InputDecoration(
                    hintText: isNote
                        ? 'Add internal team note...'
                        : (disableFreeText
                            ? '24h window closed — use Template'
                            : 'Message'),
                    hintStyle: TextStyle(
                      fontSize: 14.5,
                      color: AppColors.subtitle(context),
                    ),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    filled: false,
                    contentPadding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
            ),

            const SizedBox(width: 6),

            // Send Button
            IconButton.filled(
              tooltip: isNote ? 'Save Note' : 'Send',
              style: IconButton.styleFrom(
                backgroundColor: isNote ? AppColors.warning : accent,
                foregroundColor: Colors.white,
                minimumSize: const Size(44, 44),
              ),
              icon: state.isSending
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : Icon(
                      isNote ? Icons.check_rounded : Icons.send_rounded,
                      size: 20,
                    ),
              onPressed: state.isSending
                  ? null
                  : () {
                      if (disableFreeText) {
                        _openTemplatePicker(controller);
                        return;
                      }
                      final text = _composerController.text;
                      if (text.trim().isEmpty) return;
                      _composerController.clear();
                      controller.sendTextOrNote(text);
                    },
            ),
          ],
        ),
      ),
    );
  }

  void _showAttachmentOptions(
    BuildContext context,
    ChatThreadController controller,
    bool isSessionClosed,
  ) {
    final accent = AppColors.accent(context);
    showModalBottomSheet<void>(
      context: context,
      builder: (sheetCtx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: CircleAvatar(
                  backgroundColor: accent.withValues(alpha: 0.14),
                  child: Icon(Icons.bookmark_added_rounded, color: accent),
                ),
                title: const Text('Send WhatsApp Template'),
                subtitle: const Text('Approved templates (works anytime)'),
                onTap: () {
                  Navigator.of(sheetCtx).pop();
                  _openTemplatePicker(controller);
                },
              ),
              if (!isSessionClosed) ...[
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppColors.info.withValues(alpha: 0.14),
                    child: const Icon(Icons.photo_library_rounded, color: AppColors.info),
                  ),
                  title: const Text('Photo from Gallery'),
                  onTap: () {
                    Navigator.of(sheetCtx).pop();
                    _pickImage(ImageSource.gallery, controller);
                  },
                ),
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppColors.secondary.withValues(alpha: 0.14),
                    child: const Icon(Icons.camera_alt_rounded, color: AppColors.secondary),
                  ),
                  title: const Text('Camera'),
                  onTap: () {
                    Navigator.of(sheetCtx).pop();
                    _pickImage(ImageSource.camera, controller);
                  },
                ),
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppColors.warning.withValues(alpha: 0.14),
                    child: const Icon(Icons.insert_drive_file_rounded, color: AppColors.warning),
                  ),
                  title: const Text('Document (PDF, DOC, XLS)'),
                  onTap: () {
                    Navigator.of(sheetCtx).pop();
                    _pickDocument(controller);
                  },
                ),
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: accent.withValues(alpha: 0.14),
                    child: Icon(Icons.videocam_rounded, color: accent),
                  ),
                  title: const Text('Video from Gallery'),
                  onTap: () {
                    Navigator.of(sheetCtx).pop();
                    _pickVideo(controller);
                  },
                ),
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppColors.danger.withValues(alpha: 0.14),
                    child: const Icon(Icons.audiotrack_rounded, color: AppColors.danger),
                  ),
                  title: const Text('Audio File'),
                  onTap: () {
                    Navigator.of(sheetCtx).pop();
                    _pickAudio(controller);
                  },
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _buildHeaderSubtitle(
    String? phone,
    bool isClosed,
    int secondsRemaining,
  ) {
    final parts = <String>[];
    if (phone != null && phone.isNotEmpty) {
      parts.add(phone);
    }
    if (!isClosed && secondsRemaining > 0) {
      final hrs = secondsRemaining ~/ 3600;
      final mins = (secondsRemaining % 3600) ~/ 60;
      parts.add('${hrs}h ${mins.toString().padLeft(2, '0')}m window');
    } else if (isClosed) {
      parts.add('Tap for contact info');
    }
    return parts.isEmpty ? 'Tap for contact info' : parts.join(' • ');
  }

  void _openContactInfo(ChatConversationDataItem conv) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ChatContactInfoScreen(initialConversation: conv),
      ),
    );
  }

  Future<void> _confirmDeleteNote(
    String noteId,
    ChatThreadController controller,
  ) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Internal Note'),
        content: const Text('Are you sure you want to delete this note?'),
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

  Future<void> _openTemplatePicker(ChatThreadController controller) async {
    final payload = await showModalBottomSheet<SelectedTemplateSendPayload>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const ChatTemplateSendSheet(),
    );
    if (payload == null || !mounted) return;

    await controller.sendTemplate(
      templateId: payload.templateId,
      templateName: payload.templateName,
      previewBody: payload.previewBody,
      headerType: payload.headerType,
      headerText: payload.headerText,
      headerMediaUrl: payload.headerMediaUrl,
      bodyValues: payload.bodyValues,
      templateParams: payload.templateParams,
    );
  }

  Future<void> _pickImage(
    ImageSource source,
    ChatThreadController controller,
  ) async {
    final file = await _imagePicker.pickImage(source: source, imageQuality: 85);
    if (file == null || !mounted) return;
    await controller.sendMedia(filePath: file.path, contentType: 'image');
  }

  Future<void> _pickDocument(ChatThreadController controller) async {
    final file = await FilePicker.pickFile(type: FileType.any);
    final path = file?.path;
    if (path == null || !mounted) return;
    await controller.sendMedia(filePath: path, contentType: 'document');
  }

  Future<void> _pickVideo(ChatThreadController controller) async {
    final file = await _imagePicker.pickVideo(source: ImageSource.gallery);
    if (file == null || !mounted) return;
    await controller.sendMedia(filePath: file.path, contentType: 'video');
  }

  Future<void> _pickAudio(ChatThreadController controller) async {
    final file = await FilePicker.pickFile(type: FileType.audio);
    final path = file?.path;
    if (path == null || !mounted) return;
    await controller.sendMedia(filePath: path, contentType: 'audio');
  }
}
