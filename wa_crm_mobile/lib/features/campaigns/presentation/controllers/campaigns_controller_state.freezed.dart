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

 List<Campaign> get campaigns; bool get isLoading; bool get isLoadingMore; String? get errorMessage; String get selectedStatus; int get currentPage; int get totalPages; int get totalCount;
/// Create a copy of CampaignsControllerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CampaignsControllerStateCopyWith<CampaignsControllerState> get copyWith => _$CampaignsControllerStateCopyWithImpl<CampaignsControllerState>(this as CampaignsControllerState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CampaignsControllerState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CampaignsControllerState&&const DeepCollectionEquality().equals(other.campaigns, _this.campaigns)&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.isLoadingMore, _this.isLoadingMore) || other.isLoadingMore == _this.isLoadingMore)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage)&&(identical(other.selectedStatus, _this.selectedStatus) || other.selectedStatus == _this.selectedStatus)&&(identical(other.currentPage, _this.currentPage) || other.currentPage == _this.currentPage)&&(identical(other.totalPages, _this.totalPages) || other.totalPages == _this.totalPages)&&(identical(other.totalCount, _this.totalCount) || other.totalCount == _this.totalCount));
}


@override
int get hashCode {
  final _this = this as CampaignsControllerState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.campaigns),_this.isLoading,_this.isLoadingMore,_this.errorMessage,_this.selectedStatus,_this.currentPage,_this.totalPages,_this.totalCount);
}

@override
String toString() {
  final _this = this as CampaignsControllerState;
  return 'CampaignsControllerState(campaigns: ${_this.campaigns}, isLoading: ${_this.isLoading}, isLoadingMore: ${_this.isLoadingMore}, errorMessage: ${_this.errorMessage}, selectedStatus: ${_this.selectedStatus}, currentPage: ${_this.currentPage}, totalPages: ${_this.totalPages}, totalCount: ${_this.totalCount})';
}


}

/// @nodoc
abstract mixin class $CampaignsControllerStateCopyWith<$Res>  {
  factory $CampaignsControllerStateCopyWith(CampaignsControllerState value, $Res Function(CampaignsControllerState) _then) = _$CampaignsControllerStateCopyWithImpl;
@useResult
$Res call({
 List<Campaign> campaigns, bool isLoading, bool isLoadingMore, String? errorMessage, String selectedStatus, int currentPage, int totalPages, int totalCount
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
@pragma('vm:prefer-inline') @override $Res call({Object? campaigns = null,Object? isLoading = null,Object? isLoadingMore = null,Object? errorMessage = freezed,Object? selectedStatus = null,Object? currentPage = null,Object? totalPages = null,Object? totalCount = null,}) {
  return _then(CampaignsControllerState(
campaigns: null == campaigns ? _self.campaigns : campaigns // ignore: cast_nullable_to_non_nullable
as List<Campaign>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,selectedStatus: null == selectedStatus ? _self.selectedStatus : selectedStatus // ignore: cast_nullable_to_non_nullable
as String,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Campaign> campaigns,  bool isLoading,  bool isLoadingMore,  String? errorMessage,  String selectedStatus,  int currentPage,  int totalPages,  int totalCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CampaignsControllerState() when $default != null:
return $default(_that.campaigns,_that.isLoading,_that.isLoadingMore,_that.errorMessage,_that.selectedStatus,_that.currentPage,_that.totalPages,_that.totalCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Campaign> campaigns,  bool isLoading,  bool isLoadingMore,  String? errorMessage,  String selectedStatus,  int currentPage,  int totalPages,  int totalCount)  $default,) {final _that = this;
switch (_that) {
case _CampaignsControllerState():
return $default(_that.campaigns,_that.isLoading,_that.isLoadingMore,_that.errorMessage,_that.selectedStatus,_that.currentPage,_that.totalPages,_that.totalCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Campaign> campaigns,  bool isLoading,  bool isLoadingMore,  String? errorMessage,  String selectedStatus,  int currentPage,  int totalPages,  int totalCount)?  $default,) {final _that = this;
switch (_that) {
case _CampaignsControllerState() when $default != null:
return $default(_that.campaigns,_that.isLoading,_that.isLoadingMore,_that.errorMessage,_that.selectedStatus,_that.currentPage,_that.totalPages,_that.totalCount);case _:
  return null;

}
}

}

/// @nodoc


class _CampaignsControllerState implements CampaignsControllerState {
  const _CampaignsControllerState({ List<Campaign> campaigns = const [], this.isLoading = true, this.isLoadingMore = false, this.errorMessage, this.selectedStatus = 'all', this.currentPage = 1, this.totalPages = 1, this.totalCount = 0}): _campaigns = campaigns;
  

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
@override@JsonKey() final  int currentPage;
@override@JsonKey() final  int totalPages;
@override@JsonKey() final  int totalCount;

/// Create a copy of CampaignsControllerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CampaignsControllerStateCopyWith<_CampaignsControllerState> get copyWith => __$CampaignsControllerStateCopyWithImpl<_CampaignsControllerState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CampaignsControllerState&&const DeepCollectionEquality().equals(other.campaigns, _campaigns)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.selectedStatus, selectedStatus) || other.selectedStatus == selectedStatus)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_campaigns),isLoading,isLoadingMore,errorMessage,selectedStatus,currentPage,totalPages,totalCount);
}

@override
String toString() {
    return 'CampaignsControllerState(campaigns: $campaigns, isLoading: $isLoading, isLoadingMore: $isLoadingMore, errorMessage: $errorMessage, selectedStatus: $selectedStatus, currentPage: $currentPage, totalPages: $totalPages, totalCount: $totalCount)';
}


}

/// @nodoc
abstract mixin class _$CampaignsControllerStateCopyWith<$Res> implements $CampaignsControllerStateCopyWith<$Res> {
  factory _$CampaignsControllerStateCopyWith(_CampaignsControllerState value, $Res Function(_CampaignsControllerState) _then) = __$CampaignsControllerStateCopyWithImpl;
@override @useResult
$Res call({
 List<Campaign> campaigns, bool isLoading, bool isLoadingMore, String? errorMessage, String selectedStatus, int currentPage, int totalPages, int totalCount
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
@override @pragma('vm:prefer-inline') $Res call({Object? campaigns = null,Object? isLoading = null,Object? isLoadingMore = null,Object? errorMessage = freezed,Object? selectedStatus = null,Object? currentPage = null,Object? totalPages = null,Object? totalCount = null,}) {
  return _then(_CampaignsControllerState(
campaigns: null == campaigns ? _self._campaigns : campaigns // ignore: cast_nullable_to_non_nullable
as List<Campaign>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,selectedStatus: null == selectedStatus ? _self.selectedStatus : selectedStatus // ignore: cast_nullable_to_non_nullable
as String,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
