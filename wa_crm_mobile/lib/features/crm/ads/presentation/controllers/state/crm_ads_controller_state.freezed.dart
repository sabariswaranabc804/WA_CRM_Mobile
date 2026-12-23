// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'crm_ads_controller_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CrmAdsControllerState {

 int get days; CrmAdsAnalytics? get analytics; List<CrmAdCampaign> get campaigns; List<CrmAdConversation> get conversations; int get conversationsTotal; String get leadStatusFilter; String get campaignFilter; String get searchQuery; bool get isLoading; bool get isMutating; String? get errorMessage;
/// Create a copy of CrmAdsControllerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrmAdsControllerStateCopyWith<CrmAdsControllerState> get copyWith => _$CrmAdsControllerStateCopyWithImpl<CrmAdsControllerState>(this as CrmAdsControllerState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CrmAdsControllerState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CrmAdsControllerState&&(identical(other.days, _this.days) || other.days == _this.days)&&(identical(other.analytics, _this.analytics) || other.analytics == _this.analytics)&&const DeepCollectionEquality().equals(other.campaigns, _this.campaigns)&&const DeepCollectionEquality().equals(other.conversations, _this.conversations)&&(identical(other.conversationsTotal, _this.conversationsTotal) || other.conversationsTotal == _this.conversationsTotal)&&(identical(other.leadStatusFilter, _this.leadStatusFilter) || other.leadStatusFilter == _this.leadStatusFilter)&&(identical(other.campaignFilter, _this.campaignFilter) || other.campaignFilter == _this.campaignFilter)&&(identical(other.searchQuery, _this.searchQuery) || other.searchQuery == _this.searchQuery)&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.isMutating, _this.isMutating) || other.isMutating == _this.isMutating)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as CrmAdsControllerState;
  return Object.hash(runtimeType,_this.days,_this.analytics,const DeepCollectionEquality().hash(_this.campaigns),const DeepCollectionEquality().hash(_this.conversations),_this.conversationsTotal,_this.leadStatusFilter,_this.campaignFilter,_this.searchQuery,_this.isLoading,_this.isMutating,_this.errorMessage);
}

