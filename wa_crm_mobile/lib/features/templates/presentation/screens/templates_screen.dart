import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/auth/permission_guard.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/templates/domain/models/template.dart';
import 'package:wa_crm_mobile/features/templates/presentation/controllers/templates_controller.dart';
import 'package:wa_crm_mobile/features/templates/presentation/controllers/state/templates_controller_state.dart';
import 'package:wa_crm_mobile/features/templates/presentation/screens/template_editor_screen.dart';
import 'package:wa_crm_mobile/features/templates/presentation/widgets/template_card.dart';
import 'package:wa_crm_mobile/features/templates/presentation/widgets/template_detail_sheet.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class TemplatesScreen extends ConsumerStatefulWidget {
  const TemplatesScreen({super.key});

  @override
  ConsumerState<TemplatesScreen> createState() => _TemplatesScreenState();
}

class _TemplatesScreenState extends ConsumerState<TemplatesScreen> {
  final _searchController = TextEditingController();

  static const _channelOptions = <FilterOption>[
    FilterOption(name: 'WhatsApp', value: 'whatsapp'),
    FilterOption(name: 'All Channels', value: 'all'),
    FilterOption(name: 'Instagram', value: 'instagram'),
    FilterOption(name: 'Email', value: 'email'),
    FilterOption(name: 'SMS', value: 'sms'),
  ];

  static const _categoryOptions = <(String, String)>[
    ('all', 'All Categories'),
    ('MARKETING', 'Marketing'),
    ('UTILITY', 'Utility'),
    ('AUTHENTICATION', 'Authentication'),
  ];

