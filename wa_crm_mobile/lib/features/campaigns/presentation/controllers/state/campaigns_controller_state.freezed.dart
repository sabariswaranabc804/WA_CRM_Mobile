// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'campaigns_controller_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CampaignsControllerState {

 List<Campaign> get campaigns; bool get isLoading; bool get isLoadingMore; String? get errorMessage; String get selectedStatus; String get searchQuery; int get offset; bool get hasMore;
/// Create a copy of CampaignsControllerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CampaignsControllerStateCopyWith<CampaignsControllerState> get copyWith => _$CampaignsControllerStateCopyWithImpl<CampaignsControllerState>(this as CampaignsControllerState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CampaignsControllerState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CampaignsControllerState&&const DeepCollectionEquality().equals(other.campaigns, _this.campaigns)&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.isLoadingMore, _this.isLoadingMore) || other.isLoadingMore == _this.isLoadingMore)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage)&&(identical(other.selectedStatus, _this.selectedStatus) || other.selectedStatus == _this.selectedStatus)&&(identical(other.searchQuery, _this.searchQuery) || other.searchQuery == _this.searchQuery)&&(identical(other.offset, _this.offset) || other.offset == _this.offset)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore));
}


@override
int get hashCode {
  final _this = this as CampaignsControllerState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.campaigns),_this.isLoading,_this.isLoadingMore,_this.errorMessage,_this.selectedStatus,_this.searchQuery,_this.offset,_this.hasMore);
}

@override
String toString() {
  final _this = this as CampaignsControllerState;
  return 'CampaignsControllerState(campaigns: ${_this.campaigns}, isLoading: ${_this.isLoading}, isLoadingMore: ${_this.isLoadingMore}, errorMessage: ${_this.errorMessage}, selectedStatus: ${_this.selectedStatus}, searchQuery: ${_this.searchQuery}, offset: ${_this.offset}, hasMore: ${_this.hasMore})';
}


}

