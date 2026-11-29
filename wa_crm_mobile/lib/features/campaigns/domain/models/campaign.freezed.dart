// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'campaign.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CampaignStats {

@JsonKey(fromJson: asInt) int get total;@JsonKey(fromJson: asInt) int get sent;@JsonKey(fromJson: asInt) int get delivered;@JsonKey(fromJson: asInt) int get read;@JsonKey(fromJson: asInt) int get failed;
/// Create a copy of CampaignStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CampaignStatsCopyWith<CampaignStats> get copyWith => _$CampaignStatsCopyWithImpl<CampaignStats>(this as CampaignStats, _$identity);

  /// Serializes this CampaignStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CampaignStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CampaignStats&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.sent, _this.sent) || other.sent == _this.sent)&&(identical(other.delivered, _this.delivered) || other.delivered == _this.delivered)&&(identical(other.read, _this.read) || other.read == _this.read)&&(identical(other.failed, _this.failed) || other.failed == _this.failed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CampaignStats;
  return Object.hash(runtimeType,_this.total,_this.sent,_this.delivered,_this.read,_this.failed);
}

@override
String toString() {
  final _this = this as CampaignStats;
  return 'CampaignStats(total: ${_this.total}, sent: ${_this.sent}, delivered: ${_this.delivered}, read: ${_this.read}, failed: ${_this.failed})';
}


}

