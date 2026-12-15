import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/chat_thread_controller.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class AssignSelection {
  final String? assignedTo;
  final String? owningTeamId;
  final String? displayName;
  final bool isUnassign;

  const AssignSelection({
    this.assignedTo,
    this.owningTeamId,
    this.displayName,
    this.isUnassign = false,
  });
}

class AssignConversationSheet extends ConsumerStatefulWidget {
  final String? currentAssigneeId;
  final String? currentTeamId;

  const AssignConversationSheet({
    super.key,
    this.currentAssigneeId,
    this.currentTeamId,
  });

  @override
  ConsumerState<AssignConversationSheet> createState() =>
      _AssignConversationSheetState();
}

class _AssignConversationSheetState
    extends ConsumerState<AssignConversationSheet>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final TextEditingController _searchController = TextEditingController();

  String _query = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _retry() => ref.invalidate(assignTargetsProvider);

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.accent(context);
    final targetsAsync = ref.watch(assignTargetsProvider);
    final loading = targetsAsync.isLoading && !targetsAsync.hasValue;
    final error = targetsAsync.hasError && !targetsAsync.hasValue
        ? targetsAsync.error.toString()
        : null;
    final users = targetsAsync.value?.users ?? const <Map<String, dynamic>>[];
    final teams = targetsAsync.value?.teams ?? const <Map<String, dynamic>>[];
    final q = _query.trim().toLowerCase();
    final filteredUsers = users.where((u) {
      if (q.isEmpty) return true;
      final name = (u['name'] ?? '').toString().toLowerCase();
      final email = (u['email'] ?? '').toString().toLowerCase();
      return name.contains(q) || email.contains(q);
    }).toList();

    final filteredTeams = teams.where((t) {
      if (q.isEmpty) return true;
      final name = (t['name'] ?? '').toString().toLowerCase();
      final mgr = (t['manager_name'] ?? '').toString().toLowerCase();
      return name.contains(q) || mgr.contains(q);
    }).toList();

    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.45,
      maxChildSize: 0.92,
      expand: false,
      builder: (ctx, scrollController) => Container(
        decoration: BoxDecoration(
          color: AppColors.surface(ctx),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            const SizedBox(height: 10),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.border(ctx),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.lg,
                AppSpacing.sm,
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Assign Conversation',
                      style:
                          TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => Navigator.pop(ctx),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: TextField(
                controller: _searchController,
                onChanged: (v) => setState(() => _query = v),
                decoration: InputDecoration(
                  hintText: 'Search users or teams...',
                  prefixIcon: const Icon(Icons.search_rounded, size: 20),
                  isDense: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            if (widget.currentAssigneeId != null || widget.currentTeamId != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.xs,
                  AppSpacing.lg,
                  0,
                ),
                child: ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(
                      color: AppColors.danger.withValues(alpha: 0.35),
                    ),
                  ),
                  leading: const CircleAvatar(
                    backgroundColor: Color(0x1AEF4444),
                    child: Icon(
                      Icons.person_remove_rounded,
                      color: AppColors.danger,
                      size: 20,
                    ),
                  ),
                  title: const Text(
                    'Unassign Conversation',
                    style: TextStyle(
                      color: AppColors.danger,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onTap: () => Navigator.pop(
                    ctx,
                    const AssignSelection(isUnassign: true),
                  ),
                ),
              ),
            TabBar(
              controller: _tabController,
              labelColor: accent,
              indicatorColor: accent,
              tabs: [
                Tab(text: 'Users (${filteredUsers.length})'),
                Tab(text: 'Teams (${filteredTeams.length})'),
              ],
            ),
            Expanded(
              child: loading
                  ? const Center(child: AppLoader())
                  : error != null
                      ? AppErrorState(message: error, onRetry: _retry)
                      : TabBarView(
                          controller: _tabController,
                          children: [
                            ListView.builder(
                              controller: scrollController,
                              itemCount: filteredUsers.length,
                              itemBuilder: (_, i) {
                                final u = filteredUsers[i];
                                final id = u['id']?.toString() ?? '';
                                final name = (u['name'] ?? 'User').toString();
                                final email = (u['email'] ?? '').toString();
                                final roleLabels =
                                    (u['role_labels'] as List?)?.join(', ') ??
                                        '';
                                final isSelected =
                                    id == widget.currentAssigneeId;
                                return ListTile(
                                  leading: CircleAvatar(
                                    backgroundColor:
                                        accent.withValues(alpha: 0.12),
                                    child: Text(
                                      name.isNotEmpty
                                          ? name[0].toUpperCase()
                                          : 'U',
                                      style: TextStyle(
                                        color: accent,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                  title: Text(name),
                                  subtitle: Text(
                                    [
                                      if (roleLabels.isNotEmpty) roleLabels,
                                      if (email.isNotEmpty) email,
                                    ].join(' • '),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  trailing: isSelected
                                      ? Icon(Icons.check_circle_rounded,
                                          color: accent)
                                      : null,
                                  onTap: () => Navigator.pop(
                                    ctx,
                                    AssignSelection(
                                      assignedTo: id,
                                      displayName: name,
                                    ),
                                  ),
                                );
                              },
                            ),
                            ListView.builder(
                              controller: scrollController,
                              itemCount: filteredTeams.length,
                              itemBuilder: (_, i) {
                                final t = filteredTeams[i];
                                final id = t['id']?.toString() ?? '';
                                final name = (t['name'] ?? 'Team').toString();
                                final mgr =
                                    (t['manager_name'] ?? '').toString();
                                final count = t['member_count'] ?? 0;
                                final isSelected = id == widget.currentTeamId;
                                return ListTile(
                                  leading: CircleAvatar(
                                    backgroundColor:
                                        accent.withValues(alpha: 0.12),
                                    child: Icon(Icons.groups_rounded,
                                        color: accent),
                                  ),
                                  title: Text(name),
                                  subtitle: Text(
                                    'Manager: $mgr • $count member${count == 1 ? '' : 's'}',
                                  ),
                                  trailing: isSelected
                                      ? Icon(Icons.check_circle_rounded,
                                          color: accent)
                                      : null,
                                  onTap: () => Navigator.pop(
                                    ctx,
                                    AssignSelection(
                                      owningTeamId: id,
                                      displayName: name,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
            ),
          ],
        ),
      ),
    );
  }
}
