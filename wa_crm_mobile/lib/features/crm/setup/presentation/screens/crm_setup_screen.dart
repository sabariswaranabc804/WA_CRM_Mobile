import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/auth/permission_guard.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/crm/setup/domain/models/crm_setup_model.dart';
import 'package:wa_crm_mobile/features/crm/setup/presentation/controllers/crm_setup_controller.dart';
import 'package:wa_crm_mobile/features/crm/setup/presentation/widgets/crm_setup_editable_tabs.dart';
import 'package:wa_crm_mobile/features/crm/setup/presentation/widgets/crm_setup_modals.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

export 'package:wa_crm_mobile/features/crm/setup/data/crm_setup_repository.dart';
export 'package:wa_crm_mobile/features/crm/setup/domain/models/crm_setup_model.dart';

class CrmSetupScreen extends ConsumerStatefulWidget {
  const CrmSetupScreen({super.key});

  @override
  ConsumerState<CrmSetupScreen> createState() => _CrmSetupScreenState();
}

class _CrmSetupScreenState extends ConsumerState<CrmSetupScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  int _tabIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 7, vsync: this);
    _tabController.addListener(() {
      if (_tabController.index != _tabIndex && mounted) {
        setState(() => _tabIndex = _tabController.index);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _saveRouting(BuildContext context, WidgetRef ref) async {
    try {
      await ref.read(crmSetupControllerProvider.notifier).saveRouting();
      if (context.mounted) showAppSnack(context, 'Enquiry routing saved');
    } catch (e) {
      if (context.mounted) {
        showAppSnack(context, apiErrorMessage(e), isError: true);
      }
    }
  }

  Future<void> _openRuleForm(
    BuildContext context,
    WidgetRef ref, {
    CrmAssignmentRule? rule,
  }) async {
    final state = ref.read(crmSetupControllerProvider);
    final ctrl = ref.read(crmSetupControllerProvider.notifier);
    await showAppBottomSheet<bool>(
      context,
      builder: (_) => CrmRuleFormSheet(
        rule: rule,
        nextPriority: state.rules.length,
        pipelines: state.pipelines,
        owners: state.owners,
        onSubmit: (payload) => rule == null
            ? ctrl.createRule(payload)
            : ctrl.updateRule(rule.id, payload),
      ),
    );
  }

  Future<void> _deleteRule(
    BuildContext context,
    WidgetRef ref,
    CrmAssignmentRule rule,
  ) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Delete rule?',
      message: 'Delete assignment rule "${rule.name}"?',
      confirmLabel: 'Delete',
      destructive: true,
      icon: Icons.delete_outline_rounded,
    );
    if (!ok || !context.mounted) return;
    try {
      await ref.read(crmSetupControllerProvider.notifier).deleteRule(rule.id);
      if (context.mounted) showAppSnack(context, 'Rule deleted');
    } catch (e) {
      if (context.mounted) {
        showAppSnack(context, apiErrorMessage(e), isError: true);
      }
    }
  }

  Future<void> _openTeamForm(
    BuildContext context,
    WidgetRef ref, {
    CrmTeamItem? team,
  }) async {
    final state = ref.read(crmSetupControllerProvider);
    final ctrl = ref.read(crmSetupControllerProvider.notifier);
    await showAppBottomSheet<bool>(
      context,
      builder: (_) => CrmTeamFormSheet(
        team: team,
        owners: state.owners,
        onSubmit: ({
          required String name,
          int? managerUserId,
          required List<String> memberIds,
        }) =>
            team == null
                ? ctrl.createTeam(
                    name: name,
                    managerUserId: managerUserId,
                    memberIds: memberIds,
                  )
                : ctrl.updateTeam(
                    team.id,
                    name: name,
                    managerUserId: managerUserId,
                    memberIds: memberIds,
                  ),
      ),
    );
  }

  Future<void> _deleteTeam(
    BuildContext context,
    WidgetRef ref,
    CrmTeamItem team,
  ) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Delete team?',
      message: 'Delete team "${team.name}"?',
      confirmLabel: 'Delete',
      destructive: true,
      icon: Icons.delete_outline_rounded,
    );
    if (!ok || !context.mounted) return;
    try {
      await ref.read(crmSetupControllerProvider.notifier).deleteTeam(team.id);
      if (context.mounted) showAppSnack(context, 'Team deleted');
    } catch (e) {
      if (context.mounted) {
        showAppSnack(context, apiErrorMessage(e), isError: true);
      }
    }
  }

  Future<void> _openAddSourceSheet(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final s = ref.read(crmSetupControllerProvider).settings;
    if (s == null) return;
    final nameCtrl = TextEditingController();
    final added = await showAppBottomSheet<String>(
      context,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(ctx).bottom),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.md,
            AppSpacing.xl,
            AppSpacing.xxl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const AppSheetGrabber(),
              const SizedBox(height: AppSpacing.md),
              const Text(
                'Add custom source',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: AppSpacing.md),
              AppInput(
                controller: nameCtrl,
                label: 'Source name *',
                hint: 'e.g. LinkedIn, Partner referral',
              ),
              const SizedBox(height: AppSpacing.xl),
              AppButton(
                label: 'Add source',
                onPressed: () {
                  final v = nameCtrl.text.trim();
                  if (v.isEmpty) {
                    showAppSnack(ctx, 'Enter a source name', isError: true);
                    return;
                  }
                  Navigator.of(ctx).pop(v);
                },
              ),
            ],
          ),
        ),
      ),
    );
    nameCtrl.dispose();
    if (added == null || added.isEmpty || !context.mounted) return;
    final key = added.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_');
    try {
      await ref.read(crmSetupControllerProvider.notifier).saveLeadSources([
        ...s.leadSourceItems,
        CrmLookupItem(key: key, label: added, active: true, builtIn: false),
      ]);
      if (context.mounted) showAppSnack(context, 'Source added');
    } catch (e) {
      if (context.mounted) {
        showAppSnack(context, apiErrorMessage(e), isError: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!can(ref, 'settings.manage')) {
      return Scaffold(
        appBar: AppBar(title: const Text('CRM Setup')),
        body: const NoAccessView(moduleName: 'CRM Setup'),
      );
    }

    final state = ref.watch(crmSetupControllerProvider);
    final ctrl = ref.read(crmSetupControllerProvider.notifier);

    Widget? fab;
    if (_tabIndex == 1) {
      fab = FloatingActionButton.extended(
        onPressed: () => _openRuleForm(context, ref),
        icon: const Icon(Icons.add_rounded),
        label: const Text('New rule'),
      );
    } else if (_tabIndex == 2) {
      fab = FloatingActionButton.extended(
        onPressed: () => _openTeamForm(context, ref),
        icon: const Icon(Icons.add_rounded),
        label: const Text('New team'),
      );
    } else if (_tabIndex == 3) {
      fab = FloatingActionButton.extended(
        onPressed: () => _openAddSourceSheet(context, ref),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add source'),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('CRM Setup'),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          tabs: const [
            Tab(text: 'Routing'),
            Tab(text: 'Rules'),
            Tab(text: 'Teams'),
            Tab(text: 'Sources'),
            Tab(text: 'Statuses'),
            Tab(text: 'Reasons'),
            Tab(text: 'Doc types'),
          ],
        ),
      ),
      floatingActionButton: fab,
      body: state.isLoading && state.settings == null
          ? const AppLoader()
          : state.errorMessage != null && state.settings == null
              ? AppErrorState(
                  message: state.errorMessage!,
                  onRetry: ctrl.load,
                )
              : _buildTabs(context, ref, state, ctrl),
    );
  }

  Widget _buildTabs(
    BuildContext context,
    WidgetRef ref,
    CrmSetupControllerState state,
    CrmSetupController ctrl,
  ) {
    final s = state.settings;
    if (s == null) {
      return const AppEmptyState(
        icon: Icons.tune_rounded,
        title: 'No CRM setup data',
      );
    }

    return TabBarView(
      controller: _tabController,
      children: [
        // 1. Enquiry routing
        RefreshIndicator(
          onRefresh: ctrl.load,
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            children: [
              _RoutingCard(
                title: 'Chatbot enquiries',
                value: state.chatbotRouting,
                onChanged: ctrl.setChatbotRouting,
              ),
              const SizedBox(height: AppSpacing.md),
              _RoutingCard(
                title: 'Click-to-WhatsApp ad enquiries',
                value: state.adsRouting,
                onChanged: ctrl.setAdsRouting,
              ),
              const SizedBox(height: AppSpacing.xl),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 46,
                      child: OutlinedButton(
                        onPressed: state.routingDirty && !state.isMutating
                            ? ctrl.discardRouting
                            : null,
                        child: const Text('Discard'),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: SizedBox(
                      height: 46,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.accent(context),
                        ),
                        onPressed: state.routingDirty && !state.isMutating
                            ? () => _saveRouting(context, ref)
                            : null,
                        child: state.isMutating
                            ? AppLoader.inline()
                            : const Text('Save changes'),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        // 2. Assignment rules (Create / Edit / Toggle / Delete)
        RefreshIndicator(
          onRefresh: ctrl.load,
          child: state.rules.isEmpty
              ? const AppEmptyState(
                  icon: Icons.rule_rounded,
                  title: 'No assignment rules',
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg,
                    AppSpacing.lg,
                    AppSpacing.lg,
                    96,
                  ),
                  itemCount: state.rules.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(height: AppSpacing.sm),
                  itemBuilder: (_, i) {
                    final r = state.rules[i];
                    return AppCard(
                      margin: EdgeInsets.zero,
                      onTap: () => _openRuleForm(context, ref, rule: r),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  r.name,
                                  style: const TextStyle(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  '${r.strategy.replaceAll('_', ' ')} • ${r.targetUserIds.length} agents',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.subtitle(context),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Switch(
                            value: r.isActive,
                            onChanged: (_) => ctrl.toggleRule(r),
                          ),
                          IconButton(
                            tooltip: 'Delete rule',
                            icon: const Icon(
                              Icons.delete_outline_rounded,
                              color: AppColors.danger,
                            ),
                            onPressed: () => _deleteRule(context, ref, r),
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),

        // 3. Teams (Create / Edit / Delete)
        RefreshIndicator(
          onRefresh: ctrl.load,
          child: state.teams.isEmpty
              ? const AppEmptyState(
                  icon: Icons.groups_outlined,
                  title: 'No teams configured',
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg,
                    AppSpacing.lg,
                    AppSpacing.lg,
                    96,
                  ),
                  itemCount: state.teams.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(height: AppSpacing.sm),
                  itemBuilder: (_, i) {
                    final t = state.teams[i];
                    return AppCard(
                      margin: EdgeInsets.zero,
                      onTap: () => _openTeamForm(context, ref, team: t),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  t.name,
                                  style: const TextStyle(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  [
                                    if (t.managerName != null)
                                      'Manager: ${t.managerName}',
                                    '${t.memberCount} members',
                                  ].join(' • '),
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.subtitle(context),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            tooltip: 'Delete team',
                            icon: const Icon(
                              Icons.delete_outline_rounded,
                              color: AppColors.danger,
                            ),
                            onPressed: () => _deleteTeam(context, ref, t),
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),

        // 4. Lead sources (editable; Add via FAB bottom sheet)
        CrmEditableLookupTab(
          initialItems: s.leadSourceItems,
          allowAdd: false,
          onSave: ctrl.saveLeadSources,
          onRefresh: ctrl.load,
        ),

        // 5. Lead statuses (editable)
        CrmEditableStatusLabelsTab(
          initialLabels: s.leadStatusLabels,
          onSave: ctrl.saveLeadStatusLabels,
          onRefresh: ctrl.load,
        ),

        // 6. Lost & unqualified reasons (editable)
        CrmEditableReasonsTab(
          initialLostReasons: s.lostReasons,
          initialUnqualifiedReasons: s.unqualifiedReasons,
          onSave: ({
            required List<String> lostReasons,
            required List<String> unqualifiedReasons,
          }) =>
              ctrl.saveReasons(
            lostReasons: lostReasons,
            unqualifiedReasons: unqualifiedReasons,
          ),
          onRefresh: ctrl.load,
        ),

        // 7. Document types (editable)
        CrmEditableLookupTab(
          initialItems: s.documentCategoryItems,
          allowAdd: false,
          onSave: ctrl.saveDocumentCategories,
          onRefresh: ctrl.load,
        ),
      ],
    );
  }
}

class _RoutingCard extends StatelessWidget {
  final String title;
  final String value;
  final ValueChanged<String> onChanged;

  const _RoutingCard({
    required this.title,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      margin: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: AppSpacing.sm),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'lead', label: Text('CRM → Leads')),
              ButtonSegment(value: 'deal', label: Text('CRM → Deals')),
            ],
            selected: {value == 'deal' ? 'deal' : 'lead'},
            onSelectionChanged: (s) => onChanged(s.first),
          ),
        ],
      ),
    );
  }
}
