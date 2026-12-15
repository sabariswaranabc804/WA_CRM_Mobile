// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'campaign_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ListCampaignsParams {

 String? get channel; String? get status; int get limit; int get offset;
/// Create a copy of ListCampaignsParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListCampaignsParamsCopyWith<ListCampaignsParams> get copyWith => _$ListCampaignsParamsCopyWithImpl<ListCampaignsParams>(this as ListCampaignsParams, _$identity);

  /// Serializes this ListCampaignsParams to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListCampaignsParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListCampaignsParams&&(identical(other.channel, _this.channel) || other.channel == _this.channel)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.limit, _this.limit) || other.limit == _this.limit)&&(identical(other.offset, _this.offset) || other.offset == _this.offset));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListCampaignsParams;
  return Object.hash(runtimeType,_this.channel,_this.status,_this.limit,_this.offset);
}

@override
String toString() {
  final _this = this as ListCampaignsParams;
  return 'ListCampaignsParams(channel: ${_this.channel}, status: ${_this.status}, limit: ${_this.limit}, offset: ${_this.offset})';
}


}

/// @nodoc
abstract mixin class $ListCampaignsParamsCopyWith<$Res>  {
  factory $ListCampaignsParamsCopyWith(ListCampaignsParams value, $Res Function(ListCampaignsParams) _then) = _$ListCampaignsParamsCopyWithImpl;
@useResult
$Res call({
 String? channel, String? status, int limit, int offset
});




}
/// @nodoc
class _$ListCampaignsParamsCopyWithImpl<$Res>
    implements $ListCampaignsParamsCopyWith<$Res> {
  _$ListCampaignsParamsCopyWithImpl(this._self, this._then);

  final ListCampaignsParams _self;
  final $Res Function(ListCampaignsParams) _then;

/// Create a copy of ListCampaignsParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? channel = freezed,Object? status = freezed,Object? limit = null,Object? offset = null,}) {
  return _then(ListCampaignsParams(
channel: freezed == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,offset: null == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ListCampaignsParams].
extension ListCampaignsParamsPatterns on ListCampaignsParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListCampaignsParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListCampaignsParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListCampaignsParams value)  $default,){
final _that = this;
switch (_that) {
case _ListCampaignsParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListCampaignsParams value)?  $default,){
final _that = this;
switch (_that) {
case _ListCampaignsParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? channel,  String? status,  int limit,  int offset)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListCampaignsParams() when $default != null:
return $default(_that.channel,_that.status,_that.limit,_that.offset);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? channel,  String? status,  int limit,  int offset)  $default,) {final _that = this;
switch (_that) {
case _ListCampaignsParams():
return $default(_that.channel,_that.status,_that.limit,_that.offset);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? channel,  String? status,  int limit,  int offset)?  $default,) {final _that = this;
switch (_that) {
case _ListCampaignsParams() when $default != null:
return $default(_that.channel,_that.status,_that.limit,_that.offset);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListCampaignsParams implements ListCampaignsParams {
  const _ListCampaignsParams({this.channel, this.status, this.limit = 50, this.offset = 0});
  factory _ListCampaignsParams.fromJson(Map<String, dynamic> json) => _$ListCampaignsParamsFromJson(json);

@override final  String? channel;
@override final  String? status;
@override@JsonKey() final  int limit;
@override@JsonKey() final  int offset;

/// Create a copy of ListCampaignsParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListCampaignsParamsCopyWith<_ListCampaignsParams> get copyWith => __$ListCampaignsParamsCopyWithImpl<_ListCampaignsParams>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListCampaignsParamsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListCampaignsParams&&(identical(other.channel, channel) || other.channel == channel)&&(identical(other.status, status) || other.status == status)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.offset, offset) || other.offset == offset));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,channel,status,limit,offset);
}

@override
String toString() {
    return 'ListCampaignsParams(channel: $channel, status: $status, limit: $limit, offset: $offset)';
}


}

/// @nodoc
abstract mixin class _$ListCampaignsParamsCopyWith<$Res> implements $ListCampaignsParamsCopyWith<$Res> {
  factory _$ListCampaignsParamsCopyWith(_ListCampaignsParams value, $Res Function(_ListCampaignsParams) _then) = __$ListCampaignsParamsCopyWithImpl;
@override @useResult
$Res call({
 String? channel, String? status, int limit, int offset
});




}
/// @nodoc
class __$ListCampaignsParamsCopyWithImpl<$Res>
    implements _$ListCampaignsParamsCopyWith<$Res> {
  __$ListCampaignsParamsCopyWithImpl(this._self, this._then);

  final _ListCampaignsParams _self;
  final $Res Function(_ListCampaignsParams) _then;

/// Create a copy of ListCampaignsParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? channel = freezed,Object? status = freezed,Object? limit = null,Object? offset = null,}) {
  return _then(_ListCampaignsParams(
channel: freezed == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,offset: null == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$CreateCampaignParams {

 String get name; String get channel;@JsonKey(name: 'channel_account_id') int get channelAccountId;@JsonKey(name: 'template_id') int get templateId;@JsonKey(name: 'contact_list_id') int? get contactListId;@JsonKey(name: 'recipient_phones') List<String> get recipientPhones;@JsonKey(name: 'template_variables') List<String> get templateVariables;@JsonKey(name: 'template_params') Map<String, dynamic> get templateParams;@JsonKey(name: 'scheduled_at') String? get scheduledAt;
/// Create a copy of CreateCampaignParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateCampaignParamsCopyWith<CreateCampaignParams> get copyWith => _$CreateCampaignParamsCopyWithImpl<CreateCampaignParams>(this as CreateCampaignParams, _$identity);

  /// Serializes this CreateCampaignParams to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateCampaignParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateCampaignParams&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.channel, _this.channel) || other.channel == _this.channel)&&(identical(other.channelAccountId, _this.channelAccountId) || other.channelAccountId == _this.channelAccountId)&&(identical(other.templateId, _this.templateId) || other.templateId == _this.templateId)&&(identical(other.contactListId, _this.contactListId) || other.contactListId == _this.contactListId)&&const DeepCollectionEquality().equals(other.recipientPhones, _this.recipientPhones)&&const DeepCollectionEquality().equals(other.templateVariables, _this.templateVariables)&&const DeepCollectionEquality().equals(other.templateParams, _this.templateParams)&&(identical(other.scheduledAt, _this.scheduledAt) || other.scheduledAt == _this.scheduledAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateCampaignParams;
  return Object.hash(runtimeType,_this.name,_this.channel,_this.channelAccountId,_this.templateId,_this.contactListId,const DeepCollectionEquality().hash(_this.recipientPhones),const DeepCollectionEquality().hash(_this.templateVariables),const DeepCollectionEquality().hash(_this.templateParams),_this.scheduledAt);
}

@override
String toString() {
  final _this = this as CreateCampaignParams;
  return 'CreateCampaignParams(name: ${_this.name}, channel: ${_this.channel}, channelAccountId: ${_this.channelAccountId}, templateId: ${_this.templateId}, contactListId: ${_this.contactListId}, recipientPhones: ${_this.recipientPhones}, templateVariables: ${_this.templateVariables}, templateParams: ${_this.templateParams}, scheduledAt: ${_this.scheduledAt})';
}


}

/// @nodoc
abstract mixin class $CreateCampaignParamsCopyWith<$Res>  {
  factory $CreateCampaignParamsCopyWith(CreateCampaignParams value, $Res Function(CreateCampaignParams) _then) = _$CreateCampaignParamsCopyWithImpl;
@useResult
$Res call({
 String name, String channel,@JsonKey(name: 'channel_account_id') int channelAccountId,@JsonKey(name: 'template_id') int templateId,@JsonKey(name: 'contact_list_id') int? contactListId,@JsonKey(name: 'recipient_phones') List<String> recipientPhones,@JsonKey(name: 'template_variables') List<String> templateVariables,@JsonKey(name: 'template_params') Map<String, dynamic> templateParams,@JsonKey(name: 'scheduled_at') String? scheduledAt
});




}
/// @nodoc
class _$CreateCampaignParamsCopyWithImpl<$Res>
    implements $CreateCampaignParamsCopyWith<$Res> {
  _$CreateCampaignParamsCopyWithImpl(this._self, this._then);

  final CreateCampaignParams _self;
  final $Res Function(CreateCampaignParams) _then;

/// Create a copy of CreateCampaignParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? channel = null,Object? channelAccountId = null,Object? templateId = null,Object? contactListId = freezed,Object? recipientPhones = null,Object? templateVariables = null,Object? templateParams = null,Object? scheduledAt = freezed,}) {
  return _then(CreateCampaignParams(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as String,channelAccountId: null == channelAccountId ? _self.channelAccountId : channelAccountId // ignore: cast_nullable_to_non_nullable
as int,templateId: null == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as int,contactListId: freezed == contactListId ? _self.contactListId : contactListId // ignore: cast_nullable_to_non_nullable
as int?,recipientPhones: null == recipientPhones ? _self.recipientPhones : recipientPhones // ignore: cast_nullable_to_non_nullable
as List<String>,templateVariables: null == templateVariables ? _self.templateVariables : templateVariables // ignore: cast_nullable_to_non_nullable
as List<String>,templateParams: null == templateParams ? _self.templateParams : templateParams // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateCampaignParams].
extension CreateCampaignParamsPatterns on CreateCampaignParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateCampaignParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateCampaignParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateCampaignParams value)  $default,){
final _that = this;
switch (_that) {
case _CreateCampaignParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateCampaignParams value)?  $default,){
final _that = this;
switch (_that) {
case _CreateCampaignParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String channel, @JsonKey(name: 'channel_account_id')  int channelAccountId, @JsonKey(name: 'template_id')  int templateId, @JsonKey(name: 'contact_list_id')  int? contactListId, @JsonKey(name: 'recipient_phones')  List<String> recipientPhones, @JsonKey(name: 'template_variables')  List<String> templateVariables, @JsonKey(name: 'template_params')  Map<String, dynamic> templateParams, @JsonKey(name: 'scheduled_at')  String? scheduledAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateCampaignParams() when $default != null:
return $default(_that.name,_that.channel,_that.channelAccountId,_that.templateId,_that.contactListId,_that.recipientPhones,_that.templateVariables,_that.templateParams,_that.scheduledAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String channel, @JsonKey(name: 'channel_account_id')  int channelAccountId, @JsonKey(name: 'template_id')  int templateId, @JsonKey(name: 'contact_list_id')  int? contactListId, @JsonKey(name: 'recipient_phones')  List<String> recipientPhones, @JsonKey(name: 'template_variables')  List<String> templateVariables, @JsonKey(name: 'template_params')  Map<String, dynamic> templateParams, @JsonKey(name: 'scheduled_at')  String? scheduledAt)  $default,) {final _that = this;
switch (_that) {
case _CreateCampaignParams():
return $default(_that.name,_that.channel,_that.channelAccountId,_that.templateId,_that.contactListId,_that.recipientPhones,_that.templateVariables,_that.templateParams,_that.scheduledAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String channel, @JsonKey(name: 'channel_account_id')  int channelAccountId, @JsonKey(name: 'template_id')  int templateId, @JsonKey(name: 'contact_list_id')  int? contactListId, @JsonKey(name: 'recipient_phones')  List<String> recipientPhones, @JsonKey(name: 'template_variables')  List<String> templateVariables, @JsonKey(name: 'template_params')  Map<String, dynamic> templateParams, @JsonKey(name: 'scheduled_at')  String? scheduledAt)?  $default,) {final _that = this;
switch (_that) {
case _CreateCampaignParams() when $default != null:
return $default(_that.name,_that.channel,_that.channelAccountId,_that.templateId,_that.contactListId,_that.recipientPhones,_that.templateVariables,_that.templateParams,_that.scheduledAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateCampaignParams extends CreateCampaignParams {
  const _CreateCampaignParams({required this.name, this.channel = 'whatsapp', @JsonKey(name: 'channel_account_id') required this.channelAccountId, @JsonKey(name: 'template_id') required this.templateId, @JsonKey(name: 'contact_list_id') this.contactListId, @JsonKey(name: 'recipient_phones')  List<String> recipientPhones = const <String>[], @JsonKey(name: 'template_variables')  List<String> templateVariables = const [], @JsonKey(name: 'template_params')  Map<String, dynamic> templateParams = const {}, @JsonKey(name: 'scheduled_at') this.scheduledAt}): _recipientPhones = recipientPhones,_templateVariables = templateVariables,_templateParams = templateParams,super._();
  factory _CreateCampaignParams.fromJson(Map<String, dynamic> json) => _$CreateCampaignParamsFromJson(json);

@override final  String name;
@override@JsonKey() final  String channel;
@override@JsonKey(name: 'channel_account_id') final  int channelAccountId;
@override@JsonKey(name: 'template_id') final  int templateId;
@override@JsonKey(name: 'contact_list_id') final  int? contactListId;
 final  List<String> _recipientPhones;
@override@JsonKey(name: 'recipient_phones') List<String> get recipientPhones {
  if (_recipientPhones is EqualUnmodifiableListView) return _recipientPhones;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recipientPhones);
}

 final  List<String> _templateVariables;
@override@JsonKey(name: 'template_variables') List<String> get templateVariables {
  if (_templateVariables is EqualUnmodifiableListView) return _templateVariables;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_templateVariables);
}

 final  Map<String, dynamic> _templateParams;
@override@JsonKey(name: 'template_params') Map<String, dynamic> get templateParams {
  if (_templateParams is EqualUnmodifiableMapView) return _templateParams;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_templateParams);
}

@override@JsonKey(name: 'scheduled_at') final  String? scheduledAt;

/// Create a copy of CreateCampaignParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateCampaignParamsCopyWith<_CreateCampaignParams> get copyWith => __$CreateCampaignParamsCopyWithImpl<_CreateCampaignParams>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateCampaignParamsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateCampaignParams&&(identical(other.name, name) || other.name == name)&&(identical(other.channel, channel) || other.channel == channel)&&(identical(other.channelAccountId, channelAccountId) || other.channelAccountId == channelAccountId)&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.contactListId, contactListId) || other.contactListId == contactListId)&&const DeepCollectionEquality().equals(other.recipientPhones, _recipientPhones)&&const DeepCollectionEquality().equals(other.templateVariables, _templateVariables)&&const DeepCollectionEquality().equals(other.templateParams, _templateParams)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,channel,channelAccountId,templateId,contactListId,const DeepCollectionEquality().hash(_recipientPhones),const DeepCollectionEquality().hash(_templateVariables),const DeepCollectionEquality().hash(_templateParams),scheduledAt);
}

@override
String toString() {
    return 'CreateCampaignParams(name: $name, channel: $channel, channelAccountId: $channelAccountId, templateId: $templateId, contactListId: $contactListId, recipientPhones: $recipientPhones, templateVariables: $templateVariables, templateParams: $templateParams, scheduledAt: $scheduledAt)';
}


}

/// @nodoc
abstract mixin class _$CreateCampaignParamsCopyWith<$Res> implements $CreateCampaignParamsCopyWith<$Res> {
  factory _$CreateCampaignParamsCopyWith(_CreateCampaignParams value, $Res Function(_CreateCampaignParams) _then) = __$CreateCampaignParamsCopyWithImpl;
@override @useResult
$Res call({
 String name, String channel,@JsonKey(name: 'channel_account_id') int channelAccountId,@JsonKey(name: 'template_id') int templateId,@JsonKey(name: 'contact_list_id') int? contactListId,@JsonKey(name: 'recipient_phones') List<String> recipientPhones,@JsonKey(name: 'template_variables') List<String> templateVariables,@JsonKey(name: 'template_params') Map<String, dynamic> templateParams,@JsonKey(name: 'scheduled_at') String? scheduledAt
});




}
/// @nodoc
class __$CreateCampaignParamsCopyWithImpl<$Res>
    implements _$CreateCampaignParamsCopyWith<$Res> {
  __$CreateCampaignParamsCopyWithImpl(this._self, this._then);

  final _CreateCampaignParams _self;
  final $Res Function(_CreateCampaignParams) _then;

/// Create a copy of CreateCampaignParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? channel = null,Object? channelAccountId = null,Object? templateId = null,Object? contactListId = freezed,Object? recipientPhones = null,Object? templateVariables = null,Object? templateParams = null,Object? scheduledAt = freezed,}) {
  return _then(_CreateCampaignParams(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as String,channelAccountId: null == channelAccountId ? _self.channelAccountId : channelAccountId // ignore: cast_nullable_to_non_nullable
as int,templateId: null == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as int,contactListId: freezed == contactListId ? _self.contactListId : contactListId // ignore: cast_nullable_to_non_nullable
as int?,recipientPhones: null == recipientPhones ? _self._recipientPhones : recipientPhones // ignore: cast_nullable_to_non_nullable
as List<String>,templateVariables: null == templateVariables ? _self._templateVariables : templateVariables // ignore: cast_nullable_to_non_nullable
as List<String>,templateParams: null == templateParams ? _self._templateParams : templateParams // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
