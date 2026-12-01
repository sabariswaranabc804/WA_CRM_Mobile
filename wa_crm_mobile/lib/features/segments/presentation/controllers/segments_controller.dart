import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/features/segments/data/segments_repository.dart';
import 'package:wa_crm_mobile/features/segments/domain/models/contact_list.dart';

class SegmentsState {
  final List<ContactList> segments;
  final bool isLoading;
  final String? errorMessage;

  const SegmentsState({
    this.segments = const [],
    this.isLoading = true,
    this.errorMessage,
  });

  SegmentsState copyWith({
    List<ContactList>? segments,
    bool? isLoading,
    String? errorMessage,
  }) {
    return SegmentsState(
      segments: segments ?? this.segments,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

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
}

final segmentsControllerProvider =
    NotifierProvider<SegmentsNotifier, SegmentsState>(
  SegmentsNotifier.new,
);
