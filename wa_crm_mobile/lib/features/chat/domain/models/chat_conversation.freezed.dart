// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_conversation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChatConversation {

 bool get success; List<ChatConversationDataItem> get data; ChatConversationPagination? get pagination;
/// Create a copy of ChatConversation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatConversationCopyWith<ChatConversation> get copyWith => _$ChatConversationCopyWithImpl<ChatConversation>(this as ChatConversation, _$identity);

  /// Serializes this ChatConversation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChatConversation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatConversation&&(identical(other.success, _this.success) || other.success == _this.success)&&const DeepCollectionEquality().equals(other.data, _this.data)&&(identical(other.pagination, _this.pagination) || other.pagination == _this.pagination));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChatConversation;
  return Object.hash(runtimeType,_this.success,const DeepCollectionEquality().hash(_this.data),_this.pagination);
}

@override
String toString() {
  final _this = this as ChatConversation;
  return 'ChatConversation(success: ${_this.success}, data: ${_this.data}, pagination: ${_this.pagination})';
}


}

/// @nodoc
abstract mixin class $ChatConversationCopyWith<$Res>  {
  factory $ChatConversationCopyWith(ChatConversation value, $Res Function(ChatConversation) _then) = _$ChatConversationCopyWithImpl;
@useResult
$Res call({
 bool success, List<ChatConversationDataItem> data, ChatConversationPagination? pagination
});


$ChatConversationPaginationCopyWith<$Res>? get pagination;

}
/// @nodoc
class _$ChatConversationCopyWithImpl<$Res>
    implements $ChatConversationCopyWith<$Res> {
  _$ChatConversationCopyWithImpl(this._self, this._then);

  final ChatConversation _self;
  final $Res Function(ChatConversation) _then;

/// Create a copy of ChatConversation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = null,Object? data = null,Object? pagination = freezed,}) {
  return _then(ChatConversation(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<ChatConversationDataItem>,pagination: freezed == pagination ? _self.pagination : pagination // ignore: cast_nullable_to_non_nullable
as ChatConversationPagination?,
  ));
}
/// Create a copy of ChatConversation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChatConversationPaginationCopyWith<$Res>? get pagination {
    if (_self.pagination == null) {
    return null;
  }

  return $ChatConversationPaginationCopyWith<$Res>(_self.pagination!, (value) {
    return _then(_self.copyWith(pagination: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChatConversation].
extension ChatConversationPatterns on ChatConversation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatConversation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatConversation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatConversation value)  $default,){
final _that = this;
switch (_that) {
case _ChatConversation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatConversation value)?  $default,){
final _that = this;
switch (_that) {
case _ChatConversation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool success,  List<ChatConversationDataItem> data,  ChatConversationPagination? pagination)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatConversation() when $default != null:
return $default(_that.success,_that.data,_that.pagination);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool success,  List<ChatConversationDataItem> data,  ChatConversationPagination? pagination)  $default,) {final _that = this;
switch (_that) {
case _ChatConversation():
return $default(_that.success,_that.data,_that.pagination);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool success,  List<ChatConversationDataItem> data,  ChatConversationPagination? pagination)?  $default,) {final _that = this;
switch (_that) {
case _ChatConversation() when $default != null:
return $default(_that.success,_that.data,_that.pagination);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChatConversation implements ChatConversation {
  const _ChatConversation({required this.success,  List<ChatConversationDataItem> data = const [], this.pagination}): _data = data;
  factory _ChatConversation.fromJson(Map<String, dynamic> json) => _$ChatConversationFromJson(json);

@override final  bool success;
 final  List<ChatConversationDataItem> _data;
@override@JsonKey() List<ChatConversationDataItem> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}

@override final  ChatConversationPagination? pagination;

/// Create a copy of ChatConversation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatConversationCopyWith<_ChatConversation> get copyWith => __$ChatConversationCopyWithImpl<_ChatConversation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatConversationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatConversation&&(identical(other.success, success) || other.success == success)&&const DeepCollectionEquality().equals(other.data, _data)&&(identical(other.pagination, pagination) || other.pagination == pagination));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,const DeepCollectionEquality().hash(_data),pagination);
}

@override
String toString() {
    return 'ChatConversation(success: $success, data: $data, pagination: $pagination)';
}


}

/// @nodoc
abstract mixin class _$ChatConversationCopyWith<$Res> implements $ChatConversationCopyWith<$Res> {
  factory _$ChatConversationCopyWith(_ChatConversation value, $Res Function(_ChatConversation) _then) = __$ChatConversationCopyWithImpl;
@override @useResult
$Res call({
 bool success, List<ChatConversationDataItem> data, ChatConversationPagination? pagination
});


@override $ChatConversationPaginationCopyWith<$Res>? get pagination;

}
/// @nodoc
class __$ChatConversationCopyWithImpl<$Res>
    implements _$ChatConversationCopyWith<$Res> {
  __$ChatConversationCopyWithImpl(this._self, this._then);

  final _ChatConversation _self;
  final $Res Function(_ChatConversation) _then;

/// Create a copy of ChatConversation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = null,Object? data = null,Object? pagination = freezed,}) {
  return _then(_ChatConversation(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<ChatConversationDataItem>,pagination: freezed == pagination ? _self.pagination : pagination // ignore: cast_nullable_to_non_nullable
as ChatConversationPagination?,
  ));
}

/// Create a copy of ChatConversation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChatConversationPaginationCopyWith<$Res>? get pagination {
    if (_self.pagination == null) {
    return null;
  }

  return $ChatConversationPaginationCopyWith<$Res>(_self.pagination!, (value) {
    return _then(_self.copyWith(pagination: value));
  });
}
}


