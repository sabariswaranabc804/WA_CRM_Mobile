// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'templates_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(TemplatesController)
final templatesControllerProvider = TemplatesControllerProvider._();

final class TemplatesControllerProvider
    extends $NotifierProvider<TemplatesController, TemplatesControllerState> {
  TemplatesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'templatesControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$templatesControllerHash();

  @$internal
  @override
  TemplatesController create() => TemplatesController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TemplatesControllerState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TemplatesControllerState>(value),
    );
  }
}

String _$templatesControllerHash() =>
    r'cf1ff9770a0c920379f5588d557986adeafad946';

abstract class _$TemplatesController
    extends $Notifier<TemplatesControllerState> {
  TemplatesControllerState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<TemplatesControllerState, TemplatesControllerState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<TemplatesControllerState, TemplatesControllerState>,
              TemplatesControllerState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
