// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'crm_dashboard_controller_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CrmDashboardControllerState {

 CrmPeriod get period; String? get pipelineId; String? get ownerId; List<CrmPipeline> get pipelines; List<CrmLeadOwnerOption> get owners; CrmDashboardData? get data; bool get isLoading; String? get errorMessage;
/// Create a copy of CrmDashboardControllerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrmDashboardControllerStateCopyWith<CrmDashboardControllerState> get copyWith => _$CrmDashboardControllerStateCopyWithImpl<CrmDashboardControllerState>(this as CrmDashboardControllerState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CrmDashboardControllerState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CrmDashboardControllerState&&(identical(other.period, _this.period) || other.period == _this.period)&&(identical(other.pipelineId, _this.pipelineId) || other.pipelineId == _this.pipelineId)&&(identical(other.ownerId, _this.ownerId) || other.ownerId == _this.ownerId)&&const DeepCollectionEquality().equals(other.pipelines, _this.pipelines)&&const DeepCollectionEquality().equals(other.owners, _this.owners)&&(identical(other.data, _this.data) || other.data == _this.data)&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as CrmDashboardControllerState;
  return Object.hash(runtimeType,_this.period,_this.pipelineId,_this.ownerId,const DeepCollectionEquality().hash(_this.pipelines),const DeepCollectionEquality().hash(_this.owners),_this.data,_this.isLoading,_this.errorMessage);
}