/// @nodoc
abstract mixin class $CampaignStatsCopyWith<$Res>  {
  factory $CampaignStatsCopyWith(CampaignStats value, $Res Function(CampaignStats) _then) = _$CampaignStatsCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: asInt) int total,@JsonKey(fromJson: asInt) int sent,@JsonKey(fromJson: asInt) int delivered,@JsonKey(fromJson: asInt) int read,@JsonKey(fromJson: asInt) int failed
});




}
/// @nodoc
class _$CampaignStatsCopyWithImpl<$Res>
    implements $CampaignStatsCopyWith<$Res> {
  _$CampaignStatsCopyWithImpl(this._self, this._then);

  final CampaignStats _self;
  final $Res Function(CampaignStats) _then;

/// Create a copy of CampaignStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? total = null,Object? sent = null,Object? delivered = null,Object? read = null,Object? failed = null,}) {
  return _then(CampaignStats(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,sent: null == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as int,delivered: null == delivered ? _self.delivered : delivered // ignore: cast_nullable_to_non_nullable
as int,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as int,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CampaignStats].
extension CampaignStatsPatterns on CampaignStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CampaignStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CampaignStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CampaignStats value)  $default,){
final _that = this;
switch (_that) {
case _CampaignStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CampaignStats value)?  $default,){
final _that = this;
switch (_that) {
case _CampaignStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: asInt)  int total, @JsonKey(fromJson: asInt)  int sent, @JsonKey(fromJson: asInt)  int delivered, @JsonKey(fromJson: asInt)  int read, @JsonKey(fromJson: asInt)  int failed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CampaignStats() when $default != null:
return $default(_that.total,_that.sent,_that.delivered,_that.read,_that.failed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: asInt)  int total, @JsonKey(fromJson: asInt)  int sent, @JsonKey(fromJson: asInt)  int delivered, @JsonKey(fromJson: asInt)  int read, @JsonKey(fromJson: asInt)  int failed)  $default,) {final _that = this;
switch (_that) {
case _CampaignStats():
return $default(_that.total,_that.sent,_that.delivered,_that.read,_that.failed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: asInt)  int total, @JsonKey(fromJson: asInt)  int sent, @JsonKey(fromJson: asInt)  int delivered, @JsonKey(fromJson: asInt)  int read, @JsonKey(fromJson: asInt)  int failed)?  $default,) {final _that = this;
switch (_that) {
case _CampaignStats() when $default != null:
return $default(_that.total,_that.sent,_that.delivered,_that.read,_that.failed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CampaignStats implements CampaignStats {
  const _CampaignStats({@JsonKey(fromJson: asInt) this.total = 0, @JsonKey(fromJson: asInt) this.sent = 0, @JsonKey(fromJson: asInt) this.delivered = 0, @JsonKey(fromJson: asInt) this.read = 0, @JsonKey(fromJson: asInt) this.failed = 0});
  factory _CampaignStats.fromJson(Map<String, dynamic> json) => _$CampaignStatsFromJson(json);

@override@JsonKey(fromJson: asInt) final  int total;
@override@JsonKey(fromJson: asInt) final  int sent;
@override@JsonKey(fromJson: asInt) final  int delivered;
@override@JsonKey(fromJson: asInt) final  int read;
@override@JsonKey(fromJson: asInt) final  int failed;

/// Create a copy of CampaignStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CampaignStatsCopyWith<_CampaignStats> get copyWith => __$CampaignStatsCopyWithImpl<_CampaignStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CampaignStatsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CampaignStats&&(identical(other.total, total) || other.total == total)&&(identical(other.sent, sent) || other.sent == sent)&&(identical(other.delivered, delivered) || other.delivered == delivered)&&(identical(other.read, read) || other.read == read)&&(identical(other.failed, failed) || other.failed == failed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,total,sent,delivered,read,failed);
}

@override
String toString() {
    return 'CampaignStats(total: $total, sent: $sent, delivered: $delivered, read: $read, failed: $failed)';
}


}

/// @nodoc
abstract mixin class _$CampaignStatsCopyWith<$Res> implements $CampaignStatsCopyWith<$Res> {
  factory _$CampaignStatsCopyWith(_CampaignStats value, $Res Function(_CampaignStats) _then) = __$CampaignStatsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: asInt) int total,@JsonKey(fromJson: asInt) int sent,@JsonKey(fromJson: asInt) int delivered,@JsonKey(fromJson: asInt) int read,@JsonKey(fromJson: asInt) int failed
});




}
/// @nodoc
class __$CampaignStatsCopyWithImpl<$Res>
    implements _$CampaignStatsCopyWith<$Res> {
  __$CampaignStatsCopyWithImpl(this._self, this._then);

  final _CampaignStats _self;
  final $Res Function(_CampaignStats) _then;

/// Create a copy of CampaignStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? total = null,Object? sent = null,Object? delivered = null,Object? read = null,Object? failed = null,}) {
  return _then(_CampaignStats(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,sent: null == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as int,delivered: null == delivered ? _self.delivered : delivered // ignore: cast_nullable_to_non_nullable
as int,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as int,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$Campaign {

@JsonKey(fromJson: asInt) int get id; String get name; String get status;@JsonKey(name: 'template_id', fromJson: asIntOrNull) int? get templateId;@JsonKey(name: 'template_name') String? get templateName;@JsonKey(name: 'contact_list_id', fromJson: asIntOrNull) int? get contactListId;@JsonKey(name: 'contact_list_name') String? get contactListName;@JsonKey(name: 'channel_account_id', fromJson: asIntOrNull) int? get channelAccountId;@JsonKey(name: 'scheduled_at') String? get scheduledAt;@JsonKey(name: 'created_at') String? get createdAt;@JsonKey(name: 'stats') CampaignStats? get stats;
/// Create a copy of Campaign
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CampaignCopyWith<Campaign> get copyWith => _$CampaignCopyWithImpl<Campaign>(this as Campaign, _$identity);

  /// Serializes this Campaign to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Campaign;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Campaign&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.templateId, _this.templateId) || other.templateId == _this.templateId)&&(identical(other.templateName, _this.templateName) || other.templateName == _this.templateName)&&(identical(other.contactListId, _this.contactListId) || other.contactListId == _this.contactListId)&&(identical(other.contactListName, _this.contactListName) || other.contactListName == _this.contactListName)&&(identical(other.channelAccountId, _this.channelAccountId) || other.channelAccountId == _this.channelAccountId)&&(identical(other.scheduledAt, _this.scheduledAt) || other.scheduledAt == _this.scheduledAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.stats, _this.stats) || other.stats == _this.stats));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Campaign;
  return Object.hash(runtimeType,_this.id,_this.name,_this.status,_this.templateId,_this.templateName,_this.contactListId,_this.contactListName,_this.channelAccountId,_this.scheduledAt,_this.createdAt,_this.stats);
}

@override
String toString() {
  final _this = this as Campaign;
  return 'Campaign(id: ${_this.id}, name: ${_this.name}, status: ${_this.status}, templateId: ${_this.templateId}, templateName: ${_this.templateName}, contactListId: ${_this.contactListId}, contactListName: ${_this.contactListName}, channelAccountId: ${_this.channelAccountId}, scheduledAt: ${_this.scheduledAt}, createdAt: ${_this.createdAt}, stats: ${_this.stats})';
}


}

/// @nodoc
abstract mixin class $CampaignCopyWith<$Res>  {
  factory $CampaignCopyWith(Campaign value, $Res Function(Campaign) _then) = _$CampaignCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: asInt) int id, String name, String status,@JsonKey(name: 'template_id', fromJson: asIntOrNull) int? templateId,@JsonKey(name: 'template_name') String? templateName,@JsonKey(name: 'contact_list_id', fromJson: asIntOrNull) int? contactListId,@JsonKey(name: 'contact_list_name') String? contactListName,@JsonKey(name: 'channel_account_id', fromJson: asIntOrNull) int? channelAccountId,@JsonKey(name: 'scheduled_at') String? scheduledAt,@JsonKey(name: 'created_at') String? createdAt,@JsonKey(name: 'stats') CampaignStats? stats
});


