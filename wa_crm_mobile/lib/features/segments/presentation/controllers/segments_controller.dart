import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/features/segments/data/segments_repository.dart';
import 'package:wa_crm_mobile/features/segments/domain/models/contact_list.dart';
import 'package:wa_crm_mobile/features/segments/presentation/controllers/state/segments_state.dart';

export 'package:wa_crm_mobile/features/segments/presentation/controllers/state/segments_state.dart';

class SegmentsNotifier extends Notifier<SegmentsState> {
  @override
  SegmentsState build() {
    Future.microtask(() => loadSegments());
    return const SegmentsState();
  }

  SegmentsRepository get _repo => ref.read(segmentsRepositoryProvider);

  Future<void> loadSegments() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final items = await _repo.listSegments();
      state = state.copyWith(segments: items, isLoading: false);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to load audience segments: $e',
      );
    }
  }

  Future<bool> deleteSegment(int id) async {
    try {
      await _repo.deleteSegment(id);
      state = state.copyWith(
        segments: state.segments.where((s) => s.id != id).toList(),
      );
      return true;
    } catch (e) {
      state = state.copyWith(errorMessage: 'Failed to delete segment: $e');
      return false;
    }
  }

  Future<void> createSegment({
    required String name,
    required String type,
    String? description,
    Map<String, dynamic>? filterRules,
    List<dynamic>? contactIds,
  }) async {
    await _repo.createSegment(
      name: name,
      type: type,
      description: description,
      filterRules: filterRules,
      contactIds: contactIds,
    );
    await loadSegments();
  }
}

final segmentsControllerProvider =
    NotifierProvider<SegmentsNotifier, SegmentsState>(
  SegmentsNotifier.new,
);

final segmentPreviewProvider =
    FutureProvider.autoDispose.family<SegmentPreview, int>((ref, segmentId) {
  return ref.read(segmentsRepositoryProvider).previewSegment(segmentId);
});
