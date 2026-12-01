import 'package:flutter/material.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/contacts/domain/models/contact.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class ContactTile extends StatelessWidget {
  final Contact contact;
  final VoidCallback onTap;
  final VoidCallback onMessage;

  const ContactTile({
    super.key,
    required this.contact,
    required this.onTap,
    required this.onMessage,
  });

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.accent(context);
    final subtitleColor = AppColors.subtitle(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final avatarSeed =
        int.tryParse(contact.id) ?? contact.displayName.hashCode;

    final phoneText = contact.isPhoneHidden
        ? 'Restricted'
        : (contact.phone.isNotEmpty ? contact.phone : 'No phone');

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: 10,
        ),
        child: Row(
          children: [
            AppAvatar(name: contact.displayName, id: avatarSeed, radius: 24),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          contact.displayName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      if (contact.optedOut)
                        const AppBadge(
                          label: 'Opted Out',
                          color: AppColors.danger,
                        )
                      else
                        AppBadge(
                          label: 'Active',
                          color: accent,
                        ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      if (contact.isPhoneHidden) ...[
                        Icon(
                          Icons.lock_outline_rounded,
                          size: 13,
                          color: subtitleColor,
                        ),
                        const SizedBox(width: 4),
                      ],
                      Expanded(
                        child: Text(
                          phoneText,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 13, color: subtitleColor),
                        ),
                      ),
                    ],
                  ),
                  if (contact.tags.isNotEmpty) ...[
                    const SizedBox(height: 5),
                    Wrap(
                      spacing: 4,
                      runSpacing: 4,
                      children: [
                        ...contact.tags.take(3).map((tag) {
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 2,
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
                                fontSize: 10.5,
                                fontWeight: FontWeight.w600,
                                color: isDark ? AppColors.primary300 : AppColors.primary700,
                              ),
                            ),
                          );
                        }),
                        if (contact.tags.length > 3)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? AppColors.gray800
                                  : AppColors.slate100,
                              borderRadius: BorderRadius.circular(AppRadius.sm),
                            ),
                            child: Text(
                              '+${contact.tags.length - 3}',
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w600,
                                color: subtitleColor,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            IconButton(
              icon: Icon(
                Icons.chat_bubble_outline_rounded,
                color: accent,
                size: 21,
              ),
              tooltip: 'Open WhatsApp Chat',
              onPressed: onMessage,
            ),
          ],
        ),
      ),
    );
  }
}
