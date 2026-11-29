import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/segments/data/segments_repository.dart';
import 'package:wa_crm_mobile/features/segments/domain/models/contact_list.dart';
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
  ConsumerState<SegmentPreviewScreen> createState() => _SegmentPreviewScreenState();
}

class _SegmentPreviewScreenState extends ConsumerState<SegmentPreviewScreen> {
  SegmentPreview? _preview;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadPreview();
  }

  Future<void> _loadPreview() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final repo = ref.read(segmentsRepositoryProvider);
      final preview = await repo.previewSegment(widget.segmentId);
      if (!mounted) return;
      setState(() {
        _preview = preview;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Failed to load preview: $e';
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface(context),
      appBar: AppBar(
        title: Text('${widget.segmentName} Preview'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Refresh Preview',
            onPressed: _loadPreview,
          ),
        ],
      ),
      body: _loading
          ? const Center(child: AppLoader())
          : _error != null
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(_error!),
                      const SizedBox(height: 12),
                      FilledButton(onPressed: _loadPreview, child: const Text('Retry')),
                    ],
                  ),
                )
              : Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      color: AppColors.primary50,
                      child: Row(
                        children: [
                          Icon(Icons.people_outline, color: AppColors.primary600),
                          const SizedBox(width: AppSpacing.sm),
                          Text(
                            'Total Matching Audience: ${_preview?.count ?? 0}',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: _preview?.recipients.isEmpty ?? true
                          ? const Center(child: Text('No contacts match this segment rule yet.'))
                          : ListView.separated(
                              padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                              itemCount: _preview!.recipients.length,
                              separatorBuilder: (context, index) => const Divider(height: 1),
                              itemBuilder: (ctx, idx) {
                                final r = _preview!.recipients[idx];
                                final name = r['name'] ?? r['first_name'] ?? 'Contact';
                                final phone = r['phone'] ?? '';
                                return ListTile(
                                  leading: AppAvatar(name: name.toString(), id: idx, radius: 20),
                                  title: Text(name.toString(), style: const TextStyle(fontWeight: FontWeight.w600)),
                                  subtitle: Text(phone.toString()),
                                );
                              },
                            ),
                    ),
                  ],
                ),
    );
  }
}
