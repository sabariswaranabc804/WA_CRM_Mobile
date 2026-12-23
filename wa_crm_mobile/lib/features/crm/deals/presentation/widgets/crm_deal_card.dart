import 'package:flutter/material.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_formatters.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

/// Scannable enterprise mobile card for a single Deal (used in Board & List views).
class CrmDealCard extends StatelessWidget {
  final CrmDeal deal;
  final VoidCallback onTap;
  final VoidCallback onMenuTap;

  const CrmDealCard({
    super.key,
    required this.deal,
    required this.onTap,
    required this.onMenuTap,
  });

  String _formatSource(String? raw) {
    if (raw == null || raw.isEmpty) return '';
    if (raw == 'crm_lead') return 'Converted lead';
    final cleaned = raw.replaceAll('_', ' ').trim();
    return cleaned.isEmpty
        ? ''
        : cleaned[0].toUpperCase() + cleaned.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    final subtitleColor = AppColors.subtitle(context);
    final source = _formatSource(deal.source);

    return AppCard(
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.xs,
        AppSpacing.md,
      ),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      deal.displayTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (deal.contactName != null &&
                        deal.contactName!.isNotEmpty &&
                        deal.contactName != deal.displayTitle)
                      Text(
                        deal.contactName!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 12, color: subtitleColor),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              AppBadge.status(deal.status),
              IconButton(
                tooltip: 'Deal actions',
                visualDensity: VisualDensity.compact,
                icon: Icon(Icons.more_vert_rounded, color: subtitleColor),
                onPressed: onMenuTap,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: Wrap(
              spacing: AppSpacing.md,
              runSpacing: 6,
              children: [
                _Meta(
                  icon: Icons.currency_rupee_rounded,
                  text: CrmFormatters.formatPaise(deal.valuePaise),
                  bold: true,
                ),
                if (deal.stageName != null && deal.stageName!.isNotEmpty)
                  _Meta(icon: Icons.view_kanban_outlined, text: deal.stageName!),
                if (source.isNotEmpty)
                  _Meta(icon: Icons.hub_outlined, text: source),
                if (deal.ownerName != null && deal.ownerName!.isNotEmpty)
                  _Meta(
                    icon: Icons.person_outline_rounded,
                    text: deal.ownerName!,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool bold;

  const _Meta({required this.icon, required this.text, this.bold = false});

  @override
  Widget build(BuildContext context) {
    final color = bold ? AppColors.accent(context) : AppColors.subtitle(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13.5, color: color),
        const SizedBox(width: 3),
        Flexible(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}
