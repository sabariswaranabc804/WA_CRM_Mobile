// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_thread_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChatThreadState {

 ChatConversationDataItem? get conversation; List<ChatThreadEntry> get entries; bool get isLoading; bool get isLoadingOlder; bool get isSending; bool get isNoteMode; int get currentPage; int get totalPages; int get totalCount; ChatContactInfo? get contactInfo; List<InboxTagOption> get availableTags; bool get isLoadingContact; bool get isSavingContact; String? get errorMessage;
/// Create a copy of ChatThreadState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatThreadStateCopyWith<ChatThreadState> get copyWith => _$ChatThreadStateCopyWithImpl<ChatThreadState>(this as ChatThreadState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ChatThreadState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatThreadState&&(identical(other.conversation, _this.conversation) || other.conversation == _this.conversation)&&const DeepCollectionEquality().equals(other.entries, _this.entries)&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.isLoadingOlder, _this.isLoadingOlder) || other.isLoadingOlder == _this.isLoadingOlder)&&(identical(other.isSending, _this.isSending) || other.isSending == _this.isSending)&&(identical(other.isNoteMode, _this.isNoteMode) || other.isNoteMode == _this.isNoteMode)&&(identical(other.currentPage, _this.currentPage) || other.currentPage == _this.currentPage)&&(identical(other.totalPages, _this.totalPages) || other.totalPages == _this.totalPages)&&(identical(other.totalCount, _this.totalCount) || other.totalCount == _this.totalCount)&&(identical(other.contactInfo, _this.contactInfo) || other.contactInfo == _this.contactInfo)&&const DeepCollectionEquality().equals(other.availableTags, _this.availableTags)&&(identical(other.isLoadingContact, _this.isLoadingContact) || other.isLoadingContact == _this.isLoadingContact)&&(identical(other.isSavingContact, _this.isSavingContact) || other.isSavingContact == _this.isSavingContact)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as ChatThreadState;
  return Object.hash(runtimeType,_this.conversation,const DeepCollectionEquality().hash(_this.entries),_this.isLoading,_this.isLoadingOlder,_this.isSending,_this.isNoteMode,_this.currentPage,_this.totalPages,_this.totalCount,_this.contactInfo,const DeepCollectionEquality().hash(_this.availableTags),_this.isLoadingContact,_this.isSavingContact,_this.errorMessage);
}

