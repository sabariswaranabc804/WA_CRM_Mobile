import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/templates/data/templates_repository.dart';
import 'package:wa_crm_mobile/features/templates/domain/models/template.dart';
import 'package:wa_crm_mobile/features/templates/presentation/widgets/whatsapp_template_preview.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class TemplatePickerSheet extends ConsumerStatefulWidget {
  const TemplatePickerSheet({super.key});

  @override
  ConsumerState<TemplatePickerSheet> createState() =>
      _TemplatePickerSheetState();
}

class _TemplatePickerSheetState extends ConsumerState<TemplatePickerSheet> {
  List<MessageTemplate> _templates = [];
  bool _loading = true;
  String? _error;
  String _search = '';

  @override
  void initState() {
    super.initState();
    _loadTemplates();
  }

  Future<void> _loadTemplates() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final items = await ref.read(templatesRepositoryProvider).listTemplates(
            channel: 'whatsapp',
            status: 'approved',
          );
      if (!mounted) return;
      setState(() {
        _templates = items.where((t) => t.isApproved).toList();
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _error = 'Unable to load approved WhatsApp templates.';
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = AppColors.accent(context);
    final filtered = _search.isEmpty
        ? _templates
        : _templates
            .where((t) =>
                t.name.toLowerCase().contains(_search) ||
                t.bodyText.toLowerCase().contains(_search))
            .toList();

    return AppDraggableSheet(
      title: 'Approved Templates',
      titleIcon: Icons.bookmark_added_rounded,
      builder: (context, scrollController) {
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.sm,
                AppSpacing.lg,
                AppSpacing.xs,
              ),
              child: Container(
                height: 42,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.gray800 : AppColors.slate100,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.search_rounded,
                      size: 20,
                      color: AppColors.subtitle(context),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: TextField(
                        onChanged: (v) =>
                            setState(() => _search = v.trim().toLowerCase()),
                        decoration: const InputDecoration(
                          hintText: 'Search approved templates...',
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          filled: false,
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: AppAsyncListView<MessageTemplate>(
                controller: scrollController,
                isLoading: _loading,
                items: filtered,
                error: _error,
                onRetry: _loadTemplates,
                emptyState: const AppEmptyState(
                  icon: Icons.bookmark_outline_rounded,
                  title: 'No Approved Templates',
                  message:
                      'Approved WhatsApp Cloud API templates will appear here.',
                ),
                itemBuilder: (context, template, index) {
                  return AppCard(
                    onTap: () => Navigator.of(context).pop(template.id),
                    margin: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                      vertical: AppSpacing.sm,
                    ),
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                template.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14.5,
                                ),
                              ),
                            ),
                            if (template.category.isNotEmpty)
                              AppBadge(
                                label: template.category,
                                color: accent,
                              ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        WhatsAppTemplatePreview(
                          template: template,
                          showMetaHeader: false,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
