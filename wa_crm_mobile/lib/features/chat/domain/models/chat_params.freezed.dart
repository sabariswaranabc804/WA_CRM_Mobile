// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ListConversationsParams {

 String get status; String get channel;@JsonKey(name: 'assigned_to') String? get assignedTo;@JsonKey(name: 'owning_team_id') int? get owningTeamId; String? get search; int get page; int get limit;
/// Create a copy of ListConversationsParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListConversationsParamsCopyWith<ListConversationsParams> get copyWith => _$ListConversationsParamsCopyWithImpl<ListConversationsParams>(this as ListConversationsParams, _$identity);

  /// Serializes this ListConversationsParams to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListConversationsParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListConversationsParams&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.channel, _this.channel) || other.channel == _this.channel)&&(identical(other.assignedTo, _this.assignedTo) || other.assignedTo == _this.assignedTo)&&(identical(other.owningTeamId, _this.owningTeamId) || other.owningTeamId == _this.owningTeamId)&&(identical(other.search, _this.search) || other.search == _this.search)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.limit, _this.limit) || other.limit == _this.limit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListConversationsParams;
  return Object.hash(runtimeType,_this.status,_this.channel,_this.assignedTo,_this.owningTeamId,_this.search,_this.page,_this.limit);
}

@override
String toString() {
  final _this = this as ListConversationsParams;
  return 'ListConversationsParams(status: ${_this.status}, channel: ${_this.channel}, assignedTo: ${_this.assignedTo}, owningTeamId: ${_this.owningTeamId}, search: ${_this.search}, page: ${_this.page}, limit: ${_this.limit})';
}


}