@override
String toString() {
  final _this = this as ChatThreadState;
  return 'ChatThreadState(conversation: ${_this.conversation}, entries: ${_this.entries}, isLoading: ${_this.isLoading}, isLoadingOlder: ${_this.isLoadingOlder}, isSending: ${_this.isSending}, isNoteMode: ${_this.isNoteMode}, currentPage: ${_this.currentPage}, totalPages: ${_this.totalPages}, totalCount: ${_this.totalCount}, contactInfo: ${_this.contactInfo}, availableTags: ${_this.availableTags}, isLoadingContact: ${_this.isLoadingContact}, isSavingContact: ${_this.isSavingContact}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $ChatThreadStateCopyWith<$Res>  {
  factory $ChatThreadStateCopyWith(ChatThreadState value, $Res Function(ChatThreadState) _then) = _$ChatThreadStateCopyWithImpl;
@useResult
$Res call({
 ChatConversationDataItem? conversation, List<ChatThreadEntry> entries, bool isLoading, bool isLoadingOlder, bool isSending, bool isNoteMode, int currentPage, int totalPages, int totalCount, ChatContactInfo? contactInfo, List<InboxTagOption> availableTags, bool isLoadingContact, bool isSavingContact, String? errorMessage
});


$ChatConversationDataItemCopyWith<$Res>? get conversation;$ChatContactInfoCopyWith<$Res>? get contactInfo;

}
/// @nodoc
class _$ChatThreadStateCopyWithImpl<$Res>
    implements $ChatThreadStateCopyWith<$Res> {
  _$ChatThreadStateCopyWithImpl(this._self, this._then);

  final ChatThreadState _self;
  final $Res Function(ChatThreadState) _then;

/// Create a copy of ChatThreadState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? conversation = freezed,Object? entries = null,Object? isLoading = null,Object? isLoadingOlder = null,Object? isSending = null,Object? isNoteMode = null,Object? currentPage = null,Object? totalPages = null,Object? totalCount = null,Object? contactInfo = freezed,Object? availableTags = null,Object? isLoadingContact = null,Object? isSavingContact = null,Object? errorMessage = freezed,}) {
  return _then(ChatThreadState(
conversation: freezed == conversation ? _self.conversation : conversation // ignore: cast_nullable_to_non_nullable
as ChatConversationDataItem?,entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as List<ChatThreadEntry>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingOlder: null == isLoadingOlder ? _self.isLoadingOlder : isLoadingOlder // ignore: cast_nullable_to_non_nullable
as bool,isSending: null == isSending ? _self.isSending : isSending // ignore: cast_nullable_to_non_nullable
as bool,isNoteMode: null == isNoteMode ? _self.isNoteMode : isNoteMode // ignore: cast_nullable_to_non_nullable
as bool,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,contactInfo: freezed == contactInfo ? _self.contactInfo : contactInfo // ignore: cast_nullable_to_non_nullable
as ChatContactInfo?,availableTags: null == availableTags ? _self.availableTags : availableTags // ignore: cast_nullable_to_non_nullable
as List<InboxTagOption>,isLoadingContact: null == isLoadingContact ? _self.isLoadingContact : isLoadingContact // ignore: cast_nullable_to_non_nullable
as bool,isSavingContact: null == isSavingContact ? _self.isSavingContact : isSavingContact // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ChatThreadState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChatConversationDataItemCopyWith<$Res>? get conversation {
    if (_self.conversation == null) {
    return null;
  }

  return $ChatConversationDataItemCopyWith<$Res>(_self.conversation!, (value) {
    return _then(_self.copyWith(conversation: value));
  });
}/// Create a copy of ChatThreadState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChatContactInfoCopyWith<$Res>? get contactInfo {
    if (_self.contactInfo == null) {
    return null;
  }

  return $ChatContactInfoCopyWith<$Res>(_self.contactInfo!, (value) {
    return _then(_self.copyWith(contactInfo: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChatThreadState].
extension ChatThreadStatePatterns on ChatThreadState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatThreadState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatThreadState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatThreadState value)  $default,){
final _that = this;
switch (_that) {
case _ChatThreadState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatThreadState value)?  $default,){
final _that = this;
switch (_that) {
case _ChatThreadState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ChatConversationDataItem? conversation,  List<ChatThreadEntry> entries,  bool isLoading,  bool isLoadingOlder,  bool isSending,  bool isNoteMode,  int currentPage,  int totalPages,  int totalCount,  ChatContactInfo? contactInfo,  List<InboxTagOption> availableTags,  bool isLoadingContact,  bool isSavingContact,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatThreadState() when $default != null:
return $default(_that.conversation,_that.entries,_that.isLoading,_that.isLoadingOlder,_that.isSending,_that.isNoteMode,_that.currentPage,_that.totalPages,_that.totalCount,_that.contactInfo,_that.availableTags,_that.isLoadingContact,_that.isSavingContact,_that.errorMessage);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ChatConversationDataItem? conversation,  List<ChatThreadEntry> entries,  bool isLoading,  bool isLoadingOlder,  bool isSending,  bool isNoteMode,  int currentPage,  int totalPages,  int totalCount,  ChatContactInfo? contactInfo,  List<InboxTagOption> availableTags,  bool isLoadingContact,  bool isSavingContact,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _ChatThreadState():
return $default(_that.conversation,_that.entries,_that.isLoading,_that.isLoadingOlder,_that.isSending,_that.isNoteMode,_that.currentPage,_that.totalPages,_that.totalCount,_that.contactInfo,_that.availableTags,_that.isLoadingContact,_that.isSavingContact,_that.errorMessage);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ChatConversationDataItem? conversation,  List<ChatThreadEntry> entries,  bool isLoading,  bool isLoadingOlder,  bool isSending,  bool isNoteMode,  int currentPage,  int totalPages,  int totalCount,  ChatContactInfo? contactInfo,  List<InboxTagOption> availableTags,  bool isLoadingContact,  bool isSavingContact,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _ChatThreadState() when $default != null:
return $default(_that.conversation,_that.entries,_that.isLoading,_that.isLoadingOlder,_that.isSending,_that.isNoteMode,_that.currentPage,_that.totalPages,_that.totalCount,_that.contactInfo,_that.availableTags,_that.isLoadingContact,_that.isSavingContact,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _ChatThreadState implements ChatThreadState {
  const _ChatThreadState({this.conversation,  List<ChatThreadEntry> entries = const [], this.isLoading = true, this.isLoadingOlder = false, this.isSending = false, this.isNoteMode = false, this.currentPage = 1, this.totalPages = 1, this.totalCount = 0, this.contactInfo,  List<InboxTagOption> availableTags = const [], this.isLoadingContact = false, this.isSavingContact = false, this.errorMessage}): _entries = entries,_availableTags = availableTags;
  

@override final  ChatConversationDataItem? conversation;
 final  List<ChatThreadEntry> _entries;
@override@JsonKey() List<ChatThreadEntry> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isLoadingOlder;
@override@JsonKey() final  bool isSending;
@override@JsonKey() final  bool isNoteMode;
@override@JsonKey() final  int currentPage;
@override@JsonKey() final  int totalPages;
@override@JsonKey() final  int totalCount;
@override final  ChatContactInfo? contactInfo;
 final  List<InboxTagOption> _availableTags;
@override@JsonKey() List<InboxTagOption> get availableTags {
  if (_availableTags is EqualUnmodifiableListView) return _availableTags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_availableTags);
}

@override@JsonKey() final  bool isLoadingContact;
@override@JsonKey() final  bool isSavingContact;
@override final  String? errorMessage;

/// Create a copy of ChatThreadState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatThreadStateCopyWith<_ChatThreadState> get copyWith => __$ChatThreadStateCopyWithImpl<_ChatThreadState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatThreadState&&(identical(other.conversation, conversation) || other.conversation == conversation)&&const DeepCollectionEquality().equals(other.entries, _entries)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoadingOlder, isLoadingOlder) || other.isLoadingOlder == isLoadingOlder)&&(identical(other.isSending, isSending) || other.isSending == isSending)&&(identical(other.isNoteMode, isNoteMode) || other.isNoteMode == isNoteMode)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.contactInfo, contactInfo) || other.contactInfo == contactInfo)&&const DeepCollectionEquality().equals(other.availableTags, _availableTags)&&(identical(other.isLoadingContact, isLoadingContact) || other.isLoadingContact == isLoadingContact)&&(identical(other.isSavingContact, isSavingContact) || other.isSavingContact == isSavingContact)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,conversation,const DeepCollectionEquality().hash(_entries),isLoading,isLoadingOlder,isSending,isNoteMode,currentPage,totalPages,totalCount,contactInfo,const DeepCollectionEquality().hash(_availableTags),isLoadingContact,isSavingContact,errorMessage);
}

@override
String toString() {
    return 'ChatThreadState(conversation: $conversation, entries: $entries, isLoading: $isLoading, isLoadingOlder: $isLoadingOlder, isSending: $isSending, isNoteMode: $isNoteMode, currentPage: $currentPage, totalPages: $totalPages, totalCount: $totalCount, contactInfo: $contactInfo, availableTags: $availableTags, isLoadingContact: $isLoadingContact, isSavingContact: $isSavingContact, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$ChatThreadStateCopyWith<$Res> implements $ChatThreadStateCopyWith<$Res> {
  factory _$ChatThreadStateCopyWith(_ChatThreadState value, $Res Function(_ChatThreadState) _then) = __$ChatThreadStateCopyWithImpl;
@override @useResult
$Res call({
 ChatConversationDataItem? conversation, List<ChatThreadEntry> entries, bool isLoading, bool isLoadingOlder, bool isSending, bool isNoteMode, int currentPage, int totalPages, int totalCount, ChatContactInfo? contactInfo, List<InboxTagOption> availableTags, bool isLoadingContact, bool isSavingContact, String? errorMessage
});


@override $ChatConversationDataItemCopyWith<$Res>? get conversation;@override $ChatContactInfoCopyWith<$Res>? get contactInfo;

}
/// @nodoc
class __$ChatThreadStateCopyWithImpl<$Res>
    implements _$ChatThreadStateCopyWith<$Res> {
  __$ChatThreadStateCopyWithImpl(this._self, this._then);

  final _ChatThreadState _self;
  final $Res Function(_ChatThreadState) _then;

/// Create a copy of ChatThreadState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? conversation = freezed,Object? entries = null,Object? isLoading = null,Object? isLoadingOlder = null,Object? isSending = null,Object? isNoteMode = null,Object? currentPage = null,Object? totalPages = null,Object? totalCount = null,Object? contactInfo = freezed,Object? availableTags = null,Object? isLoadingContact = null,Object? isSavingContact = null,Object? errorMessage = freezed,}) {
  return _then(_ChatThreadState(
conversation: freezed == conversation ? _self.conversation : conversation // ignore: cast_nullable_to_non_nullable
as ChatConversationDataItem?,entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<ChatThreadEntry>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingOlder: null == isLoadingOlder ? _self.isLoadingOlder : isLoadingOlder // ignore: cast_nullable_to_non_nullable
as bool,isSending: null == isSending ? _self.isSending : isSending // ignore: cast_nullable_to_non_nullable
as bool,isNoteMode: null == isNoteMode ? _self.isNoteMode : isNoteMode // ignore: cast_nullable_to_non_nullable
as bool,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,contactInfo: freezed == contactInfo ? _self.contactInfo : contactInfo // ignore: cast_nullable_to_non_nullable
as ChatContactInfo?,availableTags: null == availableTags ? _self._availableTags : availableTags // ignore: cast_nullable_to_non_nullable
as List<InboxTagOption>,isLoadingContact: null == isLoadingContact ? _self.isLoadingContact : isLoadingContact // ignore: cast_nullable_to_non_nullable
as bool,isSavingContact: null == isSavingContact ? _self.isSavingContact : isSavingContact // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ChatThreadState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChatConversationDataItemCopyWith<$Res>? get conversation {
    if (_self.conversation == null) {
    return null;
  }

  return $ChatConversationDataItemCopyWith<$Res>(_self.conversation!, (value) {
    return _then(_self.copyWith(conversation: value));
  });
}/// Create a copy of ChatThreadState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChatContactInfoCopyWith<$Res>? get contactInfo {
    if (_self.contactInfo == null) {
    return null;
  }

  return $ChatContactInfoCopyWith<$Res>(_self.contactInfo!, (value) {
    return _then(_self.copyWith(contactInfo: value));
  });
}
}

// dart format on
