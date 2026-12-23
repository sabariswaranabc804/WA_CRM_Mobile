import 'package:flutter/material.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_model.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

/// Scannable enterprise mobile card for a single CRM Lead.
class CrmLeadCard extends StatelessWidget {
  final CrmLead lead;
  final String sourceLabel;
  final String createdLabel;
  final VoidCallback onTap;
  final VoidCallback onMenuTap;

  const CrmLeadCard({
    super.key,
    required this.lead,
    required this.sourceLabel,
    required this.createdLabel,
    required this.onTap,
    required this.onMenuTap,
  });

  @override
  Widget build(BuildContext context) {
    final subtitleColor = AppColors.subtitle(context);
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
              AppAvatar(name: lead.name, id: lead.id.hashCode, radius: 20),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      lead.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (lead.reference != null && lead.reference!.isNotEmpty)
                      Text(
                        lead.reference!,
                        style: TextStyle(
                          fontSize: 11.5,
                          color: subtitleColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              AppBadge.status(lead.status),
              IconButton(
                tooltip: 'Lead actions',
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
              spacing: AppSpacing.lg,
              runSpacing: 6,
              children: [
                if (lead.phone != null && lead.phone!.isNotEmpty)
                  _MetaChip(icon: Icons.phone_outlined, text: lead.phone!),
                _MetaChip(icon: Icons.hub_outlined, text: sourceLabel),
                if (lead.ownerName != null && lead.ownerName!.isNotEmpty)
                  _MetaChip(
                    icon: Icons.person_outline_rounded,
                    text: lead.ownerName!,
                  ),
                if (createdLabel.isNotEmpty)
                  _MetaChip(icon: Icons.schedule_rounded, text: createdLabel),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  final IconData icon;
  final String text;

  const _MetaChip({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    final color = AppColors.subtitle(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13.5, color: color),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 12, color: color),
          ),
        ),
      ],
    );
  }
}