/// @nodoc
mixin _$ChatConversationDataItem {

@JsonKey(fromJson: _stringFromJson) String get id;@JsonKey(name: 'tenant_id', fromJson: _stringFromJson) String get tenantId;@JsonKey(name: 'channel_account_id', fromJson: _stringFromJson) String get channelAccountId;@JsonKey(name: 'contact_id', fromJson: _stringFromJson) String get contactId; String get channel; String get status;@JsonKey(name: 'assigned_to', fromJson: _nullableStringFromJson) String? get assignedTo;@JsonKey(name: 'last_message_at') String? get lastMessageAt;@JsonKey(name: 'last_customer_message_at') String? get lastCustomerMessageAt;@JsonKey(name: 'unread_count', fromJson: asInt) int get unreadCount;@JsonKey(name: 'created_at') String? get createdAt;@JsonKey(name: 'updated_at') String? get updatedAt;@JsonKey(name: 'owning_team_id', fromJson: _nullableStringFromJson) String? get owningTeamId;@JsonKey(name: 'previous_status') Object? get previousStatus;@JsonKey(name: 'status_changed_by') Object? get statusChangedBy;@JsonKey(name: 'status_changed_at') String? get statusChangedAt;@JsonKey(name: 'assignment_source') String? get assignmentSource;@JsonKey(name: 'assigned_at') String? get assignedAt;@JsonKey(name: 'no_response_reassign_count') int? get noResponseReassignCount;@JsonKey(name: 'within_session_window') bool get withinSessionWindow;@JsonKey(name: 'contact_name') String? get contactName;@JsonKey(name: 'contact_phone') String? get contactPhone;@JsonKey(name: 'contact_email') String? get contactEmail;@JsonKey(name: 'contact_instagram_handle') String? get contactInstagramHandle;@JsonKey(name: 'assigned_to_name') String? get assignedToName;@JsonKey(name: 'last_message_body') String? get lastMessageBody;@JsonKey(name: 'last_message_content_type') String? get lastMessageContentType;@JsonKey(name: 'last_message_direction') String? get lastMessageDirection;@JsonKey(name: 'last_message_status') String? get lastMessageStatus;@JsonKey(name: 'message_count', fromJson: asInt) int get messageCount;@JsonKey(name: 'response_mode') String? get responseMode;@JsonKey(name: 'handoff_reason') String? get handoffReason;@JsonKey(name: 'handoff_at') String? get handoffAt;@JsonKey(name: 'session_window') ChatConversationDataItemSessionWindow? get sessionWindow;@JsonKey(name: 'field_access') ChatConversationDataItemFieldAccess? get fieldAccess;
/// Create a copy of ChatConversationDataItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatConversationDataItemCopyWith<ChatConversationDataItem> get copyWith => _$ChatConversationDataItemCopyWithImpl<ChatConversationDataItem>(this as ChatConversationDataItem, _$identity);

  /// Serializes this ChatConversationDataItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChatConversationDataItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatConversationDataItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.tenantId, _this.tenantId) || other.tenantId == _this.tenantId)&&(identical(other.channelAccountId, _this.channelAccountId) || other.channelAccountId == _this.channelAccountId)&&(identical(other.contactId, _this.contactId) || other.contactId == _this.contactId)&&(identical(other.channel, _this.channel) || other.channel == _this.channel)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.assignedTo, _this.assignedTo) || other.assignedTo == _this.assignedTo)&&(identical(other.lastMessageAt, _this.lastMessageAt) || other.lastMessageAt == _this.lastMessageAt)&&(identical(other.lastCustomerMessageAt, _this.lastCustomerMessageAt) || other.lastCustomerMessageAt == _this.lastCustomerMessageAt)&&(identical(other.unreadCount, _this.unreadCount) || other.unreadCount == _this.unreadCount)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.owningTeamId, _this.owningTeamId) || other.owningTeamId == _this.owningTeamId)&&const DeepCollectionEquality().equals(other.previousStatus, _this.previousStatus)&&const DeepCollectionEquality().equals(other.statusChangedBy, _this.statusChangedBy)&&(identical(other.statusChangedAt, _this.statusChangedAt) || other.statusChangedAt == _this.statusChangedAt)&&(identical(other.assignmentSource, _this.assignmentSource) || other.assignmentSource == _this.assignmentSource)&&(identical(other.assignedAt, _this.assignedAt) || other.assignedAt == _this.assignedAt)&&(identical(other.noResponseReassignCount, _this.noResponseReassignCount) || other.noResponseReassignCount == _this.noResponseReassignCount)&&(identical(other.withinSessionWindow, _this.withinSessionWindow) || other.withinSessionWindow == _this.withinSessionWindow)&&(identical(other.contactName, _this.contactName) || other.contactName == _this.contactName)&&(identical(other.contactPhone, _this.contactPhone) || other.contactPhone == _this.contactPhone)&&(identical(other.contactEmail, _this.contactEmail) || other.contactEmail == _this.contactEmail)&&(identical(other.contactInstagramHandle, _this.contactInstagramHandle) || other.contactInstagramHandle == _this.contactInstagramHandle)&&(identical(other.assignedToName, _this.assignedToName) || other.assignedToName == _this.assignedToName)&&(identical(other.lastMessageBody, _this.lastMessageBody) || other.lastMessageBody == _this.lastMessageBody)&&(identical(other.lastMessageContentType, _this.lastMessageContentType) || other.lastMessageContentType == _this.lastMessageContentType)&&(identical(other.lastMessageDirection, _this.lastMessageDirection) || other.lastMessageDirection == _this.lastMessageDirection)&&(identical(other.lastMessageStatus, _this.lastMessageStatus) || other.lastMessageStatus == _this.lastMessageStatus)&&(identical(other.messageCount, _this.messageCount) || other.messageCount == _this.messageCount)&&(identical(other.responseMode, _this.responseMode) || other.responseMode == _this.responseMode)&&(identical(other.handoffReason, _this.handoffReason) || other.handoffReason == _this.handoffReason)&&(identical(other.handoffAt, _this.handoffAt) || other.handoffAt == _this.handoffAt)&&(identical(other.sessionWindow, _this.sessionWindow) || other.sessionWindow == _this.sessionWindow)&&(identical(other.fieldAccess, _this.fieldAccess) || other.fieldAccess == _this.fieldAccess));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChatConversationDataItem;
  return Object.hashAll([runtimeType,_this.id,_this.tenantId,_this.channelAccountId,_this.contactId,_this.channel,_this.status,_this.assignedTo,_this.lastMessageAt,_this.lastCustomerMessageAt,_this.unreadCount,_this.createdAt,_this.updatedAt,_this.owningTeamId,const DeepCollectionEquality().hash(_this.previousStatus),const DeepCollectionEquality().hash(_this.statusChangedBy),_this.statusChangedAt,_this.assignmentSource,_this.assignedAt,_this.noResponseReassignCount,_this.withinSessionWindow,_this.contactName,_this.contactPhone,_this.contactEmail,_this.contactInstagramHandle,_this.assignedToName,_this.lastMessageBody,_this.lastMessageContentType,_this.lastMessageDirection,_this.lastMessageStatus,_this.messageCount,_this.responseMode,_this.handoffReason,_this.handoffAt,_this.sessionWindow,_this.fieldAccess]);
}

@override
String toString() {
  final _this = this as ChatConversationDataItem;
  return 'ChatConversationDataItem(id: ${_this.id}, tenantId: ${_this.tenantId}, channelAccountId: ${_this.channelAccountId}, contactId: ${_this.contactId}, channel: ${_this.channel}, status: ${_this.status}, assignedTo: ${_this.assignedTo}, lastMessageAt: ${_this.lastMessageAt}, lastCustomerMessageAt: ${_this.lastCustomerMessageAt}, unreadCount: ${_this.unreadCount}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, owningTeamId: ${_this.owningTeamId}, previousStatus: ${_this.previousStatus}, statusChangedBy: ${_this.statusChangedBy}, statusChangedAt: ${_this.statusChangedAt}, assignmentSource: ${_this.assignmentSource}, assignedAt: ${_this.assignedAt}, noResponseReassignCount: ${_this.noResponseReassignCount}, withinSessionWindow: ${_this.withinSessionWindow}, contactName: ${_this.contactName}, contactPhone: ${_this.contactPhone}, contactEmail: ${_this.contactEmail}, contactInstagramHandle: ${_this.contactInstagramHandle}, assignedToName: ${_this.assignedToName}, lastMessageBody: ${_this.lastMessageBody}, lastMessageContentType: ${_this.lastMessageContentType}, lastMessageDirection: ${_this.lastMessageDirection}, lastMessageStatus: ${_this.lastMessageStatus}, messageCount: ${_this.messageCount}, responseMode: ${_this.responseMode}, handoffReason: ${_this.handoffReason}, handoffAt: ${_this.handoffAt}, sessionWindow: ${_this.sessionWindow}, fieldAccess: ${_this.fieldAccess})';
}


}

/// @nodoc
abstract mixin class $ChatConversationDataItemCopyWith<$Res>  {
  factory $ChatConversationDataItemCopyWith(ChatConversationDataItem value, $Res Function(ChatConversationDataItem) _then) = _$ChatConversationDataItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _stringFromJson) String id,@JsonKey(name: 'tenant_id', fromJson: _stringFromJson) String tenantId,@JsonKey(name: 'channel_account_id', fromJson: _stringFromJson) String channelAccountId,@JsonKey(name: 'contact_id', fromJson: _stringFromJson) String contactId, String channel, String status,@JsonKey(name: 'assigned_to', fromJson: _nullableStringFromJson) String? assignedTo,@JsonKey(name: 'last_message_at') String? lastMessageAt,@JsonKey(name: 'last_customer_message_at') String? lastCustomerMessageAt,@JsonKey(name: 'unread_count', fromJson: asInt) int unreadCount,@JsonKey(name: 'created_at') String? createdAt,@JsonKey(name: 'updated_at') String? updatedAt,@JsonKey(name: 'owning_team_id', fromJson: _nullableStringFromJson) String? owningTeamId,@JsonKey(name: 'previous_status') Object? previousStatus,@JsonKey(name: 'status_changed_by') Object? statusChangedBy,@JsonKey(name: 'status_changed_at') String? statusChangedAt,@JsonKey(name: 'assignment_source') String? assignmentSource,@JsonKey(name: 'assigned_at') String? assignedAt,@JsonKey(name: 'no_response_reassign_count') int? noResponseReassignCount,@JsonKey(name: 'within_session_window') bool withinSessionWindow,@JsonKey(name: 'contact_name') String? contactName,@JsonKey(name: 'contact_phone') String? contactPhone,@JsonKey(name: 'contact_email') String? contactEmail,@JsonKey(name: 'contact_instagram_handle') String? contactInstagramHandle,@JsonKey(name: 'assigned_to_name') String? assignedToName,@JsonKey(name: 'last_message_body') String? lastMessageBody,@JsonKey(name: 'last_message_content_type') String? lastMessageContentType,@JsonKey(name: 'last_message_direction') String? lastMessageDirection,@JsonKey(name: 'last_message_status') String? lastMessageStatus,@JsonKey(name: 'message_count', fromJson: asInt) int messageCount,@JsonKey(name: 'response_mode') String? responseMode,@JsonKey(name: 'handoff_reason') String? handoffReason,@JsonKey(name: 'handoff_at') String? handoffAt,@JsonKey(name: 'session_window') ChatConversationDataItemSessionWindow? sessionWindow,@JsonKey(name: 'field_access') ChatConversationDataItemFieldAccess? fieldAccess
});