/// @nodoc
abstract mixin class $CampaignsControllerStateCopyWith<$Res>  {
  factory $CampaignsControllerStateCopyWith(CampaignsControllerState value, $Res Function(CampaignsControllerState) _then) = _$CampaignsControllerStateCopyWithImpl;
@useResult
$Res call({
 List<Campaign> campaigns, bool isLoading, bool isLoadingMore, String? errorMessage, String selectedStatus, String searchQuery, int offset, bool hasMore
});




}
/// @nodoc
class _$CampaignsControllerStateCopyWithImpl<$Res>
    implements $CampaignsControllerStateCopyWith<$Res> {
  _$CampaignsControllerStateCopyWithImpl(this._self, this._then);

  final CampaignsControllerState _self;
  final $Res Function(CampaignsControllerState) _then;

/// Create a copy of CampaignsControllerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? campaigns = null,Object? isLoading = null,Object? isLoadingMore = null,Object? errorMessage = freezed,Object? selectedStatus = null,Object? searchQuery = null,Object? offset = null,Object? hasMore = null,}) {
  return _then(CampaignsControllerState(
campaigns: null == campaigns ? _self.campaigns : campaigns // ignore: cast_nullable_to_non_nullable
as List<Campaign>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,selectedStatus: null == selectedStatus ? _self.selectedStatus : selectedStatus // ignore: cast_nullable_to_non_nullable
as String,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,offset: null == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CampaignsControllerState].
extension CampaignsControllerStatePatterns on CampaignsControllerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CampaignsControllerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CampaignsControllerState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CampaignsControllerState value)  $default,){
final _that = this;
switch (_that) {
case _CampaignsControllerState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CampaignsControllerState value)?  $default,){
final _that = this;
switch (_that) {
case _CampaignsControllerState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Campaign> campaigns,  bool isLoading,  bool isLoadingMore,  String? errorMessage,  String selectedStatus,  String searchQuery,  int offset,  bool hasMore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CampaignsControllerState() when $default != null:
return $default(_that.campaigns,_that.isLoading,_that.isLoadingMore,_that.errorMessage,_that.selectedStatus,_that.searchQuery,_that.offset,_that.hasMore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Campaign> campaigns,  bool isLoading,  bool isLoadingMore,  String? errorMessage,  String selectedStatus,  String searchQuery,  int offset,  bool hasMore)  $default,) {final _that = this;
switch (_that) {
case _CampaignsControllerState():
return $default(_that.campaigns,_that.isLoading,_that.isLoadingMore,_that.errorMessage,_that.selectedStatus,_that.searchQuery,_that.offset,_that.hasMore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Campaign> campaigns,  bool isLoading,  bool isLoadingMore,  String? errorMessage,  String selectedStatus,  String searchQuery,  int offset,  bool hasMore)?  $default,) {final _that = this;
switch (_that) {
case _CampaignsControllerState() when $default != null:
return $default(_that.campaigns,_that.isLoading,_that.isLoadingMore,_that.errorMessage,_that.selectedStatus,_that.searchQuery,_that.offset,_that.hasMore);case _:
  return null;

}
}

}

/// @nodoc


class _CampaignsControllerState extends CampaignsControllerState {
  const _CampaignsControllerState({ List<Campaign> campaigns = const [], this.isLoading = false, this.isLoadingMore = false, this.errorMessage, this.selectedStatus = 'all', this.searchQuery = '', this.offset = 0, this.hasMore = true}): _campaigns = campaigns,super._();
  

 final  List<Campaign> _campaigns;
@override@JsonKey() List<Campaign> get campaigns {
  if (_campaigns is EqualUnmodifiableListView) return _campaigns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_campaigns);
}

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isLoadingMore;
@override final  String? errorMessage;
@override@JsonKey() final  String selectedStatus;
@override@JsonKey() final  String searchQuery;
@override@JsonKey() final  int offset;
@override@JsonKey() final  bool hasMore;

/// Create a copy of CampaignsControllerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CampaignsControllerStateCopyWith<_CampaignsControllerState> get copyWith => __$CampaignsControllerStateCopyWithImpl<_CampaignsControllerState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CampaignsControllerState&&const DeepCollectionEquality().equals(other.campaigns, _campaigns)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.selectedStatus, selectedStatus) || other.selectedStatus == selectedStatus)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.offset, offset) || other.offset == offset)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_campaigns),isLoading,isLoadingMore,errorMessage,selectedStatus,searchQuery,offset,hasMore);
}

@override
String toString() {
    return 'CampaignsControllerState(campaigns: $campaigns, isLoading: $isLoading, isLoadingMore: $isLoadingMore, errorMessage: $errorMessage, selectedStatus: $selectedStatus, searchQuery: $searchQuery, offset: $offset, hasMore: $hasMore)';
}


}

/// @nodoc
abstract mixin class _$CampaignsControllerStateCopyWith<$Res> implements $CampaignsControllerStateCopyWith<$Res> {
  factory _$CampaignsControllerStateCopyWith(_CampaignsControllerState value, $Res Function(_CampaignsControllerState) _then) = __$CampaignsControllerStateCopyWithImpl;
@override @useResult
$Res call({
 List<Campaign> campaigns, bool isLoading, bool isLoadingMore, String? errorMessage, String selectedStatus, String searchQuery, int offset, bool hasMore
});




}
/// @nodoc
class __$CampaignsControllerStateCopyWithImpl<$Res>
    implements _$CampaignsControllerStateCopyWith<$Res> {
  __$CampaignsControllerStateCopyWithImpl(this._self, this._then);

  final _CampaignsControllerState _self;
  final $Res Function(_CampaignsControllerState) _then;

/// Create a copy of CampaignsControllerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? campaigns = null,Object? isLoading = null,Object? isLoadingMore = null,Object? errorMessage = freezed,Object? selectedStatus = null,Object? searchQuery = null,Object? offset = null,Object? hasMore = null,}) {
  return _then(_CampaignsControllerState(
campaigns: null == campaigns ? _self._campaigns : campaigns // ignore: cast_nullable_to_non_nullable
as List<Campaign>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,selectedStatus: null == selectedStatus ? _self.selectedStatus : selectedStatus // ignore: cast_nullable_to_non_nullable
as String,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,offset: null == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