@override
String toString() {
  final _this = this as CrmAdsControllerState;
  return 'CrmAdsControllerState(days: ${_this.days}, analytics: ${_this.analytics}, campaigns: ${_this.campaigns}, conversations: ${_this.conversations}, conversationsTotal: ${_this.conversationsTotal}, leadStatusFilter: ${_this.leadStatusFilter}, campaignFilter: ${_this.campaignFilter}, searchQuery: ${_this.searchQuery}, isLoading: ${_this.isLoading}, isMutating: ${_this.isMutating}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $CrmAdsControllerStateCopyWith<$Res>  {
  factory $CrmAdsControllerStateCopyWith(CrmAdsControllerState value, $Res Function(CrmAdsControllerState) _then) = _$CrmAdsControllerStateCopyWithImpl;
@useResult
$Res call({
 int days, CrmAdsAnalytics? analytics, List<CrmAdCampaign> campaigns, List<CrmAdConversation> conversations, int conversationsTotal, String leadStatusFilter, String campaignFilter, String searchQuery, bool isLoading, bool isMutating, String? errorMessage
});




}
/// @nodoc
class _$CrmAdsControllerStateCopyWithImpl<$Res>
    implements $CrmAdsControllerStateCopyWith<$Res> {
  _$CrmAdsControllerStateCopyWithImpl(this._self, this._then);

  final CrmAdsControllerState _self;
  final $Res Function(CrmAdsControllerState) _then;

/// Create a copy of CrmAdsControllerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? days = null,Object? analytics = freezed,Object? campaigns = null,Object? conversations = null,Object? conversationsTotal = null,Object? leadStatusFilter = null,Object? campaignFilter = null,Object? searchQuery = null,Object? isLoading = null,Object? isMutating = null,Object? errorMessage = freezed,}) {
  return _then(CrmAdsControllerState(
days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int,analytics: freezed == analytics ? _self.analytics : analytics // ignore: cast_nullable_to_non_nullable
as CrmAdsAnalytics?,campaigns: null == campaigns ? _self.campaigns : campaigns // ignore: cast_nullable_to_non_nullable
as List<CrmAdCampaign>,conversations: null == conversations ? _self.conversations : conversations // ignore: cast_nullable_to_non_nullable
as List<CrmAdConversation>,conversationsTotal: null == conversationsTotal ? _self.conversationsTotal : conversationsTotal // ignore: cast_nullable_to_non_nullable
as int,leadStatusFilter: null == leadStatusFilter ? _self.leadStatusFilter : leadStatusFilter // ignore: cast_nullable_to_non_nullable
as String,campaignFilter: null == campaignFilter ? _self.campaignFilter : campaignFilter // ignore: cast_nullable_to_non_nullable
as String,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CrmAdsControllerState].
extension CrmAdsControllerStatePatterns on CrmAdsControllerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CrmAdsControllerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CrmAdsControllerState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CrmAdsControllerState value)  $default,){
final _that = this;
switch (_that) {
case _CrmAdsControllerState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CrmAdsControllerState value)?  $default,){
final _that = this;
switch (_that) {
case _CrmAdsControllerState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int days,  CrmAdsAnalytics? analytics,  List<CrmAdCampaign> campaigns,  List<CrmAdConversation> conversations,  int conversationsTotal,  String leadStatusFilter,  String campaignFilter,  String searchQuery,  bool isLoading,  bool isMutating,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CrmAdsControllerState() when $default != null:
return $default(_that.days,_that.analytics,_that.campaigns,_that.conversations,_that.conversationsTotal,_that.leadStatusFilter,_that.campaignFilter,_that.searchQuery,_that.isLoading,_that.isMutating,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int days,  CrmAdsAnalytics? analytics,  List<CrmAdCampaign> campaigns,  List<CrmAdConversation> conversations,  int conversationsTotal,  String leadStatusFilter,  String campaignFilter,  String searchQuery,  bool isLoading,  bool isMutating,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _CrmAdsControllerState():
return $default(_that.days,_that.analytics,_that.campaigns,_that.conversations,_that.conversationsTotal,_that.leadStatusFilter,_that.campaignFilter,_that.searchQuery,_that.isLoading,_that.isMutating,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int days,  CrmAdsAnalytics? analytics,  List<CrmAdCampaign> campaigns,  List<CrmAdConversation> conversations,  int conversationsTotal,  String leadStatusFilter,  String campaignFilter,  String searchQuery,  bool isLoading,  bool isMutating,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _CrmAdsControllerState() when $default != null:
return $default(_that.days,_that.analytics,_that.campaigns,_that.conversations,_that.conversationsTotal,_that.leadStatusFilter,_that.campaignFilter,_that.searchQuery,_that.isLoading,_that.isMutating,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _CrmAdsControllerState extends CrmAdsControllerState {
  const _CrmAdsControllerState({this.days = 30, this.analytics,  List<CrmAdCampaign> campaigns = const [],  List<CrmAdConversation> conversations = const [], this.conversationsTotal = 0, this.leadStatusFilter = 'all', this.campaignFilter = 'all', this.searchQuery = '', this.isLoading = true, this.isMutating = false, this.errorMessage}): _campaigns = campaigns,_conversations = conversations,super._();
  

@override@JsonKey() final  int days;
@override final  CrmAdsAnalytics? analytics;
 final  List<CrmAdCampaign> _campaigns;
@override@JsonKey() List<CrmAdCampaign> get campaigns {
  if (_campaigns is EqualUnmodifiableListView) return _campaigns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_campaigns);
}

 final  List<CrmAdConversation> _conversations;
@override@JsonKey() List<CrmAdConversation> get conversations {
  if (_conversations is EqualUnmodifiableListView) return _conversations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_conversations);
}

@override@JsonKey() final  int conversationsTotal;
@override@JsonKey() final  String leadStatusFilter;
@override@JsonKey() final  String campaignFilter;
@override@JsonKey() final  String searchQuery;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isMutating;
@override final  String? errorMessage;

/// Create a copy of CrmAdsControllerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CrmAdsControllerStateCopyWith<_CrmAdsControllerState> get copyWith => __$CrmAdsControllerStateCopyWithImpl<_CrmAdsControllerState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CrmAdsControllerState&&(identical(other.days, days) || other.days == days)&&(identical(other.analytics, analytics) || other.analytics == analytics)&&const DeepCollectionEquality().equals(other.campaigns, _campaigns)&&const DeepCollectionEquality().equals(other.conversations, _conversations)&&(identical(other.conversationsTotal, conversationsTotal) || other.conversationsTotal == conversationsTotal)&&(identical(other.leadStatusFilter, leadStatusFilter) || other.leadStatusFilter == leadStatusFilter)&&(identical(other.campaignFilter, campaignFilter) || other.campaignFilter == campaignFilter)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isMutating, isMutating) || other.isMutating == isMutating)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,days,analytics,const DeepCollectionEquality().hash(_campaigns),const DeepCollectionEquality().hash(_conversations),conversationsTotal,leadStatusFilter,campaignFilter,searchQuery,isLoading,isMutating,errorMessage);
}

@override
String toString() {
    return 'CrmAdsControllerState(days: $days, analytics: $analytics, campaigns: $campaigns, conversations: $conversations, conversationsTotal: $conversationsTotal, leadStatusFilter: $leadStatusFilter, campaignFilter: $campaignFilter, searchQuery: $searchQuery, isLoading: $isLoading, isMutating: $isMutating, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$CrmAdsControllerStateCopyWith<$Res> implements $CrmAdsControllerStateCopyWith<$Res> {
  factory _$CrmAdsControllerStateCopyWith(_CrmAdsControllerState value, $Res Function(_CrmAdsControllerState) _then) = __$CrmAdsControllerStateCopyWithImpl;
@override @useResult
$Res call({
 int days, CrmAdsAnalytics? analytics, List<CrmAdCampaign> campaigns, List<CrmAdConversation> conversations, int conversationsTotal, String leadStatusFilter, String campaignFilter, String searchQuery, bool isLoading, bool isMutating, String? errorMessage
});




}
/// @nodoc
class __$CrmAdsControllerStateCopyWithImpl<$Res>
    implements _$CrmAdsControllerStateCopyWith<$Res> {
  __$CrmAdsControllerStateCopyWithImpl(this._self, this._then);

  final _CrmAdsControllerState _self;
  final $Res Function(_CrmAdsControllerState) _then;

/// Create a copy of CrmAdsControllerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? days = null,Object? analytics = freezed,Object? campaigns = null,Object? conversations = null,Object? conversationsTotal = null,Object? leadStatusFilter = null,Object? campaignFilter = null,Object? searchQuery = null,Object? isLoading = null,Object? isMutating = null,Object? errorMessage = freezed,}) {
  return _then(_CrmAdsControllerState(
days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int,analytics: freezed == analytics ? _self.analytics : analytics // ignore: cast_nullable_to_non_nullable
as CrmAdsAnalytics?,campaigns: null == campaigns ? _self._campaigns : campaigns // ignore: cast_nullable_to_non_nullable
as List<CrmAdCampaign>,conversations: null == conversations ? _self._conversations : conversations // ignore: cast_nullable_to_non_nullable
as List<CrmAdConversation>,conversationsTotal: null == conversationsTotal ? _self.conversationsTotal : conversationsTotal // ignore: cast_nullable_to_non_nullable
as int,leadStatusFilter: null == leadStatusFilter ? _self.leadStatusFilter : leadStatusFilter // ignore: cast_nullable_to_non_nullable
as String,campaignFilter: null == campaignFilter ? _self.campaignFilter : campaignFilter // ignore: cast_nullable_to_non_nullable
as String,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
