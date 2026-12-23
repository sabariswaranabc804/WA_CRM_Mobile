// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'crm_leads_controller_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CrmLeadsControllerState {

 List<CrmLead> get leads; CrmLeadsStats? get stats; List<String> get availableSources; List<String> get unqualifiedReasons; List<CrmLeadOwnerOption> get availableOwners; String get statusFilter; String? get sourceFilter; String? get ownerFilter; String get sortBy; String get searchQuery; int get page; bool get hasMore; bool get isLoading; bool get isLoadingMore; bool get isMutating; String? get errorMessage;
/// Create a copy of CrmLeadsControllerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrmLeadsControllerStateCopyWith<CrmLeadsControllerState> get copyWith => _$CrmLeadsControllerStateCopyWithImpl<CrmLeadsControllerState>(this as CrmLeadsControllerState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CrmLeadsControllerState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CrmLeadsControllerState&&const DeepCollectionEquality().equals(other.leads, _this.leads)&&(identical(other.stats, _this.stats) || other.stats == _this.stats)&&const DeepCollectionEquality().equals(other.availableSources, _this.availableSources)&&const DeepCollectionEquality().equals(other.unqualifiedReasons, _this.unqualifiedReasons)&&const DeepCollectionEquality().equals(other.availableOwners, _this.availableOwners)&&(identical(other.statusFilter, _this.statusFilter) || other.statusFilter == _this.statusFilter)&&(identical(other.sourceFilter, _this.sourceFilter) || other.sourceFilter == _this.sourceFilter)&&(identical(other.ownerFilter, _this.ownerFilter) || other.ownerFilter == _this.ownerFilter)&&(identical(other.sortBy, _this.sortBy) || other.sortBy == _this.sortBy)&&(identical(other.searchQuery, _this.searchQuery) || other.searchQuery == _this.searchQuery)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.isLoadingMore, _this.isLoadingMore) || other.isLoadingMore == _this.isLoadingMore)&&(identical(other.isMutating, _this.isMutating) || other.isMutating == _this.isMutating)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as CrmLeadsControllerState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.leads),_this.stats,const DeepCollectionEquality().hash(_this.availableSources),const DeepCollectionEquality().hash(_this.unqualifiedReasons),const DeepCollectionEquality().hash(_this.availableOwners),_this.statusFilter,_this.sourceFilter,_this.ownerFilter,_this.sortBy,_this.searchQuery,_this.page,_this.hasMore,_this.isLoading,_this.isLoadingMore,_this.isMutating,_this.errorMessage);
}