$CampaignStatsCopyWith<$Res>? get stats;

}
/// @nodoc
class _$CampaignCopyWithImpl<$Res>
    implements $CampaignCopyWith<$Res> {
  _$CampaignCopyWithImpl(this._self, this._then);

  final Campaign _self;
  final $Res Function(Campaign) _then;

/// Create a copy of Campaign
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? status = null,Object? templateId = freezed,Object? templateName = freezed,Object? contactListId = freezed,Object? contactListName = freezed,Object? channelAccountId = freezed,Object? scheduledAt = freezed,Object? createdAt = freezed,Object? stats = freezed,}) {
  return _then(Campaign(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,templateId: freezed == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as int?,templateName: freezed == templateName ? _self.templateName : templateName // ignore: cast_nullable_to_non_nullable
as String?,contactListId: freezed == contactListId ? _self.contactListId : contactListId // ignore: cast_nullable_to_non_nullable
as int?,contactListName: freezed == contactListName ? _self.contactListName : contactListName // ignore: cast_nullable_to_non_nullable
as String?,channelAccountId: freezed == channelAccountId ? _self.channelAccountId : channelAccountId // ignore: cast_nullable_to_non_nullable
as int?,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,stats: freezed == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as CampaignStats?,
  ));
}
/// Create a copy of Campaign
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CampaignStatsCopyWith<$Res>? get stats {
    if (_self.stats == null) {
    return null;
  }

  return $CampaignStatsCopyWith<$Res>(_self.stats!, (value) {
    return _then(_self.copyWith(stats: value));
  });
}
}