@override
String toString() {
  final _this = this as CrmDashboardControllerState;
  return 'CrmDashboardControllerState(period: ${_this.period}, pipelineId: ${_this.pipelineId}, ownerId: ${_this.ownerId}, pipelines: ${_this.pipelines}, owners: ${_this.owners}, data: ${_this.data}, isLoading: ${_this.isLoading}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $CrmDashboardControllerStateCopyWith<$Res>  {
  factory $CrmDashboardControllerStateCopyWith(CrmDashboardControllerState value, $Res Function(CrmDashboardControllerState) _then) = _$CrmDashboardControllerStateCopyWithImpl;
@useResult
$Res call({
 CrmPeriod period, String? pipelineId, String? ownerId, List<CrmPipeline> pipelines, List<CrmLeadOwnerOption> owners, CrmDashboardData? data, bool isLoading, String? errorMessage
});




}
/// @nodoc
class _$CrmDashboardControllerStateCopyWithImpl<$Res>
    implements $CrmDashboardControllerStateCopyWith<$Res> {
  _$CrmDashboardControllerStateCopyWithImpl(this._self, this._then);

  final CrmDashboardControllerState _self;
  final $Res Function(CrmDashboardControllerState) _then;

/// Create a copy of CrmDashboardControllerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? period = null,Object? pipelineId = freezed,Object? ownerId = freezed,Object? pipelines = null,Object? owners = null,Object? data = freezed,Object? isLoading = null,Object? errorMessage = freezed,}) {
  return _then(CrmDashboardControllerState(
period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as CrmPeriod,pipelineId: freezed == pipelineId ? _self.pipelineId : pipelineId // ignore: cast_nullable_to_non_nullable
as String?,ownerId: freezed == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String?,pipelines: null == pipelines ? _self.pipelines : pipelines // ignore: cast_nullable_to_non_nullable
as List<CrmPipeline>,owners: null == owners ? _self.owners : owners // ignore: cast_nullable_to_non_nullable
as List<CrmLeadOwnerOption>,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as CrmDashboardData?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CrmDashboardControllerState].
extension CrmDashboardControllerStatePatterns on CrmDashboardControllerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CrmDashboardControllerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CrmDashboardControllerState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CrmDashboardControllerState value)  $default,){
final _that = this;
switch (_that) {
case _CrmDashboardControllerState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CrmDashboardControllerState value)?  $default,){
final _that = this;
switch (_that) {
case _CrmDashboardControllerState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CrmPeriod period,  String? pipelineId,  String? ownerId,  List<CrmPipeline> pipelines,  List<CrmLeadOwnerOption> owners,  CrmDashboardData? data,  bool isLoading,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CrmDashboardControllerState() when $default != null:
return $default(_that.period,_that.pipelineId,_that.ownerId,_that.pipelines,_that.owners,_that.data,_that.isLoading,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CrmPeriod period,  String? pipelineId,  String? ownerId,  List<CrmPipeline> pipelines,  List<CrmLeadOwnerOption> owners,  CrmDashboardData? data,  bool isLoading,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _CrmDashboardControllerState():
return $default(_that.period,_that.pipelineId,_that.ownerId,_that.pipelines,_that.owners,_that.data,_that.isLoading,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CrmPeriod period,  String? pipelineId,  String? ownerId,  List<CrmPipeline> pipelines,  List<CrmLeadOwnerOption> owners,  CrmDashboardData? data,  bool isLoading,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _CrmDashboardControllerState() when $default != null:
return $default(_that.period,_that.pipelineId,_that.ownerId,_that.pipelines,_that.owners,_that.data,_that.isLoading,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _CrmDashboardControllerState extends CrmDashboardControllerState {
  const _CrmDashboardControllerState({this.period = CrmPeriod.thisMonth, this.pipelineId, this.ownerId,  List<CrmPipeline> pipelines = const [],  List<CrmLeadOwnerOption> owners = const [], this.data, this.isLoading = true, this.errorMessage}): _pipelines = pipelines,_owners = owners,super._();
  

@override@JsonKey() final  CrmPeriod period;
@override final  String? pipelineId;
@override final  String? ownerId;
 final  List<CrmPipeline> _pipelines;
@override@JsonKey() List<CrmPipeline> get pipelines {
  if (_pipelines is EqualUnmodifiableListView) return _pipelines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pipelines);
}

 final  List<CrmLeadOwnerOption> _owners;
@override@JsonKey() List<CrmLeadOwnerOption> get owners {
  if (_owners is EqualUnmodifiableListView) return _owners;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_owners);
}

@override final  CrmDashboardData? data;
@override@JsonKey() final  bool isLoading;
@override final  String? errorMessage;

/// Create a copy of CrmDashboardControllerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CrmDashboardControllerStateCopyWith<_CrmDashboardControllerState> get copyWith => __$CrmDashboardControllerStateCopyWithImpl<_CrmDashboardControllerState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CrmDashboardControllerState&&(identical(other.period, period) || other.period == period)&&(identical(other.pipelineId, pipelineId) || other.pipelineId == pipelineId)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&const DeepCollectionEquality().equals(other.pipelines, _pipelines)&&const DeepCollectionEquality().equals(other.owners, _owners)&&(identical(other.data, data) || other.data == data)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,period,pipelineId,ownerId,const DeepCollectionEquality().hash(_pipelines),const DeepCollectionEquality().hash(_owners),data,isLoading,errorMessage);
}

@override
String toString() {
    return 'CrmDashboardControllerState(period: $period, pipelineId: $pipelineId, ownerId: $ownerId, pipelines: $pipelines, owners: $owners, data: $data, isLoading: $isLoading, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$CrmDashboardControllerStateCopyWith<$Res> implements $CrmDashboardControllerStateCopyWith<$Res> {
  factory _$CrmDashboardControllerStateCopyWith(_CrmDashboardControllerState value, $Res Function(_CrmDashboardControllerState) _then) = __$CrmDashboardControllerStateCopyWithImpl;
@override @useResult
$Res call({
 CrmPeriod period, String? pipelineId, String? ownerId, List<CrmPipeline> pipelines, List<CrmLeadOwnerOption> owners, CrmDashboardData? data, bool isLoading, String? errorMessage
});




}
/// @nodoc
class __$CrmDashboardControllerStateCopyWithImpl<$Res>
    implements _$CrmDashboardControllerStateCopyWith<$Res> {
  __$CrmDashboardControllerStateCopyWithImpl(this._self, this._then);

  final _CrmDashboardControllerState _self;
  final $Res Function(_CrmDashboardControllerState) _then;

/// Create a copy of CrmDashboardControllerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? period = null,Object? pipelineId = freezed,Object? ownerId = freezed,Object? pipelines = null,Object? owners = null,Object? data = freezed,Object? isLoading = null,Object? errorMessage = freezed,}) {
  return _then(_CrmDashboardControllerState(
period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as CrmPeriod,pipelineId: freezed == pipelineId ? _self.pipelineId : pipelineId // ignore: cast_nullable_to_non_nullable
as String?,ownerId: freezed == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String?,pipelines: null == pipelines ? _self._pipelines : pipelines // ignore: cast_nullable_to_non_nullable
as List<CrmPipeline>,owners: null == owners ? _self._owners : owners // ignore: cast_nullable_to_non_nullable
as List<CrmLeadOwnerOption>,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as CrmDashboardData?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