$ChatConversationDataItemSessionWindowCopyWith<$Res>? get sessionWindow;$ChatConversationDataItemFieldAccessCopyWith<$Res>? get fieldAccess;

}
/// @nodoc
class _$ChatConversationDataItemCopyWithImpl<$Res>
    implements $ChatConversationDataItemCopyWith<$Res> {
  _$ChatConversationDataItemCopyWithImpl(this._self, this._then);

  final ChatConversationDataItem _self;
  final $Res Function(ChatConversationDataItem) _then;

/// Create a copy of ChatConversationDataItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tenantId = null,Object? channelAccountId = null,Object? contactId = null,Object? channel = null,Object? status = null,Object? assignedTo = freezed,Object? lastMessageAt = freezed,Object? lastCustomerMessageAt = freezed,Object? unreadCount = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? owningTeamId = freezed,Object? previousStatus = freezed,Object? statusChangedBy = freezed,Object? statusChangedAt = freezed,Object? assignmentSource = freezed,Object? assignedAt = freezed,Object? noResponseReassignCount = freezed,Object? withinSessionWindow = null,Object? contactName = freezed,Object? contactPhone = freezed,Object? contactEmail = freezed,Object? contactInstagramHandle = freezed,Object? assignedToName = freezed,Object? lastMessageBody = freezed,Object? lastMessageContentType = freezed,Object? lastMessageDirection = freezed,Object? lastMessageStatus = freezed,Object? messageCount = null,Object? responseMode = freezed,Object? handoffReason = freezed,Object? handoffAt = freezed,Object? sessionWindow = freezed,Object? fieldAccess = freezed,}) {
  return _then(ChatConversationDataItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tenantId: null == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String,channelAccountId: null == channelAccountId ? _self.channelAccountId : channelAccountId // ignore: cast_nullable_to_non_nullable
as String,contactId: null == contactId ? _self.contactId : contactId // ignore: cast_nullable_to_non_nullable
as String,channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,assignedTo: freezed == assignedTo ? _self.assignedTo : assignedTo // ignore: cast_nullable_to_non_nullable
as String?,lastMessageAt: freezed == lastMessageAt ? _self.lastMessageAt : lastMessageAt // ignore: cast_nullable_to_non_nullable
as String?,lastCustomerMessageAt: freezed == lastCustomerMessageAt ? _self.lastCustomerMessageAt : lastCustomerMessageAt // ignore: cast_nullable_to_non_nullable
as String?,unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,owningTeamId: freezed == owningTeamId ? _self.owningTeamId : owningTeamId // ignore: cast_nullable_to_non_nullable
as String?,previousStatus: freezed == previousStatus ? _self.previousStatus : previousStatus ,statusChangedBy: freezed == statusChangedBy ? _self.statusChangedBy : statusChangedBy ,statusChangedAt: freezed == statusChangedAt ? _self.statusChangedAt : statusChangedAt // ignore: cast_nullable_to_non_nullable
as String?,assignmentSource: freezed == assignmentSource ? _self.assignmentSource : assignmentSource // ignore: cast_nullable_to_non_nullable
as String?,assignedAt: freezed == assignedAt ? _self.assignedAt : assignedAt // ignore: cast_nullable_to_non_nullable
as String?,noResponseReassignCount: freezed == noResponseReassignCount ? _self.noResponseReassignCount : noResponseReassignCount // ignore: cast_nullable_to_non_nullable
as int?,withinSessionWindow: null == withinSessionWindow ? _self.withinSessionWindow : withinSessionWindow // ignore: cast_nullable_to_non_nullable
as bool,contactName: freezed == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String?,contactPhone: freezed == contactPhone ? _self.contactPhone : contactPhone // ignore: cast_nullable_to_non_nullable
as String?,contactEmail: freezed == contactEmail ? _self.contactEmail : contactEmail // ignore: cast_nullable_to_non_nullable
as String?,contactInstagramHandle: freezed == contactInstagramHandle ? _self.contactInstagramHandle : contactInstagramHandle // ignore: cast_nullable_to_non_nullable
as String?,assignedToName: freezed == assignedToName ? _self.assignedToName : assignedToName // ignore: cast_nullable_to_non_nullable
as String?,lastMessageBody: freezed == lastMessageBody ? _self.lastMessageBody : lastMessageBody // ignore: cast_nullable_to_non_nullable
as String?,lastMessageContentType: freezed == lastMessageContentType ? _self.lastMessageContentType : lastMessageContentType // ignore: cast_nullable_to_non_nullable
as String?,lastMessageDirection: freezed == lastMessageDirection ? _self.lastMessageDirection : lastMessageDirection // ignore: cast_nullable_to_non_nullable
as String?,lastMessageStatus: freezed == lastMessageStatus ? _self.lastMessageStatus : lastMessageStatus // ignore: cast_nullable_to_non_nullable
as String?,messageCount: null == messageCount ? _self.messageCount : messageCount // ignore: cast_nullable_to_non_nullable
as int,responseMode: freezed == responseMode ? _self.responseMode : responseMode // ignore: cast_nullable_to_non_nullable
as String?,handoffReason: freezed == handoffReason ? _self.handoffReason : handoffReason // ignore: cast_nullable_to_non_nullable
as String?,handoffAt: freezed == handoffAt ? _self.handoffAt : handoffAt // ignore: cast_nullable_to_non_nullable
as String?,sessionWindow: freezed == sessionWindow ? _self.sessionWindow : sessionWindow // ignore: cast_nullable_to_non_nullable
as ChatConversationDataItemSessionWindow?,fieldAccess: freezed == fieldAccess ? _self.fieldAccess : fieldAccess // ignore: cast_nullable_to_non_nullable
as ChatConversationDataItemFieldAccess?,
  ));
}
/// Create a copy of ChatConversationDataItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChatConversationDataItemSessionWindowCopyWith<$Res>? get sessionWindow {
    if (_self.sessionWindow == null) {
    return null;
  }

  return $ChatConversationDataItemSessionWindowCopyWith<$Res>(_self.sessionWindow!, (value) {
    return _then(_self.copyWith(sessionWindow: value));
  });
}/// Create a copy of ChatConversationDataItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChatConversationDataItemFieldAccessCopyWith<$Res>? get fieldAccess {
    if (_self.fieldAccess == null) {
    return null;
  }

  return $ChatConversationDataItemFieldAccessCopyWith<$Res>(_self.fieldAccess!, (value) {
    return _then(_self.copyWith(fieldAccess: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChatConversationDataItem].
extension ChatConversationDataItemPatterns on ChatConversationDataItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatConversationDataItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatConversationDataItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatConversationDataItem value)  $default,){
final _that = this;
switch (_that) {
case _ChatConversationDataItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatConversationDataItem value)?  $default,){
final _that = this;
switch (_that) {
case _ChatConversationDataItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _stringFromJson)  String id, @JsonKey(name: 'tenant_id', fromJson: _stringFromJson)  String tenantId, @JsonKey(name: 'channel_account_id', fromJson: _stringFromJson)  String channelAccountId, @JsonKey(name: 'contact_id', fromJson: _stringFromJson)  String contactId,  String channel,  String status, @JsonKey(name: 'assigned_to', fromJson: _nullableStringFromJson)  String? assignedTo, @JsonKey(name: 'last_message_at')  String? lastMessageAt, @JsonKey(name: 'last_customer_message_at')  String? lastCustomerMessageAt, @JsonKey(name: 'unread_count', fromJson: asInt)  int unreadCount, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'updated_at')  String? updatedAt, @JsonKey(name: 'owning_team_id', fromJson: _nullableStringFromJson)  String? owningTeamId, @JsonKey(name: 'previous_status')  Object? previousStatus, @JsonKey(name: 'status_changed_by')  Object? statusChangedBy, @JsonKey(name: 'status_changed_at')  String? statusChangedAt, @JsonKey(name: 'assignment_source')  String? assignmentSource, @JsonKey(name: 'assigned_at')  String? assignedAt, @JsonKey(name: 'no_response_reassign_count')  int? noResponseReassignCount, @JsonKey(name: 'within_session_window')  bool withinSessionWindow, @JsonKey(name: 'contact_name')  String? contactName, @JsonKey(name: 'contact_phone')  String? contactPhone, @JsonKey(name: 'contact_email')  String? contactEmail, @JsonKey(name: 'contact_instagram_handle')  String? contactInstagramHandle, @JsonKey(name: 'assigned_to_name')  String? assignedToName, @JsonKey(name: 'last_message_body')  String? lastMessageBody, @JsonKey(name: 'last_message_content_type')  String? lastMessageContentType, @JsonKey(name: 'last_message_direction')  String? lastMessageDirection, @JsonKey(name: 'last_message_status')  String? lastMessageStatus, @JsonKey(name: 'message_count', fromJson: asInt)  int messageCount, @JsonKey(name: 'response_mode')  String? responseMode, @JsonKey(name: 'handoff_reason')  String? handoffReason, @JsonKey(name: 'handoff_at')  String? handoffAt, @JsonKey(name: 'session_window')  ChatConversationDataItemSessionWindow? sessionWindow, @JsonKey(name: 'field_access')  ChatConversationDataItemFieldAccess? fieldAccess)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatConversationDataItem() when $default != null:
return $default(_that.id,_that.tenantId,_that.channelAccountId,_that.contactId,_that.channel,_that.status,_that.assignedTo,_that.lastMessageAt,_that.lastCustomerMessageAt,_that.unreadCount,_that.createdAt,_that.updatedAt,_that.owningTeamId,_that.previousStatus,_that.statusChangedBy,_that.statusChangedAt,_that.assignmentSource,_that.assignedAt,_that.noResponseReassignCount,_that.withinSessionWindow,_that.contactName,_that.contactPhone,_that.contactEmail,_that.contactInstagramHandle,_that.assignedToName,_that.lastMessageBody,_that.lastMessageContentType,_that.lastMessageDirection,_that.lastMessageStatus,_that.messageCount,_that.responseMode,_that.handoffReason,_that.handoffAt,_that.sessionWindow,_that.fieldAccess);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _stringFromJson)  String id, @JsonKey(name: 'tenant_id', fromJson: _stringFromJson)  String tenantId, @JsonKey(name: 'channel_account_id', fromJson: _stringFromJson)  String channelAccountId, @JsonKey(name: 'contact_id', fromJson: _stringFromJson)  String contactId,  String channel,  String status, @JsonKey(name: 'assigned_to', fromJson: _nullableStringFromJson)  String? assignedTo, @JsonKey(name: 'last_message_at')  String? lastMessageAt, @JsonKey(name: 'last_customer_message_at')  String? lastCustomerMessageAt, @JsonKey(name: 'unread_count', fromJson: asInt)  int unreadCount, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'updated_at')  String? updatedAt, @JsonKey(name: 'owning_team_id', fromJson: _nullableStringFromJson)  String? owningTeamId, @JsonKey(name: 'previous_status')  Object? previousStatus, @JsonKey(name: 'status_changed_by')  Object? statusChangedBy, @JsonKey(name: 'status_changed_at')  String? statusChangedAt, @JsonKey(name: 'assignment_source')  String? assignmentSource, @JsonKey(name: 'assigned_at')  String? assignedAt, @JsonKey(name: 'no_response_reassign_count')  int? noResponseReassignCount, @JsonKey(name: 'within_session_window')  bool withinSessionWindow, @JsonKey(name: 'contact_name')  String? contactName, @JsonKey(name: 'contact_phone')  String? contactPhone, @JsonKey(name: 'contact_email')  String? contactEmail, @JsonKey(name: 'contact_instagram_handle')  String? contactInstagramHandle, @JsonKey(name: 'assigned_to_name')  String? assignedToName, @JsonKey(name: 'last_message_body')  String? lastMessageBody, @JsonKey(name: 'last_message_content_type')  String? lastMessageContentType, @JsonKey(name: 'last_message_direction')  String? lastMessageDirection, @JsonKey(name: 'last_message_status')  String? lastMessageStatus, @JsonKey(name: 'message_count', fromJson: asInt)  int messageCount, @JsonKey(name: 'response_mode')  String? responseMode, @JsonKey(name: 'handoff_reason')  String? handoffReason, @JsonKey(name: 'handoff_at')  String? handoffAt, @JsonKey(name: 'session_window')  ChatConversationDataItemSessionWindow? sessionWindow, @JsonKey(name: 'field_access')  ChatConversationDataItemFieldAccess? fieldAccess)  $default,) {final _that = this;
switch (_that) {
case _ChatConversationDataItem():
return $default(_that.id,_that.tenantId,_that.channelAccountId,_that.contactId,_that.channel,_that.status,_that.assignedTo,_that.lastMessageAt,_that.lastCustomerMessageAt,_that.unreadCount,_that.createdAt,_that.updatedAt,_that.owningTeamId,_that.previousStatus,_that.statusChangedBy,_that.statusChangedAt,_that.assignmentSource,_that.assignedAt,_that.noResponseReassignCount,_that.withinSessionWindow,_that.contactName,_that.contactPhone,_that.contactEmail,_that.contactInstagramHandle,_that.assignedToName,_that.lastMessageBody,_that.lastMessageContentType,_that.lastMessageDirection,_that.lastMessageStatus,_that.messageCount,_that.responseMode,_that.handoffReason,_that.handoffAt,_that.sessionWindow,_that.fieldAccess);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _stringFromJson)  String id, @JsonKey(name: 'tenant_id', fromJson: _stringFromJson)  String tenantId, @JsonKey(name: 'channel_account_id', fromJson: _stringFromJson)  String channelAccountId, @JsonKey(name: 'contact_id', fromJson: _stringFromJson)  String contactId,  String channel,  String status, @JsonKey(name: 'assigned_to', fromJson: _nullableStringFromJson)  String? assignedTo, @JsonKey(name: 'last_message_at')  String? lastMessageAt, @JsonKey(name: 'last_customer_message_at')  String? lastCustomerMessageAt, @JsonKey(name: 'unread_count', fromJson: asInt)  int unreadCount, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'updated_at')  String? updatedAt, @JsonKey(name: 'owning_team_id', fromJson: _nullableStringFromJson)  String? owningTeamId, @JsonKey(name: 'previous_status')  Object? previousStatus, @JsonKey(name: 'status_changed_by')  Object? statusChangedBy, @JsonKey(name: 'status_changed_at')  String? statusChangedAt, @JsonKey(name: 'assignment_source')  String? assignmentSource, @JsonKey(name: 'assigned_at')  String? assignedAt, @JsonKey(name: 'no_response_reassign_count')  int? noResponseReassignCount, @JsonKey(name: 'within_session_window')  bool withinSessionWindow, @JsonKey(name: 'contact_name')  String? contactName, @JsonKey(name: 'contact_phone')  String? contactPhone, @JsonKey(name: 'contact_email')  String? contactEmail, @JsonKey(name: 'contact_instagram_handle')  String? contactInstagramHandle, @JsonKey(name: 'assigned_to_name')  String? assignedToName, @JsonKey(name: 'last_message_body')  String? lastMessageBody, @JsonKey(name: 'last_message_content_type')  String? lastMessageContentType, @JsonKey(name: 'last_message_direction')  String? lastMessageDirection, @JsonKey(name: 'last_message_status')  String? lastMessageStatus, @JsonKey(name: 'message_count', fromJson: asInt)  int messageCount, @JsonKey(name: 'response_mode')  String? responseMode, @JsonKey(name: 'handoff_reason')  String? handoffReason, @JsonKey(name: 'handoff_at')  String? handoffAt, @JsonKey(name: 'session_window')  ChatConversationDataItemSessionWindow? sessionWindow, @JsonKey(name: 'field_access')  ChatConversationDataItemFieldAccess? fieldAccess)?  $default,) {final _that = this;
switch (_that) {
case _ChatConversationDataItem() when $default != null:
return $default(_that.id,_that.tenantId,_that.channelAccountId,_that.contactId,_that.channel,_that.status,_that.assignedTo,_that.lastMessageAt,_that.lastCustomerMessageAt,_that.unreadCount,_that.createdAt,_that.updatedAt,_that.owningTeamId,_that.previousStatus,_that.statusChangedBy,_that.statusChangedAt,_that.assignmentSource,_that.assignedAt,_that.noResponseReassignCount,_that.withinSessionWindow,_that.contactName,_that.contactPhone,_that.contactEmail,_that.contactInstagramHandle,_that.assignedToName,_that.lastMessageBody,_that.lastMessageContentType,_that.lastMessageDirection,_that.lastMessageStatus,_that.messageCount,_that.responseMode,_that.handoffReason,_that.handoffAt,_that.sessionWindow,_that.fieldAccess);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChatConversationDataItem implements ChatConversationDataItem {
  const _ChatConversationDataItem({@JsonKey(fromJson: _stringFromJson) required this.id, @JsonKey(name: 'tenant_id', fromJson: _stringFromJson) required this.tenantId, @JsonKey(name: 'channel_account_id', fromJson: _stringFromJson) required this.channelAccountId, @JsonKey(name: 'contact_id', fromJson: _stringFromJson) required this.contactId, required this.channel, required this.status, @JsonKey(name: 'assigned_to', fromJson: _nullableStringFromJson) this.assignedTo, @JsonKey(name: 'last_message_at') this.lastMessageAt, @JsonKey(name: 'last_customer_message_at') this.lastCustomerMessageAt, @JsonKey(name: 'unread_count', fromJson: asInt) this.unreadCount = 0, @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'updated_at') this.updatedAt, @JsonKey(name: 'owning_team_id', fromJson: _nullableStringFromJson) this.owningTeamId, @JsonKey(name: 'previous_status') this.previousStatus, @JsonKey(name: 'status_changed_by') this.statusChangedBy, @JsonKey(name: 'status_changed_at') this.statusChangedAt, @JsonKey(name: 'assignment_source') this.assignmentSource, @JsonKey(name: 'assigned_at') this.assignedAt, @JsonKey(name: 'no_response_reassign_count') this.noResponseReassignCount, @JsonKey(name: 'within_session_window') this.withinSessionWindow = false, @JsonKey(name: 'contact_name') this.contactName, @JsonKey(name: 'contact_phone') this.contactPhone, @JsonKey(name: 'contact_email') this.contactEmail, @JsonKey(name: 'contact_instagram_handle') this.contactInstagramHandle, @JsonKey(name: 'assigned_to_name') this.assignedToName, @JsonKey(name: 'last_message_body') this.lastMessageBody, @JsonKey(name: 'last_message_content_type') this.lastMessageContentType, @JsonKey(name: 'last_message_direction') this.lastMessageDirection, @JsonKey(name: 'last_message_status') this.lastMessageStatus, @JsonKey(name: 'message_count', fromJson: asInt) this.messageCount = 0, @JsonKey(name: 'response_mode') this.responseMode, @JsonKey(name: 'handoff_reason') this.handoffReason, @JsonKey(name: 'handoff_at') this.handoffAt, @JsonKey(name: 'session_window') this.sessionWindow, @JsonKey(name: 'field_access') this.fieldAccess});
  factory _ChatConversationDataItem.fromJson(Map<String, dynamic> json) => _$ChatConversationDataItemFromJson(json);

@override@JsonKey(fromJson: _stringFromJson) final  String id;
@override@JsonKey(name: 'tenant_id', fromJson: _stringFromJson) final  String tenantId;
@override@JsonKey(name: 'channel_account_id', fromJson: _stringFromJson) final  String channelAccountId;
@override@JsonKey(name: 'contact_id', fromJson: _stringFromJson) final  String contactId;
@override final  String channel;
@override final  String status;
@override@JsonKey(name: 'assigned_to', fromJson: _nullableStringFromJson) final  String? assignedTo;
@override@JsonKey(name: 'last_message_at') final  String? lastMessageAt;
@override@JsonKey(name: 'last_customer_message_at') final  String? lastCustomerMessageAt;
@override@JsonKey(name: 'unread_count', fromJson: asInt) final  int unreadCount;
@override@JsonKey(name: 'created_at') final  String? createdAt;
@override@JsonKey(name: 'updated_at') final  String? updatedAt;
@override@JsonKey(name: 'owning_team_id', fromJson: _nullableStringFromJson) final  String? owningTeamId;
@override@JsonKey(name: 'previous_status') final  Object? previousStatus;
@override@JsonKey(name: 'status_changed_by') final  Object? statusChangedBy;
@override@JsonKey(name: 'status_changed_at') final  String? statusChangedAt;
@override@JsonKey(name: 'assignment_source') final  String? assignmentSource;
@override@JsonKey(name: 'assigned_at') final  String? assignedAt;
@override@JsonKey(name: 'no_response_reassign_count') final  int? noResponseReassignCount;
@override@JsonKey(name: 'within_session_window') final  bool withinSessionWindow;
@override@JsonKey(name: 'contact_name') final  String? contactName;
@override@JsonKey(name: 'contact_phone') final  String? contactPhone;
@override@JsonKey(name: 'contact_email') final  String? contactEmail;
@override@JsonKey(name: 'contact_instagram_handle') final  String? contactInstagramHandle;
@override@JsonKey(name: 'assigned_to_name') final  String? assignedToName;
@override@JsonKey(name: 'last_message_body') final  String? lastMessageBody;
@override@JsonKey(name: 'last_message_content_type') final  String? lastMessageContentType;
@override@JsonKey(name: 'last_message_direction') final  String? lastMessageDirection;
@override@JsonKey(name: 'last_message_status') final  String? lastMessageStatus;
@override@JsonKey(name: 'message_count', fromJson: asInt) final  int messageCount;
@override@JsonKey(name: 'response_mode') final  String? responseMode;
@override@JsonKey(name: 'handoff_reason') final  String? handoffReason;
@override@JsonKey(name: 'handoff_at') final  String? handoffAt;
@override@JsonKey(name: 'session_window') final  ChatConversationDataItemSessionWindow? sessionWindow;
@override@JsonKey(name: 'field_access') final  ChatConversationDataItemFieldAccess? fieldAccess;

/// Create a copy of ChatConversationDataItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatConversationDataItemCopyWith<_ChatConversationDataItem> get copyWith => __$ChatConversationDataItemCopyWithImpl<_ChatConversationDataItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatConversationDataItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatConversationDataItem&&(identical(other.id, id) || other.id == id)&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.channelAccountId, channelAccountId) || other.channelAccountId == channelAccountId)&&(identical(other.contactId, contactId) || other.contactId == contactId)&&(identical(other.channel, channel) || other.channel == channel)&&(identical(other.status, status) || other.status == status)&&(identical(other.assignedTo, assignedTo) || other.assignedTo == assignedTo)&&(identical(other.lastMessageAt, lastMessageAt) || other.lastMessageAt == lastMessageAt)&&(identical(other.lastCustomerMessageAt, lastCustomerMessageAt) || other.lastCustomerMessageAt == lastCustomerMessageAt)&&(identical(other.unreadCount, unreadCount) || other.unreadCount == unreadCount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.owningTeamId, owningTeamId) || other.owningTeamId == owningTeamId)&&const DeepCollectionEquality().equals(other.previousStatus, previousStatus)&&const DeepCollectionEquality().equals(other.statusChangedBy, statusChangedBy)&&(identical(other.statusChangedAt, statusChangedAt) || other.statusChangedAt == statusChangedAt)&&(identical(other.assignmentSource, assignmentSource) || other.assignmentSource == assignmentSource)&&(identical(other.assignedAt, assignedAt) || other.assignedAt == assignedAt)&&(identical(other.noResponseReassignCount, noResponseReassignCount) || other.noResponseReassignCount == noResponseReassignCount)&&(identical(other.withinSessionWindow, withinSessionWindow) || other.withinSessionWindow == withinSessionWindow)&&(identical(other.contactName, contactName) || other.contactName == contactName)&&(identical(other.contactPhone, contactPhone) || other.contactPhone == contactPhone)&&(identical(other.contactEmail, contactEmail) || other.contactEmail == contactEmail)&&(identical(other.contactInstagramHandle, contactInstagramHandle) || other.contactInstagramHandle == contactInstagramHandle)&&(identical(other.assignedToName, assignedToName) || other.assignedToName == assignedToName)&&(identical(other.lastMessageBody, lastMessageBody) || other.lastMessageBody == lastMessageBody)&&(identical(other.lastMessageContentType, lastMessageContentType) || other.lastMessageContentType == lastMessageContentType)&&(identical(other.lastMessageDirection, lastMessageDirection) || other.lastMessageDirection == lastMessageDirection)&&(identical(other.lastMessageStatus, lastMessageStatus) || other.lastMessageStatus == lastMessageStatus)&&(identical(other.messageCount, messageCount) || other.messageCount == messageCount)&&(identical(other.responseMode, responseMode) || other.responseMode == responseMode)&&(identical(other.handoffReason, handoffReason) || other.handoffReason == handoffReason)&&(identical(other.handoffAt, handoffAt) || other.handoffAt == handoffAt)&&(identical(other.sessionWindow, sessionWindow) || other.sessionWindow == sessionWindow)&&(identical(other.fieldAccess, fieldAccess) || other.fieldAccess == fieldAccess));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,tenantId,channelAccountId,contactId,channel,status,assignedTo,lastMessageAt,lastCustomerMessageAt,unreadCount,createdAt,updatedAt,owningTeamId,const DeepCollectionEquality().hash(previousStatus),const DeepCollectionEquality().hash(statusChangedBy),statusChangedAt,assignmentSource,assignedAt,noResponseReassignCount,withinSessionWindow,contactName,contactPhone,contactEmail,contactInstagramHandle,assignedToName,lastMessageBody,lastMessageContentType,lastMessageDirection,lastMessageStatus,messageCount,responseMode,handoffReason,handoffAt,sessionWindow,fieldAccess]);
}

@override
String toString() {
    return 'ChatConversationDataItem(id: $id, tenantId: $tenantId, channelAccountId: $channelAccountId, contactId: $contactId, channel: $channel, status: $status, assignedTo: $assignedTo, lastMessageAt: $lastMessageAt, lastCustomerMessageAt: $lastCustomerMessageAt, unreadCount: $unreadCount, createdAt: $createdAt, updatedAt: $updatedAt, owningTeamId: $owningTeamId, previousStatus: $previousStatus, statusChangedBy: $statusChangedBy, statusChangedAt: $statusChangedAt, assignmentSource: $assignmentSource, assignedAt: $assignedAt, noResponseReassignCount: $noResponseReassignCount, withinSessionWindow: $withinSessionWindow, contactName: $contactName, contactPhone: $contactPhone, contactEmail: $contactEmail, contactInstagramHandle: $contactInstagramHandle, assignedToName: $assignedToName, lastMessageBody: $lastMessageBody, lastMessageContentType: $lastMessageContentType, lastMessageDirection: $lastMessageDirection, lastMessageStatus: $lastMessageStatus, messageCount: $messageCount, responseMode: $responseMode, handoffReason: $handoffReason, handoffAt: $handoffAt, sessionWindow: $sessionWindow, fieldAccess: $fieldAccess)';
}


}