/// Adds pattern-matching-related methods to [Campaign].
extension CampaignPatterns on Campaign {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Campaign value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Campaign() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Campaign value)  $default,){
final _that = this;
switch (_that) {
case _Campaign():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Campaign value)?  $default,){
final _that = this;
switch (_that) {
case _Campaign() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: asInt)  int id,  String name,  String status, @JsonKey(name: 'template_id', fromJson: asIntOrNull)  int? templateId, @JsonKey(name: 'template_name')  String? templateName, @JsonKey(name: 'contact_list_id', fromJson: asIntOrNull)  int? contactListId, @JsonKey(name: 'contact_list_name')  String? contactListName, @JsonKey(name: 'channel_account_id', fromJson: asIntOrNull)  int? channelAccountId, @JsonKey(name: 'scheduled_at')  String? scheduledAt, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'stats')  CampaignStats? stats)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Campaign() when $default != null:
return $default(_that.id,_that.name,_that.status,_that.templateId,_that.templateName,_that.contactListId,_that.contactListName,_that.channelAccountId,_that.scheduledAt,_that.createdAt,_that.stats);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: asInt)  int id,  String name,  String status, @JsonKey(name: 'template_id', fromJson: asIntOrNull)  int? templateId, @JsonKey(name: 'template_name')  String? templateName, @JsonKey(name: 'contact_list_id', fromJson: asIntOrNull)  int? contactListId, @JsonKey(name: 'contact_list_name')  String? contactListName, @JsonKey(name: 'channel_account_id', fromJson: asIntOrNull)  int? channelAccountId, @JsonKey(name: 'scheduled_at')  String? scheduledAt, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'stats')  CampaignStats? stats)  $default,) {final _that = this;
switch (_that) {
case _Campaign():
return $default(_that.id,_that.name,_that.status,_that.templateId,_that.templateName,_that.contactListId,_that.contactListName,_that.channelAccountId,_that.scheduledAt,_that.createdAt,_that.stats);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: asInt)  int id,  String name,  String status, @JsonKey(name: 'template_id', fromJson: asIntOrNull)  int? templateId, @JsonKey(name: 'template_name')  String? templateName, @JsonKey(name: 'contact_list_id', fromJson: asIntOrNull)  int? contactListId, @JsonKey(name: 'contact_list_name')  String? contactListName, @JsonKey(name: 'channel_account_id', fromJson: asIntOrNull)  int? channelAccountId, @JsonKey(name: 'scheduled_at')  String? scheduledAt, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'stats')  CampaignStats? stats)?  $default,) {final _that = this;
switch (_that) {
case _Campaign() when $default != null:
return $default(_that.id,_that.name,_that.status,_that.templateId,_that.templateName,_that.contactListId,_that.contactListName,_that.channelAccountId,_that.scheduledAt,_that.createdAt,_that.stats);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Campaign extends Campaign {
  const _Campaign({@JsonKey(fromJson: asInt) required this.id, required this.name, this.status = 'draft', @JsonKey(name: 'template_id', fromJson: asIntOrNull) this.templateId, @JsonKey(name: 'template_name') this.templateName, @JsonKey(name: 'contact_list_id', fromJson: asIntOrNull) this.contactListId, @JsonKey(name: 'contact_list_name') this.contactListName, @JsonKey(name: 'channel_account_id', fromJson: asIntOrNull) this.channelAccountId, @JsonKey(name: 'scheduled_at') this.scheduledAt, @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'stats') this.stats}): super._();
  factory _Campaign.fromJson(Map<String, dynamic> json) => _$CampaignFromJson(json);

@override@JsonKey(fromJson: asInt) final  int id;
@override final  String name;
@override@JsonKey() final  String status;
@override@JsonKey(name: 'template_id', fromJson: asIntOrNull) final  int? templateId;
@override@JsonKey(name: 'template_name') final  String? templateName;
@override@JsonKey(name: 'contact_list_id', fromJson: asIntOrNull) final  int? contactListId;
@override@JsonKey(name: 'contact_list_name') final  String? contactListName;
@override@JsonKey(name: 'channel_account_id', fromJson: asIntOrNull) final  int? channelAccountId;
@override@JsonKey(name: 'scheduled_at') final  String? scheduledAt;
@override@JsonKey(name: 'created_at') final  String? createdAt;
@override@JsonKey(name: 'stats') final  CampaignStats? stats;

/// Create a copy of Campaign
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CampaignCopyWith<_Campaign> get copyWith => __$CampaignCopyWithImpl<_Campaign>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CampaignToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Campaign&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.status, status) || other.status == status)&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.templateName, templateName) || other.templateName == templateName)&&(identical(other.contactListId, contactListId) || other.contactListId == contactListId)&&(identical(other.contactListName, contactListName) || other.contactListName == contactListName)&&(identical(other.channelAccountId, channelAccountId) || other.channelAccountId == channelAccountId)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.stats, stats) || other.stats == stats));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,status,templateId,templateName,contactListId,contactListName,channelAccountId,scheduledAt,createdAt,stats);
}

@override
String toString() {
    return 'Campaign(id: $id, name: $name, status: $status, templateId: $templateId, templateName: $templateName, contactListId: $contactListId, contactListName: $contactListName, channelAccountId: $channelAccountId, scheduledAt: $scheduledAt, createdAt: $createdAt, stats: $stats)';
}


}

/// @nodoc
abstract mixin class _$CampaignCopyWith<$Res> implements $CampaignCopyWith<$Res> {
  factory _$CampaignCopyWith(_Campaign value, $Res Function(_Campaign) _then) = __$CampaignCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: asInt) int id, String name, String status,@JsonKey(name: 'template_id', fromJson: asIntOrNull) int? templateId,@JsonKey(name: 'template_name') String? templateName,@JsonKey(name: 'contact_list_id', fromJson: asIntOrNull) int? contactListId,@JsonKey(name: 'contact_list_name') String? contactListName,@JsonKey(name: 'channel_account_id', fromJson: asIntOrNull) int? channelAccountId,@JsonKey(name: 'scheduled_at') String? scheduledAt,@JsonKey(name: 'created_at') String? createdAt,@JsonKey(name: 'stats') CampaignStats? stats
});


