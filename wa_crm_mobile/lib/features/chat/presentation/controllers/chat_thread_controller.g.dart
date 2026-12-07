// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_thread_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ChatThreadController)
final chatThreadControllerProvider = ChatThreadControllerFamily._();

final class ChatThreadControllerProvider
    extends $NotifierProvider<ChatThreadController, ChatThreadState> {
  ChatThreadControllerProvider._({
    required ChatThreadControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'chatThreadControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$chatThreadControllerHash();

  @override
  String toString() {
    return r'chatThreadControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ChatThreadController create() => ChatThreadController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ChatThreadState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ChatThreadState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ChatThreadControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$chatThreadControllerHash() =>
    r'4053d17db92cada798a602e9149416295fe4f1a3';

final class ChatThreadControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          ChatThreadController,
          ChatThreadState,
          ChatThreadState,
          ChatThreadState,
          String
        > {
  ChatThreadControllerFamily._()
    : super(
        retry: null,
        name: r'chatThreadControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ChatThreadControllerProvider call(String conversationId) =>
      ChatThreadControllerProvider._(argument: conversationId, from: this);

  @override
  String toString() => r'chatThreadControllerProvider';
}

abstract class _$ChatThreadController extends $Notifier<ChatThreadState> {
  late final _$args = ref.$arg as String;
  String get conversationId => _$args;

  ChatThreadState build(String conversationId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ChatThreadState, ChatThreadState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ChatThreadState, ChatThreadState>,
              ChatThreadState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