/// @nodoc
abstract mixin class _$ChatConversationDataItemCopyWith<$Res> implements $ChatConversationDataItemCopyWith<$Res> {
  factory _$ChatConversationDataItemCopyWith(_ChatConversationDataItem value, $Res Function(_ChatConversationDataItem) _then) = __$ChatConversationDataItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _stringFromJson) String id,@JsonKey(name: 'tenant_id', fromJson: _stringFromJson) String tenantId,@JsonKey(name: 'channel_account_id', fromJson: _stringFromJson) String channelAccountId,@JsonKey(name: 'contact_id', fromJson: _stringFromJson) String contactId, String channel, String status,@JsonKey(name: 'assigned_to', fromJson: _nullableStringFromJson) String? assignedTo,@JsonKey(name: 'last_message_at') String? lastMessageAt,@JsonKey(name: 'last_customer_message_at') String? lastCustomerMessageAt,@JsonKey(name: 'unread_count', fromJson: asInt) int unreadCount,@JsonKey(name: 'created_at') String? createdAt,@JsonKey(name: 'updated_at') String? updatedAt,@JsonKey(name: 'owning_team_id', fromJson: _nullableStringFromJson) String? owningTeamId,@JsonKey(name: 'previous_status') Object? previousStatus,@JsonKey(name: 'status_changed_by') Object? statusChangedBy,@JsonKey(name: 'status_changed_at') String? statusChangedAt,@JsonKey(name: 'assignment_source') String? assignmentSource,@JsonKey(name: 'assigned_at') String? assignedAt,@JsonKey(name: 'no_response_reassign_count') int? noResponseReassignCount,@JsonKey(name: 'within_session_window') bool withinSessionWindow,@JsonKey(name: 'contact_name') String? contactName,@JsonKey(name: 'contact_phone') String? contactPhone,@JsonKey(name: 'contact_email') String? contactEmail,@JsonKey(name: 'contact_instagram_handle') String? contactInstagramHandle,@JsonKey(name: 'assigned_to_name') String? assignedToName,@JsonKey(name: 'last_message_body') String? lastMessageBody,@JsonKey(name: 'last_message_content_type') String? lastMessageContentType,@JsonKey(name: 'last_message_direction') String? lastMessageDirection,@JsonKey(name: 'last_message_status') String? lastMessageStatus,@JsonKey(name: 'message_count', fromJson: asInt) int messageCount,@JsonKey(name: 'response_mode') String? responseMode,@JsonKey(name: 'handoff_reason') String? handoffReason,@JsonKey(name: 'handoff_at') String? handoffAt,@JsonKey(name: 'session_window') ChatConversationDataItemSessionWindow? sessionWindow,@JsonKey(name: 'field_access') ChatConversationDataItemFieldAccess? fieldAccess
});