@override $CampaignStatsCopyWith<$Res>? get stats;

}
/// @nodoc
class __$CampaignCopyWithImpl<$Res>
    implements _$CampaignCopyWith<$Res> {
  __$CampaignCopyWithImpl(this._self, this._then);

  final _Campaign _self;
  final $Res Function(_Campaign) _then;

/// Create a copy of Campaign
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? status = null,Object? templateId = freezed,Object? templateName = freezed,Object? contactListId = freezed,Object? contactListName = freezed,Object? channelAccountId = freezed,Object? scheduledAt = freezed,Object? createdAt = freezed,Object? stats = freezed,}) {
  return _then(_Campaign(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,templateId: freezed == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as int?,templateName: freezed == templateName ? _self.templateName : templateName // ignore: cast_nullable_to_non_nullable
as String?,contactListId: freezed == contactListId ? _self.contactListId : contactListId // ignore: cast_nullable_to_non_nullable
as int?,contactListName: freezed == contactListName ? _self.contactListName : contactListName // ignore: cast_nullable_to_non_nullable
as String?,channelAccountId: freezed == channelAccountId ? _self.channelAccountId : channelAccountId // ignore: cast_nullable_to_non_nullable
as int?,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,stats: freezed == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as CampaignStats?,
  ));
}

/// Create a copy of Campaign
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CampaignStatsCopyWith<$Res>? get stats {
    if (_self.stats == null) {
    return null;
  }

  return $CampaignStatsCopyWith<$Res>(_self.stats!, (value) {
    return _then(_self.copyWith(stats: value));
  });
}
}


/// @nodoc
mixin _$CampaignRecipient {

@JsonKey(fromJson: asInt) int get id;@JsonKey(name: 'contact_id', fromJson: asIntOrNull) int? get contactId;@JsonKey(name: 'contact_name') String? get contactName; String get phone; String get status;@JsonKey(name: 'error_message') String? get errorMessage;@JsonKey(name: 'sent_at') String? get sentAt;@JsonKey(name: 'delivered_at') String? get deliveredAt;@JsonKey(name: 'read_at') String? get readAt;
/// Create a copy of CampaignRecipient
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CampaignRecipientCopyWith<CampaignRecipient> get copyWith => _$CampaignRecipientCopyWithImpl<CampaignRecipient>(this as CampaignRecipient, _$identity);

  /// Serializes this CampaignRecipient to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CampaignRecipient;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CampaignRecipient&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.contactId, _this.contactId) || other.contactId == _this.contactId)&&(identical(other.contactName, _this.contactName) || other.contactName == _this.contactName)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage)&&(identical(other.sentAt, _this.sentAt) || other.sentAt == _this.sentAt)&&(identical(other.deliveredAt, _this.deliveredAt) || other.deliveredAt == _this.deliveredAt)&&(identical(other.readAt, _this.readAt) || other.readAt == _this.readAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CampaignRecipient;
  return Object.hash(runtimeType,_this.id,_this.contactId,_this.contactName,_this.phone,_this.status,_this.errorMessage,_this.sentAt,_this.deliveredAt,_this.readAt);
}

@override
String toString() {
  final _this = this as CampaignRecipient;
  return 'CampaignRecipient(id: ${_this.id}, contactId: ${_this.contactId}, contactName: ${_this.contactName}, phone: ${_this.phone}, status: ${_this.status}, errorMessage: ${_this.errorMessage}, sentAt: ${_this.sentAt}, deliveredAt: ${_this.deliveredAt}, readAt: ${_this.readAt})';
}


}

