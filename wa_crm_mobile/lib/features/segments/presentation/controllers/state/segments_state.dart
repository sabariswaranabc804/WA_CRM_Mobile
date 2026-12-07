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
