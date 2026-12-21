import 'package:flutter/material.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/utils/formatters.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_conversation.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class ChatTile extends StatelessWidget {
  final ChatConversationDataItem conversation;
  final VoidCallback onTap;

  const ChatTile({
    super.key,
    required this.conversation,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final parsedDate = conversation.lastMessageAt != null
        ? DateTime.tryParse(conversation.lastMessageAt!)?.toLocal()
        : null;
    final timeStr = chatListTimestamp(parsedDate);

    final hasUnread = conversation.unreadCount > 0;
    final isClosed = conversation.status.toLowerCase() == 'closed';
    final isOutbound =
        conversation.lastMessageDirection?.toLowerCase() == 'outbound';
    final contentType =
        conversation.lastMessageContentType?.toLowerCase() ?? 'text';
    final accent = AppColors.accent(context);
    final subtitleColor = AppColors.subtitle(context);

    final contactDisplayName = conversation.contactName?.trim().isNotEmpty == true
        ? conversation.contactName!
        : (conversation.contactPhone?.trim().isNotEmpty == true
            ? conversation.contactPhone!
            : 'Unknown');

    final messageSnippet = _buildSnippet(conversation, contentType);
    final mediaIcon = _mediaTypeIcon(contentType);

    final avatarSeed = int.tryParse(conversation.contactId) ??
        conversation.contactName?.hashCode ??
        conversation.id.hashCode;

    final isSessionOpen = conversation.sessionWindow?.state == 'open' ||
        (conversation.sessionWindow == null && conversation.withinSessionWindow);

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: 11,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Stack(
              children: [
                AppAvatar(
                  name: contactDisplayName,
                  id: avatarSeed,
                  radius: 26,
                ),
                if (isSessionOpen)
                  Positioned(
                    right: 1,
                    bottom: 1,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.surface(context),
                          width: 2,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          contactDisplayName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight:
                                hasUnread ? FontWeight.w700 : FontWeight.w600,
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                        ),
                      ),
                      if (timeStr.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(left: AppSpacing.sm),
                          child: Text(
                            timeStr,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight:
                                  hasUnread ? FontWeight.w700 : FontWeight.normal,
                              color: hasUnread ? accent : subtitleColor,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      if (isOutbound && !hasUnread) ...[
                        _buildOutboundTick(context),
                        const SizedBox(width: 4),
                      ],
                      if (mediaIcon != null) ...[
                        Icon(
                          mediaIcon,
                          size: 15,
                          color: hasUnread ? accent : subtitleColor,
                        ),
                        const SizedBox(width: 4),
                      ],
                      Expanded(
                        child: Text(
                          messageSnippet,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight:
                                hasUnread ? FontWeight.w600 : FontWeight.normal,
                            color: hasUnread
                                ? Theme.of(context)
                                    .colorScheme
                                    .onSurface
                                    .withValues(alpha: 0.85)
                                : subtitleColor,
                          ),
                        ),
                      ),
                      if (isClosed) ...[
                        const SizedBox(width: AppSpacing.xs),
                        AppBadge.status('closed'),
                      ],
                      if (hasUnread) ...[
                        const SizedBox(width: AppSpacing.sm),
                        AppCountBadge(count: conversation.unreadCount),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _buildSnippet(ChatConversationDataItem c, String contentType) {
    final body = c.lastMessageBody?.trim();
    if (body != null && body.isNotEmpty) {
      return body.replaceAll('\n', ' ');
    }
    switch (contentType) {
      case 'image':
        return 'Photo';
      case 'audio':
        return 'Voice message';
      case 'video':
        return 'Video';
      case 'document':
        return 'Document';
      case 'template':
        return 'Template message';
      case 'location':
        return 'Location';
      default:
        return 'No messages yet';
    }
  }

  IconData? _mediaTypeIcon(String contentType) {
    switch (contentType) {
      case 'image':
        return Icons.photo_camera_rounded;
      case 'audio':
        return Icons.mic_rounded;
      case 'video':
        return Icons.videocam_rounded;
      case 'document':
        return Icons.insert_drive_file_rounded;
      case 'template':
        return Icons.bookmark_added_rounded;
      case 'location':
        return Icons.location_on_rounded;
      default:
        return null;
    }
  }

  Color _channelReadColor(String channel) {
    switch (channel.toLowerCase()) {
      case 'instagram':
        return const Color(0xFFE1306C);
      case 'sms':
        return AppColors.success;
      case 'email':
        return const Color(0xFF6366F1);
      case 'whatsapp':
      default:
        return AppColors.tick;
    }
  }

  Widget _buildOutboundTick(BuildContext context) {
    final status = (conversation.lastMessageStatus ?? '').toLowerCase();
    final muted = AppColors.subtitle(context);
    switch (status) {
      case 'queued':
      case 'pending':
        return Icon(
          Icons.access_time_rounded,
          size: 14,
          color: muted,
        );
      case 'failed':
        return const Icon(
          Icons.error_outline_rounded,
          size: 15,
          color: AppColors.danger,
        );
      case 'read':
        return Icon(
          Icons.done_all_rounded,
          size: 15,
          color: _channelReadColor(conversation.channel),
        );
      case 'delivered':
        return Icon(
          Icons.done_all_rounded,
          size: 15,
          color: muted,
        );
      case 'sent':
      default:
        return Icon(
          Icons.done_rounded,
          size: 15,
          color: muted,
        );
    }
  }
}