/// @nodoc
abstract mixin class $CampaignRecipientCopyWith<$Res>  {
  factory $CampaignRecipientCopyWith(CampaignRecipient value, $Res Function(CampaignRecipient) _then) = _$CampaignRecipientCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: asInt) int id,@JsonKey(name: 'contact_id', fromJson: asIntOrNull) int? contactId,@JsonKey(name: 'contact_name') String? contactName, String phone, String status,@JsonKey(name: 'error_message') String? errorMessage,@JsonKey(name: 'sent_at') String? sentAt,@JsonKey(name: 'delivered_at') String? deliveredAt,@JsonKey(name: 'read_at') String? readAt
});




}
/// @nodoc
class _$CampaignRecipientCopyWithImpl<$Res>
    implements $CampaignRecipientCopyWith<$Res> {
  _$CampaignRecipientCopyWithImpl(this._self, this._then);

  final CampaignRecipient _self;
  final $Res Function(CampaignRecipient) _then;

/// Create a copy of CampaignRecipient
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? contactId = freezed,Object? contactName = freezed,Object? phone = null,Object? status = null,Object? errorMessage = freezed,Object? sentAt = freezed,Object? deliveredAt = freezed,Object? readAt = freezed,}) {
  return _then(CampaignRecipient(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,contactId: freezed == contactId ? _self.contactId : contactId // ignore: cast_nullable_to_non_nullable
as int?,contactName: freezed == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String?,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,sentAt: freezed == sentAt ? _self.sentAt : sentAt // ignore: cast_nullable_to_non_nullable
as String?,deliveredAt: freezed == deliveredAt ? _self.deliveredAt : deliveredAt // ignore: cast_nullable_to_non_nullable
as String?,readAt: freezed == readAt ? _self.readAt : readAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CampaignRecipient].
extension CampaignRecipientPatterns on CampaignRecipient {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CampaignRecipient value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CampaignRecipient() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CampaignRecipient value)  $default,){
final _that = this;
switch (_that) {
case _CampaignRecipient():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CampaignRecipient value)?  $default,){
final _that = this;
switch (_that) {
case _CampaignRecipient() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: asInt)  int id, @JsonKey(name: 'contact_id', fromJson: asIntOrNull)  int? contactId, @JsonKey(name: 'contact_name')  String? contactName,  String phone,  String status, @JsonKey(name: 'error_message')  String? errorMessage, @JsonKey(name: 'sent_at')  String? sentAt, @JsonKey(name: 'delivered_at')  String? deliveredAt, @JsonKey(name: 'read_at')  String? readAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CampaignRecipient() when $default != null:
return $default(_that.id,_that.contactId,_that.contactName,_that.phone,_that.status,_that.errorMessage,_that.sentAt,_that.deliveredAt,_that.readAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: asInt)  int id, @JsonKey(name: 'contact_id', fromJson: asIntOrNull)  int? contactId, @JsonKey(name: 'contact_name')  String? contactName,  String phone,  String status, @JsonKey(name: 'error_message')  String? errorMessage, @JsonKey(name: 'sent_at')  String? sentAt, @JsonKey(name: 'delivered_at')  String? deliveredAt, @JsonKey(name: 'read_at')  String? readAt)  $default,) {final _that = this;
switch (_that) {
case _CampaignRecipient():
return $default(_that.id,_that.contactId,_that.contactName,_that.phone,_that.status,_that.errorMessage,_that.sentAt,_that.deliveredAt,_that.readAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: asInt)  int id, @JsonKey(name: 'contact_id', fromJson: asIntOrNull)  int? contactId, @JsonKey(name: 'contact_name')  String? contactName,  String phone,  String status, @JsonKey(name: 'error_message')  String? errorMessage, @JsonKey(name: 'sent_at')  String? sentAt, @JsonKey(name: 'delivered_at')  String? deliveredAt, @JsonKey(name: 'read_at')  String? readAt)?  $default,) {final _that = this;
switch (_that) {
case _CampaignRecipient() when $default != null:
return $default(_that.id,_that.contactId,_that.contactName,_that.phone,_that.status,_that.errorMessage,_that.sentAt,_that.deliveredAt,_that.readAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CampaignRecipient implements CampaignRecipient {
  const _CampaignRecipient({@JsonKey(fromJson: asInt) required this.id, @JsonKey(name: 'contact_id', fromJson: asIntOrNull) this.contactId, @JsonKey(name: 'contact_name') this.contactName, required this.phone, this.status = 'pending', @JsonKey(name: 'error_message') this.errorMessage, @JsonKey(name: 'sent_at') this.sentAt, @JsonKey(name: 'delivered_at') this.deliveredAt, @JsonKey(name: 'read_at') this.readAt});
  factory _CampaignRecipient.fromJson(Map<String, dynamic> json) => _$CampaignRecipientFromJson(json);

@override@JsonKey(fromJson: asInt) final  int id;
@override@JsonKey(name: 'contact_id', fromJson: asIntOrNull) final  int? contactId;
@override@JsonKey(name: 'contact_name') final  String? contactName;
@override final  String phone;
@override@JsonKey() final  String status;
@override@JsonKey(name: 'error_message') final  String? errorMessage;
@override@JsonKey(name: 'sent_at') final  String? sentAt;
@override@JsonKey(name: 'delivered_at') final  String? deliveredAt;
@override@JsonKey(name: 'read_at') final  String? readAt;

/// Create a copy of CampaignRecipient
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CampaignRecipientCopyWith<_CampaignRecipient> get copyWith => __$CampaignRecipientCopyWithImpl<_CampaignRecipient>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CampaignRecipientToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CampaignRecipient&&(identical(other.id, id) || other.id == id)&&(identical(other.contactId, contactId) || other.contactId == contactId)&&(identical(other.contactName, contactName) || other.contactName == contactName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.sentAt, sentAt) || other.sentAt == sentAt)&&(identical(other.deliveredAt, deliveredAt) || other.deliveredAt == deliveredAt)&&(identical(other.readAt, readAt) || other.readAt == readAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,contactId,contactName,phone,status,errorMessage,sentAt,deliveredAt,readAt);
}

@override
String toString() {
    return 'CampaignRecipient(id: $id, contactId: $contactId, contactName: $contactName, phone: $phone, status: $status, errorMessage: $errorMessage, sentAt: $sentAt, deliveredAt: $deliveredAt, readAt: $readAt)';
}


}

/// @nodoc
abstract mixin class _$CampaignRecipientCopyWith<$Res> implements $CampaignRecipientCopyWith<$Res> {
  factory _$CampaignRecipientCopyWith(_CampaignRecipient value, $Res Function(_CampaignRecipient) _then) = __$CampaignRecipientCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: asInt) int id,@JsonKey(name: 'contact_id', fromJson: asIntOrNull) int? contactId,@JsonKey(name: 'contact_name') String? contactName, String phone, String status,@JsonKey(name: 'error_message') String? errorMessage,@JsonKey(name: 'sent_at') String? sentAt,@JsonKey(name: 'delivered_at') String? deliveredAt,@JsonKey(name: 'read_at') String? readAt
});




}
/// @nodoc
class __$CampaignRecipientCopyWithImpl<$Res>
    implements _$CampaignRecipientCopyWith<$Res> {
  __$CampaignRecipientCopyWithImpl(this._self, this._then);

  final _CampaignRecipient _self;
  final $Res Function(_CampaignRecipient) _then;

/// Create a copy of CampaignRecipient
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? contactId = freezed,Object? contactName = freezed,Object? phone = null,Object? status = null,Object? errorMessage = freezed,Object? sentAt = freezed,Object? deliveredAt = freezed,Object? readAt = freezed,}) {
  return _then(_CampaignRecipient(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,contactId: freezed == contactId ? _self.contactId : contactId // ignore: cast_nullable_to_non_nullable
as int?,contactName: freezed == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String?,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,sentAt: freezed == sentAt ? _self.sentAt : sentAt // ignore: cast_nullable_to_non_nullable
as String?,deliveredAt: freezed == deliveredAt ? _self.deliveredAt : deliveredAt // ignore: cast_nullable_to_non_nullable
as String?,readAt: freezed == readAt ? _self.readAt : readAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CampaignsPagedResponse {

 List<Campaign> get data; ChatPagination? get pagination;
/// Create a copy of CampaignsPagedResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CampaignsPagedResponseCopyWith<CampaignsPagedResponse> get copyWith => _$CampaignsPagedResponseCopyWithImpl<CampaignsPagedResponse>(this as CampaignsPagedResponse, _$identity);

  /// Serializes this CampaignsPagedResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CampaignsPagedResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CampaignsPagedResponse&&const DeepCollectionEquality().equals(other.data, _this.data)&&(identical(other.pagination, _this.pagination) || other.pagination == _this.pagination));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CampaignsPagedResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.data),_this.pagination);
}

@override
String toString() {
  final _this = this as CampaignsPagedResponse;
  return 'CampaignsPagedResponse(data: ${_this.data}, pagination: ${_this.pagination})';
}


}

/// @nodoc
abstract mixin class $CampaignsPagedResponseCopyWith<$Res>  {
  factory $CampaignsPagedResponseCopyWith(CampaignsPagedResponse value, $Res Function(CampaignsPagedResponse) _then) = _$CampaignsPagedResponseCopyWithImpl;
@useResult
$Res call({
 List<Campaign> data, ChatPagination? pagination
});


$ChatPaginationCopyWith<$Res>? get pagination;

}
/// @nodoc
class _$CampaignsPagedResponseCopyWithImpl<$Res>
    implements $CampaignsPagedResponseCopyWith<$Res> {
  _$CampaignsPagedResponseCopyWithImpl(this._self, this._then);

  final CampaignsPagedResponse _self;
  final $Res Function(CampaignsPagedResponse) _then;

/// Create a copy of CampaignsPagedResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,Object? pagination = freezed,}) {
  return _then(CampaignsPagedResponse(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<Campaign>,pagination: freezed == pagination ? _self.pagination : pagination // ignore: cast_nullable_to_non_nullable
as ChatPagination?,
  ));
}
/// Create a copy of CampaignsPagedResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChatPaginationCopyWith<$Res>? get pagination {
    if (_self.pagination == null) {
    return null;
  }

  return $ChatPaginationCopyWith<$Res>(_self.pagination!, (value) {
    return _then(_self.copyWith(pagination: value));
  });
}
}


