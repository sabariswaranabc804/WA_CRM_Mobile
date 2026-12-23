// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'crm_deals_controller_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CrmDealsControllerState {

 List<CrmPipeline> get pipelines; String? get selectedPipelineId; List<CrmBoardColumn> get columns; List<CrmDeal> get listDeals; List<CrmLeadOwnerOption> get owners; List<String> get lostReasons; CrmDealStats? get stats; bool get isBoardView; String get statusFilter; String? get ownerFilter; String? get sourceFilter; String? get priorityFilter; String get searchQuery; bool get isLoading; bool get isMutating; String? get errorMessage;
/// Create a copy of CrmDealsControllerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrmDealsControllerStateCopyWith<CrmDealsControllerState> get copyWith => _$CrmDealsControllerStateCopyWithImpl<CrmDealsControllerState>(this as CrmDealsControllerState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CrmDealsControllerState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CrmDealsControllerState&&const DeepCollectionEquality().equals(other.pipelines, _this.pipelines)&&(identical(other.selectedPipelineId, _this.selectedPipelineId) || other.selectedPipelineId == _this.selectedPipelineId)&&const DeepCollectionEquality().equals(other.columns, _this.columns)&&const DeepCollectionEquality().equals(other.listDeals, _this.listDeals)&&const DeepCollectionEquality().equals(other.owners, _this.owners)&&const DeepCollectionEquality().equals(other.lostReasons, _this.lostReasons)&&(identical(other.stats, _this.stats) || other.stats == _this.stats)&&(identical(other.isBoardView, _this.isBoardView) || other.isBoardView == _this.isBoardView)&&(identical(other.statusFilter, _this.statusFilter) || other.statusFilter == _this.statusFilter)&&(identical(other.ownerFilter, _this.ownerFilter) || other.ownerFilter == _this.ownerFilter)&&(identical(other.sourceFilter, _this.sourceFilter) || other.sourceFilter == _this.sourceFilter)&&(identical(other.priorityFilter, _this.priorityFilter) || other.priorityFilter == _this.priorityFilter)&&(identical(other.searchQuery, _this.searchQuery) || other.searchQuery == _this.searchQuery)&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.isMutating, _this.isMutating) || other.isMutating == _this.isMutating)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as CrmDealsControllerState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.pipelines),_this.selectedPipelineId,const DeepCollectionEquality().hash(_this.columns),const DeepCollectionEquality().hash(_this.listDeals),const DeepCollectionEquality().hash(_this.owners),const DeepCollectionEquality().hash(_this.lostReasons),_this.stats,_this.isBoardView,_this.statusFilter,_this.ownerFilter,_this.sourceFilter,_this.priorityFilter,_this.searchQuery,_this.isLoading,_this.isMutating,_this.errorMessage);
}