@override $ChatConversationDataItemSessionWindowCopyWith<$Res>? get sessionWindow;@override $ChatConversationDataItemFieldAccessCopyWith<$Res>? get fieldAccess;

}
/// @nodoc
class __$ChatConversationDataItemCopyWithImpl<$Res>
    implements _$ChatConversationDataItemCopyWith<$Res> {
  __$ChatConversationDataItemCopyWithImpl(this._self, this._then);

  final _ChatConversationDataItem _self;
  final $Res Function(_ChatConversationDataItem) _then;

/// Create a copy of ChatConversationDataItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tenantId = null,Object? channelAccountId = null,Object? contactId = null,Object? channel = null,Object? status = null,Object? assignedTo = freezed,Object? lastMessageAt = freezed,Object? lastCustomerMessageAt = freezed,Object? unreadCount = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? owningTeamId = freezed,Object? previousStatus = freezed,Object? statusChangedBy = freezed,Object? statusChangedAt = freezed,Object? assignmentSource = freezed,Object? assignedAt = freezed,Object? noResponseReassignCount = freezed,Object? withinSessionWindow = null,Object? contactName = freezed,Object? contactPhone = freezed,Object? contactEmail = freezed,Object? contactInstagramHandle = freezed,Object? assignedToName = freezed,Object? lastMessageBody = freezed,Object? lastMessageContentType = freezed,Object? lastMessageDirection = freezed,Object? lastMessageStatus = freezed,Object? messageCount = null,Object? responseMode = freezed,Object? handoffReason = freezed,Object? handoffAt = freezed,Object? sessionWindow = freezed,Object? fieldAccess = freezed,}) {
  return _then(_ChatConversationDataItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tenantId: null == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String,channelAccountId: null == channelAccountId ? _self.channelAccountId : channelAccountId // ignore: cast_nullable_to_non_nullable
as String,contactId: null == contactId ? _self.contactId : contactId // ignore: cast_nullable_to_non_nullable
as String,channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,assignedTo: freezed == assignedTo ? _self.assignedTo : assignedTo // ignore: cast_nullable_to_non_nullable
as String?,lastMessageAt: freezed == lastMessageAt ? _self.lastMessageAt : lastMessageAt // ignore: cast_nullable_to_non_nullable
as String?,lastCustomerMessageAt: freezed == lastCustomerMessageAt ? _self.lastCustomerMessageAt : lastCustomerMessageAt // ignore: cast_nullable_to_non_nullable
as String?,unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,owningTeamId: freezed == owningTeamId ? _self.owningTeamId : owningTeamId // ignore: cast_nullable_to_non_nullable
as String?,previousStatus: freezed == previousStatus ? _self.previousStatus : previousStatus ,statusChangedBy: freezed == statusChangedBy ? _self.statusChangedBy : statusChangedBy ,statusChangedAt: freezed == statusChangedAt ? _self.statusChangedAt : statusChangedAt // ignore: cast_nullable_to_non_nullable
as String?,assignmentSource: freezed == assignmentSource ? _self.assignmentSource : assignmentSource // ignore: cast_nullable_to_non_nullable
as String?,assignedAt: freezed == assignedAt ? _self.assignedAt : assignedAt // ignore: cast_nullable_to_non_nullable
as String?,noResponseReassignCount: freezed == noResponseReassignCount ? _self.noResponseReassignCount : noResponseReassignCount // ignore: cast_nullable_to_non_nullable
as int?,withinSessionWindow: null == withinSessionWindow ? _self.withinSessionWindow : withinSessionWindow // ignore: cast_nullable_to_non_nullable
as bool,contactName: freezed == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String?,contactPhone: freezed == contactPhone ? _self.contactPhone : contactPhone // ignore: cast_nullable_to_non_nullable
as String?,contactEmail: freezed == contactEmail ? _self.contactEmail : contactEmail // ignore: cast_nullable_to_non_nullable
as String?,contactInstagramHandle: freezed == contactInstagramHandle ? _self.contactInstagramHandle : contactInstagramHandle // ignore: cast_nullable_to_non_nullable
as String?,assignedToName: freezed == assignedToName ? _self.assignedToName : assignedToName // ignore: cast_nullable_to_non_nullable
as String?,lastMessageBody: freezed == lastMessageBody ? _self.lastMessageBody : lastMessageBody // ignore: cast_nullable_to_non_nullable
as String?,lastMessageContentType: freezed == lastMessageContentType ? _self.lastMessageContentType : lastMessageContentType // ignore: cast_nullable_to_non_nullable
as String?,lastMessageDirection: freezed == lastMessageDirection ? _self.lastMessageDirection : lastMessageDirection // ignore: cast_nullable_to_non_nullable
as String?,lastMessageStatus: freezed == lastMessageStatus ? _self.lastMessageStatus : lastMessageStatus // ignore: cast_nullable_to_non_nullable
as String?,messageCount: null == messageCount ? _self.messageCount : messageCount // ignore: cast_nullable_to_non_nullable
as int,responseMode: freezed == responseMode ? _self.responseMode : responseMode // ignore: cast_nullable_to_non_nullable
as String?,handoffReason: freezed == handoffReason ? _self.handoffReason : handoffReason // ignore: cast_nullable_to_non_nullable
as String?,handoffAt: freezed == handoffAt ? _self.handoffAt : handoffAt // ignore: cast_nullable_to_non_nullable
as String?,sessionWindow: freezed == sessionWindow ? _self.sessionWindow : sessionWindow // ignore: cast_nullable_to_non_nullable
as ChatConversationDataItemSessionWindow?,fieldAccess: freezed == fieldAccess ? _self.fieldAccess : fieldAccess // ignore: cast_nullable_to_non_nullable
as ChatConversationDataItemFieldAccess?,
  ));
}