/// @nodoc
abstract mixin class $ListConversationsParamsCopyWith<$Res>  {
  factory $ListConversationsParamsCopyWith(ListConversationsParams value, $Res Function(ListConversationsParams) _then) = _$ListConversationsParamsCopyWithImpl;
@useResult
$Res call({
 String status, String channel,@JsonKey(name: 'assigned_to') String? assignedTo,@JsonKey(name: 'owning_team_id') int? owningTeamId, String? search, int page, int limit
});




}
/// @nodoc
class _$ListConversationsParamsCopyWithImpl<$Res>
    implements $ListConversationsParamsCopyWith<$Res> {
  _$ListConversationsParamsCopyWithImpl(this._self, this._then);

  final ListConversationsParams _self;
  final $Res Function(ListConversationsParams) _then;

/// Create a copy of ListConversationsParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? channel = null,Object? assignedTo = freezed,Object? owningTeamId = freezed,Object? search = freezed,Object? page = null,Object? limit = null,}) {
  return _then(ListConversationsParams(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as String,assignedTo: freezed == assignedTo ? _self.assignedTo : assignedTo // ignore: cast_nullable_to_non_nullable
as String?,owningTeamId: freezed == owningTeamId ? _self.owningTeamId : owningTeamId // ignore: cast_nullable_to_non_nullable
as int?,search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ListConversationsParams].
extension ListConversationsParamsPatterns on ListConversationsParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListConversationsParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListConversationsParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListConversationsParams value)  $default,){
final _that = this;
switch (_that) {
case _ListConversationsParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListConversationsParams value)?  $default,){
final _that = this;
switch (_that) {
case _ListConversationsParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String status,  String channel, @JsonKey(name: 'assigned_to')  String? assignedTo, @JsonKey(name: 'owning_team_id')  int? owningTeamId,  String? search,  int page,  int limit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListConversationsParams() when $default != null:
return $default(_that.status,_that.channel,_that.assignedTo,_that.owningTeamId,_that.search,_that.page,_that.limit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String status,  String channel, @JsonKey(name: 'assigned_to')  String? assignedTo, @JsonKey(name: 'owning_team_id')  int? owningTeamId,  String? search,  int page,  int limit)  $default,) {final _that = this;
switch (_that) {
case _ListConversationsParams():
return $default(_that.status,_that.channel,_that.assignedTo,_that.owningTeamId,_that.search,_that.page,_that.limit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String status,  String channel, @JsonKey(name: 'assigned_to')  String? assignedTo, @JsonKey(name: 'owning_team_id')  int? owningTeamId,  String? search,  int page,  int limit)?  $default,) {final _that = this;
switch (_that) {
case _ListConversationsParams() when $default != null:
return $default(_that.status,_that.channel,_that.assignedTo,_that.owningTeamId,_that.search,_that.page,_that.limit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListConversationsParams implements ListConversationsParams {
  const _ListConversationsParams({this.status = 'all', this.channel = 'whatsapp', @JsonKey(name: 'assigned_to') this.assignedTo, @JsonKey(name: 'owning_team_id') this.owningTeamId, this.search, this.page = 1, this.limit = 30});
  factory _ListConversationsParams.fromJson(Map<String, dynamic> json) => _$ListConversationsParamsFromJson(json);

@override@JsonKey() final  String status;
@override@JsonKey() final  String channel;
@override@JsonKey(name: 'assigned_to') final  String? assignedTo;
@override@JsonKey(name: 'owning_team_id') final  int? owningTeamId;
@override final  String? search;
@override@JsonKey() final  int page;
@override@JsonKey() final  int limit;

/// Create a copy of ListConversationsParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListConversationsParamsCopyWith<_ListConversationsParams> get copyWith => __$ListConversationsParamsCopyWithImpl<_ListConversationsParams>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListConversationsParamsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListConversationsParams&&(identical(other.status, status) || other.status == status)&&(identical(other.channel, channel) || other.channel == channel)&&(identical(other.assignedTo, assignedTo) || other.assignedTo == assignedTo)&&(identical(other.owningTeamId, owningTeamId) || other.owningTeamId == owningTeamId)&&(identical(other.search, search) || other.search == search)&&(identical(other.page, page) || other.page == page)&&(identical(other.limit, limit) || other.limit == limit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,channel,assignedTo,owningTeamId,search,page,limit);
}

@override
String toString() {
    return 'ListConversationsParams(status: $status, channel: $channel, assignedTo: $assignedTo, owningTeamId: $owningTeamId, search: $search, page: $page, limit: $limit)';
}


}

/// @nodoc
abstract mixin class _$ListConversationsParamsCopyWith<$Res> implements $ListConversationsParamsCopyWith<$Res> {
  factory _$ListConversationsParamsCopyWith(_ListConversationsParams value, $Res Function(_ListConversationsParams) _then) = __$ListConversationsParamsCopyWithImpl;
@override @useResult
$Res call({
 String status, String channel,@JsonKey(name: 'assigned_to') String? assignedTo,@JsonKey(name: 'owning_team_id') int? owningTeamId, String? search, int page, int limit
});




}
/// @nodoc
class __$ListConversationsParamsCopyWithImpl<$Res>
    implements _$ListConversationsParamsCopyWith<$Res> {
  __$ListConversationsParamsCopyWithImpl(this._self, this._then);

  final _ListConversationsParams _self;
  final $Res Function(_ListConversationsParams) _then;

/// Create a copy of ListConversationsParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? channel = null,Object? assignedTo = freezed,Object? owningTeamId = freezed,Object? search = freezed,Object? page = null,Object? limit = null,}) {
  return _then(_ListConversationsParams(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as String,assignedTo: freezed == assignedTo ? _self.assignedTo : assignedTo // ignore: cast_nullable_to_non_nullable
as String?,owningTeamId: freezed == owningTeamId ? _self.owningTeamId : owningTeamId // ignore: cast_nullable_to_non_nullable
as int?,search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ListMessagesParams {

 int get conversationId; int get page; int get limit;
/// Create a copy of ListMessagesParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListMessagesParamsCopyWith<ListMessagesParams> get copyWith => _$ListMessagesParamsCopyWithImpl<ListMessagesParams>(this as ListMessagesParams, _$identity);

  /// Serializes this ListMessagesParams to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListMessagesParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListMessagesParams&&(identical(other.conversationId, _this.conversationId) || other.conversationId == _this.conversationId)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.limit, _this.limit) || other.limit == _this.limit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListMessagesParams;
  return Object.hash(runtimeType,_this.conversationId,_this.page,_this.limit);
}

@override
String toString() {
  final _this = this as ListMessagesParams;
  return 'ListMessagesParams(conversationId: ${_this.conversationId}, page: ${_this.page}, limit: ${_this.limit})';
}


}

/// @nodoc
abstract mixin class $ListMessagesParamsCopyWith<$Res>  {
  factory $ListMessagesParamsCopyWith(ListMessagesParams value, $Res Function(ListMessagesParams) _then) = _$ListMessagesParamsCopyWithImpl;
@useResult
$Res call({
 int conversationId, int page, int limit
});




}
/// @nodoc
class _$ListMessagesParamsCopyWithImpl<$Res>
    implements $ListMessagesParamsCopyWith<$Res> {
  _$ListMessagesParamsCopyWithImpl(this._self, this._then);

  final ListMessagesParams _self;
  final $Res Function(ListMessagesParams) _then;

/// Create a copy of ListMessagesParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? conversationId = null,Object? page = null,Object? limit = null,}) {
  return _then(ListMessagesParams(
conversationId: null == conversationId ? _self.conversationId : conversationId // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ListMessagesParams].
extension ListMessagesParamsPatterns on ListMessagesParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListMessagesParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListMessagesParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListMessagesParams value)  $default,){
final _that = this;
switch (_that) {
case _ListMessagesParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListMessagesParams value)?  $default,){
final _that = this;
switch (_that) {
case _ListMessagesParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int conversationId,  int page,  int limit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListMessagesParams() when $default != null:
return $default(_that.conversationId,_that.page,_that.limit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int conversationId,  int page,  int limit)  $default,) {final _that = this;
switch (_that) {
case _ListMessagesParams():
return $default(_that.conversationId,_that.page,_that.limit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int conversationId,  int page,  int limit)?  $default,) {final _that = this;
switch (_that) {
case _ListMessagesParams() when $default != null:
return $default(_that.conversationId,_that.page,_that.limit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListMessagesParams implements ListMessagesParams {
  const _ListMessagesParams({required this.conversationId, this.page = 1, this.limit = 50});
  factory _ListMessagesParams.fromJson(Map<String, dynamic> json) => _$ListMessagesParamsFromJson(json);

@override final  int conversationId;
@override@JsonKey() final  int page;
@override@JsonKey() final  int limit;

/// Create a copy of ListMessagesParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListMessagesParamsCopyWith<_ListMessagesParams> get copyWith => __$ListMessagesParamsCopyWithImpl<_ListMessagesParams>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListMessagesParamsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListMessagesParams&&(identical(other.conversationId, conversationId) || other.conversationId == conversationId)&&(identical(other.page, page) || other.page == page)&&(identical(other.limit, limit) || other.limit == limit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,conversationId,page,limit);
}

@override
String toString() {
    return 'ListMessagesParams(conversationId: $conversationId, page: $page, limit: $limit)';
}


}

/// @nodoc
abstract mixin class _$ListMessagesParamsCopyWith<$Res> implements $ListMessagesParamsCopyWith<$Res> {
  factory _$ListMessagesParamsCopyWith(_ListMessagesParams value, $Res Function(_ListMessagesParams) _then) = __$ListMessagesParamsCopyWithImpl;
@override @useResult
$Res call({
 int conversationId, int page, int limit
});




}
/// @nodoc
class __$ListMessagesParamsCopyWithImpl<$Res>
    implements _$ListMessagesParamsCopyWith<$Res> {
  __$ListMessagesParamsCopyWithImpl(this._self, this._then);

  final _ListMessagesParams _self;
  final $Res Function(_ListMessagesParams) _then;

/// Create a copy of ListMessagesParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? conversationId = null,Object? page = null,Object? limit = null,}) {
  return _then(_ListMessagesParams(
conversationId: null == conversationId ? _self.conversationId : conversationId // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SendReplyParams {

 int get conversationId; String? get body;@JsonKey(name: 'template_id') int? get templateId;@JsonKey(name: 'content_type') String get contentType;
/// Create a copy of SendReplyParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SendReplyParamsCopyWith<SendReplyParams> get copyWith => _$SendReplyParamsCopyWithImpl<SendReplyParams>(this as SendReplyParams, _$identity);

  /// Serializes this SendReplyParams to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SendReplyParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SendReplyParams&&(identical(other.conversationId, _this.conversationId) || other.conversationId == _this.conversationId)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.templateId, _this.templateId) || other.templateId == _this.templateId)&&(identical(other.contentType, _this.contentType) || other.contentType == _this.contentType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SendReplyParams;
  return Object.hash(runtimeType,_this.conversationId,_this.body,_this.templateId,_this.contentType);
}

@override
String toString() {
  final _this = this as SendReplyParams;
  return 'SendReplyParams(conversationId: ${_this.conversationId}, body: ${_this.body}, templateId: ${_this.templateId}, contentType: ${_this.contentType})';
}


}

/// @nodoc
abstract mixin class $SendReplyParamsCopyWith<$Res>  {
  factory $SendReplyParamsCopyWith(SendReplyParams value, $Res Function(SendReplyParams) _then) = _$SendReplyParamsCopyWithImpl;
@useResult
$Res call({
 int conversationId, String? body,@JsonKey(name: 'template_id') int? templateId,@JsonKey(name: 'content_type') String contentType
});




}
/// @nodoc
class _$SendReplyParamsCopyWithImpl<$Res>
    implements $SendReplyParamsCopyWith<$Res> {
  _$SendReplyParamsCopyWithImpl(this._self, this._then);

  final SendReplyParams _self;
  final $Res Function(SendReplyParams) _then;

/// Create a copy of SendReplyParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? conversationId = null,Object? body = freezed,Object? templateId = freezed,Object? contentType = null,}) {
  return _then(SendReplyParams(
conversationId: null == conversationId ? _self.conversationId : conversationId // ignore: cast_nullable_to_non_nullable
as int,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,templateId: freezed == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as int?,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SendReplyParams].
extension SendReplyParamsPatterns on SendReplyParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SendReplyParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SendReplyParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SendReplyParams value)  $default,){
final _that = this;
switch (_that) {
case _SendReplyParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SendReplyParams value)?  $default,){
final _that = this;
switch (_that) {
case _SendReplyParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int conversationId,  String? body, @JsonKey(name: 'template_id')  int? templateId, @JsonKey(name: 'content_type')  String contentType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SendReplyParams() when $default != null:
return $default(_that.conversationId,_that.body,_that.templateId,_that.contentType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int conversationId,  String? body, @JsonKey(name: 'template_id')  int? templateId, @JsonKey(name: 'content_type')  String contentType)  $default,) {final _that = this;
switch (_that) {
case _SendReplyParams():
return $default(_that.conversationId,_that.body,_that.templateId,_that.contentType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int conversationId,  String? body, @JsonKey(name: 'template_id')  int? templateId, @JsonKey(name: 'content_type')  String contentType)?  $default,) {final _that = this;
switch (_that) {
case _SendReplyParams() when $default != null:
return $default(_that.conversationId,_that.body,_that.templateId,_that.contentType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SendReplyParams implements SendReplyParams {
  const _SendReplyParams({required this.conversationId, this.body, @JsonKey(name: 'template_id') this.templateId, @JsonKey(name: 'content_type') this.contentType = 'text'});
  factory _SendReplyParams.fromJson(Map<String, dynamic> json) => _$SendReplyParamsFromJson(json);

@override final  int conversationId;
@override final  String? body;
@override@JsonKey(name: 'template_id') final  int? templateId;
@override@JsonKey(name: 'content_type') final  String contentType;

/// Create a copy of SendReplyParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SendReplyParamsCopyWith<_SendReplyParams> get copyWith => __$SendReplyParamsCopyWithImpl<_SendReplyParams>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SendReplyParamsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SendReplyParams&&(identical(other.conversationId, conversationId) || other.conversationId == conversationId)&&(identical(other.body, body) || other.body == body)&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.contentType, contentType) || other.contentType == contentType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,conversationId,body,templateId,contentType);
}

@override
String toString() {
    return 'SendReplyParams(conversationId: $conversationId, body: $body, templateId: $templateId, contentType: $contentType)';
}


}

/// @nodoc
abstract mixin class _$SendReplyParamsCopyWith<$Res> implements $SendReplyParamsCopyWith<$Res> {
  factory _$SendReplyParamsCopyWith(_SendReplyParams value, $Res Function(_SendReplyParams) _then) = __$SendReplyParamsCopyWithImpl;
@override @useResult
$Res call({
 int conversationId, String? body,@JsonKey(name: 'template_id') int? templateId,@JsonKey(name: 'content_type') String contentType
});




}
/// @nodoc
class __$SendReplyParamsCopyWithImpl<$Res>
    implements _$SendReplyParamsCopyWith<$Res> {
  __$SendReplyParamsCopyWithImpl(this._self, this._then);

  final _SendReplyParams _self;
  final $Res Function(_SendReplyParams) _then;

/// Create a copy of SendReplyParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? conversationId = null,Object? body = freezed,Object? templateId = freezed,Object? contentType = null,}) {
  return _then(_SendReplyParams(
conversationId: null == conversationId ? _self.conversationId : conversationId // ignore: cast_nullable_to_non_nullable
as int,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,templateId: freezed == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as int?,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$StartConversationParams {

@JsonKey(name: 'contact_id') int? get contactId; String? get phone;@JsonKey(name: 'channel_account_id') int? get channelAccountId;@JsonKey(name: 'template_id') int? get templateId; String? get message;
/// Create a copy of StartConversationParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StartConversationParamsCopyWith<StartConversationParams> get copyWith => _$StartConversationParamsCopyWithImpl<StartConversationParams>(this as StartConversationParams, _$identity);

  /// Serializes this StartConversationParams to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StartConversationParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StartConversationParams&&(identical(other.contactId, _this.contactId) || other.contactId == _this.contactId)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.channelAccountId, _this.channelAccountId) || other.channelAccountId == _this.channelAccountId)&&(identical(other.templateId, _this.templateId) || other.templateId == _this.templateId)&&(identical(other.message, _this.message) || other.message == _this.message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StartConversationParams;
  return Object.hash(runtimeType,_this.contactId,_this.phone,_this.channelAccountId,_this.templateId,_this.message);
}

@override
String toString() {
  final _this = this as StartConversationParams;
  return 'StartConversationParams(contactId: ${_this.contactId}, phone: ${_this.phone}, channelAccountId: ${_this.channelAccountId}, templateId: ${_this.templateId}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $StartConversationParamsCopyWith<$Res>  {
  factory $StartConversationParamsCopyWith(StartConversationParams value, $Res Function(StartConversationParams) _then) = _$StartConversationParamsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'contact_id') int? contactId, String? phone,@JsonKey(name: 'channel_account_id') int? channelAccountId,@JsonKey(name: 'template_id') int? templateId, String? message
});




}
/// @nodoc
class _$StartConversationParamsCopyWithImpl<$Res>
    implements $StartConversationParamsCopyWith<$Res> {
  _$StartConversationParamsCopyWithImpl(this._self, this._then);

  final StartConversationParams _self;
  final $Res Function(StartConversationParams) _then;

/// Create a copy of StartConversationParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? contactId = freezed,Object? phone = freezed,Object? channelAccountId = freezed,Object? templateId = freezed,Object? message = freezed,}) {
  return _then(StartConversationParams(
contactId: freezed == contactId ? _self.contactId : contactId // ignore: cast_nullable_to_non_nullable
as int?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,channelAccountId: freezed == channelAccountId ? _self.channelAccountId : channelAccountId // ignore: cast_nullable_to_non_nullable
as int?,templateId: freezed == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as int?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StartConversationParams].
extension StartConversationParamsPatterns on StartConversationParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StartConversationParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StartConversationParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StartConversationParams value)  $default,){
final _that = this;
switch (_that) {
case _StartConversationParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StartConversationParams value)?  $default,){
final _that = this;
switch (_that) {
case _StartConversationParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'contact_id')  int? contactId,  String? phone, @JsonKey(name: 'channel_account_id')  int? channelAccountId, @JsonKey(name: 'template_id')  int? templateId,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StartConversationParams() when $default != null:
return $default(_that.contactId,_that.phone,_that.channelAccountId,_that.templateId,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'contact_id')  int? contactId,  String? phone, @JsonKey(name: 'channel_account_id')  int? channelAccountId, @JsonKey(name: 'template_id')  int? templateId,  String? message)  $default,) {final _that = this;
switch (_that) {
case _StartConversationParams():
return $default(_that.contactId,_that.phone,_that.channelAccountId,_that.templateId,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'contact_id')  int? contactId,  String? phone, @JsonKey(name: 'channel_account_id')  int? channelAccountId, @JsonKey(name: 'template_id')  int? templateId,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _StartConversationParams() when $default != null:
return $default(_that.contactId,_that.phone,_that.channelAccountId,_that.templateId,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StartConversationParams implements StartConversationParams {
  const _StartConversationParams({@JsonKey(name: 'contact_id') this.contactId, this.phone, @JsonKey(name: 'channel_account_id') this.channelAccountId, @JsonKey(name: 'template_id') this.templateId, this.message});
  factory _StartConversationParams.fromJson(Map<String, dynamic> json) => _$StartConversationParamsFromJson(json);

@override@JsonKey(name: 'contact_id') final  int? contactId;
@override final  String? phone;
@override@JsonKey(name: 'channel_account_id') final  int? channelAccountId;
@override@JsonKey(name: 'template_id') final  int? templateId;
@override final  String? message;

/// Create a copy of StartConversationParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StartConversationParamsCopyWith<_StartConversationParams> get copyWith => __$StartConversationParamsCopyWithImpl<_StartConversationParams>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StartConversationParamsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StartConversationParams&&(identical(other.contactId, contactId) || other.contactId == contactId)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.channelAccountId, channelAccountId) || other.channelAccountId == channelAccountId)&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,contactId,phone,channelAccountId,templateId,message);
}

@override
String toString() {
    return 'StartConversationParams(contactId: $contactId, phone: $phone, channelAccountId: $channelAccountId, templateId: $templateId, message: $message)';
}


}

/// @nodoc
abstract mixin class _$StartConversationParamsCopyWith<$Res> implements $StartConversationParamsCopyWith<$Res> {
  factory _$StartConversationParamsCopyWith(_StartConversationParams value, $Res Function(_StartConversationParams) _then) = __$StartConversationParamsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'contact_id') int? contactId, String? phone,@JsonKey(name: 'channel_account_id') int? channelAccountId,@JsonKey(name: 'template_id') int? templateId, String? message
});




}
/// @nodoc
class __$StartConversationParamsCopyWithImpl<$Res>
    implements _$StartConversationParamsCopyWith<$Res> {
  __$StartConversationParamsCopyWithImpl(this._self, this._then);

  final _StartConversationParams _self;
  final $Res Function(_StartConversationParams) _then;

/// Create a copy of StartConversationParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? contactId = freezed,Object? phone = freezed,Object? channelAccountId = freezed,Object? templateId = freezed,Object? message = freezed,}) {
  return _then(_StartConversationParams(
contactId: freezed == contactId ? _self.contactId : contactId // ignore: cast_nullable_to_non_nullable
as int?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,channelAccountId: freezed == channelAccountId ? _self.channelAccountId : channelAccountId // ignore: cast_nullable_to_non_nullable
as int?,templateId: freezed == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as int?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AssignConversationParams {

@JsonKey(name: 'assigned_to') int? get assignedTo;@JsonKey(name: 'owning_team_id') int? get owningTeamId;
/// Create a copy of AssignConversationParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AssignConversationParamsCopyWith<AssignConversationParams> get copyWith => _$AssignConversationParamsCopyWithImpl<AssignConversationParams>(this as AssignConversationParams, _$identity);

  /// Serializes this AssignConversationParams to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AssignConversationParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AssignConversationParams&&(identical(other.assignedTo, _this.assignedTo) || other.assignedTo == _this.assignedTo)&&(identical(other.owningTeamId, _this.owningTeamId) || other.owningTeamId == _this.owningTeamId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AssignConversationParams;
  return Object.hash(runtimeType,_this.assignedTo,_this.owningTeamId);
}

@override
String toString() {
  final _this = this as AssignConversationParams;
  return 'AssignConversationParams(assignedTo: ${_this.assignedTo}, owningTeamId: ${_this.owningTeamId})';
}


}

/// @nodoc
abstract mixin class $AssignConversationParamsCopyWith<$Res>  {
  factory $AssignConversationParamsCopyWith(AssignConversationParams value, $Res Function(AssignConversationParams) _then) = _$AssignConversationParamsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'assigned_to') int? assignedTo,@JsonKey(name: 'owning_team_id') int? owningTeamId
});




}
/// @nodoc
class _$AssignConversationParamsCopyWithImpl<$Res>
    implements $AssignConversationParamsCopyWith<$Res> {
  _$AssignConversationParamsCopyWithImpl(this._self, this._then);

  final AssignConversationParams _self;
  final $Res Function(AssignConversationParams) _then;

/// Create a copy of AssignConversationParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? assignedTo = freezed,Object? owningTeamId = freezed,}) {
  return _then(AssignConversationParams(
assignedTo: freezed == assignedTo ? _self.assignedTo : assignedTo // ignore: cast_nullable_to_non_nullable
as int?,owningTeamId: freezed == owningTeamId ? _self.owningTeamId : owningTeamId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AssignConversationParams].
extension AssignConversationParamsPatterns on AssignConversationParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AssignConversationParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AssignConversationParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AssignConversationParams value)  $default,){
final _that = this;
switch (_that) {
case _AssignConversationParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AssignConversationParams value)?  $default,){
final _that = this;
switch (_that) {
case _AssignConversationParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'assigned_to')  int? assignedTo, @JsonKey(name: 'owning_team_id')  int? owningTeamId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AssignConversationParams() when $default != null:
return $default(_that.assignedTo,_that.owningTeamId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'assigned_to')  int? assignedTo, @JsonKey(name: 'owning_team_id')  int? owningTeamId)  $default,) {final _that = this;
switch (_that) {
case _AssignConversationParams():
return $default(_that.assignedTo,_that.owningTeamId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'assigned_to')  int? assignedTo, @JsonKey(name: 'owning_team_id')  int? owningTeamId)?  $default,) {final _that = this;
switch (_that) {
case _AssignConversationParams() when $default != null:
return $default(_that.assignedTo,_that.owningTeamId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AssignConversationParams implements AssignConversationParams {
  const _AssignConversationParams({@JsonKey(name: 'assigned_to') this.assignedTo, @JsonKey(name: 'owning_team_id') this.owningTeamId});
  factory _AssignConversationParams.fromJson(Map<String, dynamic> json) => _$AssignConversationParamsFromJson(json);

@override@JsonKey(name: 'assigned_to') final  int? assignedTo;
@override@JsonKey(name: 'owning_team_id') final  int? owningTeamId;

/// Create a copy of AssignConversationParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AssignConversationParamsCopyWith<_AssignConversationParams> get copyWith => __$AssignConversationParamsCopyWithImpl<_AssignConversationParams>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AssignConversationParamsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AssignConversationParams&&(identical(other.assignedTo, assignedTo) || other.assignedTo == assignedTo)&&(identical(other.owningTeamId, owningTeamId) || other.owningTeamId == owningTeamId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,assignedTo,owningTeamId);
}

@override
String toString() {
    return 'AssignConversationParams(assignedTo: $assignedTo, owningTeamId: $owningTeamId)';
}


}

/// @nodoc
abstract mixin class _$AssignConversationParamsCopyWith<$Res> implements $AssignConversationParamsCopyWith<$Res> {
  factory _$AssignConversationParamsCopyWith(_AssignConversationParams value, $Res Function(_AssignConversationParams) _then) = __$AssignConversationParamsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'assigned_to') int? assignedTo,@JsonKey(name: 'owning_team_id') int? owningTeamId
});




}
/// @nodoc
class __$AssignConversationParamsCopyWithImpl<$Res>
    implements _$AssignConversationParamsCopyWith<$Res> {
  __$AssignConversationParamsCopyWithImpl(this._self, this._then);

  final _AssignConversationParams _self;
  final $Res Function(_AssignConversationParams) _then;

/// Create a copy of AssignConversationParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? assignedTo = freezed,Object? owningTeamId = freezed,}) {
  return _then(_AssignConversationParams(
assignedTo: freezed == assignedTo ? _self.assignedTo : assignedTo // ignore: cast_nullable_to_non_nullable
as int?,owningTeamId: freezed == owningTeamId ? _self.owningTeamId : owningTeamId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$AddNoteParams {

 String get body;
/// Create a copy of AddNoteParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddNoteParamsCopyWith<AddNoteParams> get copyWith => _$AddNoteParamsCopyWithImpl<AddNoteParams>(this as AddNoteParams, _$identity);

  /// Serializes this AddNoteParams to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AddNoteParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddNoteParams&&(identical(other.body, _this.body) || other.body == _this.body));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AddNoteParams;
  return Object.hash(runtimeType,_this.body);
}

@override
String toString() {
  final _this = this as AddNoteParams;
  return 'AddNoteParams(body: ${_this.body})';
}


}

/// @nodoc
abstract mixin class $AddNoteParamsCopyWith<$Res>  {
  factory $AddNoteParamsCopyWith(AddNoteParams value, $Res Function(AddNoteParams) _then) = _$AddNoteParamsCopyWithImpl;
@useResult
$Res call({
 String body
});




}
/// @nodoc
class _$AddNoteParamsCopyWithImpl<$Res>
    implements $AddNoteParamsCopyWith<$Res> {
  _$AddNoteParamsCopyWithImpl(this._self, this._then);

  final AddNoteParams _self;
  final $Res Function(AddNoteParams) _then;

/// Create a copy of AddNoteParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? body = null,}) {
  return _then(AddNoteParams(
body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AddNoteParams].
extension AddNoteParamsPatterns on AddNoteParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddNoteParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddNoteParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddNoteParams value)  $default,){
final _that = this;
switch (_that) {
case _AddNoteParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddNoteParams value)?  $default,){
final _that = this;
switch (_that) {
case _AddNoteParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String body)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddNoteParams() when $default != null:
return $default(_that.body);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String body)  $default,) {final _that = this;
switch (_that) {
case _AddNoteParams():
return $default(_that.body);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String body)?  $default,) {final _that = this;
switch (_that) {
case _AddNoteParams() when $default != null:
return $default(_that.body);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AddNoteParams implements AddNoteParams {
  const _AddNoteParams({required this.body});
  factory _AddNoteParams.fromJson(Map<String, dynamic> json) => _$AddNoteParamsFromJson(json);

@override final  String body;

/// Create a copy of AddNoteParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddNoteParamsCopyWith<_AddNoteParams> get copyWith => __$AddNoteParamsCopyWithImpl<_AddNoteParams>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AddNoteParamsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddNoteParams&&(identical(other.body, body) || other.body == body));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,body);
}

@override
String toString() {
    return 'AddNoteParams(body: $body)';
}


}

/// @nodoc
abstract mixin class _$AddNoteParamsCopyWith<$Res> implements $AddNoteParamsCopyWith<$Res> {
  factory _$AddNoteParamsCopyWith(_AddNoteParams value, $Res Function(_AddNoteParams) _then) = __$AddNoteParamsCopyWithImpl;
@override @useResult
$Res call({
 String body
});




}
/// @nodoc
class __$AddNoteParamsCopyWithImpl<$Res>
    implements _$AddNoteParamsCopyWith<$Res> {
  __$AddNoteParamsCopyWithImpl(this._self, this._then);

  final _AddNoteParams _self;
  final $Res Function(_AddNoteParams) _then;

/// Create a copy of AddNoteParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? body = null,}) {
  return _then(_AddNoteParams(
body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