@override
String toString() {
  final _this = this as CrmDealsControllerState;
  return 'CrmDealsControllerState(pipelines: ${_this.pipelines}, selectedPipelineId: ${_this.selectedPipelineId}, columns: ${_this.columns}, listDeals: ${_this.listDeals}, owners: ${_this.owners}, lostReasons: ${_this.lostReasons}, stats: ${_this.stats}, isBoardView: ${_this.isBoardView}, statusFilter: ${_this.statusFilter}, ownerFilter: ${_this.ownerFilter}, sourceFilter: ${_this.sourceFilter}, priorityFilter: ${_this.priorityFilter}, searchQuery: ${_this.searchQuery}, isLoading: ${_this.isLoading}, isMutating: ${_this.isMutating}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $CrmDealsControllerStateCopyWith<$Res>  {
  factory $CrmDealsControllerStateCopyWith(CrmDealsControllerState value, $Res Function(CrmDealsControllerState) _then) = _$CrmDealsControllerStateCopyWithImpl;
@useResult
$Res call({
 List<CrmPipeline> pipelines, String? selectedPipelineId, List<CrmBoardColumn> columns, List<CrmDeal> listDeals, List<CrmLeadOwnerOption> owners, List<String> lostReasons, CrmDealStats? stats, bool isBoardView, String statusFilter, String? ownerFilter, String? sourceFilter, String? priorityFilter, String searchQuery, bool isLoading, bool isMutating, String? errorMessage
});




}
/// @nodoc
class _$CrmDealsControllerStateCopyWithImpl<$Res>
    implements $CrmDealsControllerStateCopyWith<$Res> {
  _$CrmDealsControllerStateCopyWithImpl(this._self, this._then);

  final CrmDealsControllerState _self;
  final $Res Function(CrmDealsControllerState) _then;

/// Create a copy of CrmDealsControllerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pipelines = null,Object? selectedPipelineId = freezed,Object? columns = null,Object? listDeals = null,Object? owners = null,Object? lostReasons = null,Object? stats = freezed,Object? isBoardView = null,Object? statusFilter = null,Object? ownerFilter = freezed,Object? sourceFilter = freezed,Object? priorityFilter = freezed,Object? searchQuery = null,Object? isLoading = null,Object? isMutating = null,Object? errorMessage = freezed,}) {
  return _then(CrmDealsControllerState(
pipelines: null == pipelines ? _self.pipelines : pipelines // ignore: cast_nullable_to_non_nullable
as List<CrmPipeline>,selectedPipelineId: freezed == selectedPipelineId ? _self.selectedPipelineId : selectedPipelineId // ignore: cast_nullable_to_non_nullable
as String?,columns: null == columns ? _self.columns : columns // ignore: cast_nullable_to_non_nullable
as List<CrmBoardColumn>,listDeals: null == listDeals ? _self.listDeals : listDeals // ignore: cast_nullable_to_non_nullable
as List<CrmDeal>,owners: null == owners ? _self.owners : owners // ignore: cast_nullable_to_non_nullable
as List<CrmLeadOwnerOption>,lostReasons: null == lostReasons ? _self.lostReasons : lostReasons // ignore: cast_nullable_to_non_nullable
as List<String>,stats: freezed == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as CrmDealStats?,isBoardView: null == isBoardView ? _self.isBoardView : isBoardView // ignore: cast_nullable_to_non_nullable
as bool,statusFilter: null == statusFilter ? _self.statusFilter : statusFilter // ignore: cast_nullable_to_non_nullable
as String,ownerFilter: freezed == ownerFilter ? _self.ownerFilter : ownerFilter // ignore: cast_nullable_to_non_nullable
as String?,sourceFilter: freezed == sourceFilter ? _self.sourceFilter : sourceFilter // ignore: cast_nullable_to_non_nullable
as String?,priorityFilter: freezed == priorityFilter ? _self.priorityFilter : priorityFilter // ignore: cast_nullable_to_non_nullable
as String?,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CrmDealsControllerState].
extension CrmDealsControllerStatePatterns on CrmDealsControllerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CrmDealsControllerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CrmDealsControllerState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CrmDealsControllerState value)  $default,){
final _that = this;
switch (_that) {
case _CrmDealsControllerState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CrmDealsControllerState value)?  $default,){
final _that = this;
switch (_that) {
case _CrmDealsControllerState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CrmPipeline> pipelines,  String? selectedPipelineId,  List<CrmBoardColumn> columns,  List<CrmDeal> listDeals,  List<CrmLeadOwnerOption> owners,  List<String> lostReasons,  CrmDealStats? stats,  bool isBoardView,  String statusFilter,  String? ownerFilter,  String? sourceFilter,  String? priorityFilter,  String searchQuery,  bool isLoading,  bool isMutating,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CrmDealsControllerState() when $default != null:
return $default(_that.pipelines,_that.selectedPipelineId,_that.columns,_that.listDeals,_that.owners,_that.lostReasons,_that.stats,_that.isBoardView,_that.statusFilter,_that.ownerFilter,_that.sourceFilter,_that.priorityFilter,_that.searchQuery,_that.isLoading,_that.isMutating,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CrmPipeline> pipelines,  String? selectedPipelineId,  List<CrmBoardColumn> columns,  List<CrmDeal> listDeals,  List<CrmLeadOwnerOption> owners,  List<String> lostReasons,  CrmDealStats? stats,  bool isBoardView,  String statusFilter,  String? ownerFilter,  String? sourceFilter,  String? priorityFilter,  String searchQuery,  bool isLoading,  bool isMutating,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _CrmDealsControllerState():
return $default(_that.pipelines,_that.selectedPipelineId,_that.columns,_that.listDeals,_that.owners,_that.lostReasons,_that.stats,_that.isBoardView,_that.statusFilter,_that.ownerFilter,_that.sourceFilter,_that.priorityFilter,_that.searchQuery,_that.isLoading,_that.isMutating,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CrmPipeline> pipelines,  String? selectedPipelineId,  List<CrmBoardColumn> columns,  List<CrmDeal> listDeals,  List<CrmLeadOwnerOption> owners,  List<String> lostReasons,  CrmDealStats? stats,  bool isBoardView,  String statusFilter,  String? ownerFilter,  String? sourceFilter,  String? priorityFilter,  String searchQuery,  bool isLoading,  bool isMutating,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _CrmDealsControllerState() when $default != null:
return $default(_that.pipelines,_that.selectedPipelineId,_that.columns,_that.listDeals,_that.owners,_that.lostReasons,_that.stats,_that.isBoardView,_that.statusFilter,_that.ownerFilter,_that.sourceFilter,_that.priorityFilter,_that.searchQuery,_that.isLoading,_that.isMutating,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _CrmDealsControllerState extends CrmDealsControllerState {
  const _CrmDealsControllerState({ List<CrmPipeline> pipelines = const [], this.selectedPipelineId,  List<CrmBoardColumn> columns = const [],  List<CrmDeal> listDeals = const [],  List<CrmLeadOwnerOption> owners = const [],  List<String> lostReasons = const [], this.stats, this.isBoardView = true, this.statusFilter = 'open', this.ownerFilter, this.sourceFilter, this.priorityFilter, this.searchQuery = '', this.isLoading = true, this.isMutating = false, this.errorMessage}): _pipelines = pipelines,_columns = columns,_listDeals = listDeals,_owners = owners,_lostReasons = lostReasons,super._();
  

 final  List<CrmPipeline> _pipelines;
@override@JsonKey() List<CrmPipeline> get pipelines {
  if (_pipelines is EqualUnmodifiableListView) return _pipelines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pipelines);
}

@override final  String? selectedPipelineId;
 final  List<CrmBoardColumn> _columns;
@override@JsonKey() List<CrmBoardColumn> get columns {
  if (_columns is EqualUnmodifiableListView) return _columns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_columns);
}

 final  List<CrmDeal> _listDeals;
@override@JsonKey() List<CrmDeal> get listDeals {
  if (_listDeals is EqualUnmodifiableListView) return _listDeals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_listDeals);
}

 final  List<CrmLeadOwnerOption> _owners;
@override@JsonKey() List<CrmLeadOwnerOption> get owners {
  if (_owners is EqualUnmodifiableListView) return _owners;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_owners);
}

 final  List<String> _lostReasons;
@override@JsonKey() List<String> get lostReasons {
  if (_lostReasons is EqualUnmodifiableListView) return _lostReasons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lostReasons);
}

@override final  CrmDealStats? stats;
@override@JsonKey() final  bool isBoardView;
@override@JsonKey() final  String statusFilter;
@override final  String? ownerFilter;
@override final  String? sourceFilter;
@override final  String? priorityFilter;
@override@JsonKey() final  String searchQuery;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isMutating;
@override final  String? errorMessage;

/// Create a copy of CrmDealsControllerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CrmDealsControllerStateCopyWith<_CrmDealsControllerState> get copyWith => __$CrmDealsControllerStateCopyWithImpl<_CrmDealsControllerState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CrmDealsControllerState&&const DeepCollectionEquality().equals(other.pipelines, _pipelines)&&(identical(other.selectedPipelineId, selectedPipelineId) || other.selectedPipelineId == selectedPipelineId)&&const DeepCollectionEquality().equals(other.columns, _columns)&&const DeepCollectionEquality().equals(other.listDeals, _listDeals)&&const DeepCollectionEquality().equals(other.owners, _owners)&&const DeepCollectionEquality().equals(other.lostReasons, _lostReasons)&&(identical(other.stats, stats) || other.stats == stats)&&(identical(other.isBoardView, isBoardView) || other.isBoardView == isBoardView)&&(identical(other.statusFilter, statusFilter) || other.statusFilter == statusFilter)&&(identical(other.ownerFilter, ownerFilter) || other.ownerFilter == ownerFilter)&&(identical(other.sourceFilter, sourceFilter) || other.sourceFilter == sourceFilter)&&(identical(other.priorityFilter, priorityFilter) || other.priorityFilter == priorityFilter)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isMutating, isMutating) || other.isMutating == isMutating)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_pipelines),selectedPipelineId,const DeepCollectionEquality().hash(_columns),const DeepCollectionEquality().hash(_listDeals),const DeepCollectionEquality().hash(_owners),const DeepCollectionEquality().hash(_lostReasons),stats,isBoardView,statusFilter,ownerFilter,sourceFilter,priorityFilter,searchQuery,isLoading,isMutating,errorMessage);
}

