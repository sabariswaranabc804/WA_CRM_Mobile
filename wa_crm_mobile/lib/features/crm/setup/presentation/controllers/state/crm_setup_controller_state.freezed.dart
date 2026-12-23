// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'crm_setup_controller_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CrmSetupControllerState {

 CrmSettingsData? get settings; List<CrmAssignmentRule> get rules; List<CrmTeamItem> get teams; List<CrmLeadOwnerOption> get owners; List<CrmPipeline> get pipelines; String get chatbotRouting; String get adsRouting; bool get routingDirty; bool get isLoading; bool get isMutating; String? get errorMessage;
/// Create a copy of CrmSetupControllerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrmSetupControllerStateCopyWith<CrmSetupControllerState> get copyWith => _$CrmSetupControllerStateCopyWithImpl<CrmSetupControllerState>(this as CrmSetupControllerState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CrmSetupControllerState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CrmSetupControllerState&&(identical(other.settings, _this.settings) || other.settings == _this.settings)&&const DeepCollectionEquality().equals(other.rules, _this.rules)&&const DeepCollectionEquality().equals(other.teams, _this.teams)&&const DeepCollectionEquality().equals(other.owners, _this.owners)&&const DeepCollectionEquality().equals(other.pipelines, _this.pipelines)&&(identical(other.chatbotRouting, _this.chatbotRouting) || other.chatbotRouting == _this.chatbotRouting)&&(identical(other.adsRouting, _this.adsRouting) || other.adsRouting == _this.adsRouting)&&(identical(other.routingDirty, _this.routingDirty) || other.routingDirty == _this.routingDirty)&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.isMutating, _this.isMutating) || other.isMutating == _this.isMutating)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as CrmSetupControllerState;
  return Object.hash(runtimeType,_this.settings,const DeepCollectionEquality().hash(_this.rules),const DeepCollectionEquality().hash(_this.teams),const DeepCollectionEquality().hash(_this.owners),const DeepCollectionEquality().hash(_this.pipelines),_this.chatbotRouting,_this.adsRouting,_this.routingDirty,_this.isLoading,_this.isMutating,_this.errorMessage);
}

