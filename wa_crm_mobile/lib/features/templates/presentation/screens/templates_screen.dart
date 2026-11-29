import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/templates/domain/models/template.dart';
import 'package:wa_crm_mobile/features/templates/presentation/controllers/templates_controller.dart';
import 'package:wa_crm_mobile/features/templates/presentation/widgets/template_card.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class TemplatesScreen extends ConsumerStatefulWidget {
  const TemplatesScreen({super.key});

  @override
  ConsumerState<TemplatesScreen> createState() => _TemplatesScreenState();
}

class _TemplatesScreenState extends ConsumerState<TemplatesScreen> {
  final _searchController = TextEditingController();

  static const _categories = ['all', 'UTILITY', 'MARKETING', 'AUTHENTICATION'];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(templatesControllerProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: AppColors.surface(context),
      appBar: AppBar(
        title: const Text('Templates', style: TextStyle(fontWeight: FontWeight.w700)),
        actions: [
          state.isSyncing
              ? const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Center(
                    child: SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
                )
              : IconButton(
                  icon: const Icon(Icons.sync_rounded),
                  tooltip: 'Sync from Meta Cloud API',
                  onPressed: () async {
                    await ref.read(templatesControllerProvider.notifier).syncMetaTemplates();
                    if (!context.mounted) return;
                    showAppSnack(context, 'Synced templates with Meta Cloud API');
                  },
                ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
            child: Container(
              height: 44,
              decoration: BoxDecoration(
                color: isDark ? AppColors.gray900 : AppColors.slate100,
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
              child: TextField(
                controller: _searchController,
                onChanged: (val) {
                  ref.read(templatesControllerProvider.notifier).search(val.trim());
                },
                decoration: InputDecoration(
                  hintText: 'Search templates by name...',
                  hintStyle: TextStyle(fontSize: 14, color: AppColors.subtitle(context)),
                  prefixIcon: const Icon(Icons.search_rounded, size: 20),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 10),
                ),
              ),
            ),
          ),

          // Category Chips
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: 4),
              itemCount: _categories.length,
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemBuilder: (ctx, idx) {
                final cat = _categories[idx];
                final isSelected = state.selectedCategory == cat;
                return ChoiceChip(
                  label: Text(cat == 'all' ? 'All Categories' : cat),
                  selected: isSelected,
                  onSelected: (_) {
                    ref.read(templatesControllerProvider.notifier).selectCategory(cat);
                  },
                );
              },
            ),
          ),

          const SizedBox(height: AppSpacing.xs),

          // Templates List
          Expanded(
            child: AppAsyncListView<MessageTemplate>(
              isLoading: state.isLoading,
              items: state.templates,
              error: state.errorMessage,
              onRetry: () => ref.read(templatesControllerProvider.notifier).loadTemplates(),
              emptyState: const AppEmptyState(
                icon: Icons.bookmark_border_rounded,
                title: 'No Templates Found',
                message: 'Sync approved WhatsApp message templates from Meta to get started.',
              ),
              itemBuilder: (context, template, index) {
                return TemplateCard(template: template);
              },
            ),
          ),
        ],
      ),
    );
  }
}
