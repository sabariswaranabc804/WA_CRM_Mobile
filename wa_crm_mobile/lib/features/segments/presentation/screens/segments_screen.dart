import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/auth/permission_guard.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/segments/domain/models/contact_list.dart';
import 'package:wa_crm_mobile/features/segments/presentation/controllers/segments_controller.dart';
import 'package:wa_crm_mobile/features/segments/presentation/screens/create_segment_screen.dart';
import 'package:wa_crm_mobile/features/segments/presentation/screens/segment_preview_screen.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class SegmentsScreen extends ConsumerWidget {
  const SegmentsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(segmentsControllerProvider);
    final subtitleColor = AppColors.subtitle(context);

    return Scaffold(
      backgroundColor: AppColors.surface(context),
      appBar: AppBar(
        title: const Text('Audience Segments', style: TextStyle(fontWeight: FontWeight.w700)),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Refresh',
            onPressed: () {
              ref.read(segmentsControllerProvider.notifier).loadSegments();
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Create Segment',
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const CreateSegmentScreen()),
          );
        },
        child: const Icon(Icons.group_add_rounded),
      ),
      body: AppAsyncListView<ContactList>(
        isLoading: state.isLoading,
        items: state.segments,
        error: state.errorMessage,
        onRetry: () => ref.read(segmentsControllerProvider.notifier).loadSegments(),
        emptyState: const AppEmptyState(
          icon: Icons.groups_outlined,
          title: 'No Audience Segments',
          message: 'Create static lists or dynamic filter segments for broadcast campaigns.',
        ),
        itemBuilder: (context, segment, index) {
          final isDynamic = segment.isDynamic;

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.xs),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 4),
              leading: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: isDynamic ? AppColors.info.withValues(alpha: 0.12) : AppColors.primary50,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isDynamic ? Icons.filter_alt_outlined : Icons.people_outline,
                  color: isDynamic ? AppColors.info : AppColors.primary500,
                  size: 22,
                ),
              ),
              title: Row(
                children: [
                  Expanded(
                    child: Text(
                      segment.name,
                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                    ),
                  ),
                  AppBadge(
                    label: isDynamic ? 'Dynamic' : 'Static',
                    color: isDynamic ? AppColors.info : AppColors.success,
                  ),
                ],
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  '${segment.recipientCount} contacts',
                  style: TextStyle(fontSize: 13, color: subtitleColor),
                ),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.visibility_outlined, size: 20),
                    tooltip: 'Preview Recipients',
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => SegmentPreviewScreen(
                            segmentId: segment.id,
                            segmentName: segment.name,
                          ),
                        ),
                      );
                    },
                  ),
                  PermissionGate(
                    permission: 'contact.delete',
                    child: IconButton(
                      icon: const Icon(Icons.delete_outline_rounded, size: 20, color: AppColors.danger),
                    tooltip: 'Delete',
                    onPressed: () async {
                      final confirm = await showDialog<bool>(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: const Text('Delete Segment'),
                          content: Text('Are you sure you want to delete "${segment.name}"?'),
                          actions: [
                            TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('Cancel')),
                            FilledButton(
                              style: FilledButton.styleFrom(backgroundColor: AppColors.danger),
                              onPressed: () => Navigator.of(ctx).pop(true),
                              child: const Text('Delete'),
                            ),
                          ],
                        ),
                      );
                      if (confirm == true) {
                        final ok = await ref
                            .read(segmentsControllerProvider.notifier)
                            .deleteSegment(segment.id);
                        if (context.mounted) {
                          if (ok) {
                            showAppSnack(context, 'Segment deleted');
                          } else {
                            final err = ref
                                    .read(segmentsControllerProvider)
                                    .errorMessage ??
                                'Failed to delete segment';
                            showAppSnack(context, err, isError: true);
                          }
                        }
                      }
                    },
                  ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
