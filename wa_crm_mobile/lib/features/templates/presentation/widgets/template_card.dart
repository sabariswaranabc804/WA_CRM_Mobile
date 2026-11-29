import 'package:flutter/material.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/templates/domain/models/template.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class TemplateCard extends StatelessWidget {
  final MessageTemplate template;
  final VoidCallback? onTap;

  const TemplateCard({super.key, required this.template, this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final subtitleColor = AppColors.subtitle(context);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header: Title & Badges
              Row(
                children: [
                  Expanded(
                    child: Text(
                      template.name,
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                    ),
                  ),
                  _categoryBadge(template.category),
                  const SizedBox(width: 6),
                  _statusBadge(template.status),
                ],
              ),

              const SizedBox(height: AppSpacing.md),

              // WhatsApp Preview Container
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.gray950 : AppColors.slate50,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(color: AppColors.border(context)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (template.headerText.isNotEmpty) ...[
                      Text(
                        template.headerText,
                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 4),
                    ],
                    Text(
                      template.bodyText.isNotEmpty
                          ? template.bodyText
                          : '(No body component)',
                      style: const TextStyle(fontSize: 13, height: 1.35),
                    ),
                    if (template.footerText.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(
                        template.footerText,
                        style: TextStyle(fontSize: 11, color: subtitleColor, fontStyle: FontStyle.italic),
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.sm),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Language: ${template.language.toUpperCase()}',
                    style: TextStyle(fontSize: 11, color: subtitleColor),
                  ),
                  Text(
                    'ID: #${template.id}',
                    style: TextStyle(fontSize: 11, color: subtitleColor),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _categoryBadge(String category) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.info.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: Text(
        category.toUpperCase(),
        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.info),
      ),
    );
  }

  Widget _statusBadge(String status) {
    Color color;
    switch (status.toUpperCase()) {
      case 'APPROVED':
        color = AppColors.success;
        break;
      case 'PENDING':
        color = AppColors.warning;
        break;
      default:
        color = AppColors.danger;
    }
    return AppBadge(label: status.toUpperCase(), color: color);
  }
}
