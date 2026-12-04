import 'dart:async';
import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:open_filex/open_filex.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/media_cache.dart';
import 'package:wa_crm_mobile/core/utils/formatters.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_message.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class ChatMessageBubble extends ConsumerWidget {
  final ChatThreadEntry entry;
  final ChatThreadEntry? quotedEntry;
  final bool isFirstInGroup;
  final VoidCallback? onRetry;
  final VoidCallback? onDeleteNote;

  const ChatMessageBubble({
    super.key,
    required this.entry,
    this.quotedEntry,
    this.isFirstInGroup = true,
    this.onRetry,
    this.onDeleteNote,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final parsedDate = entry.createdAt != null
        ? DateTime.tryParse(entry.createdAt!)?.toLocal()
        : null;
    final timeStr = bubbleTime(parsedDate);

    if (entry.isNote) {
      return _InternalNoteBubble(
        entry: entry,
        timeStr: timeStr,
        onRetry: onRetry,
        onDeleteNote: onDeleteNote,
      );
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isOutbound = entry.isOutbound;
    final bubbleBg =
        isOutbound ? AppColors.bubbleOut(context) : AppColors.bubbleIn(context);
    final textColor = isOutbound
        ? (isDark ? Colors.white : AppColors.slate900)
        : Theme.of(context).colorScheme.onSurface;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        isOutbound ? AppSpacing.xxl : (isFirstInGroup ? 8 : 16),
        isFirstInGroup ? 5 : 2,
        isOutbound ? (isFirstInGroup ? 8 : 16) : AppSpacing.xxl,
        2,
      ),
      child: Align(
        alignment: isOutbound ? Alignment.centerRight : Alignment.centerLeft,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isOutbound && isFirstInGroup)
              CustomPaint(
                size: const Size(8, 12),
                painter: _BubbleTailPainter(color: bubbleBg, isOutbound: false),
              ),
            Flexible(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: MediaQuery.of(context).size.width * 0.78,
                ),
                child: GestureDetector(
                  onTap: entry.hasFailed ? onRetry : null,
                  child: Container(
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      color: bubbleBg,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(
                          !isOutbound && isFirstInGroup ? 2 : AppRadius.lg,
                        ),
                        topRight: Radius.circular(
                          isOutbound && isFirstInGroup ? 2 : AppRadius.lg,
                        ),
                        bottomLeft: const Radius.circular(AppRadius.lg),
                        bottomRight: const Radius.circular(AppRadius.lg),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.06),
                          blurRadius: 2.5,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(10, 8, 10, 6),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                        if (entry.isOutbound && entry.isSystem)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.bolt_rounded,
                                  size: 13,
                                  color: AppColors.accent(context),
                                ),
                                const SizedBox(width: 3),
                                Text(
                                  'Automated',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.accent(context),
                                  ),
                                ),
                              ],
                            ),
                          ),

                        if (entry.quotedProviderMessageId != null)
                          _QuotedContextBox(
                            quotedEntry: quotedEntry,
                            isButtonTap: entry.isButtonReply,
                            isDark: isDark,
                          ),

                        _buildMessageContent(context, textColor, isDark),

                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            if (entry.hasFailed)
                              Expanded(
                                child: Text(
                                  entry.errorMessage?.trim().isNotEmpty == true
                                      ? 'Failed: ${entry.errorMessage} • Tap to retry'
                                      : 'Failed • Tap to retry',
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.danger,
                                  ),
                                ),
                              ),
                            if (timeStr.isNotEmpty)
                              Text(
                                timeStr,
                                style: TextStyle(
                                  fontSize: 10.5,
                                  color: AppColors.subtitle(context)
                                      .withValues(alpha: 0.85),
                                ),
                              ),
                            if (isOutbound) ...[
                              const SizedBox(width: 4),
                              _StatusTickIcon(entry: entry),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),

                  if (entry.contentType == 'template' &&
                      entry.template != null &&
                      entry.template!.buttons.isNotEmpty)
                    _TemplateButtonsSection(
                      buttons: entry.template!.buttons,
                      isDark: isDark,
                    ),
                ],
              ),
            ),
          ),
        ),
            ),
            if (isOutbound && isFirstInGroup)
              CustomPaint(
                size: const Size(8, 12),
                painter: _BubbleTailPainter(color: bubbleBg, isOutbound: true),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageContent(
    BuildContext context,
    Color textColor,
    bool isDark,
  ) {
    switch (entry.contentType) {
      case 'template':
        return _TemplateContent(
          entry: entry,
          textColor: textColor,
          isDark: isDark,
        );
      case 'image':
        return _ImageMessageContent(
          entry: entry,
          textColor: textColor,
          isDark: isDark,
        );
      case 'document':
        return _DocumentMessageContent(
          entry: entry,
          textColor: textColor,
          isDark: isDark,
        );
      case 'video':
        return _VideoMessageContent(
          entry: entry,
          textColor: textColor,
          isDark: isDark,
        );
      case 'audio':
        return _AudioMessageContent(
          entry: entry,
          textColor: textColor,
          isDark: isDark,
        );
      case 'location':
        return _LocationMessageContent(
          entry: entry,
          textColor: textColor,
          isDark: isDark,
        );
      default:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (entry.isButtonReply)
              Padding(
                padding: const EdgeInsets.only(bottom: 3),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.reply_rounded,
                      size: 13,
                      color: AppColors.accent(context),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Button reply',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppColors.accent(context),
                      ),
                    ),
                  ],
                ),
              ),
            Text(
              entry.displayBody,
              style: TextStyle(
                fontSize: 14.5,
                height: 1.38,
                color: textColor,
              ),
            ),
            if (entry.isInteractiveFlow) ...[
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.black.withValues(alpha: 0.25)
                      : Colors.white.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                  border: Border.all(
                    color: AppColors.accent(context).withValues(alpha: 0.35),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.assignment_outlined,
                      size: 16,
                      color: AppColors.accent(context),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'WhatsApp Interactive Flow',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.accent(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        );
    }
  }
}

