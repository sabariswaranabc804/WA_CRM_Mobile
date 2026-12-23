// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'crm_lead_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CrmLead {

@JsonKey(fromJson: _stringFromJson) String get id; String get name;@JsonKey(fromJson: _nullableStringFromJson) String? get reference;@JsonKey(fromJson: _nullableStringFromJson) String? get phone;@JsonKey(fromJson: _nullableStringFromJson) String? get email;@JsonKey(fromJson: _nullableStringFromJson) String? get company;@JsonKey(fromJson: _nullableStringFromJson) String? get industry;@JsonKey(fromJson: _nullableStringFromJson) String? get location;@JsonKey(fromJson: _nullableStringFromJson) String? get source; String get status;@JsonKey(fromJson: asInt) int get score;@JsonKey(name: 'owner_id', fromJson: _nullableStringFromJson) String? get ownerId;@JsonKey(name: 'owner_name', fromJson: _nullableStringFromJson) String? get ownerName;@JsonKey(name: 'estimated_value_paise', fromJson: _nullableIntFromJson) int? get estimatedValuePaise;@JsonKey(name: 'next_follow_up_at', fromJson: _nullableStringFromJson) String? get nextFollowUpAt;@JsonKey(fromJson: _nullableStringFromJson) String? get notes;@JsonKey(name: 'converted_deal_id', fromJson: _nullableStringFromJson) String? get convertedDealId;@JsonKey(name: 'converted_at', fromJson: _nullableStringFromJson) String? get convertedAt;@JsonKey(name: 'deal_title', fromJson: _nullableStringFromJson) String? get dealTitle;@JsonKey(name: 'deal_status', fromJson: _nullableStringFromJson) String? get dealStatus;@JsonKey(name: 'created_at', fromJson: _nullableStringFromJson) String? get createdAt;
/// Create a copy of CrmLead
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrmLeadCopyWith<CrmLead> get copyWith => _$CrmLeadCopyWithImpl<CrmLead>(this as CrmLead, _$identity);

  /// Serializes this CrmLead to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CrmLead;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CrmLead&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.reference, _this.reference) || other.reference == _this.reference)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.company, _this.company) || other.company == _this.company)&&(identical(other.industry, _this.industry) || other.industry == _this.industry)&&(identical(other.location, _this.location) || other.location == _this.location)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.score, _this.score) || other.score == _this.score)&&(identical(other.ownerId, _this.ownerId) || other.ownerId == _this.ownerId)&&(identical(other.ownerName, _this.ownerName) || other.ownerName == _this.ownerName)&&(identical(other.estimatedValuePaise, _this.estimatedValuePaise) || other.estimatedValuePaise == _this.estimatedValuePaise)&&(identical(other.nextFollowUpAt, _this.nextFollowUpAt) || other.nextFollowUpAt == _this.nextFollowUpAt)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.convertedDealId, _this.convertedDealId) || other.convertedDealId == _this.convertedDealId)&&(identical(other.convertedAt, _this.convertedAt) || other.convertedAt == _this.convertedAt)&&(identical(other.dealTitle, _this.dealTitle) || other.dealTitle == _this.dealTitle)&&(identical(other.dealStatus, _this.dealStatus) || other.dealStatus == _this.dealStatus)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CrmLead;
  return Object.hashAll([runtimeType,_this.id,_this.name,_this.reference,_this.phone,_this.email,_this.company,_this.industry,_this.location,_this.source,_this.status,_this.score,_this.ownerId,_this.ownerName,_this.estimatedValuePaise,_this.nextFollowUpAt,_this.notes,_this.convertedDealId,_this.convertedAt,_this.dealTitle,_this.dealStatus,_this.createdAt]);
}

