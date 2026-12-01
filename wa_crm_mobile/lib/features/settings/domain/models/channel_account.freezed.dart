// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_account.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelAccount {

@JsonKey(fromJson: asInt) int get id; String get name; String? get label;@JsonKey(name: 'phone_number') String get phoneNumber;@JsonKey(name: 'display_phone_number') String? get displayPhoneNumber; String get channel; String get status;@JsonKey(name: 'quality_rating') String? get qualityRating;@JsonKey(name: 'verified_name') String? get verifiedName;
/// Create a copy of ChannelAccount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChannelAccountCopyWith<ChannelAccount> get copyWith => _$ChannelAccountCopyWithImpl<ChannelAccount>(this as ChannelAccount, _$identity);

  /// Serializes this ChannelAccount to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChannelAccount;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChannelAccount&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.phoneNumber, _this.phoneNumber) || other.phoneNumber == _this.phoneNumber)&&(identical(other.displayPhoneNumber, _this.displayPhoneNumber) || other.displayPhoneNumber == _this.displayPhoneNumber)&&(identical(other.channel, _this.channel) || other.channel == _this.channel)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.qualityRating, _this.qualityRating) || other.qualityRating == _this.qualityRating)&&(identical(other.verifiedName, _this.verifiedName) || other.verifiedName == _this.verifiedName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChannelAccount;
  return Object.hash(runtimeType,_this.id,_this.name,_this.label,_this.phoneNumber,_this.displayPhoneNumber,_this.channel,_this.status,_this.qualityRating,_this.verifiedName);
}

@override
String toString() {
  final _this = this as ChannelAccount;
  return 'ChannelAccount(id: ${_this.id}, name: ${_this.name}, label: ${_this.label}, phoneNumber: ${_this.phoneNumber}, displayPhoneNumber: ${_this.displayPhoneNumber}, channel: ${_this.channel}, status: ${_this.status}, qualityRating: ${_this.qualityRating}, verifiedName: ${_this.verifiedName})';
}


}