  static const _statusOptions = <(String, String)>[
    ('all', 'All Statuses'),
    ('approved', 'Approved'),
    ('draft', 'Draft'),
    ('pending', 'In review'),
    ('rejected', 'Rejected'),
    ('paused', 'Paused'),
    ('disabled', 'Disabled'),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _openEditor({MessageTemplate? template}) async {
    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => TemplateEditorScreen(template: template),
      ),
    );
    if (saved == true && mounted) {
      ref.read(templatesControllerProvider.notifier).loadTemplates(refresh: true);
    }
  }

  Future<void> _handleSync() async {
    final (message, error) =
        await ref.read(templatesControllerProvider.notifier).syncMetaTemplates();
    if (!mounted) return;
    if (error != null) {
      showAppSnack(context, error, isError: true);
    } else if (message != null) {
      showAppSnack(context, message);
    }
  }

  Future<void> _handleSubmit(MessageTemplate t) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Submit to Meta for Review?',
      message: 'Send "${t.name}" to Meta WhatsApp for template approval?',
      confirmLabel: 'Submit',
    );
    if (!ok || !mounted) return;
    final err =
        await ref.read(templatesControllerProvider.notifier).submitTemplate(t.id);
    if (!mounted) return;
    showAppSnack(
      context,
      err ?? 'Template submitted for Meta review',
      isError: err != null,
    );
  }

  Future<void> _handleCheckStatus(MessageTemplate t) async {
    final err =
        await ref.read(templatesControllerProvider.notifier).checkStatus(t.id);
    if (!mounted) return;
    showAppSnack(
      context,
      err ?? 'Checked latest review status from Meta',
      isError: err != null,
    );
  }

  Future<void> _handleDuplicate(MessageTemplate t) async {
    final err = await ref
        .read(templatesControllerProvider.notifier)
        .duplicateTemplate(t.id);
    if (!mounted) return;
    showAppSnack(
      context,
      err ?? 'Duplicated "${t.name}" as draft',
      isError: err != null,
    );
  }

  Future<void> _handleDelete(MessageTemplate t) async {
    final message = t.isApproved
        ? 'Delete "${t.name}" from this workspace?\n\nIt stays approved on Meta, but campaigns here will no longer be able to use it.'
        : 'Delete "${t.name}"?';

    final ok = await showConfirmDialog(
      context,
      title: 'Delete Template?',
      message: message,
      confirmLabel: 'Delete',
      destructive: true,
    );
    if (!ok || !mounted) return;
    final err =
        await ref.read(templatesControllerProvider.notifier).deleteTemplate(t.id);
    if (!mounted) return;
    showAppSnack(
      context,
      err ?? 'Template deleted',
      isError: err != null,
    );
  }

  Future<void> _openDetail(MessageTemplate t) async {
    final action = await showTemplateDetailSheet(context, template: t);
    if (!mounted || action == null) return;
    switch (action) {
      case TemplateDetailAction.edit:
        await _openEditor(template: t);
      case TemplateDetailAction.submit:
        await _handleSubmit(t);
      case TemplateDetailAction.checkStatus:
        await _handleCheckStatus(t);
      case TemplateDetailAction.duplicate:
        await _handleDuplicate(t);
      case TemplateDetailAction.delete:
        await _handleDelete(t);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(templatesControllerProvider);
    final controller = ref.read(templatesControllerProvider.notifier);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = AppColors.accent(context);
    final visible = state.filteredTemplates;
    final showSync = state.selectedChannel == 'whatsapp';

    return Scaffold(
      backgroundColor: AppColors.background(context),
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: AppColors.surface(context),
        title: Text(
          'Templates',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: accent,
            letterSpacing: -0.3,
          ),
        ),
        actions: [
          if (showSync)
            state.isSyncing
                ? const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 14),
                    child: Center(
                      child: SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                  )
                : IconButton(
                    icon: const Icon(Icons.cloud_sync_outlined),
                    tooltip: 'Sync from Meta',
                    onPressed: _handleSync,
                  ),
          IconButton(
            icon: Icon(
              Icons.sync_rounded,
              color: isDark ? AppColors.neutral200 : AppColors.slate700,
            ),
            tooltip: 'Refresh templates',
            onPressed: () => controller.loadTemplates(refresh: true),
          ),
          const SizedBox(width: AppSpacing.xs),
        ],
      ),
      floatingActionButton: PermissionGate(
        permission: 'template.create',
        child: FloatingActionButton.extended(
        heroTag: 'new_template_fab',
        backgroundColor: accent,
        foregroundColor: Colors.white,
        onPressed: () => _openEditor(),
        icon: const Icon(Icons.add_rounded),
        label: const Text(
          'Create Template',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.xs,
              AppSpacing.lg,
              AppSpacing.xs,
            ),
            child: Container(
              height: 44,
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
                      controller: _searchController,
                      onChanged: (v) {
                        setState(() {});
                        controller.search(v);
                      },
                      style: TextStyle(
                        fontSize: 14.5,
                        color: isDark ? Colors.white : AppColors.slate900,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Search templates by name or content...',
                        hintStyle: TextStyle(
                          fontSize: 14.5,
                          color: AppColors.subtitle(context),
                        ),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        filled: false,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                  if (_searchController.text.isNotEmpty)
                    GestureDetector(
                      onTap: () {
                        _searchController.clear();
                        setState(() {});
                        controller.search('');
                      },
                      child: Icon(
                        Icons.close_rounded,
                        size: 18,
                        color: AppColors.subtitle(context),
                      ),
                    ),
                ],
              ),
            ),
          ),

          // Channel Chips
          const SizedBox(height: AppSpacing.xs),
          AppFilterBar(
            options: _channelOptions,
            selected: state.selectedChannel,
            onSelected: controller.selectChannel,
          ),

          // Category + Status Filter Pills
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.sm,
              AppSpacing.lg,
              AppSpacing.xs,
            ),
            child: Row(
              children: [
                Expanded(
                  child: _CompactFilterDropdown(
                    value: state.selectedCategory,
                    items: _categoryOptions,
                    onChanged: controller.selectCategory,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: _CompactFilterDropdown(
                    value: state.selectedStatus,
                    items: _statusOptions,
                    onChanged: controller.selectStatus,
                  ),
                ),
              ],
            ),
          ),

          // Sync Banner
          if (state.syncBanner != null)
            Container(
              margin: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.xs,
                AppSpacing.lg,
                AppSpacing.xs,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: AppColors.success50,
                borderRadius: BorderRadius.circular(AppRadius.md),
                border: Border.all(color: AppColors.success200),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle_outline_rounded,
                    size: 18,
                    color: AppColors.success700,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      state.syncBanner!,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.success700,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: controller.dismissSyncBanner,
                    child: Icon(
                      Icons.close_rounded,
                      size: 16,
                      color: AppColors.success700,
                    ),
                  ),
                ],
              ),
            ),

          // Results Count
          if (!state.isLoading && state.templates.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: 4,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${visible.length} template${visible.length == 1 ? '' : 's'}',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.subtitle(context),
                    ),
                  ),
                  if (showSync)
                    Text(
                      'Meta reviewed for outside 24h window',
                      style: TextStyle(
                        fontSize: 11,
                        color: AppColors.subtitle(context),
                      ),
                    ),
                ],
              ),
            ),

          Expanded(
            child: _buildList(context, state, visible, controller),
          ),
        ],
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    TemplatesControllerState state,
    List<MessageTemplate> visible,
    TemplatesController controller,
  ) {
    if (state.isLoading && state.templates.isEmpty) {
      return const AppLoader();
    }

    if (state.errorMessage != null && state.templates.isEmpty) {
      return AppErrorState(
        message: state.errorMessage!,
        onRetry: () => controller.loadTemplates(),
      );
    }

    if (visible.isEmpty) {
      return RefreshIndicator(
        onRefresh: () => controller.loadTemplates(refresh: true),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            SizedBox(height: MediaQuery.of(context).size.height * 0.14),
            AppEmptyState(
              icon: Icons.description_outlined,
              title: state.searchQuery.isNotEmpty
                  ? 'No matching templates'
                  : 'No templates found',
              message: state.searchQuery.isNotEmpty
                  ? 'Try another search keyword or adjust your filters.'
                  : 'Sync approved templates from Meta or create a new template.',
              action: state.searchQuery.isNotEmpty
                  ? null
                  : AppButton(
                      label: 'Create Template',
                      icon: Icons.add_rounded,
                      onPressed: () => _openEditor(),
                    ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () => controller.loadTemplates(refresh: true),
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.xs,
          AppSpacing.lg,
          96,
        ),
        itemCount: visible.length,
        itemBuilder: (context, index) {
          final t = visible[index];
          return TemplateCard(
            template: t,
            onTap: () => _openDetail(t),
            onEdit: (t.canEdit && can(ref, 'template.edit'))
                ? () => _openEditor(template: t)
                : null,
            onDuplicate: can(ref, 'template.create')
                ? () => _handleDuplicate(t)
                : null,
            onDelete:
                can(ref, 'template.delete') ? () => _handleDelete(t) : null,
            onSubmit: (t.canSubmit && can(ref, 'template.edit'))
                ? () => _handleSubmit(t)
                : null,
            onCheckStatus: t.canCheckStatus ? () => _handleCheckStatus(t) : null,
          );
        },
      ),
    );
  }
}

class _CompactFilterDropdown extends StatelessWidget {
  final String value;
  final List<(String, String)> items;
  final ValueChanged<String> onChanged;

  const _CompactFilterDropdown({
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface(context),
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          isDense: true,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onSurface,
          ),
          items: items
              .map(
                (entry) => DropdownMenuItem<String>(
                  value: entry.$1,
                  child: Text(entry.$2, overflow: TextOverflow.ellipsis),
                ),
              )
              .toList(),
          onChanged: (val) {
            if (val != null) onChanged(val);
          },
        ),
      ),
    );
  }
}