@override
String toString() {
  final _this = this as CrmLead;
  return 'CrmLead(id: ${_this.id}, name: ${_this.name}, reference: ${_this.reference}, phone: ${_this.phone}, email: ${_this.email}, company: ${_this.company}, industry: ${_this.industry}, location: ${_this.location}, source: ${_this.source}, status: ${_this.status}, score: ${_this.score}, ownerId: ${_this.ownerId}, ownerName: ${_this.ownerName}, estimatedValuePaise: ${_this.estimatedValuePaise}, nextFollowUpAt: ${_this.nextFollowUpAt}, notes: ${_this.notes}, convertedDealId: ${_this.convertedDealId}, convertedAt: ${_this.convertedAt}, dealTitle: ${_this.dealTitle}, dealStatus: ${_this.dealStatus}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $CrmLeadCopyWith<$Res>  {
  factory $CrmLeadCopyWith(CrmLead value, $Res Function(CrmLead) _then) = _$CrmLeadCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _stringFromJson) String id, String name,@JsonKey(fromJson: _nullableStringFromJson) String? reference,@JsonKey(fromJson: _nullableStringFromJson) String? phone,@JsonKey(fromJson: _nullableStringFromJson) String? email,@JsonKey(fromJson: _nullableStringFromJson) String? company,@JsonKey(fromJson: _nullableStringFromJson) String? industry,@JsonKey(fromJson: _nullableStringFromJson) String? location,@JsonKey(fromJson: _nullableStringFromJson) String? source, String status,@JsonKey(fromJson: asInt) int score,@JsonKey(name: 'owner_id', fromJson: _nullableStringFromJson) String? ownerId,@JsonKey(name: 'owner_name', fromJson: _nullableStringFromJson) String? ownerName,@JsonKey(name: 'estimated_value_paise', fromJson: _nullableIntFromJson) int? estimatedValuePaise,@JsonKey(name: 'next_follow_up_at', fromJson: _nullableStringFromJson) String? nextFollowUpAt,@JsonKey(fromJson: _nullableStringFromJson) String? notes,@JsonKey(name: 'converted_deal_id', fromJson: _nullableStringFromJson) String? convertedDealId,@JsonKey(name: 'converted_at', fromJson: _nullableStringFromJson) String? convertedAt,@JsonKey(name: 'deal_title', fromJson: _nullableStringFromJson) String? dealTitle,@JsonKey(name: 'deal_status', fromJson: _nullableStringFromJson) String? dealStatus,@JsonKey(name: 'created_at', fromJson: _nullableStringFromJson) String? createdAt
});




}
/// @nodoc
class _$CrmLeadCopyWithImpl<$Res>
    implements $CrmLeadCopyWith<$Res> {
  _$CrmLeadCopyWithImpl(this._self, this._then);

  final CrmLead _self;
  final $Res Function(CrmLead) _then;

/// Create a copy of CrmLead
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? reference = freezed,Object? phone = freezed,Object? email = freezed,Object? company = freezed,Object? industry = freezed,Object? location = freezed,Object? source = freezed,Object? status = null,Object? score = null,Object? ownerId = freezed,Object? ownerName = freezed,Object? estimatedValuePaise = freezed,Object? nextFollowUpAt = freezed,Object? notes = freezed,Object? convertedDealId = freezed,Object? convertedAt = freezed,Object? dealTitle = freezed,Object? dealStatus = freezed,Object? createdAt = freezed,}) {
  return _then(CrmLead(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,reference: freezed == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as String?,industry: freezed == industry ? _self.industry : industry // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,ownerId: freezed == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String?,ownerName: freezed == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String?,estimatedValuePaise: freezed == estimatedValuePaise ? _self.estimatedValuePaise : estimatedValuePaise // ignore: cast_nullable_to_non_nullable
as int?,nextFollowUpAt: freezed == nextFollowUpAt ? _self.nextFollowUpAt : nextFollowUpAt // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,convertedDealId: freezed == convertedDealId ? _self.convertedDealId : convertedDealId // ignore: cast_nullable_to_non_nullable
as String?,convertedAt: freezed == convertedAt ? _self.convertedAt : convertedAt // ignore: cast_nullable_to_non_nullable
as String?,dealTitle: freezed == dealTitle ? _self.dealTitle : dealTitle // ignore: cast_nullable_to_non_nullable
as String?,dealStatus: freezed == dealStatus ? _self.dealStatus : dealStatus // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CrmLead].
extension CrmLeadPatterns on CrmLead {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CrmLead value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CrmLead() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CrmLead value)  $default,){
final _that = this;
switch (_that) {
case _CrmLead():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CrmLead value)?  $default,){
final _that = this;
switch (_that) {
case _CrmLead() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _stringFromJson)  String id,  String name, @JsonKey(fromJson: _nullableStringFromJson)  String? reference, @JsonKey(fromJson: _nullableStringFromJson)  String? phone, @JsonKey(fromJson: _nullableStringFromJson)  String? email, @JsonKey(fromJson: _nullableStringFromJson)  String? company, @JsonKey(fromJson: _nullableStringFromJson)  String? industry, @JsonKey(fromJson: _nullableStringFromJson)  String? location, @JsonKey(fromJson: _nullableStringFromJson)  String? source,  String status, @JsonKey(fromJson: asInt)  int score, @JsonKey(name: 'owner_id', fromJson: _nullableStringFromJson)  String? ownerId, @JsonKey(name: 'owner_name', fromJson: _nullableStringFromJson)  String? ownerName, @JsonKey(name: 'estimated_value_paise', fromJson: _nullableIntFromJson)  int? estimatedValuePaise, @JsonKey(name: 'next_follow_up_at', fromJson: _nullableStringFromJson)  String? nextFollowUpAt, @JsonKey(fromJson: _nullableStringFromJson)  String? notes, @JsonKey(name: 'converted_deal_id', fromJson: _nullableStringFromJson)  String? convertedDealId, @JsonKey(name: 'converted_at', fromJson: _nullableStringFromJson)  String? convertedAt, @JsonKey(name: 'deal_title', fromJson: _nullableStringFromJson)  String? dealTitle, @JsonKey(name: 'deal_status', fromJson: _nullableStringFromJson)  String? dealStatus, @JsonKey(name: 'created_at', fromJson: _nullableStringFromJson)  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CrmLead() when $default != null:
return $default(_that.id,_that.name,_that.reference,_that.phone,_that.email,_that.company,_that.industry,_that.location,_that.source,_that.status,_that.score,_that.ownerId,_that.ownerName,_that.estimatedValuePaise,_that.nextFollowUpAt,_that.notes,_that.convertedDealId,_that.convertedAt,_that.dealTitle,_that.dealStatus,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _stringFromJson)  String id,  String name, @JsonKey(fromJson: _nullableStringFromJson)  String? reference, @JsonKey(fromJson: _nullableStringFromJson)  String? phone, @JsonKey(fromJson: _nullableStringFromJson)  String? email, @JsonKey(fromJson: _nullableStringFromJson)  String? company, @JsonKey(fromJson: _nullableStringFromJson)  String? industry, @JsonKey(fromJson: _nullableStringFromJson)  String? location, @JsonKey(fromJson: _nullableStringFromJson)  String? source,  String status, @JsonKey(fromJson: asInt)  int score, @JsonKey(name: 'owner_id', fromJson: _nullableStringFromJson)  String? ownerId, @JsonKey(name: 'owner_name', fromJson: _nullableStringFromJson)  String? ownerName, @JsonKey(name: 'estimated_value_paise', fromJson: _nullableIntFromJson)  int? estimatedValuePaise, @JsonKey(name: 'next_follow_up_at', fromJson: _nullableStringFromJson)  String? nextFollowUpAt, @JsonKey(fromJson: _nullableStringFromJson)  String? notes, @JsonKey(name: 'converted_deal_id', fromJson: _nullableStringFromJson)  String? convertedDealId, @JsonKey(name: 'converted_at', fromJson: _nullableStringFromJson)  String? convertedAt, @JsonKey(name: 'deal_title', fromJson: _nullableStringFromJson)  String? dealTitle, @JsonKey(name: 'deal_status', fromJson: _nullableStringFromJson)  String? dealStatus, @JsonKey(name: 'created_at', fromJson: _nullableStringFromJson)  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _CrmLead():
return $default(_that.id,_that.name,_that.reference,_that.phone,_that.email,_that.company,_that.industry,_that.location,_that.source,_that.status,_that.score,_that.ownerId,_that.ownerName,_that.estimatedValuePaise,_that.nextFollowUpAt,_that.notes,_that.convertedDealId,_that.convertedAt,_that.dealTitle,_that.dealStatus,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _stringFromJson)  String id,  String name, @JsonKey(fromJson: _nullableStringFromJson)  String? reference, @JsonKey(fromJson: _nullableStringFromJson)  String? phone, @JsonKey(fromJson: _nullableStringFromJson)  String? email, @JsonKey(fromJson: _nullableStringFromJson)  String? company, @JsonKey(fromJson: _nullableStringFromJson)  String? industry, @JsonKey(fromJson: _nullableStringFromJson)  String? location, @JsonKey(fromJson: _nullableStringFromJson)  String? source,  String status, @JsonKey(fromJson: asInt)  int score, @JsonKey(name: 'owner_id', fromJson: _nullableStringFromJson)  String? ownerId, @JsonKey(name: 'owner_name', fromJson: _nullableStringFromJson)  String? ownerName, @JsonKey(name: 'estimated_value_paise', fromJson: _nullableIntFromJson)  int? estimatedValuePaise, @JsonKey(name: 'next_follow_up_at', fromJson: _nullableStringFromJson)  String? nextFollowUpAt, @JsonKey(fromJson: _nullableStringFromJson)  String? notes, @JsonKey(name: 'converted_deal_id', fromJson: _nullableStringFromJson)  String? convertedDealId, @JsonKey(name: 'converted_at', fromJson: _nullableStringFromJson)  String? convertedAt, @JsonKey(name: 'deal_title', fromJson: _nullableStringFromJson)  String? dealTitle, @JsonKey(name: 'deal_status', fromJson: _nullableStringFromJson)  String? dealStatus, @JsonKey(name: 'created_at', fromJson: _nullableStringFromJson)  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _CrmLead() when $default != null:
return $default(_that.id,_that.name,_that.reference,_that.phone,_that.email,_that.company,_that.industry,_that.location,_that.source,_that.status,_that.score,_that.ownerId,_that.ownerName,_that.estimatedValuePaise,_that.nextFollowUpAt,_that.notes,_that.convertedDealId,_that.convertedAt,_that.dealTitle,_that.dealStatus,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CrmLead implements CrmLead {
  const _CrmLead({@JsonKey(fromJson: _stringFromJson) required this.id, this.name = 'Unnamed lead', @JsonKey(fromJson: _nullableStringFromJson) this.reference, @JsonKey(fromJson: _nullableStringFromJson) this.phone, @JsonKey(fromJson: _nullableStringFromJson) this.email, @JsonKey(fromJson: _nullableStringFromJson) this.company, @JsonKey(fromJson: _nullableStringFromJson) this.industry, @JsonKey(fromJson: _nullableStringFromJson) this.location, @JsonKey(fromJson: _nullableStringFromJson) this.source, this.status = 'new', @JsonKey(fromJson: asInt) this.score = 0, @JsonKey(name: 'owner_id', fromJson: _nullableStringFromJson) this.ownerId, @JsonKey(name: 'owner_name', fromJson: _nullableStringFromJson) this.ownerName, @JsonKey(name: 'estimated_value_paise', fromJson: _nullableIntFromJson) this.estimatedValuePaise, @JsonKey(name: 'next_follow_up_at', fromJson: _nullableStringFromJson) this.nextFollowUpAt, @JsonKey(fromJson: _nullableStringFromJson) this.notes, @JsonKey(name: 'converted_deal_id', fromJson: _nullableStringFromJson) this.convertedDealId, @JsonKey(name: 'converted_at', fromJson: _nullableStringFromJson) this.convertedAt, @JsonKey(name: 'deal_title', fromJson: _nullableStringFromJson) this.dealTitle, @JsonKey(name: 'deal_status', fromJson: _nullableStringFromJson) this.dealStatus, @JsonKey(name: 'created_at', fromJson: _nullableStringFromJson) this.createdAt});
  factory _CrmLead.fromJson(Map<String, dynamic> json) => _$CrmLeadFromJson(json);

@override@JsonKey(fromJson: _stringFromJson) final  String id;
@override@JsonKey() final  String name;
@override@JsonKey(fromJson: _nullableStringFromJson) final  String? reference;
@override@JsonKey(fromJson: _nullableStringFromJson) final  String? phone;
@override@JsonKey(fromJson: _nullableStringFromJson) final  String? email;
@override@JsonKey(fromJson: _nullableStringFromJson) final  String? company;
@override@JsonKey(fromJson: _nullableStringFromJson) final  String? industry;
@override@JsonKey(fromJson: _nullableStringFromJson) final  String? location;
@override@JsonKey(fromJson: _nullableStringFromJson) final  String? source;
@override@JsonKey() final  String status;
@override@JsonKey(fromJson: asInt) final  int score;
@override@JsonKey(name: 'owner_id', fromJson: _nullableStringFromJson) final  String? ownerId;
@override@JsonKey(name: 'owner_name', fromJson: _nullableStringFromJson) final  String? ownerName;
@override@JsonKey(name: 'estimated_value_paise', fromJson: _nullableIntFromJson) final  int? estimatedValuePaise;
@override@JsonKey(name: 'next_follow_up_at', fromJson: _nullableStringFromJson) final  String? nextFollowUpAt;
@override@JsonKey(fromJson: _nullableStringFromJson) final  String? notes;
@override@JsonKey(name: 'converted_deal_id', fromJson: _nullableStringFromJson) final  String? convertedDealId;
@override@JsonKey(name: 'converted_at', fromJson: _nullableStringFromJson) final  String? convertedAt;
@override@JsonKey(name: 'deal_title', fromJson: _nullableStringFromJson) final  String? dealTitle;
@override@JsonKey(name: 'deal_status', fromJson: _nullableStringFromJson) final  String? dealStatus;
@override@JsonKey(name: 'created_at', fromJson: _nullableStringFromJson) final  String? createdAt;

/// Create a copy of CrmLead
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CrmLeadCopyWith<_CrmLead> get copyWith => __$CrmLeadCopyWithImpl<_CrmLead>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CrmLeadToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CrmLead&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.company, company) || other.company == company)&&(identical(other.industry, industry) || other.industry == industry)&&(identical(other.location, location) || other.location == location)&&(identical(other.source, source) || other.source == source)&&(identical(other.status, status) || other.status == status)&&(identical(other.score, score) || other.score == score)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.ownerName, ownerName) || other.ownerName == ownerName)&&(identical(other.estimatedValuePaise, estimatedValuePaise) || other.estimatedValuePaise == estimatedValuePaise)&&(identical(other.nextFollowUpAt, nextFollowUpAt) || other.nextFollowUpAt == nextFollowUpAt)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.convertedDealId, convertedDealId) || other.convertedDealId == convertedDealId)&&(identical(other.convertedAt, convertedAt) || other.convertedAt == convertedAt)&&(identical(other.dealTitle, dealTitle) || other.dealTitle == dealTitle)&&(identical(other.dealStatus, dealStatus) || other.dealStatus == dealStatus)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,name,reference,phone,email,company,industry,location,source,status,score,ownerId,ownerName,estimatedValuePaise,nextFollowUpAt,notes,convertedDealId,convertedAt,dealTitle,dealStatus,createdAt]);
}

