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

 String? get status; int get page; int get limit;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListCampaignsParams&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.limit, _this.limit) || other.limit == _this.limit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListCampaignsParams;
  return Object.hash(runtimeType,_this.status,_this.page,_this.limit);
}

@override
String toString() {
  final _this = this as ListCampaignsParams;
  return 'ListCampaignsParams(status: ${_this.status}, page: ${_this.page}, limit: ${_this.limit})';
}


}

/// @nodoc
abstract mixin class $ListCampaignsParamsCopyWith<$Res>  {
  factory $ListCampaignsParamsCopyWith(ListCampaignsParams value, $Res Function(ListCampaignsParams) _then) = _$ListCampaignsParamsCopyWithImpl;
@useResult
$Res call({
 String? status, int page, int limit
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
@pragma('vm:prefer-inline') @override $Res call({Object? status = freezed,Object? page = null,Object? limit = null,}) {
  return _then(ListCampaignsParams(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? status,  int page,  int limit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListCampaignsParams() when $default != null:
return $default(_that.status,_that.page,_that.limit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? status,  int page,  int limit)  $default,) {final _that = this;
switch (_that) {
case _ListCampaignsParams():
return $default(_that.status,_that.page,_that.limit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? status,  int page,  int limit)?  $default,) {final _that = this;
switch (_that) {
case _ListCampaignsParams() when $default != null:
return $default(_that.status,_that.page,_that.limit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListCampaignsParams implements ListCampaignsParams {
  const _ListCampaignsParams({this.status, this.page = 1, this.limit = 20});
  factory _ListCampaignsParams.fromJson(Map<String, dynamic> json) => _$ListCampaignsParamsFromJson(json);

@override final  String? status;
@override@JsonKey() final  int page;
@override@JsonKey() final  int limit;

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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListCampaignsParams&&(identical(other.status, status) || other.status == status)&&(identical(other.page, page) || other.page == page)&&(identical(other.limit, limit) || other.limit == limit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,page,limit);
}

@override
String toString() {
    return 'ListCampaignsParams(status: $status, page: $page, limit: $limit)';
}


}

/// @nodoc
abstract mixin class _$ListCampaignsParamsCopyWith<$Res> implements $ListCampaignsParamsCopyWith<$Res> {
  factory _$ListCampaignsParamsCopyWith(_ListCampaignsParams value, $Res Function(_ListCampaignsParams) _then) = __$ListCampaignsParamsCopyWithImpl;
@override @useResult
$Res call({
 String? status, int page, int limit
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
@override @pragma('vm:prefer-inline') $Res call({Object? status = freezed,Object? page = null,Object? limit = null,}) {
  return _then(_ListCampaignsParams(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$CreateCampaignParams {

 String get name;@JsonKey(name: 'template_id') int get templateId;@JsonKey(name: 'contact_list_id') int get contactListId;@JsonKey(name: 'channel_account_id') int? get channelAccountId;@JsonKey(name: 'scheduled_at') String? get scheduledAt;@JsonKey(name: 'variable_mappings') Map<String, String> get variableMappings;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateCampaignParams&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.templateId, _this.templateId) || other.templateId == _this.templateId)&&(identical(other.contactListId, _this.contactListId) || other.contactListId == _this.contactListId)&&(identical(other.channelAccountId, _this.channelAccountId) || other.channelAccountId == _this.channelAccountId)&&(identical(other.scheduledAt, _this.scheduledAt) || other.scheduledAt == _this.scheduledAt)&&const DeepCollectionEquality().equals(other.variableMappings, _this.variableMappings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateCampaignParams;
  return Object.hash(runtimeType,_this.name,_this.templateId,_this.contactListId,_this.channelAccountId,_this.scheduledAt,const DeepCollectionEquality().hash(_this.variableMappings));
}

@override
String toString() {
  final _this = this as CreateCampaignParams;
  return 'CreateCampaignParams(name: ${_this.name}, templateId: ${_this.templateId}, contactListId: ${_this.contactListId}, channelAccountId: ${_this.channelAccountId}, scheduledAt: ${_this.scheduledAt}, variableMappings: ${_this.variableMappings})';
}


}

/// @nodoc
abstract mixin class $CreateCampaignParamsCopyWith<$Res>  {
  factory $CreateCampaignParamsCopyWith(CreateCampaignParams value, $Res Function(CreateCampaignParams) _then) = _$CreateCampaignParamsCopyWithImpl;
@useResult
$Res call({
 String name,@JsonKey(name: 'template_id') int templateId,@JsonKey(name: 'contact_list_id') int contactListId,@JsonKey(name: 'channel_account_id') int? channelAccountId,@JsonKey(name: 'scheduled_at') String? scheduledAt,@JsonKey(name: 'variable_mappings') Map<String, String> variableMappings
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
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? templateId = null,Object? contactListId = null,Object? channelAccountId = freezed,Object? scheduledAt = freezed,Object? variableMappings = null,}) {
  return _then(CreateCampaignParams(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,templateId: null == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as int,contactListId: null == contactListId ? _self.contactListId : contactListId // ignore: cast_nullable_to_non_nullable
as int,channelAccountId: freezed == channelAccountId ? _self.channelAccountId : channelAccountId // ignore: cast_nullable_to_non_nullable
as int?,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as String?,variableMappings: null == variableMappings ? _self.variableMappings : variableMappings // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'template_id')  int templateId, @JsonKey(name: 'contact_list_id')  int contactListId, @JsonKey(name: 'channel_account_id')  int? channelAccountId, @JsonKey(name: 'scheduled_at')  String? scheduledAt, @JsonKey(name: 'variable_mappings')  Map<String, String> variableMappings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateCampaignParams() when $default != null:
return $default(_that.name,_that.templateId,_that.contactListId,_that.channelAccountId,_that.scheduledAt,_that.variableMappings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'template_id')  int templateId, @JsonKey(name: 'contact_list_id')  int contactListId, @JsonKey(name: 'channel_account_id')  int? channelAccountId, @JsonKey(name: 'scheduled_at')  String? scheduledAt, @JsonKey(name: 'variable_mappings')  Map<String, String> variableMappings)  $default,) {final _that = this;
switch (_that) {
case _CreateCampaignParams():
return $default(_that.name,_that.templateId,_that.contactListId,_that.channelAccountId,_that.scheduledAt,_that.variableMappings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name, @JsonKey(name: 'template_id')  int templateId, @JsonKey(name: 'contact_list_id')  int contactListId, @JsonKey(name: 'channel_account_id')  int? channelAccountId, @JsonKey(name: 'scheduled_at')  String? scheduledAt, @JsonKey(name: 'variable_mappings')  Map<String, String> variableMappings)?  $default,) {final _that = this;
switch (_that) {
case _CreateCampaignParams() when $default != null:
return $default(_that.name,_that.templateId,_that.contactListId,_that.channelAccountId,_that.scheduledAt,_that.variableMappings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateCampaignParams implements CreateCampaignParams {
  const _CreateCampaignParams({required this.name, @JsonKey(name: 'template_id') required this.templateId, @JsonKey(name: 'contact_list_id') required this.contactListId, @JsonKey(name: 'channel_account_id') this.channelAccountId, @JsonKey(name: 'scheduled_at') this.scheduledAt, @JsonKey(name: 'variable_mappings')  Map<String, String> variableMappings = const {}}): _variableMappings = variableMappings;
  factory _CreateCampaignParams.fromJson(Map<String, dynamic> json) => _$CreateCampaignParamsFromJson(json);

@override final  String name;
@override@JsonKey(name: 'template_id') final  int templateId;
@override@JsonKey(name: 'contact_list_id') final  int contactListId;
@override@JsonKey(name: 'channel_account_id') final  int? channelAccountId;
@override@JsonKey(name: 'scheduled_at') final  String? scheduledAt;
 final  Map<String, String> _variableMappings;
@override@JsonKey(name: 'variable_mappings') Map<String, String> get variableMappings {
  if (_variableMappings is EqualUnmodifiableMapView) return _variableMappings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_variableMappings);
}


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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateCampaignParams&&(identical(other.name, name) || other.name == name)&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.contactListId, contactListId) || other.contactListId == contactListId)&&(identical(other.channelAccountId, channelAccountId) || other.channelAccountId == channelAccountId)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&const DeepCollectionEquality().equals(other.variableMappings, _variableMappings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,templateId,contactListId,channelAccountId,scheduledAt,const DeepCollectionEquality().hash(_variableMappings));
}

@override
String toString() {
    return 'CreateCampaignParams(name: $name, templateId: $templateId, contactListId: $contactListId, channelAccountId: $channelAccountId, scheduledAt: $scheduledAt, variableMappings: $variableMappings)';
}


}

/// @nodoc
abstract mixin class _$CreateCampaignParamsCopyWith<$Res> implements $CreateCampaignParamsCopyWith<$Res> {
  factory _$CreateCampaignParamsCopyWith(_CreateCampaignParams value, $Res Function(_CreateCampaignParams) _then) = __$CreateCampaignParamsCopyWithImpl;
@override @useResult
$Res call({
 String name,@JsonKey(name: 'template_id') int templateId,@JsonKey(name: 'contact_list_id') int contactListId,@JsonKey(name: 'channel_account_id') int? channelAccountId,@JsonKey(name: 'scheduled_at') String? scheduledAt,@JsonKey(name: 'variable_mappings') Map<String, String> variableMappings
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
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? templateId = null,Object? contactListId = null,Object? channelAccountId = freezed,Object? scheduledAt = freezed,Object? variableMappings = null,}) {
  return _then(_CreateCampaignParams(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,templateId: null == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as int,contactListId: null == contactListId ? _self.contactListId : contactListId // ignore: cast_nullable_to_non_nullable
as int,channelAccountId: freezed == channelAccountId ? _self.channelAccountId : channelAccountId // ignore: cast_nullable_to_non_nullable
as int?,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as String?,variableMappings: null == variableMappings ? _self._variableMappings : variableMappings // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}

// dart format on