@override
String toString() {
  final _this = this as CrmSetupControllerState;
  return 'CrmSetupControllerState(settings: ${_this.settings}, rules: ${_this.rules}, teams: ${_this.teams}, owners: ${_this.owners}, pipelines: ${_this.pipelines}, chatbotRouting: ${_this.chatbotRouting}, adsRouting: ${_this.adsRouting}, routingDirty: ${_this.routingDirty}, isLoading: ${_this.isLoading}, isMutating: ${_this.isMutating}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $CrmSetupControllerStateCopyWith<$Res>  {
  factory $CrmSetupControllerStateCopyWith(CrmSetupControllerState value, $Res Function(CrmSetupControllerState) _then) = _$CrmSetupControllerStateCopyWithImpl;
@useResult
$Res call({
 CrmSettingsData? settings, List<CrmAssignmentRule> rules, List<CrmTeamItem> teams, List<CrmLeadOwnerOption> owners, List<CrmPipeline> pipelines, String chatbotRouting, String adsRouting, bool routingDirty, bool isLoading, bool isMutating, String? errorMessage
});




}
/// @nodoc
class _$CrmSetupControllerStateCopyWithImpl<$Res>
    implements $CrmSetupControllerStateCopyWith<$Res> {
  _$CrmSetupControllerStateCopyWithImpl(this._self, this._then);

  final CrmSetupControllerState _self;
  final $Res Function(CrmSetupControllerState) _then;

/// Create a copy of CrmSetupControllerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? settings = freezed,Object? rules = null,Object? teams = null,Object? owners = null,Object? pipelines = null,Object? chatbotRouting = null,Object? adsRouting = null,Object? routingDirty = null,Object? isLoading = null,Object? isMutating = null,Object? errorMessage = freezed,}) {
  return _then(CrmSetupControllerState(
settings: freezed == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as CrmSettingsData?,rules: null == rules ? _self.rules : rules // ignore: cast_nullable_to_non_nullable
as List<CrmAssignmentRule>,teams: null == teams ? _self.teams : teams // ignore: cast_nullable_to_non_nullable
as List<CrmTeamItem>,owners: null == owners ? _self.owners : owners // ignore: cast_nullable_to_non_nullable
as List<CrmLeadOwnerOption>,pipelines: null == pipelines ? _self.pipelines : pipelines // ignore: cast_nullable_to_non_nullable
as List<CrmPipeline>,chatbotRouting: null == chatbotRouting ? _self.chatbotRouting : chatbotRouting // ignore: cast_nullable_to_non_nullable
as String,adsRouting: null == adsRouting ? _self.adsRouting : adsRouting // ignore: cast_nullable_to_non_nullable
as String,routingDirty: null == routingDirty ? _self.routingDirty : routingDirty // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CrmSetupControllerState].
extension CrmSetupControllerStatePatterns on CrmSetupControllerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CrmSetupControllerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CrmSetupControllerState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CrmSetupControllerState value)  $default,){
final _that = this;
switch (_that) {
case _CrmSetupControllerState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CrmSetupControllerState value)?  $default,){
final _that = this;
switch (_that) {
case _CrmSetupControllerState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CrmSettingsData? settings,  List<CrmAssignmentRule> rules,  List<CrmTeamItem> teams,  List<CrmLeadOwnerOption> owners,  List<CrmPipeline> pipelines,  String chatbotRouting,  String adsRouting,  bool routingDirty,  bool isLoading,  bool isMutating,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CrmSetupControllerState() when $default != null:
return $default(_that.settings,_that.rules,_that.teams,_that.owners,_that.pipelines,_that.chatbotRouting,_that.adsRouting,_that.routingDirty,_that.isLoading,_that.isMutating,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CrmSettingsData? settings,  List<CrmAssignmentRule> rules,  List<CrmTeamItem> teams,  List<CrmLeadOwnerOption> owners,  List<CrmPipeline> pipelines,  String chatbotRouting,  String adsRouting,  bool routingDirty,  bool isLoading,  bool isMutating,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _CrmSetupControllerState():
return $default(_that.settings,_that.rules,_that.teams,_that.owners,_that.pipelines,_that.chatbotRouting,_that.adsRouting,_that.routingDirty,_that.isLoading,_that.isMutating,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CrmSettingsData? settings,  List<CrmAssignmentRule> rules,  List<CrmTeamItem> teams,  List<CrmLeadOwnerOption> owners,  List<CrmPipeline> pipelines,  String chatbotRouting,  String adsRouting,  bool routingDirty,  bool isLoading,  bool isMutating,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _CrmSetupControllerState() when $default != null:
return $default(_that.settings,_that.rules,_that.teams,_that.owners,_that.pipelines,_that.chatbotRouting,_that.adsRouting,_that.routingDirty,_that.isLoading,_that.isMutating,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _CrmSetupControllerState extends CrmSetupControllerState {
  const _CrmSetupControllerState({this.settings,  List<CrmAssignmentRule> rules = const [],  List<CrmTeamItem> teams = const [],  List<CrmLeadOwnerOption> owners = const [],  List<CrmPipeline> pipelines = const [], this.chatbotRouting = 'lead', this.adsRouting = 'lead', this.routingDirty = false, this.isLoading = true, this.isMutating = false, this.errorMessage}): _rules = rules,_teams = teams,_owners = owners,_pipelines = pipelines,super._();
  

@override final  CrmSettingsData? settings;
 final  List<CrmAssignmentRule> _rules;
@override@JsonKey() List<CrmAssignmentRule> get rules {
  if (_rules is EqualUnmodifiableListView) return _rules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rules);
}

 final  List<CrmTeamItem> _teams;
@override@JsonKey() List<CrmTeamItem> get teams {
  if (_teams is EqualUnmodifiableListView) return _teams;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_teams);
}

 final  List<CrmLeadOwnerOption> _owners;
@override@JsonKey() List<CrmLeadOwnerOption> get owners {
  if (_owners is EqualUnmodifiableListView) return _owners;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_owners);
}

 final  List<CrmPipeline> _pipelines;
@override@JsonKey() List<CrmPipeline> get pipelines {
  if (_pipelines is EqualUnmodifiableListView) return _pipelines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pipelines);
}

@override@JsonKey() final  String chatbotRouting;
@override@JsonKey() final  String adsRouting;
@override@JsonKey() final  bool routingDirty;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isMutating;
@override final  String? errorMessage;

/// Create a copy of CrmSetupControllerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CrmSetupControllerStateCopyWith<_CrmSetupControllerState> get copyWith => __$CrmSetupControllerStateCopyWithImpl<_CrmSetupControllerState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CrmSetupControllerState&&(identical(other.settings, settings) || other.settings == settings)&&const DeepCollectionEquality().equals(other.rules, _rules)&&const DeepCollectionEquality().equals(other.teams, _teams)&&const DeepCollectionEquality().equals(other.owners, _owners)&&const DeepCollectionEquality().equals(other.pipelines, _pipelines)&&(identical(other.chatbotRouting, chatbotRouting) || other.chatbotRouting == chatbotRouting)&&(identical(other.adsRouting, adsRouting) || other.adsRouting == adsRouting)&&(identical(other.routingDirty, routingDirty) || other.routingDirty == routingDirty)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isMutating, isMutating) || other.isMutating == isMutating)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,settings,const DeepCollectionEquality().hash(_rules),const DeepCollectionEquality().hash(_teams),const DeepCollectionEquality().hash(_owners),const DeepCollectionEquality().hash(_pipelines),chatbotRouting,adsRouting,routingDirty,isLoading,isMutating,errorMessage);
}

@override
String toString() {
    return 'CrmSetupControllerState(settings: $settings, rules: $rules, teams: $teams, owners: $owners, pipelines: $pipelines, chatbotRouting: $chatbotRouting, adsRouting: $adsRouting, routingDirty: $routingDirty, isLoading: $isLoading, isMutating: $isMutating, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$CrmSetupControllerStateCopyWith<$Res> implements $CrmSetupControllerStateCopyWith<$Res> {
  factory _$CrmSetupControllerStateCopyWith(_CrmSetupControllerState value, $Res Function(_CrmSetupControllerState) _then) = __$CrmSetupControllerStateCopyWithImpl;
@override @useResult
$Res call({
 CrmSettingsData? settings, List<CrmAssignmentRule> rules, List<CrmTeamItem> teams, List<CrmLeadOwnerOption> owners, List<CrmPipeline> pipelines, String chatbotRouting, String adsRouting, bool routingDirty, bool isLoading, bool isMutating, String? errorMessage
});




}
/// @nodoc
class __$CrmSetupControllerStateCopyWithImpl<$Res>
    implements _$CrmSetupControllerStateCopyWith<$Res> {
  __$CrmSetupControllerStateCopyWithImpl(this._self, this._then);

  final _CrmSetupControllerState _self;
  final $Res Function(_CrmSetupControllerState) _then;

/// Create a copy of CrmSetupControllerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? settings = freezed,Object? rules = null,Object? teams = null,Object? owners = null,Object? pipelines = null,Object? chatbotRouting = null,Object? adsRouting = null,Object? routingDirty = null,Object? isLoading = null,Object? isMutating = null,Object? errorMessage = freezed,}) {
  return _then(_CrmSetupControllerState(
settings: freezed == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as CrmSettingsData?,rules: null == rules ? _self._rules : rules // ignore: cast_nullable_to_non_nullable
as List<CrmAssignmentRule>,teams: null == teams ? _self._teams : teams // ignore: cast_nullable_to_non_nullable
as List<CrmTeamItem>,owners: null == owners ? _self._owners : owners // ignore: cast_nullable_to_non_nullable
as List<CrmLeadOwnerOption>,pipelines: null == pipelines ? _self._pipelines : pipelines // ignore: cast_nullable_to_non_nullable
as List<CrmPipeline>,chatbotRouting: null == chatbotRouting ? _self.chatbotRouting : chatbotRouting // ignore: cast_nullable_to_non_nullable
as String,adsRouting: null == adsRouting ? _self.adsRouting : adsRouting // ignore: cast_nullable_to_non_nullable
as String,routingDirty: null == routingDirty ? _self.routingDirty : routingDirty // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