@override
String toString() {
    return 'CrmLead(id: $id, name: $name, reference: $reference, phone: $phone, email: $email, company: $company, industry: $industry, location: $location, source: $source, status: $status, score: $score, ownerId: $ownerId, ownerName: $ownerName, estimatedValuePaise: $estimatedValuePaise, nextFollowUpAt: $nextFollowUpAt, notes: $notes, convertedDealId: $convertedDealId, convertedAt: $convertedAt, dealTitle: $dealTitle, dealStatus: $dealStatus, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$CrmLeadCopyWith<$Res> implements $CrmLeadCopyWith<$Res> {
  factory _$CrmLeadCopyWith(_CrmLead value, $Res Function(_CrmLead) _then) = __$CrmLeadCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _stringFromJson) String id, String name,@JsonKey(fromJson: _nullableStringFromJson) String? reference,@JsonKey(fromJson: _nullableStringFromJson) String? phone,@JsonKey(fromJson: _nullableStringFromJson) String? email,@JsonKey(fromJson: _nullableStringFromJson) String? company,@JsonKey(fromJson: _nullableStringFromJson) String? industry,@JsonKey(fromJson: _nullableStringFromJson) String? location,@JsonKey(fromJson: _nullableStringFromJson) String? source, String status,@JsonKey(fromJson: asInt) int score,@JsonKey(name: 'owner_id', fromJson: _nullableStringFromJson) String? ownerId,@JsonKey(name: 'owner_name', fromJson: _nullableStringFromJson) String? ownerName,@JsonKey(name: 'estimated_value_paise', fromJson: _nullableIntFromJson) int? estimatedValuePaise,@JsonKey(name: 'next_follow_up_at', fromJson: _nullableStringFromJson) String? nextFollowUpAt,@JsonKey(fromJson: _nullableStringFromJson) String? notes,@JsonKey(name: 'converted_deal_id', fromJson: _nullableStringFromJson) String? convertedDealId,@JsonKey(name: 'converted_at', fromJson: _nullableStringFromJson) String? convertedAt,@JsonKey(name: 'deal_title', fromJson: _nullableStringFromJson) String? dealTitle,@JsonKey(name: 'deal_status', fromJson: _nullableStringFromJson) String? dealStatus,@JsonKey(name: 'created_at', fromJson: _nullableStringFromJson) String? createdAt
});




}
/// @nodoc
class __$CrmLeadCopyWithImpl<$Res>
    implements _$CrmLeadCopyWith<$Res> {
  __$CrmLeadCopyWithImpl(this._self, this._then);

  final _CrmLead _self;
  final $Res Function(_CrmLead) _then;

/// Create a copy of CrmLead
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? reference = freezed,Object? phone = freezed,Object? email = freezed,Object? company = freezed,Object? industry = freezed,Object? location = freezed,Object? source = freezed,Object? status = null,Object? score = null,Object? ownerId = freezed,Object? ownerName = freezed,Object? estimatedValuePaise = freezed,Object? nextFollowUpAt = freezed,Object? notes = freezed,Object? convertedDealId = freezed,Object? convertedAt = freezed,Object? dealTitle = freezed,Object? dealStatus = freezed,Object? createdAt = freezed,}) {
  return _then(_CrmLead(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,reference: freezed == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as String?,industry: freezed == industry ? _self.industry : industry // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,ownerId: freezed == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String?,ownerName: freezed == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String?,estimatedValuePaise: freezed == estimatedValuePaise ? _self.estimatedValuePaise : estimatedValuePaise // ignore: cast_nullable_to_non_nullable
as int?,nextFollowUpAt: freezed == nextFollowUpAt ? _self.nextFollowUpAt : nextFollowUpAt // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,convertedDealId: freezed == convertedDealId ? _self.convertedDealId : convertedDealId // ignore: cast_nullable_to_non_nullable
as String?,convertedAt: freezed == convertedAt ? _self.convertedAt : convertedAt // ignore: cast_nullable_to_non_nullable
as String?,dealTitle: freezed == dealTitle ? _self.dealTitle : dealTitle // ignore: cast_nullable_to_non_nullable
as String?,dealStatus: freezed == dealStatus ? _self.dealStatus : dealStatus // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CrmLeadsStats {

@JsonKey(fromJson: asInt) int get total;@JsonKey(name: 'created_this_month', fromJson: asInt) int get createdThisMonth;@JsonKey(name: 'converted_this_month', fromJson: asInt) int get convertedThisMonth;@JsonKey(fromJson: asInt) int get won;@JsonKey(fromJson: asInt) int get lost;@JsonKey(name: 'by_status', fromJson: _statusMapFromJson) Map<String, int> get byStatus;
/// Create a copy of CrmLeadsStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrmLeadsStatsCopyWith<CrmLeadsStats> get copyWith => _$CrmLeadsStatsCopyWithImpl<CrmLeadsStats>(this as CrmLeadsStats, _$identity);

  /// Serializes this CrmLeadsStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CrmLeadsStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CrmLeadsStats&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.createdThisMonth, _this.createdThisMonth) || other.createdThisMonth == _this.createdThisMonth)&&(identical(other.convertedThisMonth, _this.convertedThisMonth) || other.convertedThisMonth == _this.convertedThisMonth)&&(identical(other.won, _this.won) || other.won == _this.won)&&(identical(other.lost, _this.lost) || other.lost == _this.lost)&&const DeepCollectionEquality().equals(other.byStatus, _this.byStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CrmLeadsStats;
  return Object.hash(runtimeType,_this.total,_this.createdThisMonth,_this.convertedThisMonth,_this.won,_this.lost,const DeepCollectionEquality().hash(_this.byStatus));
}

@override
String toString() {
  final _this = this as CrmLeadsStats;
  return 'CrmLeadsStats(total: ${_this.total}, createdThisMonth: ${_this.createdThisMonth}, convertedThisMonth: ${_this.convertedThisMonth}, won: ${_this.won}, lost: ${_this.lost}, byStatus: ${_this.byStatus})';
}


}

/// @nodoc
abstract mixin class $CrmLeadsStatsCopyWith<$Res>  {
  factory $CrmLeadsStatsCopyWith(CrmLeadsStats value, $Res Function(CrmLeadsStats) _then) = _$CrmLeadsStatsCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: asInt) int total,@JsonKey(name: 'created_this_month', fromJson: asInt) int createdThisMonth,@JsonKey(name: 'converted_this_month', fromJson: asInt) int convertedThisMonth,@JsonKey(fromJson: asInt) int won,@JsonKey(fromJson: asInt) int lost,@JsonKey(name: 'by_status', fromJson: _statusMapFromJson) Map<String, int> byStatus
});




}
/// @nodoc
class _$CrmLeadsStatsCopyWithImpl<$Res>
    implements $CrmLeadsStatsCopyWith<$Res> {
  _$CrmLeadsStatsCopyWithImpl(this._self, this._then);

  final CrmLeadsStats _self;
  final $Res Function(CrmLeadsStats) _then;

/// Create a copy of CrmLeadsStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? total = null,Object? createdThisMonth = null,Object? convertedThisMonth = null,Object? won = null,Object? lost = null,Object? byStatus = null,}) {
  return _then(CrmLeadsStats(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,createdThisMonth: null == createdThisMonth ? _self.createdThisMonth : createdThisMonth // ignore: cast_nullable_to_non_nullable
as int,convertedThisMonth: null == convertedThisMonth ? _self.convertedThisMonth : convertedThisMonth // ignore: cast_nullable_to_non_nullable
as int,won: null == won ? _self.won : won // ignore: cast_nullable_to_non_nullable
as int,lost: null == lost ? _self.lost : lost // ignore: cast_nullable_to_non_nullable
as int,byStatus: null == byStatus ? _self.byStatus : byStatus // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}

}


/// Adds pattern-matching-related methods to [CrmLeadsStats].
extension CrmLeadsStatsPatterns on CrmLeadsStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CrmLeadsStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CrmLeadsStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CrmLeadsStats value)  $default,){
final _that = this;
switch (_that) {
case _CrmLeadsStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CrmLeadsStats value)?  $default,){
final _that = this;
switch (_that) {
case _CrmLeadsStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: asInt)  int total, @JsonKey(name: 'created_this_month', fromJson: asInt)  int createdThisMonth, @JsonKey(name: 'converted_this_month', fromJson: asInt)  int convertedThisMonth, @JsonKey(fromJson: asInt)  int won, @JsonKey(fromJson: asInt)  int lost, @JsonKey(name: 'by_status', fromJson: _statusMapFromJson)  Map<String, int> byStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CrmLeadsStats() when $default != null:
return $default(_that.total,_that.createdThisMonth,_that.convertedThisMonth,_that.won,_that.lost,_that.byStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: asInt)  int total, @JsonKey(name: 'created_this_month', fromJson: asInt)  int createdThisMonth, @JsonKey(name: 'converted_this_month', fromJson: asInt)  int convertedThisMonth, @JsonKey(fromJson: asInt)  int won, @JsonKey(fromJson: asInt)  int lost, @JsonKey(name: 'by_status', fromJson: _statusMapFromJson)  Map<String, int> byStatus)  $default,) {final _that = this;
switch (_that) {
case _CrmLeadsStats():
return $default(_that.total,_that.createdThisMonth,_that.convertedThisMonth,_that.won,_that.lost,_that.byStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: asInt)  int total, @JsonKey(name: 'created_this_month', fromJson: asInt)  int createdThisMonth, @JsonKey(name: 'converted_this_month', fromJson: asInt)  int convertedThisMonth, @JsonKey(fromJson: asInt)  int won, @JsonKey(fromJson: asInt)  int lost, @JsonKey(name: 'by_status', fromJson: _statusMapFromJson)  Map<String, int> byStatus)?  $default,) {final _that = this;
switch (_that) {
case _CrmLeadsStats() when $default != null:
return $default(_that.total,_that.createdThisMonth,_that.convertedThisMonth,_that.won,_that.lost,_that.byStatus);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CrmLeadsStats extends CrmLeadsStats {
  const _CrmLeadsStats({@JsonKey(fromJson: asInt) this.total = 0, @JsonKey(name: 'created_this_month', fromJson: asInt) this.createdThisMonth = 0, @JsonKey(name: 'converted_this_month', fromJson: asInt) this.convertedThisMonth = 0, @JsonKey(fromJson: asInt) this.won = 0, @JsonKey(fromJson: asInt) this.lost = 0, @JsonKey(name: 'by_status', fromJson: _statusMapFromJson)  Map<String, int> byStatus = const {}}): _byStatus = byStatus,super._();
  factory _CrmLeadsStats.fromJson(Map<String, dynamic> json) => _$CrmLeadsStatsFromJson(json);

@override@JsonKey(fromJson: asInt) final  int total;
@override@JsonKey(name: 'created_this_month', fromJson: asInt) final  int createdThisMonth;
@override@JsonKey(name: 'converted_this_month', fromJson: asInt) final  int convertedThisMonth;
@override@JsonKey(fromJson: asInt) final  int won;
@override@JsonKey(fromJson: asInt) final  int lost;
 final  Map<String, int> _byStatus;
@override@JsonKey(name: 'by_status', fromJson: _statusMapFromJson) Map<String, int> get byStatus {
  if (_byStatus is EqualUnmodifiableMapView) return _byStatus;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_byStatus);
}


/// Create a copy of CrmLeadsStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CrmLeadsStatsCopyWith<_CrmLeadsStats> get copyWith => __$CrmLeadsStatsCopyWithImpl<_CrmLeadsStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CrmLeadsStatsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CrmLeadsStats&&(identical(other.total, total) || other.total == total)&&(identical(other.createdThisMonth, createdThisMonth) || other.createdThisMonth == createdThisMonth)&&(identical(other.convertedThisMonth, convertedThisMonth) || other.convertedThisMonth == convertedThisMonth)&&(identical(other.won, won) || other.won == won)&&(identical(other.lost, lost) || other.lost == lost)&&const DeepCollectionEquality().equals(other.byStatus, _byStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,total,createdThisMonth,convertedThisMonth,won,lost,const DeepCollectionEquality().hash(_byStatus));
}

@override
String toString() {
    return 'CrmLeadsStats(total: $total, createdThisMonth: $createdThisMonth, convertedThisMonth: $convertedThisMonth, won: $won, lost: $lost, byStatus: $byStatus)';
}


}

