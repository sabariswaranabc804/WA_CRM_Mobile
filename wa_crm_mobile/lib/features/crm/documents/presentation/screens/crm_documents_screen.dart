import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/auth/permission_guard.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/core/utils/debouncer.dart';
import 'package:wa_crm_mobile/features/crm/documents/domain/models/crm_document_model.dart';
import 'package:wa_crm_mobile/features/crm/documents/presentation/controllers/crm_documents_controller.dart';
import 'package:wa_crm_mobile/features/crm/documents/presentation/widgets/crm_document_file_actions.dart';
import 'package:wa_crm_mobile/features/crm/documents/presentation/widgets/crm_document_modals.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_kpi_card.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class CrmDocumentsScreen extends ConsumerStatefulWidget {
  const CrmDocumentsScreen({super.key});

  @override
  ConsumerState<CrmDocumentsScreen> createState() => _CrmDocumentsScreenState();
}

class _CrmDocumentsScreenState extends ConsumerState<CrmDocumentsScreen> {
  final TextEditingController _searchController = TextEditingController();
  final Debouncer _debouncer = Debouncer(kSearchDebounce);

  static const _baseCategories = [
    'all',
    'contract',
    'proposal',
    'invoice',
    'agreement',
  ];

  List<String> _buildCategories(CrmDocumentsControllerState state) {
    final list = <String>[..._baseCategories];
    final extra = state.stats?.byCategory.keys ?? const <String>[];
    for (final cat in extra) {
      final lower = cat.toLowerCase();
      if (!list.contains(lower)) list.add(lower);
    }
    return list;
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debouncer.dispose();
    super.dispose();
  }

  Future<void> _openFilterSheet() async {
    final state = ref.read(crmDocumentsControllerProvider);
    final ctrl = ref.read(crmDocumentsControllerProvider.notifier);
    final picked = await showAppBottomSheet<DocumentsFilterSelection>(
      context,
      builder: (_) => CrmDocumentsFilterSheet(
        initialRelatedType: state.relatedType,
        initialUploadedBy: state.uploadedBy,
        initialTag: state.selectedTag,
        tags: state.tags,
      ),
    );
    if (picked != null && mounted) {
      await ctrl.applyFilters(
        relatedType: picked.relatedType,
        uploadedBy: picked.uploadedBy,
        tag: picked.tag,
      );
    }
  }

  Future<void> _openUpload() async {
    final ctrl = ref.read(crmDocumentsControllerProvider.notifier);
    await showAppBottomSheet<bool>(
      context,
      builder: (_) => CrmDocumentFormSheet(onUpload: ctrl.uploadDocument),
    );
  }

  Future<void> _openEdit(CrmDocumentItem doc) async {
    final ctrl = ref.read(crmDocumentsControllerProvider.notifier);
    await showAppBottomSheet<bool>(
      context,
      builder: (_) => CrmDocumentFormSheet(
        document: doc,
        onUpdate: ({
          required String name,
          required String category,
          String? description,
          String? tags,
        }) =>
            ctrl.updateDocument(
          id: doc.id,
          name: name,
          category: category,
          description: description,
          tags: tags,
        ),
      ),
    );
  }

