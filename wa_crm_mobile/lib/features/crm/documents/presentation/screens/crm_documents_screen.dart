import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/utils/debouncer.dart';
import 'package:wa_crm_mobile/features/crm/documents/presentation/controllers/crm_documents_controller.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class CrmDocumentsScreen extends ConsumerStatefulWidget {
  const CrmDocumentsScreen({super.key});

  @override
  ConsumerState<CrmDocumentsScreen> createState() => _CrmDocumentsScreenState();
}

class _CrmDocumentsScreenState extends ConsumerState<CrmDocumentsScreen> {
  final TextEditingController _searchController = TextEditingController();
  final Debouncer _debouncer = Debouncer(kSearchDebounce);

  static const _categories = ['all', 'contract', 'proposal', 'invoice', 'agreement'];

  @override
  void dispose() {
    _searchController.dispose();
    _debouncer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(crmDocumentsControllerProvider);
    final controller = ref.read(crmDocumentsControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Documents')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.sm,
              AppSpacing.lg,
              AppSpacing.xs,
            ),
            child: AppInput(
              controller: _searchController,
              hint: 'Search documents...',
              prefixIcon: Icons.search_rounded,
              onChanged: (v) => _debouncer.run(() => controller.setSearch(v)),
            ),
          ),
          SizedBox(
            height: 44,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
              itemBuilder: (_, i) {
                final cat = _categories[i];
                final count = cat == 'all'
                    ? state.stats?.total
                    : state.stats?.countFor(cat);
                final label = cat[0].toUpperCase() + cat.substring(1);
                return ChoiceChip(
                  label: Text(count == null ? label : '$label ($count)'),
                  selected: state.category == cat,
                  onSelected: (_) => controller.setCategory(cat),
                );
              },
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: controller.load,
              child: _buildList(context, state, controller),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    CrmDocumentsState state,
    CrmDocumentsController controller,
  ) {
    if (state.isLoading && state.documents.isEmpty) {
      return const AppLoader();
    }
    if (state.errorMessage != null && state.documents.isEmpty) {
      return AppErrorState(
        message: state.errorMessage!,
        onRetry: controller.load,
      );
    }
    if (state.documents.isEmpty) {
      return const AppEmptyState(
        icon: Icons.folder_open_outlined,
        title: 'No documents',
        message: 'Uploaded CRM documents will appear here.',
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(AppSpacing.lg),
      itemCount: state.documents.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
      itemBuilder: (ctx, i) {
        final d = state.documents[i];
        return AppCard(
          margin: EdgeInsets.zero,
          child: Row(
            children: [
              Icon(
                Icons.description_outlined,
                color: AppColors.accent(ctx),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      d.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      [
                        if (d.category != null) d.category!.toUpperCase(),
                        if (d.relatedType != null) d.relatedType!,
                        if (d.uploadedByName != null) d.uploadedByName!,
                      ].join(' • '),
                      style: TextStyle(
                        fontSize: 12.5,
                        color: AppColors.subtitle(ctx),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