/// @nodoc
abstract mixin class _$CrmLeadsStatsCopyWith<$Res> implements $CrmLeadsStatsCopyWith<$Res> {
  factory _$CrmLeadsStatsCopyWith(_CrmLeadsStats value, $Res Function(_CrmLeadsStats) _then) = __$CrmLeadsStatsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: asInt) int total,@JsonKey(name: 'created_this_month', fromJson: asInt) int createdThisMonth,@JsonKey(name: 'converted_this_month', fromJson: asInt) int convertedThisMonth,@JsonKey(fromJson: asInt) int won,@JsonKey(fromJson: asInt) int lost,@JsonKey(name: 'by_status', fromJson: _statusMapFromJson) Map<String, int> byStatus
});




}
/// @nodoc
class __$CrmLeadsStatsCopyWithImpl<$Res>
    implements _$CrmLeadsStatsCopyWith<$Res> {
  __$CrmLeadsStatsCopyWithImpl(this._self, this._then);

  final _CrmLeadsStats _self;
  final $Res Function(_CrmLeadsStats) _then;

/// Create a copy of CrmLeadsStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? total = null,Object? createdThisMonth = null,Object? convertedThisMonth = null,Object? won = null,Object? lost = null,Object? byStatus = null,}) {
  return _then(_CrmLeadsStats(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,createdThisMonth: null == createdThisMonth ? _self.createdThisMonth : createdThisMonth // ignore: cast_nullable_to_non_nullable
as int,convertedThisMonth: null == convertedThisMonth ? _self.convertedThisMonth : convertedThisMonth // ignore: cast_nullable_to_non_nullable
as int,won: null == won ? _self.won : won // ignore: cast_nullable_to_non_nullable
as int,lost: null == lost ? _self.lost : lost // ignore: cast_nullable_to_non_nullable
as int,byStatus: null == byStatus ? _self._byStatus : byStatus // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}


}

// dart format on