/// Adds pattern-matching-related methods to [CampaignsPagedResponse].
extension CampaignsPagedResponsePatterns on CampaignsPagedResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CampaignsPagedResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CampaignsPagedResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CampaignsPagedResponse value)  $default,){
final _that = this;
switch (_that) {
case _CampaignsPagedResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CampaignsPagedResponse value)?  $default,){
final _that = this;
switch (_that) {
case _CampaignsPagedResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Campaign> data,  ChatPagination? pagination)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CampaignsPagedResponse() when $default != null:
return $default(_that.data,_that.pagination);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Campaign> data,  ChatPagination? pagination)  $default,) {final _that = this;
switch (_that) {
case _CampaignsPagedResponse():
return $default(_that.data,_that.pagination);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Campaign> data,  ChatPagination? pagination)?  $default,) {final _that = this;
switch (_that) {
case _CampaignsPagedResponse() when $default != null:
return $default(_that.data,_that.pagination);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CampaignsPagedResponse implements CampaignsPagedResponse {
  const _CampaignsPagedResponse({ List<Campaign> data = const [], this.pagination}): _data = data;
  factory _CampaignsPagedResponse.fromJson(Map<String, dynamic> json) => _$CampaignsPagedResponseFromJson(json);

 final  List<Campaign> _data;
@override@JsonKey() List<Campaign> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}

@override final  ChatPagination? pagination;

/// Create a copy of CampaignsPagedResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CampaignsPagedResponseCopyWith<_CampaignsPagedResponse> get copyWith => __$CampaignsPagedResponseCopyWithImpl<_CampaignsPagedResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CampaignsPagedResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CampaignsPagedResponse&&const DeepCollectionEquality().equals(other.data, _data)&&(identical(other.pagination, pagination) || other.pagination == pagination));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_data),pagination);
}

@override
String toString() {
    return 'CampaignsPagedResponse(data: $data, pagination: $pagination)';
}


}