/// Create a copy of ChatConversationDataItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChatConversationDataItemSessionWindowCopyWith<$Res>? get sessionWindow {
    if (_self.sessionWindow == null) {
    return null;
  }

  return $ChatConversationDataItemSessionWindowCopyWith<$Res>(_self.sessionWindow!, (value) {
    return _then(_self.copyWith(sessionWindow: value));
  });
}/// Create a copy of ChatConversationDataItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChatConversationDataItemFieldAccessCopyWith<$Res>? get fieldAccess {
    if (_self.fieldAccess == null) {
    return null;
  }

  return $ChatConversationDataItemFieldAccessCopyWith<$Res>(_self.fieldAccess!, (value) {
    return _then(_self.copyWith(fieldAccess: value));
  });
}
}


/// @nodoc
mixin _$ChatConversationDataItemSessionWindow {

 String get state;@JsonKey(name: 'seconds_remaining') int get secondsRemaining;
/// Create a copy of ChatConversationDataItemSessionWindow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatConversationDataItemSessionWindowCopyWith<ChatConversationDataItemSessionWindow> get copyWith => _$ChatConversationDataItemSessionWindowCopyWithImpl<ChatConversationDataItemSessionWindow>(this as ChatConversationDataItemSessionWindow, _$identity);

  /// Serializes this ChatConversationDataItemSessionWindow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChatConversationDataItemSessionWindow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatConversationDataItemSessionWindow&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.secondsRemaining, _this.secondsRemaining) || other.secondsRemaining == _this.secondsRemaining));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChatConversationDataItemSessionWindow;
  return Object.hash(runtimeType,_this.state,_this.secondsRemaining);
}