  Future<void> _confirmDelete(CrmDocumentItem doc) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Delete document?',
      message: '${doc.name} will be removed from the CRM for everyone.',
      confirmLabel: 'Delete',
      destructive: true,
      icon: Icons.delete_outline_rounded,
    );
    if (!ok || !mounted) return;
    try {
      await ref
          .read(crmDocumentsControllerProvider.notifier)
          .deleteDocument(doc.id);
      if (mounted) showAppSnack(context, 'Document deleted');
    } catch (e) {
      if (mounted) showAppSnack(context, apiErrorMessage(e), isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!can(ref, 'crm_document.view')) {
      return Scaffold(
        appBar: AppBar(title: const Text('Documents')),
        body: const NoAccessView(moduleName: 'Documents'),
      );
    }

    final state = ref.watch(crmDocumentsControllerProvider);
    final controller = ref.read(crmDocumentsControllerProvider.notifier);
    final canUpload = can(ref, 'crm_document.upload');
    final canDelete = can(ref, 'crm_document.delete');
    final filterCount = state.activeFilterCount;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Documents'),
        actions: [
          IconButton(
            tooltip: 'Filter documents',
            onPressed: _openFilterSheet,
            icon: Badge(
              isLabelVisible: filterCount > 0,
              label: Text('$filterCount'),
              child: Icon(
                Icons.tune_rounded,
                color: filterCount > 0 ? AppColors.accent(context) : null,
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: PermissionGate(
        permission: 'crm_document.upload',
        child: FloatingActionButton.extended(
          onPressed: _openUpload,
          icon: const Icon(Icons.upload_file_rounded),
          label: const Text('Upload'),
        ),
      ),
      body: Column(
        children: [
          if (state.stats != null)
            SizedBox(
              height: 136,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.sm,
                  AppSpacing.lg,
                  AppSpacing.xs,
                ),
                children: [
                  SizedBox(
                    width: 138,
                    child: CrmKpiCard(
                      label: 'Total',
                      value: '${state.stats!.total}',
                      subtitle: '${state.stats!.uploadedThisMonth} this month',
                      icon: Icons.folder_outlined,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  SizedBox(
                    width: 120,
                    child: CrmKpiCard(
                      label: 'Contracts',
                      value: '${state.stats!.countFor('contract')}',
                      icon: Icons.gavel_outlined,
                      color: AppColors.info,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  SizedBox(
                    width: 120,
                    child: CrmKpiCard(
                      label: 'Proposals',
                      value: '${state.stats!.countFor('proposal')}',
                      icon: Icons.description_outlined,
                      color: AppColors.warning,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  SizedBox(
                    width: 124,
                    child: CrmKpiCard(
                      label: 'Quotations',
                      value: '${state.stats!.countFor('quotation')}',
                      icon: Icons.request_quote_outlined,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  SizedBox(
                    width: 120,
                    child: CrmKpiCard(
                      label: 'Invoices',
                      value: '${state.stats!.countFor('invoice')}',
                      icon: Icons.receipt_long_outlined,
                      color: AppColors.success,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  SizedBox(
                    width: 140,
                    child: CrmKpiCard(
                      label: 'Agreements',
                      value: '${state.stats!.countFor('agreement')}',
                      subtitle: state.stats!.formattedStorage,
                      icon: Icons.handshake_outlined,
                    ),
                  ),
                ],
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.xs,
              AppSpacing.lg,
              AppSpacing.xs,
            ),
            child: AppInput(
              controller: _searchController,
              hint: 'Search name, tag, deal or lead…',
              prefixIcon: Icons.search_rounded,
              onChanged: (v) => _debouncer.run(() => controller.setSearch(v)),
            ),
          ),
          SizedBox(
            height: 44,
            child: Builder(
              builder: (_) {
                final categories = _buildCategories(state);
                return ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(width: AppSpacing.sm),
                  itemBuilder: (_, i) {
                    final cat = categories[i];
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
                );
              },
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: controller.load,
              child: _buildList(
                context,
                state,
                controller,
                canUpload: canUpload,
                canDelete: canDelete,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    CrmDocumentsControllerState state,
    CrmDocumentsController controller, {
    required bool canUpload,
    required bool canDelete,
  }) {
    if (state.isLoading && state.documents.isEmpty) return const AppLoader();
    if (state.errorMessage != null && state.documents.isEmpty) {
      return AppErrorState(
        message: state.errorMessage!,
        onRetry: controller.load,
      );
    }
    if (state.documents.isEmpty) {
      final hasFilter = state.hasAnyFilter;
      return AppEmptyState(
        icon: Icons.folder_open_outlined,
        title: hasFilter
            ? 'No documents match these filters.'
            : 'No documents yet.',
        message: hasFilter
            ? 'Try adjusting your search or filter selections.'
            : 'Upload a proposal or contract to get started.',
        action: hasFilter
            ? OutlinedButton.icon(
                onPressed: () {
                  _searchController.clear();
                  controller.resetAllFilters();
                },
                icon: const Icon(Icons.filter_alt_off_outlined, size: 18),
                label: const Text('Clear filters'),
              )
            : (canUpload
                ? FilledButton.icon(
                    onPressed: _openUpload,
                    icon: const Icon(Icons.upload_file_rounded, size: 18),
                    label: const Text('Upload document'),
                  )
                : null),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        96,
      ),
      itemCount: state.documents.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
      itemBuilder: (ctx, i) {
        final d = state.documents[i];
        return AppCard(
          margin: EdgeInsets.zero,
          onTap: () => CrmDocumentFileActions.view(ctx, ref, d),
          child: Row(
            children: [
              Icon(Icons.description_outlined, color: AppColors.accent(ctx)),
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
                        d.relatedLabel?.isNotEmpty == true
                            ? d.relatedLabel!
                            : (d.relatedType?.isNotEmpty == true
                                ? d.relatedType!
                                : 'Not linked'),
                        if (d.category != null) d.category!.toUpperCase(),
                        d.formattedSize,
                        if (d.uploadedByName != null) d.uploadedByName!,
                      ].join(' • '),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.subtitle(ctx),
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'View ${d.name}',
                visualDensity: VisualDensity.compact,
                icon: const Icon(Icons.visibility_outlined, size: 19),
                onPressed: () => CrmDocumentFileActions.view(ctx, ref, d),
              ),
              IconButton(
                tooltip: 'Download ${d.name}',
                visualDensity: VisualDensity.compact,
                icon: const Icon(Icons.download_outlined, size: 19),
                onPressed: () => CrmDocumentFileActions.download(ctx, ref, d),
              ),
              if (canUpload)
                IconButton(
                  tooltip: 'Edit document',
                  visualDensity: VisualDensity.compact,
                  icon: const Icon(Icons.edit_outlined, size: 19),
                  onPressed: () => _openEdit(d),
                ),
              if (canDelete)
                IconButton(
                  tooltip: 'Delete document',
                  visualDensity: VisualDensity.compact,
                  icon: const Icon(
                    Icons.delete_outline_rounded,
                    size: 19,
                    color: AppColors.danger,
                  ),
                  onPressed: () => _confirmDelete(d),
                ),
            ],
          ),
        );
      },
    );
  }
}