// =============================================================================
// INTERNAL NOTE BUBBLE
// =============================================================================

class _InternalNoteBubble extends StatelessWidget {
  final ChatThreadEntry entry;
  final String timeStr;
  final VoidCallback? onRetry;
  final VoidCallback? onDeleteNote;

  const _InternalNoteBubble({
    required this.entry,
    required this.timeStr,
    this.onRetry,
    this.onDeleteNote,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: 5),
      child: Center(
        child: GestureDetector(
          onTap: entry.hasFailed ? onRetry : null,
          child: Container(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.88,
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm + 2,
            ),
            decoration: BoxDecoration(
              color: AppColors.noteBg(context),
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: AppColors.noteBorder(context)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.lock_outline_rounded,
                      size: 13,
                      color: AppColors.noteText(context),
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        'Internal Note • ${entry.displayAuthor}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.noteText(context),
                        ),
                      ),
                    ),
                    if (timeStr.isNotEmpty)
                      Text(
                        timeStr,
                        style: TextStyle(
                          fontSize: 10.5,
                          color: AppColors.noteText(context).withValues(alpha: 0.75),
                        ),
                      ),
                    if (onDeleteNote != null) ...[
                      const SizedBox(width: 4),
                      InkWell(
                        onTap: onDeleteNote,
                        child: Icon(
                          Icons.delete_outline_rounded,
                          size: 16,
                          color: AppColors.noteText(context),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  entry.displayBody,
                  style: TextStyle(
                    fontSize: 13.5,
                    height: 1.35,
                    color: AppColors.noteText(context),
                  ),
                ),
                if (entry.hasFailed)
                  const Padding(
                    padding: EdgeInsets.only(top: 4),
                    child: Text(
                      'Failed to save note • Tap to retry',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppColors.danger,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// QUOTED CONTEXT STRIP
// =============================================================================

class _QuotedContextBox extends StatelessWidget {
  final ChatThreadEntry? quotedEntry;
  final bool isButtonTap;
  final bool isDark;

  const _QuotedContextBox({
    this.quotedEntry,
    required this.isButtonTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.accent(context);
    final preview = quotedEntry?.displayBody ??
        (isButtonTap ? 'Interactive message' : 'Original message');

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.black.withValues(alpha: 0.25)
            : Colors.black.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border(
          left: BorderSide(color: accent, width: 3.5),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            quotedEntry?.isOutbound == true
                ? (quotedEntry?.displayAuthor ?? 'BulkChat')
                : 'Customer',
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: accent,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            preview.replaceAll('\n', ' '),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              color: AppColors.subtitle(context),
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// TEMPLATE MESSAGE CONTENT + HEADER MEDIA + ACTION BUTTONS
// =============================================================================

class _TemplateContent extends StatelessWidget {
  final ChatThreadEntry entry;
  final Color textColor;
  final bool isDark;

  const _TemplateContent({
    required this.entry,
    required this.textColor,
    required this.isDark,
  });

  String _resolveMediaLabel(
    String? headerType,
    List<String> candidates,
  ) {
    final filename = entry.mediaFilename?.trim();
    if (filename != null && filename.isNotEmpty) {
      return filename;
    }
    for (final raw in candidates) {
      final parsed = Uri.tryParse(raw.trim());
      if (parsed != null && parsed.pathSegments.isNotEmpty) {
        final last = Uri.decodeComponent(parsed.pathSegments.last).trim();
        if (last.isNotEmpty) return last;
      }
    }
    return headerType == 'VIDEO' ? 'Video attachment' : 'Document attachment';
  }

  String _resolveMediaBadge(String? headerType, String label) {
    final dotIndex = label.lastIndexOf('.');
    if (dotIndex > 0 && dotIndex < label.length - 1) {
      final ext = label.substring(dotIndex + 1).toUpperCase();
      if (ext.length <= 5) return ext;
    }
    return headerType == 'VIDEO' ? 'VIDEO' : 'DOC';
  }

  Uri? _firstExternalUri(List<String> candidates) {
    for (final raw in candidates) {
      final uri = Uri.tryParse(raw.trim());
      if (uri != null && (uri.scheme == 'http' || uri.scheme == 'https')) {
        return uri;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final tpl = entry.template;
    final headerType = tpl?.headerType?.toUpperCase();
    final headerCandidates = entry.templateHeaderMediaCandidates;
    final accent = isDark ? AppColors.primary300 : AppColors.primary700;
    final mutedText = isDark
        ? Colors.white.withValues(alpha: 0.72)
        : AppColors.slate700;
    final tplName = tpl?.name.trim() ?? '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (tplName.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 7),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: isDark ? 0.22 : 0.12),
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.bolt_rounded, size: 12, color: accent),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      tplName.replaceAll('_', ' '),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.15,
                        color: accent,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

        if (headerType == 'IMAGE' && headerCandidates.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _TemplateHeaderImage(
              cacheKey: 'tpl_${entry.id}',
              candidateUrls: headerCandidates,
              isDark: isDark,
            ),
          ),

        if ((headerType == 'DOCUMENT' || headerType == 'VIDEO') &&
            headerCandidates.isNotEmpty) ...[
          Builder(
            builder: (context) {
              final mediaLabel = _resolveMediaLabel(headerType, headerCandidates);
              final badge = _resolveMediaBadge(headerType, mediaLabel);
              final externalUri = _firstExternalUri(headerCandidates);

              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Material(
                  color: isDark
                      ? Colors.black.withValues(alpha: 0.24)
                      : Colors.black.withValues(alpha: 0.045),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    onTap: externalUri == null
                        ? null
                        : () async {
                            final ok = await launchUrl(
                              externalUri,
                              mode: LaunchMode.externalApplication,
                            );
                            if (!ok && context.mounted) {
                              showAppSnack(
                                context,
                                'Could not open attachment',
                                isError: true,
                              );
                            }
                          },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(AppRadius.md),
                        border: Border.all(
                          color: isDark
                              ? Colors.white.withValues(alpha: 0.08)
                              : Colors.black.withValues(alpha: 0.07),
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 34,
                            height: 34,
                            decoration: BoxDecoration(
                              color: accent.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(AppRadius.sm),
                            ),
                            child: Icon(
                              headerType == 'VIDEO'
                                  ? Icons.play_circle_fill_rounded
                                  : Icons.description_rounded,
                              color: accent,
                              size: 19,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  mediaLabel,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                    color: textColor,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '$badge • ${headerType == 'VIDEO' ? 'Video Header' : 'Document Header'}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: AppColors.subtitle(context),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (externalUri != null) ...[
                            const SizedBox(width: 6),
                            Icon(
                              Icons.open_in_new_rounded,
                              size: 15,
                              color: AppColors.subtitle(context),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],

        if (tpl?.headerText != null && tpl!.headerText!.trim().isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 5),
            child: Text(
              tpl.headerText!,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                height: 1.3,
                color: textColor,
              ),
            ),
          ),

        Text(
          entry.displayBody,
          style: TextStyle(
            fontSize: 14.5,
            height: 1.42,
            color: textColor,
          ),
        ),

        if (tpl?.footerText != null && tpl!.footerText!.trim().isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              tpl.footerText!,
              style: TextStyle(
                fontSize: 11.5,
                height: 1.3,
                color: mutedText,
              ),
            ),
          ),
      ],
    );
  }
}

class _TemplateHeaderImage extends ConsumerStatefulWidget {
  final String cacheKey;
  final List<String> candidateUrls;
  final bool isDark;

  const _TemplateHeaderImage({
    required this.cacheKey,
    required this.candidateUrls,
    required this.isDark,
  });

  @override
  ConsumerState<_TemplateHeaderImage> createState() =>
      _TemplateHeaderImageState();
}

class _TemplateHeaderImageState extends ConsumerState<_TemplateHeaderImage> {
  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(covariant _TemplateHeaderImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.cacheKey != widget.cacheKey) {
      _load();
    }
  }

  void _load({bool forceRetry = false}) {
    Future.microtask(() {
      if (!mounted) return;
      ref.read(mediaCacheProvider.notifier).fetchExternalMedia(
            widget.cacheKey,
            widget.candidateUrls,
            forceRetry: forceRetry,
          );
    });
  }

  @override
  Widget build(BuildContext context) {
    final mediaEntry = ref.watch(mediaCacheProvider)[widget.cacheKey];
    final bg = widget.isDark ? AppColors.gray800 : AppColors.slate100;

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: Builder(
          builder: (context) {
            if (mediaEntry != null && mediaEntry.hasBytes) {
              return GestureDetector(
                onTap: () => _openMemoryImageViewer(context, mediaEntry.bytes!),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.memory(
                      mediaEntry.bytes!,
                      fit: BoxFit.cover,
                    ),
                    Positioned(
                      right: 8,
                      bottom: 8,
                      child: Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.45),
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                        ),
                        child: const Icon(
                          Icons.zoom_out_map_rounded,
                          size: 13,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }

            if (mediaEntry != null &&
                !mediaEntry.isLoading &&
                mediaEntry.error != null) {
              return InkWell(
                onTap: () => _load(forceRetry: true),
                child: Container(
                  color: bg,
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.image_not_supported_outlined,
                        size: 24,
                        color: AppColors.subtitle(context),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Header image unavailable • Tap to retry',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 11.5,
                          color: AppColors.subtitle(context),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            return Container(
              color: bg,
              child: const Center(
                child: SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _TemplateButtonsSection extends StatelessWidget {
  final List<ChatTemplateButton> buttons;
  final bool isDark;

  const _TemplateButtonsSection({
    required this.buttons,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final dividerColor = isDark
        ? Colors.white.withValues(alpha: 0.14)
        : Colors.black.withValues(alpha: 0.08);
    final accent = isDark ? AppColors.primary200 : AppColors.primary700;
    final buttonBg = isDark
        ? Colors.white.withValues(alpha: 0.05)
        : Colors.white.withValues(alpha: 0.45);

    return Material(
      color: buttonBg,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: buttons.map((btn) {
          final type = btn.type.toUpperCase();
          final IconData icon;
          if (type == 'URL') {
            icon = Icons.open_in_new_rounded;
          } else if (type == 'PHONE_NUMBER') {
            icon = Icons.call_rounded;
          } else if (type == 'COPY_CODE') {
            icon = Icons.copy_rounded;
          } else if (type == 'FLOW') {
            icon = Icons.dynamic_form_outlined;
          } else {
            icon = Icons.reply_rounded;
          }

          return InkWell(
            onTap: () => _handleButtonTap(context, btn),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10.5),
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: dividerColor, width: 1)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, size: 15.5, color: accent),
                  const SizedBox(width: 7),
                  Flexible(
                    child: Text(
                      btn.text,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.1,
                        color: accent,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Future<void> _handleButtonTap(
    BuildContext context,
    ChatTemplateButton btn,
  ) async {
    final type = btn.type.toUpperCase();
    if (type == 'COPY_CODE') {
      final code = btn.urlExample != null && btn.urlExample!.trim().isNotEmpty
          ? btn.urlExample!.trim()
          : btn.text;
      await Clipboard.setData(ClipboardData(text: code));
      if (context.mounted) {
        showAppSnack(context, 'Code copied to clipboard');
      }
      return;
    }

    Uri? uri;
    if (type == 'URL' && btn.url != null && btn.url!.isNotEmpty) {
      uri = Uri.tryParse(btn.url!);
    } else if (type == 'PHONE_NUMBER' &&
        btn.phoneNumber != null &&
        btn.phoneNumber!.isNotEmpty) {
      uri = Uri.tryParse('tel:${btn.phoneNumber}');
    }

    if (uri != null) {
      final launched =
          await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!launched && context.mounted) {
        showAppSnack(context, 'Could not open action', isError: true);
      }
    }
  }
}

// =============================================================================
// AUTHENTICATED IMAGE MESSAGE CONTENT
// =============================================================================

class _ImageMessageContent extends ConsumerStatefulWidget {
  final ChatThreadEntry entry;
  final Color textColor;
  final bool isDark;

  const _ImageMessageContent({
    required this.entry,
    required this.textColor,
    required this.isDark,
  });

  @override
  ConsumerState<_ImageMessageContent> createState() =>
      _ImageMessageContentState();
}

class _ImageMessageContentState extends ConsumerState<_ImageMessageContent> {
  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(covariant _ImageMessageContent oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.entry.id != widget.entry.id) {
      _load();
    }
  }

  void _load({bool forceRetry = false}) {
    if (widget.entry.localFilePath == null && !widget.entry.isOptimistic) {
      Future.microtask(() {
        if (!mounted) return;
        final direct = widget.entry.mediaDirectUrl;
        ref.read(mediaCacheProvider.notifier).fetchMedia(
              widget.entry.id,
              fallbackUrls: [if (direct != null && direct.isNotEmpty) direct],
              forceRetry: forceRetry,
            );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final cache = ref.watch(mediaCacheProvider);
    final mediaEntry = cache[widget.entry.id];
    final localPath = widget.entry.localFilePath;

    Widget imageWidget;
    if (localPath != null && File(localPath).existsSync()) {
      imageWidget = Image.file(
        File(localPath),
        fit: BoxFit.cover,
      );
    } else if (mediaEntry != null && mediaEntry.hasBytes) {
      imageWidget = GestureDetector(
        onTap: () => _openMemoryImageViewer(context, mediaEntry.bytes!),
        child: Image.memory(
          mediaEntry.bytes!,
          fit: BoxFit.cover,
        ),
      );
    } else if (mediaEntry != null &&
        !mediaEntry.isLoading &&
        (mediaEntry.isExpired || mediaEntry.error != null)) {
      imageWidget = InkWell(
        onTap: mediaEntry.isExpired ? null : () => _load(forceRetry: true),
        child: Container(
          color: widget.isDark ? AppColors.gray800 : AppColors.slate100,
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.broken_image_outlined,
                size: 28,
                color: AppColors.subtitle(context),
              ),
              const SizedBox(height: 6),
              Text(
                mediaEntry.isExpired
                    ? 'Media expired'
                    : 'Image unavailable • Tap to retry',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.subtitle(context),
                ),
              ),
            ],
          ),
        ),
      );
    } else {
      imageWidget = Container(
        color: widget.isDark ? AppColors.gray800 : AppColors.slate100,
        child: const Center(
          child: SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.sm),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minWidth: 200,
              maxWidth: 260,
              minHeight: 150,
              maxHeight: 240,
            ),
            child: SizedBox(width: 240, height: 180, child: imageWidget),
          ),
        ),
        if (widget.entry.body != null && widget.entry.body!.trim().isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              widget.entry.body!,
              style: TextStyle(
                fontSize: 14.5,
                height: 1.35,
                color: widget.textColor,
              ),
            ),
          ),
      ],
    );
  }
}

// =============================================================================
// DOCUMENT MESSAGE CONTENT (INFO + DOWNLOAD + OPEN FILE)
// =============================================================================

class _DocumentMessageContent extends ConsumerStatefulWidget {
  final ChatThreadEntry entry;
  final Color textColor;
  final bool isDark;

  const _DocumentMessageContent({
    required this.entry,
    required this.textColor,
    required this.isDark,
  });

  @override
  ConsumerState<_DocumentMessageContent> createState() =>
      _DocumentMessageContentState();
}

class _DocumentMessageContentState
    extends ConsumerState<_DocumentMessageContent> {
  bool _opening = false;

  @override
  void initState() {
    super.initState();
    if (!widget.entry.isOptimistic) {
      Future.microtask(() {
        if (mounted) {
          ref.read(mediaCacheProvider.notifier).fetchMediaInfo(widget.entry.id);
        }
      });
    }
  }

  Future<void> _openDocument() async {
    if (_opening) return;

    final localPath = widget.entry.localFilePath;
    if (localPath != null && File(localPath).existsSync()) {
      await OpenFilex.open(localPath);
      return;
    }

    setState(() => _opening = true);
    try {
      final mediaEntry = ref.read(mediaCacheProvider)[widget.entry.id];
      final filename = mediaEntry?.fileName ??
          widget.entry.mediaFilename ??
          'document_${widget.entry.id}.pdf';
      final direct = widget.entry.mediaDirectUrl;

      final savedPath = await ref
          .read(mediaCacheProvider.notifier)
          .ensureLocalFile(
            widget.entry.id,
            fileName: filename,
            fallbackUrls: [if (direct != null && direct.isNotEmpty) direct],
          );

      if (!mounted) return;
      if (savedPath == null) {
        final err = ref.read(mediaCacheProvider)[widget.entry.id]?.error;
        showAppSnack(
          context,
          err ?? 'Unable to download document',
          isError: true,
        );
        return;
      }

      final result = await OpenFilex.open(savedPath);
      if (result.type != ResultType.done && mounted) {
        showAppSnack(
          context,
          result.message.isNotEmpty ? result.message : 'No app to open file',
          isError: true,
        );
      }
    } finally {
      if (mounted) setState(() => _opening = false);
    }
  }

  Future<void> _shareDocument() async {
    if (_opening) return;
    setState(() => _opening = true);
    try {
      String? path = widget.entry.localFilePath;
      if (path == null || !File(path).existsSync()) {
        final mediaEntry = ref.read(mediaCacheProvider)[widget.entry.id];
        final filename = mediaEntry?.fileName ??
            widget.entry.mediaFilename ??
            'document_${widget.entry.id}.pdf';
        final direct = widget.entry.mediaDirectUrl;
        path = await ref.read(mediaCacheProvider.notifier).ensureLocalFile(
              widget.entry.id,
              fileName: filename,
              fallbackUrls: [if (direct != null && direct.isNotEmpty) direct],
            );
      }
      if (!mounted) return;
      if (path == null) {
        showAppSnack(context, 'Unable to download document', isError: true);
        return;
      }
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(path)],
          text: widget.entry.mediaFilename,
        ),
      );
    } finally {
      if (mounted) setState(() => _opening = false);
    }
  }

  Color _badgeColor(String ext, Color fallback) {
    switch (ext) {
      case 'PDF':
        return AppColors.danger;
      case 'DOC':
      case 'DOCX':
        return AppColors.info;
      case 'XLS':
      case 'XLSX':
      case 'CSV':
        return AppColors.success;
      case 'PPT':
      case 'PPTX':
        return AppColors.warning;
      default:
        return fallback;
    }
  }

  @override
  Widget build(BuildContext context) {
    final mediaEntry = ref.watch(mediaCacheProvider)[widget.entry.id];
    final filename =
        mediaEntry?.fileName ?? widget.entry.mediaFilename ?? 'Document';
    final mime = mediaEntry?.mimeType ?? widget.entry.mediaMimeType;
    final sizeStr = _formatBytes(mediaEntry?.fileSize ?? mediaEntry?.bytes?.length);
    final ext = filename.contains('.')
        ? filename.split('.').last.toUpperCase()
        : 'FILE';
    final accent = AppColors.accent(context);
    final badgeColor = _badgeColor(ext, accent);
    final isExpired = mediaEntry?.isExpired == true;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
          onTap: isExpired ? null : _openDocument,
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: widget.isDark
                  ? Colors.black.withValues(alpha: 0.25)
                  : Colors.black.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: badgeColor.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    ext.length > 4 ? ext.substring(0, 4) : ext,
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w800,
                      color: badgeColor,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        filename,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: widget.textColor,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        isExpired
                            ? 'Media expired'
                            : [?sizeStr, ?mime]
                                .join(' • '),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11,
                          color: isExpired
                              ? AppColors.danger
                              : AppColors.subtitle(context),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 4),
                if (_opening || (mediaEntry?.isLoading ?? false))
                  const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                else ...[
                  if (!isExpired)
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 30,
                        minHeight: 30,
                      ),
                      tooltip: 'Share document',
                      onPressed: _shareDocument,
                      icon: Icon(
                        Icons.share_outlined,
                        size: 18,
                        color: AppColors.subtitle(context),
                      ),
                    ),
                  Icon(
                    mediaEntry?.hasBytes == true
                        ? Icons.open_in_new_rounded
                        : Icons.download_rounded,
                    size: 20,
                    color: isExpired
                        ? AppColors.subtitle(context)
                        : accent,
                  ),
                ],
              ],
            ),
          ),
        ),
        if (widget.entry.body != null && widget.entry.body!.trim().isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              widget.entry.body!,
              style: TextStyle(fontSize: 14.5, color: widget.textColor),
            ),
          ),
      ],
    );
  }
}

// =============================================================================
// VIDEO MESSAGE CONTENT (DOWNLOAD + NATIVE PLAYER)
// =============================================================================

class _VideoMessageContent extends ConsumerStatefulWidget {
  final ChatThreadEntry entry;
  final Color textColor;
  final bool isDark;

  const _VideoMessageContent({
    required this.entry,
    required this.textColor,
    required this.isDark,
  });

  @override
  ConsumerState<_VideoMessageContent> createState() =>
      _VideoMessageContentState();
}

class _VideoMessageContentState extends ConsumerState<_VideoMessageContent> {
  bool _opening = false;

  @override
  void initState() {
    super.initState();
    if (!widget.entry.isOptimistic) {
      Future.microtask(() {
        if (mounted) {
          ref.read(mediaCacheProvider.notifier).fetchMediaInfo(widget.entry.id);
        }
      });
    }
  }

  Future<void> _playVideo() async {
    if (_opening) return;

    final localPath = widget.entry.localFilePath;
    if (localPath != null && File(localPath).existsSync()) {
      await OpenFilex.open(localPath);
      return;
    }

    setState(() => _opening = true);
    try {
      final mediaEntry = ref.read(mediaCacheProvider)[widget.entry.id];
      final filename = mediaEntry?.fileName ??
          widget.entry.mediaFilename ??
          'video_${widget.entry.id}.mp4';
      final direct = widget.entry.mediaDirectUrl;

      final savedPath = await ref
          .read(mediaCacheProvider.notifier)
          .ensureLocalFile(
            widget.entry.id,
            fileName: filename,
            fallbackUrls: [if (direct != null && direct.isNotEmpty) direct],
          );

      if (!mounted) return;
      if (savedPath == null) {
        final err = ref.read(mediaCacheProvider)[widget.entry.id]?.error;
        showAppSnack(context, err ?? 'Unable to load video', isError: true);
        return;
      }

      final result = await OpenFilex.open(savedPath);
      if (result.type != ResultType.done && mounted) {
        showAppSnack(
          context,
          result.message.isNotEmpty ? result.message : 'No video player found',
          isError: true,
        );
      }
    } finally {
      if (mounted) setState(() => _opening = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final mediaEntry = ref.watch(mediaCacheProvider)[widget.entry.id];
    final filename =
        mediaEntry?.fileName ?? widget.entry.mediaFilename ?? 'Video';
    final sizeStr = _formatBytes(mediaEntry?.fileSize ?? mediaEntry?.bytes?.length);
    final isExpired = mediaEntry?.isExpired == true;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
          onTap: isExpired ? null : _playVideo,
          child: Container(
            width: 240,
            height: 150,
            decoration: BoxDecoration(
              color: widget.isDark ? AppColors.gray900 : AppColors.slate900,
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                if (_opening || (mediaEntry?.isLoading ?? false))
                  const CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: Colors.white,
                  )
                else
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.55),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isExpired
                          ? Icons.videocam_off_outlined
                          : Icons.play_arrow_rounded,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                Positioned(
                  left: 8,
                  right: 8,
                  bottom: 8,
                  child: Row(
                    children: [
                      const Icon(
                        Icons.videocam_rounded,
                        size: 15,
                        color: Colors.white70,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          isExpired
                              ? 'Video expired'
                              : (sizeStr != null ? '$filename • $sizeStr' : filename),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: Colors.white70,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        if (widget.entry.body != null && widget.entry.body!.trim().isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              widget.entry.body!,
              style: TextStyle(fontSize: 14.5, color: widget.textColor),
            ),
          ),
      ],
    );
  }
}

// =============================================================================
// AUDIO / VOICE MESSAGE PLAYER (INLINE WHATSAPP PLAYER)
// =============================================================================

class _AudioMessageContent extends ConsumerStatefulWidget {
  final ChatThreadEntry entry;
  final Color textColor;
  final bool isDark;

  const _AudioMessageContent({
    required this.entry,
    required this.textColor,
    required this.isDark,
  });

  @override
  ConsumerState<_AudioMessageContent> createState() =>
      _AudioMessageContentState();
}

class _AudioMessageContentState extends ConsumerState<_AudioMessageContent> {
  final AudioPlayer _player = AudioPlayer();
  StreamSubscription<PlayerState>? _stateSub;
  StreamSubscription<Duration>? _posSub;
  StreamSubscription<Duration>? _durSub;

  PlayerState _playerState = PlayerState.stopped;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;
  bool _loadingAudio = false;
  double _playbackRate = 1.0;

  Future<void> _cycleSpeed() async {
    final next = _playbackRate == 1.0 ? 1.5 : (_playbackRate == 1.5 ? 2.0 : 1.0);
    setState(() => _playbackRate = next);
    await _player.setPlaybackRate(next);
  }

  @override
  void initState() {
    super.initState();
    _stateSub = _player.onPlayerStateChanged.listen((s) {
      if (mounted) setState(() => _playerState = s);
    });
    _posSub = _player.onPositionChanged.listen((p) {
      if (mounted) setState(() => _position = p);
    });
    _durSub = _player.onDurationChanged.listen((d) {
      if (mounted) setState(() => _duration = d);
    });

    if (!widget.entry.isOptimistic) {
      Future.microtask(() {
        if (mounted) {
          ref.read(mediaCacheProvider.notifier).fetchMediaInfo(widget.entry.id);
        }
      });
    }
  }

  @override
  void dispose() {
    _stateSub?.cancel();
    _posSub?.cancel();
    _durSub?.cancel();
    _player.dispose();
    super.dispose();
  }

  Future<void> _togglePlay() async {
    if (_loadingAudio) return;

    if (_playerState == PlayerState.playing) {
      await _player.pause();
      return;
    }
    if (_playerState == PlayerState.paused) {
      await _player.resume();
      return;
    }

    setState(() => _loadingAudio = true);
    try {
      final localPath = widget.entry.localFilePath;
      String? pathToPlay;
      if (localPath != null && File(localPath).existsSync()) {
        pathToPlay = localPath;
      } else {
        final mediaEntry = ref.read(mediaCacheProvider)[widget.entry.id];
        final filename = mediaEntry?.fileName ??
            widget.entry.mediaFilename ??
            'audio_${widget.entry.id}.ogg';
        final direct = widget.entry.mediaDirectUrl;

        pathToPlay = await ref
            .read(mediaCacheProvider.notifier)
            .ensureLocalFile(
              widget.entry.id,
              fileName: filename,
              fallbackUrls: [if (direct != null && direct.isNotEmpty) direct],
            );
      }

      if (!mounted) return;
      if (pathToPlay == null) {
        final err = ref.read(mediaCacheProvider)[widget.entry.id]?.error;
        showAppSnack(context, err ?? 'Unable to load audio', isError: true);
        return;
      }

      await _player.play(DeviceFileSource(pathToPlay));
    } catch (e) {
      if (mounted) {
        showAppSnack(context, 'Unable to play audio: $e', isError: true);
      }
    } finally {
      if (mounted) setState(() => _loadingAudio = false);
    }
  }

  String _fmtDuration(Duration d) {
    final mins = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final secs = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  @override
  Widget build(BuildContext context) {
    final mediaEntry = ref.watch(mediaCacheProvider)[widget.entry.id];
    final isExpired = mediaEntry?.isExpired == true;
    final accent = AppColors.accent(context);
    final isPlaying = _playerState == PlayerState.playing;
    final maxMs = _duration.inMilliseconds > 0 ? _duration.inMilliseconds.toDouble() : 1.0;
    final currentMs = _position.inMilliseconds.clamp(0, maxMs.toInt()).toDouble();

    return Container(
      width: 235,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
      decoration: BoxDecoration(
        color: widget.isDark
            ? Colors.black.withValues(alpha: 0.22)
            : Colors.black.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: isExpired ? null : _togglePlay,
            icon: _loadingAudio
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Icon(
                    isExpired
                        ? Icons.voice_over_off_rounded
                        : (isPlaying
                            ? Icons.pause_circle_filled_rounded
                            : Icons.play_circle_filled_rounded),
                    size: 34,
                    color: isExpired ? AppColors.subtitle(context) : accent,
                  ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 3,
                    thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                    overlayShape: const RoundSliderOverlayShape(overlayRadius: 12),
                  ),
                  child: Slider(
                    value: currentMs,
                    max: maxMs,
                    activeColor: accent,
                    inactiveColor: AppColors.subtitle(context).withValues(alpha: 0.3),
                    onChanged: _duration.inMilliseconds > 0
                        ? (val) => _player.seek(Duration(milliseconds: val.toInt()))
                        : null,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          isExpired
                              ? 'Audio expired'
                              : (_duration.inMilliseconds > 0
                                  ? '${_fmtDuration(_position)} / ${_fmtDuration(_duration)}'
                                  : (mediaEntry?.fileName ?? 'Voice message')),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11,
                            color: isExpired
                                ? AppColors.danger
                                : AppColors.subtitle(context),
                          ),
                        ),
                      ),
                      if (!isExpired)
                        GestureDetector(
                          onTap: _cycleSpeed,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: accent.withValues(alpha: 0.16),
                              borderRadius: BorderRadius.circular(AppRadius.pill),
                            ),
                            child: Text(
                              _playbackRate == 1.5 ? '1.5x' : '${_playbackRate.toInt()}x',
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w800,
                                color: accent,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// LOCATION MESSAGE CONTENT
// =============================================================================

class _LocationMessageContent extends StatelessWidget {
  final ChatThreadEntry entry;
  final Color textColor;
  final bool isDark;

  const _LocationMessageContent({
    required this.entry,
    required this.textColor,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final loc = entry.mediaMetadata;
    final name = loc?['name']?.toString() ?? 'Shared Location';
    final address = loc?['address']?.toString();
    final lat = loc?['latitude'];
    final lng = loc?['longitude'];

    return InkWell(
      onTap: () {
        if (lat != null && lng != null) {
          launchUrl(
            Uri.parse('https://maps.google.com/?q=$lat,$lng'),
            mode: LaunchMode.externalApplication,
          );
        }
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isDark
              ? Colors.black.withValues(alpha: 0.25)
              : Colors.black.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        child: Row(
          children: [
            const Icon(Icons.location_on_rounded, color: AppColors.danger, size: 26),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                  ),
                  if (address != null && address.isNotEmpty)
                    Text(
                      address,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.subtitle(context),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// WHATSAPP STATUS TICKS & SHARED HELPERS
// =============================================================================

class _StatusTickIcon extends StatelessWidget {
  final ChatThreadEntry entry;

  const _StatusTickIcon({required this.entry});

  @override
  Widget build(BuildContext context) {
    if (entry.hasFailed) {
      return const Icon(
        Icons.error_outline_rounded,
        size: 15,
        color: AppColors.danger,
      );
    }

    if (entry.isQueued) {
      return Icon(
        Icons.access_time_rounded,
        size: 14,
        color: AppColors.subtitle(context),
      );
    }

    if (entry.isRead) {
      return const Icon(
        Icons.done_all_rounded,
        size: 16,
        color: AppColors.tick,
      );
    }

    if (entry.isDelivered) {
      return Icon(
        Icons.done_all_rounded,
        size: 16,
        color: AppColors.subtitle(context),
      );
    }

    return Icon(
      Icons.done_rounded,
      size: 15,
      color: AppColors.subtitle(context),
    );
  }
}

void _openMemoryImageViewer(BuildContext context, Uint8List bytes) {
  showDialog<void>(
    context: context,
    builder: (_) => Dialog(
      backgroundColor: Colors.black,
      insetPadding: EdgeInsets.zero,
      child: Stack(
        children: [
          Center(
            child: InteractiveViewer(
              child: Image.memory(bytes, fit: BoxFit.contain),
            ),
          ),
          Positioned(
            top: 40,
            right: 16,
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.white, size: 28),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ],
      ),
    ),
  );
}

String? _formatBytes(int? bytes) {
  if (bytes == null || bytes <= 0) return null;
  if (bytes < 1024) return '$bytes B';
  final kb = bytes / 1024;
  if (kb < 1024) return '${kb.toStringAsFixed(1)} KB';
  return '${(kb / 1024).toStringAsFixed(1)} MB';
}

class _BubbleTailPainter extends CustomPainter {
  final Color color;
  final bool isOutbound;

  _BubbleTailPainter({required this.color, required this.isOutbound});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    final path = Path();
    if (isOutbound) {
      path.moveTo(0, 0);
      path.lineTo(size.width, 0);
      path.quadraticBezierTo(size.width * 0.45, 4, 0, size.height);
      path.close();
    } else {
      path.moveTo(size.width, 0);
      path.lineTo(0, 0);
      path.quadraticBezierTo(size.width * 0.55, 4, size.width, size.height);
      path.close();
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _BubbleTailPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.isOutbound != isOutbound;
}