@override
String toString() {
  final _this = this as CrmLeadsControllerState;
  return 'CrmLeadsControllerState(leads: ${_this.leads}, stats: ${_this.stats}, availableSources: ${_this.availableSources}, unqualifiedReasons: ${_this.unqualifiedReasons}, availableOwners: ${_this.availableOwners}, statusFilter: ${_this.statusFilter}, sourceFilter: ${_this.sourceFilter}, ownerFilter: ${_this.ownerFilter}, sortBy: ${_this.sortBy}, searchQuery: ${_this.searchQuery}, page: ${_this.page}, hasMore: ${_this.hasMore}, isLoading: ${_this.isLoading}, isLoadingMore: ${_this.isLoadingMore}, isMutating: ${_this.isMutating}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $CrmLeadsControllerStateCopyWith<$Res>  {
  factory $CrmLeadsControllerStateCopyWith(CrmLeadsControllerState value, $Res Function(CrmLeadsControllerState) _then) = _$CrmLeadsControllerStateCopyWithImpl;
@useResult
$Res call({
 List<CrmLead> leads, CrmLeadsStats? stats, List<String> availableSources, List<String> unqualifiedReasons, List<CrmLeadOwnerOption> availableOwners, String statusFilter, String? sourceFilter, String? ownerFilter, String sortBy, String searchQuery, int page, bool hasMore, bool isLoading, bool isLoadingMore, bool isMutating, String? errorMessage
});


$CrmLeadsStatsCopyWith<$Res>? get stats;

}
/// @nodoc
class _$CrmLeadsControllerStateCopyWithImpl<$Res>
    implements $CrmLeadsControllerStateCopyWith<$Res> {
  _$CrmLeadsControllerStateCopyWithImpl(this._self, this._then);

  final CrmLeadsControllerState _self;
  final $Res Function(CrmLeadsControllerState) _then;

/// Create a copy of CrmLeadsControllerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? leads = null,Object? stats = freezed,Object? availableSources = null,Object? unqualifiedReasons = null,Object? availableOwners = null,Object? statusFilter = null,Object? sourceFilter = freezed,Object? ownerFilter = freezed,Object? sortBy = null,Object? searchQuery = null,Object? page = null,Object? hasMore = null,Object? isLoading = null,Object? isLoadingMore = null,Object? isMutating = null,Object? errorMessage = freezed,}) {
  return _then(CrmLeadsControllerState(
leads: null == leads ? _self.leads : leads // ignore: cast_nullable_to_non_nullable
as List<CrmLead>,stats: freezed == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as CrmLeadsStats?,availableSources: null == availableSources ? _self.availableSources : availableSources // ignore: cast_nullable_to_non_nullable
as List<String>,unqualifiedReasons: null == unqualifiedReasons ? _self.unqualifiedReasons : unqualifiedReasons // ignore: cast_nullable_to_non_nullable
as List<String>,availableOwners: null == availableOwners ? _self.availableOwners : availableOwners // ignore: cast_nullable_to_non_nullable
as List<CrmLeadOwnerOption>,statusFilter: null == statusFilter ? _self.statusFilter : statusFilter // ignore: cast_nullable_to_non_nullable
as String,sourceFilter: freezed == sourceFilter ? _self.sourceFilter : sourceFilter // ignore: cast_nullable_to_non_nullable
as String?,ownerFilter: freezed == ownerFilter ? _self.ownerFilter : ownerFilter // ignore: cast_nullable_to_non_nullable
as String?,sortBy: null == sortBy ? _self.sortBy : sortBy // ignore: cast_nullable_to_non_nullable
as String,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of CrmLeadsControllerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CrmLeadsStatsCopyWith<$Res>? get stats {
    if (_self.stats == null) {
    return null;
  }

  return $CrmLeadsStatsCopyWith<$Res>(_self.stats!, (value) {
    return _then(_self.copyWith(stats: value));
  });
}
}


/// Adds pattern-matching-related methods to [CrmLeadsControllerState].
extension CrmLeadsControllerStatePatterns on CrmLeadsControllerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CrmLeadsControllerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CrmLeadsControllerState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CrmLeadsControllerState value)  $default,){
final _that = this;
switch (_that) {
case _CrmLeadsControllerState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CrmLeadsControllerState value)?  $default,){
final _that = this;
switch (_that) {
case _CrmLeadsControllerState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CrmLead> leads,  CrmLeadsStats? stats,  List<String> availableSources,  List<String> unqualifiedReasons,  List<CrmLeadOwnerOption> availableOwners,  String statusFilter,  String? sourceFilter,  String? ownerFilter,  String sortBy,  String searchQuery,  int page,  bool hasMore,  bool isLoading,  bool isLoadingMore,  bool isMutating,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CrmLeadsControllerState() when $default != null:
return $default(_that.leads,_that.stats,_that.availableSources,_that.unqualifiedReasons,_that.availableOwners,_that.statusFilter,_that.sourceFilter,_that.ownerFilter,_that.sortBy,_that.searchQuery,_that.page,_that.hasMore,_that.isLoading,_that.isLoadingMore,_that.isMutating,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CrmLead> leads,  CrmLeadsStats? stats,  List<String> availableSources,  List<String> unqualifiedReasons,  List<CrmLeadOwnerOption> availableOwners,  String statusFilter,  String? sourceFilter,  String? ownerFilter,  String sortBy,  String searchQuery,  int page,  bool hasMore,  bool isLoading,  bool isLoadingMore,  bool isMutating,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _CrmLeadsControllerState():
return $default(_that.leads,_that.stats,_that.availableSources,_that.unqualifiedReasons,_that.availableOwners,_that.statusFilter,_that.sourceFilter,_that.ownerFilter,_that.sortBy,_that.searchQuery,_that.page,_that.hasMore,_that.isLoading,_that.isLoadingMore,_that.isMutating,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CrmLead> leads,  CrmLeadsStats? stats,  List<String> availableSources,  List<String> unqualifiedReasons,  List<CrmLeadOwnerOption> availableOwners,  String statusFilter,  String? sourceFilter,  String? ownerFilter,  String sortBy,  String searchQuery,  int page,  bool hasMore,  bool isLoading,  bool isLoadingMore,  bool isMutating,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _CrmLeadsControllerState() when $default != null:
return $default(_that.leads,_that.stats,_that.availableSources,_that.unqualifiedReasons,_that.availableOwners,_that.statusFilter,_that.sourceFilter,_that.ownerFilter,_that.sortBy,_that.searchQuery,_that.page,_that.hasMore,_that.isLoading,_that.isLoadingMore,_that.isMutating,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _CrmLeadsControllerState extends CrmLeadsControllerState {
  const _CrmLeadsControllerState({ List<CrmLead> leads = const [], this.stats,  List<String> availableSources = const [],  List<String> unqualifiedReasons = const [],  List<CrmLeadOwnerOption> availableOwners = const [], this.statusFilter = 'all', this.sourceFilter, this.ownerFilter, this.sortBy = 'created_at', this.searchQuery = '', this.page = 1, this.hasMore = false, this.isLoading = true, this.isLoadingMore = false, this.isMutating = false, this.errorMessage}): _leads = leads,_availableSources = availableSources,_unqualifiedReasons = unqualifiedReasons,_availableOwners = availableOwners,super._();
  

 final  List<CrmLead> _leads;
@override@JsonKey() List<CrmLead> get leads {
  if (_leads is EqualUnmodifiableListView) return _leads;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_leads);
}

@override final  CrmLeadsStats? stats;
 final  List<String> _availableSources;
@override@JsonKey() List<String> get availableSources {
  if (_availableSources is EqualUnmodifiableListView) return _availableSources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_availableSources);
}

 final  List<String> _unqualifiedReasons;
@override@JsonKey() List<String> get unqualifiedReasons {
  if (_unqualifiedReasons is EqualUnmodifiableListView) return _unqualifiedReasons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_unqualifiedReasons);
}

 final  List<CrmLeadOwnerOption> _availableOwners;
@override@JsonKey() List<CrmLeadOwnerOption> get availableOwners {
  if (_availableOwners is EqualUnmodifiableListView) return _availableOwners;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_availableOwners);
}

@override@JsonKey() final  String statusFilter;
@override final  String? sourceFilter;
@override final  String? ownerFilter;
@override@JsonKey() final  String sortBy;
@override@JsonKey() final  String searchQuery;
@override@JsonKey() final  int page;
@override@JsonKey() final  bool hasMore;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isLoadingMore;
@override@JsonKey() final  bool isMutating;
@override final  String? errorMessage;

/// Create a copy of CrmLeadsControllerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CrmLeadsControllerStateCopyWith<_CrmLeadsControllerState> get copyWith => __$CrmLeadsControllerStateCopyWithImpl<_CrmLeadsControllerState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CrmLeadsControllerState&&const DeepCollectionEquality().equals(other.leads, _leads)&&(identical(other.stats, stats) || other.stats == stats)&&const DeepCollectionEquality().equals(other.availableSources, _availableSources)&&const DeepCollectionEquality().equals(other.unqualifiedReasons, _unqualifiedReasons)&&const DeepCollectionEquality().equals(other.availableOwners, _availableOwners)&&(identical(other.statusFilter, statusFilter) || other.statusFilter == statusFilter)&&(identical(other.sourceFilter, sourceFilter) || other.sourceFilter == sourceFilter)&&(identical(other.ownerFilter, ownerFilter) || other.ownerFilter == ownerFilter)&&(identical(other.sortBy, sortBy) || other.sortBy == sortBy)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.page, page) || other.page == page)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.isMutating, isMutating) || other.isMutating == isMutating)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_leads),stats,const DeepCollectionEquality().hash(_availableSources),const DeepCollectionEquality().hash(_unqualifiedReasons),const DeepCollectionEquality().hash(_availableOwners),statusFilter,sourceFilter,ownerFilter,sortBy,searchQuery,page,hasMore,isLoading,isLoadingMore,isMutating,errorMessage);
}

@override
String toString() {
    return 'CrmLeadsControllerState(leads: $leads, stats: $stats, availableSources: $availableSources, unqualifiedReasons: $unqualifiedReasons, availableOwners: $availableOwners, statusFilter: $statusFilter, sourceFilter: $sourceFilter, ownerFilter: $ownerFilter, sortBy: $sortBy, searchQuery: $searchQuery, page: $page, hasMore: $hasMore, isLoading: $isLoading, isLoadingMore: $isLoadingMore, isMutating: $isMutating, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$CrmLeadsControllerStateCopyWith<$Res> implements $CrmLeadsControllerStateCopyWith<$Res> {
  factory _$CrmLeadsControllerStateCopyWith(_CrmLeadsControllerState value, $Res Function(_CrmLeadsControllerState) _then) = __$CrmLeadsControllerStateCopyWithImpl;
@override @useResult
$Res call({
 List<CrmLead> leads, CrmLeadsStats? stats, List<String> availableSources, List<String> unqualifiedReasons, List<CrmLeadOwnerOption> availableOwners, String statusFilter, String? sourceFilter, String? ownerFilter, String sortBy, String searchQuery, int page, bool hasMore, bool isLoading, bool isLoadingMore, bool isMutating, String? errorMessage
});


@override $CrmLeadsStatsCopyWith<$Res>? get stats;

}
/// @nodoc
class __$CrmLeadsControllerStateCopyWithImpl<$Res>
    implements _$CrmLeadsControllerStateCopyWith<$Res> {
  __$CrmLeadsControllerStateCopyWithImpl(this._self, this._then);

  final _CrmLeadsControllerState _self;
  final $Res Function(_CrmLeadsControllerState) _then;

/// Create a copy of CrmLeadsControllerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? leads = null,Object? stats = freezed,Object? availableSources = null,Object? unqualifiedReasons = null,Object? availableOwners = null,Object? statusFilter = null,Object? sourceFilter = freezed,Object? ownerFilter = freezed,Object? sortBy = null,Object? searchQuery = null,Object? page = null,Object? hasMore = null,Object? isLoading = null,Object? isLoadingMore = null,Object? isMutating = null,Object? errorMessage = freezed,}) {
  return _then(_CrmLeadsControllerState(
leads: null == leads ? _self._leads : leads // ignore: cast_nullable_to_non_nullable
as List<CrmLead>,stats: freezed == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as CrmLeadsStats?,availableSources: null == availableSources ? _self._availableSources : availableSources // ignore: cast_nullable_to_non_nullable
as List<String>,unqualifiedReasons: null == unqualifiedReasons ? _self._unqualifiedReasons : unqualifiedReasons // ignore: cast_nullable_to_non_nullable
as List<String>,availableOwners: null == availableOwners ? _self._availableOwners : availableOwners // ignore: cast_nullable_to_non_nullable
as List<CrmLeadOwnerOption>,statusFilter: null == statusFilter ? _self.statusFilter : statusFilter // ignore: cast_nullable_to_non_nullable
as String,sourceFilter: freezed == sourceFilter ? _self.sourceFilter : sourceFilter // ignore: cast_nullable_to_non_nullable
as String?,ownerFilter: freezed == ownerFilter ? _self.ownerFilter : ownerFilter // ignore: cast_nullable_to_non_nullable
as String?,sortBy: null == sortBy ? _self.sortBy : sortBy // ignore: cast_nullable_to_non_nullable
as String,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of CrmLeadsControllerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CrmLeadsStatsCopyWith<$Res>? get stats {
    if (_self.stats == null) {
    return null;
  }

  return $CrmLeadsStatsCopyWith<$Res>(_self.stats!, (value) {
    return _then(_self.copyWith(stats: value));
  });
}
}

// dart format on