/// @nodoc
abstract mixin class $ChannelAccountCopyWith<$Res>  {
  factory $ChannelAccountCopyWith(ChannelAccount value, $Res Function(ChannelAccount) _then) = _$ChannelAccountCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: asInt) int id, String name, String? label,@JsonKey(name: 'phone_number') String phoneNumber,@JsonKey(name: 'display_phone_number') String? displayPhoneNumber, String channel, String status,@JsonKey(name: 'quality_rating') String? qualityRating,@JsonKey(name: 'verified_name') String? verifiedName
});




}
/// @nodoc
class _$ChannelAccountCopyWithImpl<$Res>
    implements $ChannelAccountCopyWith<$Res> {
  _$ChannelAccountCopyWithImpl(this._self, this._then);

  final ChannelAccount _self;
  final $Res Function(ChannelAccount) _then;

/// Create a copy of ChannelAccount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? label = freezed,Object? phoneNumber = null,Object? displayPhoneNumber = freezed,Object? channel = null,Object? status = null,Object? qualityRating = freezed,Object? verifiedName = freezed,}) {
  return _then(ChannelAccount(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,phoneNumber: null == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String,displayPhoneNumber: freezed == displayPhoneNumber ? _self.displayPhoneNumber : displayPhoneNumber // ignore: cast_nullable_to_non_nullable
as String?,channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,qualityRating: freezed == qualityRating ? _self.qualityRating : qualityRating // ignore: cast_nullable_to_non_nullable
as String?,verifiedName: freezed == verifiedName ? _self.verifiedName : verifiedName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChannelAccount].
extension ChannelAccountPatterns on ChannelAccount {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChannelAccount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChannelAccount() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChannelAccount value)  $default,){
final _that = this;
switch (_that) {
case _ChannelAccount():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChannelAccount value)?  $default,){
final _that = this;
switch (_that) {
case _ChannelAccount() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: asInt)  int id,  String name,  String? label, @JsonKey(name: 'phone_number')  String phoneNumber, @JsonKey(name: 'display_phone_number')  String? displayPhoneNumber,  String channel,  String status, @JsonKey(name: 'quality_rating')  String? qualityRating, @JsonKey(name: 'verified_name')  String? verifiedName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChannelAccount() when $default != null:
return $default(_that.id,_that.name,_that.label,_that.phoneNumber,_that.displayPhoneNumber,_that.channel,_that.status,_that.qualityRating,_that.verifiedName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: asInt)  int id,  String name,  String? label, @JsonKey(name: 'phone_number')  String phoneNumber, @JsonKey(name: 'display_phone_number')  String? displayPhoneNumber,  String channel,  String status, @JsonKey(name: 'quality_rating')  String? qualityRating, @JsonKey(name: 'verified_name')  String? verifiedName)  $default,) {final _that = this;
switch (_that) {
case _ChannelAccount():
return $default(_that.id,_that.name,_that.label,_that.phoneNumber,_that.displayPhoneNumber,_that.channel,_that.status,_that.qualityRating,_that.verifiedName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: asInt)  int id,  String name,  String? label, @JsonKey(name: 'phone_number')  String phoneNumber, @JsonKey(name: 'display_phone_number')  String? displayPhoneNumber,  String channel,  String status, @JsonKey(name: 'quality_rating')  String? qualityRating, @JsonKey(name: 'verified_name')  String? verifiedName)?  $default,) {final _that = this;
switch (_that) {
case _ChannelAccount() when $default != null:
return $default(_that.id,_that.name,_that.label,_that.phoneNumber,_that.displayPhoneNumber,_that.channel,_that.status,_that.qualityRating,_that.verifiedName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChannelAccount extends ChannelAccount {
  const _ChannelAccount({@JsonKey(fromJson: asInt) required this.id, this.name = '', this.label, @JsonKey(name: 'phone_number') this.phoneNumber = '', @JsonKey(name: 'display_phone_number') this.displayPhoneNumber, this.channel = 'whatsapp', this.status = 'connected', @JsonKey(name: 'quality_rating') this.qualityRating, @JsonKey(name: 'verified_name') this.verifiedName}): super._();
  factory _ChannelAccount.fromJson(Map<String, dynamic> json) => _$ChannelAccountFromJson(json);

@override@JsonKey(fromJson: asInt) final  int id;
@override@JsonKey() final  String name;
@override final  String? label;
@override@JsonKey(name: 'phone_number') final  String phoneNumber;
@override@JsonKey(name: 'display_phone_number') final  String? displayPhoneNumber;
@override@JsonKey() final  String channel;
@override@JsonKey() final  String status;
@override@JsonKey(name: 'quality_rating') final  String? qualityRating;
@override@JsonKey(name: 'verified_name') final  String? verifiedName;

/// Create a copy of ChannelAccount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChannelAccountCopyWith<_ChannelAccount> get copyWith => __$ChannelAccountCopyWithImpl<_ChannelAccount>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChannelAccountToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChannelAccount&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.label, label) || other.label == label)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.displayPhoneNumber, displayPhoneNumber) || other.displayPhoneNumber == displayPhoneNumber)&&(identical(other.channel, channel) || other.channel == channel)&&(identical(other.status, status) || other.status == status)&&(identical(other.qualityRating, qualityRating) || other.qualityRating == qualityRating)&&(identical(other.verifiedName, verifiedName) || other.verifiedName == verifiedName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,label,phoneNumber,displayPhoneNumber,channel,status,qualityRating,verifiedName);
}

@override
String toString() {
    return 'ChannelAccount(id: $id, name: $name, label: $label, phoneNumber: $phoneNumber, displayPhoneNumber: $displayPhoneNumber, channel: $channel, status: $status, qualityRating: $qualityRating, verifiedName: $verifiedName)';
}


}

/// @nodoc
abstract mixin class _$ChannelAccountCopyWith<$Res> implements $ChannelAccountCopyWith<$Res> {
  factory _$ChannelAccountCopyWith(_ChannelAccount value, $Res Function(_ChannelAccount) _then) = __$ChannelAccountCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: asInt) int id, String name, String? label,@JsonKey(name: 'phone_number') String phoneNumber,@JsonKey(name: 'display_phone_number') String? displayPhoneNumber, String channel, String status,@JsonKey(name: 'quality_rating') String? qualityRating,@JsonKey(name: 'verified_name') String? verifiedName
});




}
/// @nodoc
class __$ChannelAccountCopyWithImpl<$Res>
    implements _$ChannelAccountCopyWith<$Res> {
  __$ChannelAccountCopyWithImpl(this._self, this._then);

  final _ChannelAccount _self;
  final $Res Function(_ChannelAccount) _then;

/// Create a copy of ChannelAccount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? label = freezed,Object? phoneNumber = null,Object? displayPhoneNumber = freezed,Object? channel = null,Object? status = null,Object? qualityRating = freezed,Object? verifiedName = freezed,}) {
  return _then(_ChannelAccount(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,phoneNumber: null == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String,displayPhoneNumber: freezed == displayPhoneNumber ? _self.displayPhoneNumber : displayPhoneNumber // ignore: cast_nullable_to_non_nullable
as String?,channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,qualityRating: freezed == qualityRating ? _self.qualityRating : qualityRating // ignore: cast_nullable_to_non_nullable
as String?,verifiedName: freezed == verifiedName ? _self.verifiedName : verifiedName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
