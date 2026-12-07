import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/segments/presentation/controllers/segments_controller.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class SegmentPreviewScreen extends ConsumerStatefulWidget {
  final int segmentId;
  final String segmentName;

  const SegmentPreviewScreen({
    super.key,
    required this.segmentId,
    required this.segmentName,
  });

  @override
  ConsumerState<SegmentPreviewScreen> createState() =>
      _SegmentPreviewScreenState();
}

class _SegmentPreviewScreenState extends ConsumerState<SegmentPreviewScreen> {
  void _refreshPreview() {
    ref.invalidate(segmentPreviewProvider(widget.segmentId));
  }

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.accent(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final previewAsync = ref.watch(segmentPreviewProvider(widget.segmentId));
    final loading = previewAsync.isLoading && !previewAsync.hasValue;
    final error = previewAsync.hasError && !previewAsync.hasValue
        ? 'Failed to load preview: ${previewAsync.error}'
        : null;
    final preview = previewAsync.value;

    return Scaffold(
      backgroundColor: AppColors.surface(context),
      appBar: AppBar(
        title: Text('${widget.segmentName} Preview'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Refresh Preview',
            onPressed: _refreshPreview,
          ),
        ],
      ),
      body: loading
          ? const Center(child: AppLoader())
          : error != null
              ? AppErrorState(message: error, onRetry: _refreshPreview)
              : Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      color: isDark
                          ? accent.withValues(alpha: 0.16)
                          : AppColors.primary50,
                      child: Row(
                        children: [
                          Icon(Icons.people_outline, color: accent),
                          const SizedBox(width: AppSpacing.sm),
                          Text(
                            'Total Matching Audience: ${preview?.count ?? 0}',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: isDark
                                  ? AppColors.primary300
                                  : AppColors.primary700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: preview?.recipients.isEmpty ?? true
                          ? const AppEmptyState(
                              icon: Icons.people_outline_rounded,
                              title: 'No Recipients Matched',
                              message:
                                  'No contacts match this segment rule yet.',
                            )
                          : ListView.separated(
                              padding: const EdgeInsets.symmetric(
                                vertical: AppSpacing.sm,
                              ),
                              itemCount: preview!.recipients.length,
                              separatorBuilder: (_, _) =>
                                  const Divider(height: 1),
                              itemBuilder: (ctx, idx) {
                                final r = preview.recipients[idx];
                                final name = r['full_name'] ??
                                    r['name'] ??
                                    r['first_name'] ??
                                    'Unnamed';
                                final phone = r['phone']?.toString() ?? '';
                                final optedOut =
                                    r['opted_out_whatsapp'] == true ||
                                        r['opted_out'] == true;
                                return ListTile(
                                  leading: AppAvatar(
                                    name: name.toString(),
                                    id: int.tryParse('${r['id']}') ?? idx,
                                    radius: 20,
                                  ),
                                  title: Text(
                                    name.toString(),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  subtitle: Text(
                                    phone.isNotEmpty ? phone : 'No phone',
                                  ),
                                  trailing: AppBadge(
                                    label: optedOut ? 'Opted Out' : 'Active',
                                    color: optedOut ? AppColors.danger : accent,
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                ),
    );
  }
}