/// @nodoc
abstract mixin class _$CampaignsPagedResponseCopyWith<$Res> implements $CampaignsPagedResponseCopyWith<$Res> {
  factory _$CampaignsPagedResponseCopyWith(_CampaignsPagedResponse value, $Res Function(_CampaignsPagedResponse) _then) = __$CampaignsPagedResponseCopyWithImpl;
@override @useResult
$Res call({
 List<Campaign> data, ChatPagination? pagination
});


@override $ChatPaginationCopyWith<$Res>? get pagination;

}
/// @nodoc
class __$CampaignsPagedResponseCopyWithImpl<$Res>
    implements _$CampaignsPagedResponseCopyWith<$Res> {
  __$CampaignsPagedResponseCopyWithImpl(this._self, this._then);

  final _CampaignsPagedResponse _self;
  final $Res Function(_CampaignsPagedResponse) _then;

/// Create a copy of CampaignsPagedResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,Object? pagination = freezed,}) {
  return _then(_CampaignsPagedResponse(
data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<Campaign>,pagination: freezed == pagination ? _self.pagination : pagination // ignore: cast_nullable_to_non_nullable
as ChatPagination?,
  ));
}

/// Create a copy of CampaignsPagedResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChatPaginationCopyWith<$Res>? get pagination {
    if (_self.pagination == null) {
    return null;
  }

  return $ChatPaginationCopyWith<$Res>(_self.pagination!, (value) {
    return _then(_self.copyWith(pagination: value));
  });
}
}

// dart format on
