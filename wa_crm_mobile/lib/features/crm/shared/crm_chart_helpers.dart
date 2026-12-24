import 'package:flutter/material.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';

/// Shared icon and color resolvers for CRM charts so Dashboard and Reports
/// render consistent slice colors and badge icons.
class CrmChartHelpers {
  CrmChartHelpers._();

  static final List<Color> _palette = <Color>[
    AppColors.info,
    AppColors.warning,
    const Color(0xFF7C3AED),
    AppColors.success,
    AppColors.danger,
    AppColors.neutral,
  ];

  static Color paletteColor(int index) => _palette[index % _palette.length];

  static IconData sourceIcon(String rawKey) {
    final key = rawKey.toLowerCase();
    if (key.contains('whatsapp')) return Icons.chat_rounded;
    if (key.contains('instagram')) return Icons.camera_alt_outlined;
    if (key.contains('facebook') || key.contains('meta')) {
      return Icons.campaign_outlined;
    }
    if (key.contains('google')) return Icons.travel_explore_rounded;
    if (key.contains('website') || key.contains('web')) {
      return Icons.language_rounded;
    }
    if (key.contains('referral')) return Icons.groups_outlined;
    if (key.contains('phone') || key.contains('call')) {
      return Icons.phone_outlined;
    }
    if (key.contains('email')) return Icons.email_outlined;
    if (key.contains('walk')) return Icons.storefront_outlined;
    if (key.contains('chatbot')) return Icons.smart_toy_outlined;
    if (key.contains('import')) return Icons.upload_file_outlined;
    return Icons.track_changes_rounded;
  }

  static IconData activityIcon(String rawType) {
    final key = rawType.toLowerCase();
    if (key.contains('call')) return Icons.phone_in_talk_outlined;
    if (key.contains('task')) return Icons.check_circle_outline_rounded;
    if (key.contains('meeting') || key.contains('appointment')) {
      return Icons.event_outlined;
    }
    if (key.contains('note')) return Icons.sticky_note_2_outlined;
    if (key.contains('email')) return Icons.email_outlined;
    if (key.contains('whatsapp') || key.contains('message')) {
      return Icons.chat_bubble_outline_rounded;
    }
    if (key.contains('stage')) return Icons.swap_horiz_rounded;
    return Icons.timeline_rounded;
  }
}