@override
String toString() {
  final _this = this as ChatConversationDataItemSessionWindow;
  return 'ChatConversationDataItemSessionWindow(state: ${_this.state}, secondsRemaining: ${_this.secondsRemaining})';
}


}

/// @nodoc
abstract mixin class $ChatConversationDataItemSessionWindowCopyWith<$Res>  {
  factory $ChatConversationDataItemSessionWindowCopyWith(ChatConversationDataItemSessionWindow value, $Res Function(ChatConversationDataItemSessionWindow) _then) = _$ChatConversationDataItemSessionWindowCopyWithImpl;
@useResult
$Res call({
 String state,@JsonKey(name: 'seconds_remaining') int secondsRemaining
});




}
/// @nodoc
class _$ChatConversationDataItemSessionWindowCopyWithImpl<$Res>
    implements $ChatConversationDataItemSessionWindowCopyWith<$Res> {
  _$ChatConversationDataItemSessionWindowCopyWithImpl(this._self, this._then);

  final ChatConversationDataItemSessionWindow _self;
  final $Res Function(ChatConversationDataItemSessionWindow) _then;

/// Create a copy of ChatConversationDataItemSessionWindow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? state = null,Object? secondsRemaining = null,}) {
  return _then(ChatConversationDataItemSessionWindow(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,secondsRemaining: null == secondsRemaining ? _self.secondsRemaining : secondsRemaining // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatConversationDataItemSessionWindow].
extension ChatConversationDataItemSessionWindowPatterns on ChatConversationDataItemSessionWindow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatConversationDataItemSessionWindow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatConversationDataItemSessionWindow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatConversationDataItemSessionWindow value)  $default,){
final _that = this;
switch (_that) {
case _ChatConversationDataItemSessionWindow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatConversationDataItemSessionWindow value)?  $default,){
final _that = this;
switch (_that) {
case _ChatConversationDataItemSessionWindow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String state, @JsonKey(name: 'seconds_remaining')  int secondsRemaining)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatConversationDataItemSessionWindow() when $default != null:
return $default(_that.state,_that.secondsRemaining);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String state, @JsonKey(name: 'seconds_remaining')  int secondsRemaining)  $default,) {final _that = this;
switch (_that) {
case _ChatConversationDataItemSessionWindow():
return $default(_that.state,_that.secondsRemaining);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String state, @JsonKey(name: 'seconds_remaining')  int secondsRemaining)?  $default,) {final _that = this;
switch (_that) {
case _ChatConversationDataItemSessionWindow() when $default != null:
return $default(_that.state,_that.secondsRemaining);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChatConversationDataItemSessionWindow implements ChatConversationDataItemSessionWindow {
  const _ChatConversationDataItemSessionWindow({this.state = 'unknown', @JsonKey(name: 'seconds_remaining') this.secondsRemaining = 0});
  factory _ChatConversationDataItemSessionWindow.fromJson(Map<String, dynamic> json) => _$ChatConversationDataItemSessionWindowFromJson(json);

@override@JsonKey() final  String state;
@override@JsonKey(name: 'seconds_remaining') final  int secondsRemaining;

/// Create a copy of ChatConversationDataItemSessionWindow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatConversationDataItemSessionWindowCopyWith<_ChatConversationDataItemSessionWindow> get copyWith => __$ChatConversationDataItemSessionWindowCopyWithImpl<_ChatConversationDataItemSessionWindow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatConversationDataItemSessionWindowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatConversationDataItemSessionWindow&&(identical(other.state, state) || other.state == state)&&(identical(other.secondsRemaining, secondsRemaining) || other.secondsRemaining == secondsRemaining));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,state,secondsRemaining);
}

@override
String toString() {
    return 'ChatConversationDataItemSessionWindow(state: $state, secondsRemaining: $secondsRemaining)';
}


}

/// @nodoc
abstract mixin class _$ChatConversationDataItemSessionWindowCopyWith<$Res> implements $ChatConversationDataItemSessionWindowCopyWith<$Res> {
  factory _$ChatConversationDataItemSessionWindowCopyWith(_ChatConversationDataItemSessionWindow value, $Res Function(_ChatConversationDataItemSessionWindow) _then) = __$ChatConversationDataItemSessionWindowCopyWithImpl;
@override @useResult
$Res call({
 String state,@JsonKey(name: 'seconds_remaining') int secondsRemaining
});




}
/// @nodoc
class __$ChatConversationDataItemSessionWindowCopyWithImpl<$Res>
    implements _$ChatConversationDataItemSessionWindowCopyWith<$Res> {
  __$ChatConversationDataItemSessionWindowCopyWithImpl(this._self, this._then);

  final _ChatConversationDataItemSessionWindow _self;
  final $Res Function(_ChatConversationDataItemSessionWindow) _then;

/// Create a copy of ChatConversationDataItemSessionWindow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? state = null,Object? secondsRemaining = null,}) {
  return _then(_ChatConversationDataItemSessionWindow(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,secondsRemaining: null == secondsRemaining ? _self.secondsRemaining : secondsRemaining // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ChatConversationDataItemFieldAccess {

 String get reveal; bool get revealed; String get phone; String get email;
/// Create a copy of ChatConversationDataItemFieldAccess
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatConversationDataItemFieldAccessCopyWith<ChatConversationDataItemFieldAccess> get copyWith => _$ChatConversationDataItemFieldAccessCopyWithImpl<ChatConversationDataItemFieldAccess>(this as ChatConversationDataItemFieldAccess, _$identity);

  /// Serializes this ChatConversationDataItemFieldAccess to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChatConversationDataItemFieldAccess;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatConversationDataItemFieldAccess&&(identical(other.reveal, _this.reveal) || other.reveal == _this.reveal)&&(identical(other.revealed, _this.revealed) || other.revealed == _this.revealed)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.email, _this.email) || other.email == _this.email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChatConversationDataItemFieldAccess;
  return Object.hash(runtimeType,_this.reveal,_this.revealed,_this.phone,_this.email);
}

@override
String toString() {
  final _this = this as ChatConversationDataItemFieldAccess;
  return 'ChatConversationDataItemFieldAccess(reveal: ${_this.reveal}, revealed: ${_this.revealed}, phone: ${_this.phone}, email: ${_this.email})';
}


}

/// @nodoc
abstract mixin class $ChatConversationDataItemFieldAccessCopyWith<$Res>  {
  factory $ChatConversationDataItemFieldAccessCopyWith(ChatConversationDataItemFieldAccess value, $Res Function(ChatConversationDataItemFieldAccess) _then) = _$ChatConversationDataItemFieldAccessCopyWithImpl;
@useResult
$Res call({
 String reveal, bool revealed, String phone, String email
});




}
/// @nodoc
class _$ChatConversationDataItemFieldAccessCopyWithImpl<$Res>
    implements $ChatConversationDataItemFieldAccessCopyWith<$Res> {
  _$ChatConversationDataItemFieldAccessCopyWithImpl(this._self, this._then);

  final ChatConversationDataItemFieldAccess _self;
  final $Res Function(ChatConversationDataItemFieldAccess) _then;

/// Create a copy of ChatConversationDataItemFieldAccess
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reveal = null,Object? revealed = null,Object? phone = null,Object? email = null,}) {
  return _then(ChatConversationDataItemFieldAccess(
reveal: null == reveal ? _self.reveal : reveal // ignore: cast_nullable_to_non_nullable
as String,revealed: null == revealed ? _self.revealed : revealed // ignore: cast_nullable_to_non_nullable
as bool,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatConversationDataItemFieldAccess].
extension ChatConversationDataItemFieldAccessPatterns on ChatConversationDataItemFieldAccess {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatConversationDataItemFieldAccess value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatConversationDataItemFieldAccess() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatConversationDataItemFieldAccess value)  $default,){
final _that = this;
switch (_that) {
case _ChatConversationDataItemFieldAccess():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatConversationDataItemFieldAccess value)?  $default,){
final _that = this;
switch (_that) {
case _ChatConversationDataItemFieldAccess() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String reveal,  bool revealed,  String phone,  String email)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatConversationDataItemFieldAccess() when $default != null:
return $default(_that.reveal,_that.revealed,_that.phone,_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String reveal,  bool revealed,  String phone,  String email)  $default,) {final _that = this;
switch (_that) {
case _ChatConversationDataItemFieldAccess():
return $default(_that.reveal,_that.revealed,_that.phone,_that.email);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String reveal,  bool revealed,  String phone,  String email)?  $default,) {final _that = this;
switch (_that) {
case _ChatConversationDataItemFieldAccess() when $default != null:
return $default(_that.reveal,_that.revealed,_that.phone,_that.email);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChatConversationDataItemFieldAccess implements ChatConversationDataItemFieldAccess {
  const _ChatConversationDataItemFieldAccess({this.reveal = 'none', this.revealed = false, this.phone = 'full', this.email = 'full'});
  factory _ChatConversationDataItemFieldAccess.fromJson(Map<String, dynamic> json) => _$ChatConversationDataItemFieldAccessFromJson(json);

@override@JsonKey() final  String reveal;
@override@JsonKey() final  bool revealed;
@override@JsonKey() final  String phone;
@override@JsonKey() final  String email;

/// Create a copy of ChatConversationDataItemFieldAccess
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatConversationDataItemFieldAccessCopyWith<_ChatConversationDataItemFieldAccess> get copyWith => __$ChatConversationDataItemFieldAccessCopyWithImpl<_ChatConversationDataItemFieldAccess>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatConversationDataItemFieldAccessToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatConversationDataItemFieldAccess&&(identical(other.reveal, reveal) || other.reveal == reveal)&&(identical(other.revealed, revealed) || other.revealed == revealed)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,reveal,revealed,phone,email);
}

@override
String toString() {
    return 'ChatConversationDataItemFieldAccess(reveal: $reveal, revealed: $revealed, phone: $phone, email: $email)';
}


}

/// @nodoc
abstract mixin class _$ChatConversationDataItemFieldAccessCopyWith<$Res> implements $ChatConversationDataItemFieldAccessCopyWith<$Res> {
  factory _$ChatConversationDataItemFieldAccessCopyWith(_ChatConversationDataItemFieldAccess value, $Res Function(_ChatConversationDataItemFieldAccess) _then) = __$ChatConversationDataItemFieldAccessCopyWithImpl;
@override @useResult
$Res call({
 String reveal, bool revealed, String phone, String email
});




}
/// @nodoc
class __$ChatConversationDataItemFieldAccessCopyWithImpl<$Res>
    implements _$ChatConversationDataItemFieldAccessCopyWith<$Res> {
  __$ChatConversationDataItemFieldAccessCopyWithImpl(this._self, this._then);

  final _ChatConversationDataItemFieldAccess _self;
  final $Res Function(_ChatConversationDataItemFieldAccess) _then;

/// Create a copy of ChatConversationDataItemFieldAccess
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reveal = null,Object? revealed = null,Object? phone = null,Object? email = null,}) {
  return _then(_ChatConversationDataItemFieldAccess(
reveal: null == reveal ? _self.reveal : reveal // ignore: cast_nullable_to_non_nullable
as String,revealed: null == revealed ? _self.revealed : revealed // ignore: cast_nullable_to_non_nullable
as bool,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ChatConversationPagination {

 int get page; int get limit; int get total;@JsonKey(name: 'totalPages') int get totalPages;
/// Create a copy of ChatConversationPagination
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatConversationPaginationCopyWith<ChatConversationPagination> get copyWith => _$ChatConversationPaginationCopyWithImpl<ChatConversationPagination>(this as ChatConversationPagination, _$identity);

  /// Serializes this ChatConversationPagination to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChatConversationPagination;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatConversationPagination&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.limit, _this.limit) || other.limit == _this.limit)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.totalPages, _this.totalPages) || other.totalPages == _this.totalPages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChatConversationPagination;
  return Object.hash(runtimeType,_this.page,_this.limit,_this.total,_this.totalPages);
}

@override
String toString() {
  final _this = this as ChatConversationPagination;
  return 'ChatConversationPagination(page: ${_this.page}, limit: ${_this.limit}, total: ${_this.total}, totalPages: ${_this.totalPages})';
}


}

/// @nodoc
abstract mixin class $ChatConversationPaginationCopyWith<$Res>  {
  factory $ChatConversationPaginationCopyWith(ChatConversationPagination value, $Res Function(ChatConversationPagination) _then) = _$ChatConversationPaginationCopyWithImpl;
@useResult
$Res call({
 int page, int limit, int total,@JsonKey(name: 'totalPages') int totalPages
});




}
/// @nodoc
class _$ChatConversationPaginationCopyWithImpl<$Res>
    implements $ChatConversationPaginationCopyWith<$Res> {
  _$ChatConversationPaginationCopyWithImpl(this._self, this._then);

  final ChatConversationPagination _self;
  final $Res Function(ChatConversationPagination) _then;

/// Create a copy of ChatConversationPagination
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? page = null,Object? limit = null,Object? total = null,Object? totalPages = null,}) {
  return _then(ChatConversationPagination(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatConversationPagination].
extension ChatConversationPaginationPatterns on ChatConversationPagination {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatConversationPagination value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatConversationPagination() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatConversationPagination value)  $default,){
final _that = this;
switch (_that) {
case _ChatConversationPagination():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatConversationPagination value)?  $default,){
final _that = this;
switch (_that) {
case _ChatConversationPagination() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int page,  int limit,  int total, @JsonKey(name: 'totalPages')  int totalPages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatConversationPagination() when $default != null:
return $default(_that.page,_that.limit,_that.total,_that.totalPages);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int page,  int limit,  int total, @JsonKey(name: 'totalPages')  int totalPages)  $default,) {final _that = this;
switch (_that) {
case _ChatConversationPagination():
return $default(_that.page,_that.limit,_that.total,_that.totalPages);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int page,  int limit,  int total, @JsonKey(name: 'totalPages')  int totalPages)?  $default,) {final _that = this;
switch (_that) {
case _ChatConversationPagination() when $default != null:
return $default(_that.page,_that.limit,_that.total,_that.totalPages);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChatConversationPagination implements ChatConversationPagination {
  const _ChatConversationPagination({this.page = 1, this.limit = 25, this.total = 0, @JsonKey(name: 'totalPages') this.totalPages = 1});
  factory _ChatConversationPagination.fromJson(Map<String, dynamic> json) => _$ChatConversationPaginationFromJson(json);

@override@JsonKey() final  int page;
@override@JsonKey() final  int limit;
@override@JsonKey() final  int total;
@override@JsonKey(name: 'totalPages') final  int totalPages;

/// Create a copy of ChatConversationPagination
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatConversationPaginationCopyWith<_ChatConversationPagination> get copyWith => __$ChatConversationPaginationCopyWithImpl<_ChatConversationPagination>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatConversationPaginationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatConversationPagination&&(identical(other.page, page) || other.page == page)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.total, total) || other.total == total)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,page,limit,total,totalPages);
}

@override
String toString() {
    return 'ChatConversationPagination(page: $page, limit: $limit, total: $total, totalPages: $totalPages)';
}


}

/// @nodoc
abstract mixin class _$ChatConversationPaginationCopyWith<$Res> implements $ChatConversationPaginationCopyWith<$Res> {
  factory _$ChatConversationPaginationCopyWith(_ChatConversationPagination value, $Res Function(_ChatConversationPagination) _then) = __$ChatConversationPaginationCopyWithImpl;
@override @useResult
$Res call({
 int page, int limit, int total,@JsonKey(name: 'totalPages') int totalPages
});




}
/// @nodoc
class __$ChatConversationPaginationCopyWithImpl<$Res>
    implements _$ChatConversationPaginationCopyWith<$Res> {
  __$ChatConversationPaginationCopyWithImpl(this._self, this._then);

  final _ChatConversationPagination _self;
  final $Res Function(_ChatConversationPagination) _then;

/// Create a copy of ChatConversationPagination
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? page = null,Object? limit = null,Object? total = null,Object? totalPages = null,}) {
  return _then(_ChatConversationPagination(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
