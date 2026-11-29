// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'segments_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(segmentsRepository)
final segmentsRepositoryProvider = SegmentsRepositoryProvider._();

final class SegmentsRepositoryProvider
    extends
        $FunctionalProvider<
          SegmentsRepository,
          SegmentsRepository,
          SegmentsRepository
        >
    with $Provider<SegmentsRepository> {
  SegmentsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'segmentsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$segmentsRepositoryHash();

  @$internal
  @override
  $ProviderElement<SegmentsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SegmentsRepository create(Ref ref) {
    return segmentsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SegmentsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SegmentsRepository>(value),
    );
  }
}

String _$segmentsRepositoryHash() =>
    r'8361fa755886635a6aed43ece7cf7922ebe70242';