@override
String toString() {
    return 'CrmDealsControllerState(pipelines: $pipelines, selectedPipelineId: $selectedPipelineId, columns: $columns, listDeals: $listDeals, owners: $owners, lostReasons: $lostReasons, stats: $stats, isBoardView: $isBoardView, statusFilter: $statusFilter, ownerFilter: $ownerFilter, sourceFilter: $sourceFilter, priorityFilter: $priorityFilter, searchQuery: $searchQuery, isLoading: $isLoading, isMutating: $isMutating, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$CrmDealsControllerStateCopyWith<$Res> implements $CrmDealsControllerStateCopyWith<$Res> {
  factory _$CrmDealsControllerStateCopyWith(_CrmDealsControllerState value, $Res Function(_CrmDealsControllerState) _then) = __$CrmDealsControllerStateCopyWithImpl;
@override @useResult
$Res call({
 List<CrmPipeline> pipelines, String? selectedPipelineId, List<CrmBoardColumn> columns, List<CrmDeal> listDeals, List<CrmLeadOwnerOption> owners, List<String> lostReasons, CrmDealStats? stats, bool isBoardView, String statusFilter, String? ownerFilter, String? sourceFilter, String? priorityFilter, String searchQuery, bool isLoading, bool isMutating, String? errorMessage
});




}
/// @nodoc
class __$CrmDealsControllerStateCopyWithImpl<$Res>
    implements _$CrmDealsControllerStateCopyWith<$Res> {
  __$CrmDealsControllerStateCopyWithImpl(this._self, this._then);

  final _CrmDealsControllerState _self;
  final $Res Function(_CrmDealsControllerState) _then;

/// Create a copy of CrmDealsControllerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pipelines = null,Object? selectedPipelineId = freezed,Object? columns = null,Object? listDeals = null,Object? owners = null,Object? lostReasons = null,Object? stats = freezed,Object? isBoardView = null,Object? statusFilter = null,Object? ownerFilter = freezed,Object? sourceFilter = freezed,Object? priorityFilter = freezed,Object? searchQuery = null,Object? isLoading = null,Object? isMutating = null,Object? errorMessage = freezed,}) {
  return _then(_CrmDealsControllerState(
pipelines: null == pipelines ? _self._pipelines : pipelines // ignore: cast_nullable_to_non_nullable
as List<CrmPipeline>,selectedPipelineId: freezed == selectedPipelineId ? _self.selectedPipelineId : selectedPipelineId // ignore: cast_nullable_to_non_nullable
as String?,columns: null == columns ? _self._columns : columns // ignore: cast_nullable_to_non_nullable
as List<CrmBoardColumn>,listDeals: null == listDeals ? _self._listDeals : listDeals // ignore: cast_nullable_to_non_nullable
as List<CrmDeal>,owners: null == owners ? _self._owners : owners // ignore: cast_nullable_to_non_nullable
as List<CrmLeadOwnerOption>,lostReasons: null == lostReasons ? _self._lostReasons : lostReasons // ignore: cast_nullable_to_non_nullable
as List<String>,stats: freezed == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as CrmDealStats?,isBoardView: null == isBoardView ? _self.isBoardView : isBoardView // ignore: cast_nullable_to_non_nullable
as bool,statusFilter: null == statusFilter ? _self.statusFilter : statusFilter // ignore: cast_nullable_to_non_nullable
as String,ownerFilter: freezed == ownerFilter ? _self.ownerFilter : ownerFilter // ignore: cast_nullable_to_non_nullable
as String?,sourceFilter: freezed == sourceFilter ? _self.sourceFilter : sourceFilter // ignore: cast_nullable_to_non_nullable
as String?,priorityFilter: freezed == priorityFilter ? _self.priorityFilter : priorityFilter // ignore: cast_nullable_to_non_nullable
as String?,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
