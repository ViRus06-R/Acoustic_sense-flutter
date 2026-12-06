// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'queries.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SiteScope {

 String? get siteId; String? get lineId;
/// Create a copy of SiteScope
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SiteScopeCopyWith<SiteScope> get copyWith => _$SiteScopeCopyWithImpl<SiteScope>(this as SiteScope, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SiteScope;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SiteScope&&(identical(other.siteId, _this.siteId) || other.siteId == _this.siteId)&&(identical(other.lineId, _this.lineId) || other.lineId == _this.lineId));
}


@override
int get hashCode {
  final _this = this as SiteScope;
  return Object.hash(runtimeType,_this.siteId,_this.lineId);
}

@override
String toString() {
  final _this = this as SiteScope;
  return 'SiteScope(siteId: ${_this.siteId}, lineId: ${_this.lineId})';
}


}

/// @nodoc
abstract mixin class $SiteScopeCopyWith<$Res>  {
  factory $SiteScopeCopyWith(SiteScope value, $Res Function(SiteScope) _then) = _$SiteScopeCopyWithImpl;
@useResult
$Res call({
 String? siteId, String? lineId
});




}
/// @nodoc
class _$SiteScopeCopyWithImpl<$Res>
    implements $SiteScopeCopyWith<$Res> {
  _$SiteScopeCopyWithImpl(this._self, this._then);

  final SiteScope _self;
  final $Res Function(SiteScope) _then;

/// Create a copy of SiteScope
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? siteId = freezed,Object? lineId = freezed,}) {
  return _then(SiteScope(
siteId: freezed == siteId ? _self.siteId : siteId // ignore: cast_nullable_to_non_nullable
as String?,lineId: freezed == lineId ? _self.lineId : lineId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SiteScope].
extension SiteScopePatterns on SiteScope {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SiteScope value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SiteScope() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SiteScope value)  $default,){
final _that = this;
switch (_that) {
case _SiteScope():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SiteScope value)?  $default,){
final _that = this;
switch (_that) {
case _SiteScope() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? siteId,  String? lineId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SiteScope() when $default != null:
return $default(_that.siteId,_that.lineId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? siteId,  String? lineId)  $default,) {final _that = this;
switch (_that) {
case _SiteScope():
return $default(_that.siteId,_that.lineId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? siteId,  String? lineId)?  $default,) {final _that = this;
switch (_that) {
case _SiteScope() when $default != null:
return $default(_that.siteId,_that.lineId);case _:
  return null;

}
}

}

/// @nodoc


class _SiteScope extends SiteScope {
  const _SiteScope({this.siteId, this.lineId}): super._();
  

@override final  String? siteId;
@override final  String? lineId;

/// Create a copy of SiteScope
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SiteScopeCopyWith<_SiteScope> get copyWith => __$SiteScopeCopyWithImpl<_SiteScope>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SiteScope&&(identical(other.siteId, siteId) || other.siteId == siteId)&&(identical(other.lineId, lineId) || other.lineId == lineId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,siteId,lineId);
}

@override
String toString() {
    return 'SiteScope(siteId: $siteId, lineId: $lineId)';
}


}

/// @nodoc
abstract mixin class _$SiteScopeCopyWith<$Res> implements $SiteScopeCopyWith<$Res> {
  factory _$SiteScopeCopyWith(_SiteScope value, $Res Function(_SiteScope) _then) = __$SiteScopeCopyWithImpl;
@override @useResult
$Res call({
 String? siteId, String? lineId
});




}
/// @nodoc
class __$SiteScopeCopyWithImpl<$Res>
    implements _$SiteScopeCopyWith<$Res> {
  __$SiteScopeCopyWithImpl(this._self, this._then);

  final _SiteScope _self;
  final $Res Function(_SiteScope) _then;

/// Create a copy of SiteScope
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? siteId = freezed,Object? lineId = freezed,}) {
  return _then(_SiteScope(
siteId: freezed == siteId ? _self.siteId : siteId // ignore: cast_nullable_to_non_nullable
as String?,lineId: freezed == lineId ? _self.lineId : lineId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$MachineQuery {

 SiteScope get scope; String get search; Set<MachineType> get types; Set<MachineStatus> get statuses; Set<String> get lineIds; MachineSort get sort;
/// Create a copy of MachineQuery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MachineQueryCopyWith<MachineQuery> get copyWith => _$MachineQueryCopyWithImpl<MachineQuery>(this as MachineQuery, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MachineQuery;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MachineQuery&&(identical(other.scope, _this.scope) || other.scope == _this.scope)&&(identical(other.search, _this.search) || other.search == _this.search)&&const DeepCollectionEquality().equals(other.types, _this.types)&&const DeepCollectionEquality().equals(other.statuses, _this.statuses)&&const DeepCollectionEquality().equals(other.lineIds, _this.lineIds)&&(identical(other.sort, _this.sort) || other.sort == _this.sort));
}


@override
int get hashCode {
  final _this = this as MachineQuery;
  return Object.hash(runtimeType,_this.scope,_this.search,const DeepCollectionEquality().hash(_this.types),const DeepCollectionEquality().hash(_this.statuses),const DeepCollectionEquality().hash(_this.lineIds),_this.sort);
}

@override
String toString() {
  final _this = this as MachineQuery;
  return 'MachineQuery(scope: ${_this.scope}, search: ${_this.search}, types: ${_this.types}, statuses: ${_this.statuses}, lineIds: ${_this.lineIds}, sort: ${_this.sort})';
}


}

/// @nodoc
abstract mixin class $MachineQueryCopyWith<$Res>  {
  factory $MachineQueryCopyWith(MachineQuery value, $Res Function(MachineQuery) _then) = _$MachineQueryCopyWithImpl;
@useResult
$Res call({
 SiteScope scope, String search, Set<MachineType> types, Set<MachineStatus> statuses, Set<String> lineIds, MachineSort sort
});


$SiteScopeCopyWith<$Res> get scope;

}
/// @nodoc
class _$MachineQueryCopyWithImpl<$Res>
    implements $MachineQueryCopyWith<$Res> {
  _$MachineQueryCopyWithImpl(this._self, this._then);

  final MachineQuery _self;
  final $Res Function(MachineQuery) _then;

/// Create a copy of MachineQuery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? scope = null,Object? search = null,Object? types = null,Object? statuses = null,Object? lineIds = null,Object? sort = null,}) {
  return _then(MachineQuery(
scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as SiteScope,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,types: null == types ? _self.types : types // ignore: cast_nullable_to_non_nullable
as Set<MachineType>,statuses: null == statuses ? _self.statuses : statuses // ignore: cast_nullable_to_non_nullable
as Set<MachineStatus>,lineIds: null == lineIds ? _self.lineIds : lineIds // ignore: cast_nullable_to_non_nullable
as Set<String>,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as MachineSort,
  ));
}
/// Create a copy of MachineQuery
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SiteScopeCopyWith<$Res> get scope {
  
  return $SiteScopeCopyWith<$Res>(_self.scope, (value) {
    return _then(_self.copyWith(scope: value));
  });
}
}


/// Adds pattern-matching-related methods to [MachineQuery].
extension MachineQueryPatterns on MachineQuery {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MachineQuery value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MachineQuery() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MachineQuery value)  $default,){
final _that = this;
switch (_that) {
case _MachineQuery():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MachineQuery value)?  $default,){
final _that = this;
switch (_that) {
case _MachineQuery() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SiteScope scope,  String search,  Set<MachineType> types,  Set<MachineStatus> statuses,  Set<String> lineIds,  MachineSort sort)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MachineQuery() when $default != null:
return $default(_that.scope,_that.search,_that.types,_that.statuses,_that.lineIds,_that.sort);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SiteScope scope,  String search,  Set<MachineType> types,  Set<MachineStatus> statuses,  Set<String> lineIds,  MachineSort sort)  $default,) {final _that = this;
switch (_that) {
case _MachineQuery():
return $default(_that.scope,_that.search,_that.types,_that.statuses,_that.lineIds,_that.sort);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SiteScope scope,  String search,  Set<MachineType> types,  Set<MachineStatus> statuses,  Set<String> lineIds,  MachineSort sort)?  $default,) {final _that = this;
switch (_that) {
case _MachineQuery() when $default != null:
return $default(_that.scope,_that.search,_that.types,_that.statuses,_that.lineIds,_that.sort);case _:
  return null;

}
}

}

/// @nodoc


class _MachineQuery extends MachineQuery {
  const _MachineQuery({this.scope = const SiteScope(), this.search = '',  Set<MachineType> types = const <MachineType>{},  Set<MachineStatus> statuses = const <MachineStatus>{},  Set<String> lineIds = const <String>{}, this.sort = MachineSort.severity}): _types = types,_statuses = statuses,_lineIds = lineIds,super._();
  

@override@JsonKey() final  SiteScope scope;
@override@JsonKey() final  String search;
 final  Set<MachineType> _types;
@override@JsonKey() Set<MachineType> get types {
  if (_types is EqualUnmodifiableSetView) return _types;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_types);
}

 final  Set<MachineStatus> _statuses;
@override@JsonKey() Set<MachineStatus> get statuses {
  if (_statuses is EqualUnmodifiableSetView) return _statuses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_statuses);
}

 final  Set<String> _lineIds;
@override@JsonKey() Set<String> get lineIds {
  if (_lineIds is EqualUnmodifiableSetView) return _lineIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_lineIds);
}

@override@JsonKey() final  MachineSort sort;

/// Create a copy of MachineQuery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MachineQueryCopyWith<_MachineQuery> get copyWith => __$MachineQueryCopyWithImpl<_MachineQuery>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MachineQuery&&(identical(other.scope, scope) || other.scope == scope)&&(identical(other.search, search) || other.search == search)&&const DeepCollectionEquality().equals(other.types, _types)&&const DeepCollectionEquality().equals(other.statuses, _statuses)&&const DeepCollectionEquality().equals(other.lineIds, _lineIds)&&(identical(other.sort, sort) || other.sort == sort));
}


@override
int get hashCode {
    return Object.hash(runtimeType,scope,search,const DeepCollectionEquality().hash(_types),const DeepCollectionEquality().hash(_statuses),const DeepCollectionEquality().hash(_lineIds),sort);
}

@override
String toString() {
    return 'MachineQuery(scope: $scope, search: $search, types: $types, statuses: $statuses, lineIds: $lineIds, sort: $sort)';
}


}

/// @nodoc
abstract mixin class _$MachineQueryCopyWith<$Res> implements $MachineQueryCopyWith<$Res> {
  factory _$MachineQueryCopyWith(_MachineQuery value, $Res Function(_MachineQuery) _then) = __$MachineQueryCopyWithImpl;
@override @useResult
$Res call({
 SiteScope scope, String search, Set<MachineType> types, Set<MachineStatus> statuses, Set<String> lineIds, MachineSort sort
});


@override $SiteScopeCopyWith<$Res> get scope;

}
/// @nodoc
class __$MachineQueryCopyWithImpl<$Res>
    implements _$MachineQueryCopyWith<$Res> {
  __$MachineQueryCopyWithImpl(this._self, this._then);

  final _MachineQuery _self;
  final $Res Function(_MachineQuery) _then;

/// Create a copy of MachineQuery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? scope = null,Object? search = null,Object? types = null,Object? statuses = null,Object? lineIds = null,Object? sort = null,}) {
  return _then(_MachineQuery(
scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as SiteScope,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,types: null == types ? _self._types : types // ignore: cast_nullable_to_non_nullable
as Set<MachineType>,statuses: null == statuses ? _self._statuses : statuses // ignore: cast_nullable_to_non_nullable
as Set<MachineStatus>,lineIds: null == lineIds ? _self._lineIds : lineIds // ignore: cast_nullable_to_non_nullable
as Set<String>,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as MachineSort,
  ));
}

/// Create a copy of MachineQuery
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SiteScopeCopyWith<$Res> get scope {
  
  return $SiteScopeCopyWith<$Res>(_self.scope, (value) {
    return _then(_self.copyWith(scope: value));
  });
}
}

/// @nodoc
mixin _$AlertQuery {

 SiteScope get scope; Set<AlertStatus> get statuses; Set<AlertSeverity> get severities; String? get machineId; String? get nodeId; DateTime? get from; DateTime? get to;
/// Create a copy of AlertQuery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlertQueryCopyWith<AlertQuery> get copyWith => _$AlertQueryCopyWithImpl<AlertQuery>(this as AlertQuery, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AlertQuery;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AlertQuery&&(identical(other.scope, _this.scope) || other.scope == _this.scope)&&const DeepCollectionEquality().equals(other.statuses, _this.statuses)&&const DeepCollectionEquality().equals(other.severities, _this.severities)&&(identical(other.machineId, _this.machineId) || other.machineId == _this.machineId)&&(identical(other.nodeId, _this.nodeId) || other.nodeId == _this.nodeId)&&(identical(other.from, _this.from) || other.from == _this.from)&&(identical(other.to, _this.to) || other.to == _this.to));
}


@override
int get hashCode {
  final _this = this as AlertQuery;
  return Object.hash(runtimeType,_this.scope,const DeepCollectionEquality().hash(_this.statuses),const DeepCollectionEquality().hash(_this.severities),_this.machineId,_this.nodeId,_this.from,_this.to);
}

@override
String toString() {
  final _this = this as AlertQuery;
  return 'AlertQuery(scope: ${_this.scope}, statuses: ${_this.statuses}, severities: ${_this.severities}, machineId: ${_this.machineId}, nodeId: ${_this.nodeId}, from: ${_this.from}, to: ${_this.to})';
}


}

/// @nodoc
abstract mixin class $AlertQueryCopyWith<$Res>  {
  factory $AlertQueryCopyWith(AlertQuery value, $Res Function(AlertQuery) _then) = _$AlertQueryCopyWithImpl;
@useResult
$Res call({
 SiteScope scope, Set<AlertStatus> statuses, Set<AlertSeverity> severities, String? machineId, String? nodeId, DateTime? from, DateTime? to
});


$SiteScopeCopyWith<$Res> get scope;

}
/// @nodoc
class _$AlertQueryCopyWithImpl<$Res>
    implements $AlertQueryCopyWith<$Res> {
  _$AlertQueryCopyWithImpl(this._self, this._then);

  final AlertQuery _self;
  final $Res Function(AlertQuery) _then;

/// Create a copy of AlertQuery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? scope = null,Object? statuses = null,Object? severities = null,Object? machineId = freezed,Object? nodeId = freezed,Object? from = freezed,Object? to = freezed,}) {
  return _then(AlertQuery(
scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as SiteScope,statuses: null == statuses ? _self.statuses : statuses // ignore: cast_nullable_to_non_nullable
as Set<AlertStatus>,severities: null == severities ? _self.severities : severities // ignore: cast_nullable_to_non_nullable
as Set<AlertSeverity>,machineId: freezed == machineId ? _self.machineId : machineId // ignore: cast_nullable_to_non_nullable
as String?,nodeId: freezed == nodeId ? _self.nodeId : nodeId // ignore: cast_nullable_to_non_nullable
as String?,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime?,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of AlertQuery
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SiteScopeCopyWith<$Res> get scope {
  
  return $SiteScopeCopyWith<$Res>(_self.scope, (value) {
    return _then(_self.copyWith(scope: value));
  });
}
}


/// Adds pattern-matching-related methods to [AlertQuery].
extension AlertQueryPatterns on AlertQuery {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AlertQuery value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AlertQuery() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AlertQuery value)  $default,){
final _that = this;
switch (_that) {
case _AlertQuery():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AlertQuery value)?  $default,){
final _that = this;
switch (_that) {
case _AlertQuery() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SiteScope scope,  Set<AlertStatus> statuses,  Set<AlertSeverity> severities,  String? machineId,  String? nodeId,  DateTime? from,  DateTime? to)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AlertQuery() when $default != null:
return $default(_that.scope,_that.statuses,_that.severities,_that.machineId,_that.nodeId,_that.from,_that.to);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SiteScope scope,  Set<AlertStatus> statuses,  Set<AlertSeverity> severities,  String? machineId,  String? nodeId,  DateTime? from,  DateTime? to)  $default,) {final _that = this;
switch (_that) {
case _AlertQuery():
return $default(_that.scope,_that.statuses,_that.severities,_that.machineId,_that.nodeId,_that.from,_that.to);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SiteScope scope,  Set<AlertStatus> statuses,  Set<AlertSeverity> severities,  String? machineId,  String? nodeId,  DateTime? from,  DateTime? to)?  $default,) {final _that = this;
switch (_that) {
case _AlertQuery() when $default != null:
return $default(_that.scope,_that.statuses,_that.severities,_that.machineId,_that.nodeId,_that.from,_that.to);case _:
  return null;

}
}

}

/// @nodoc


class _AlertQuery extends AlertQuery {
  const _AlertQuery({this.scope = const SiteScope(),  Set<AlertStatus> statuses = const <AlertStatus>{},  Set<AlertSeverity> severities = const <AlertSeverity>{}, this.machineId, this.nodeId, this.from, this.to}): _statuses = statuses,_severities = severities,super._();
  

@override@JsonKey() final  SiteScope scope;
 final  Set<AlertStatus> _statuses;
@override@JsonKey() Set<AlertStatus> get statuses {
  if (_statuses is EqualUnmodifiableSetView) return _statuses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_statuses);
}

 final  Set<AlertSeverity> _severities;
@override@JsonKey() Set<AlertSeverity> get severities {
  if (_severities is EqualUnmodifiableSetView) return _severities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_severities);
}

@override final  String? machineId;
@override final  String? nodeId;
@override final  DateTime? from;
@override final  DateTime? to;

/// Create a copy of AlertQuery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AlertQueryCopyWith<_AlertQuery> get copyWith => __$AlertQueryCopyWithImpl<_AlertQuery>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AlertQuery&&(identical(other.scope, scope) || other.scope == scope)&&const DeepCollectionEquality().equals(other.statuses, _statuses)&&const DeepCollectionEquality().equals(other.severities, _severities)&&(identical(other.machineId, machineId) || other.machineId == machineId)&&(identical(other.nodeId, nodeId) || other.nodeId == nodeId)&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to));
}


@override
int get hashCode {
    return Object.hash(runtimeType,scope,const DeepCollectionEquality().hash(_statuses),const DeepCollectionEquality().hash(_severities),machineId,nodeId,from,to);
}

@override
String toString() {
    return 'AlertQuery(scope: $scope, statuses: $statuses, severities: $severities, machineId: $machineId, nodeId: $nodeId, from: $from, to: $to)';
}


}

/// @nodoc
abstract mixin class _$AlertQueryCopyWith<$Res> implements $AlertQueryCopyWith<$Res> {
  factory _$AlertQueryCopyWith(_AlertQuery value, $Res Function(_AlertQuery) _then) = __$AlertQueryCopyWithImpl;
@override @useResult
$Res call({
 SiteScope scope, Set<AlertStatus> statuses, Set<AlertSeverity> severities, String? machineId, String? nodeId, DateTime? from, DateTime? to
});


@override $SiteScopeCopyWith<$Res> get scope;

}
/// @nodoc
class __$AlertQueryCopyWithImpl<$Res>
    implements _$AlertQueryCopyWith<$Res> {
  __$AlertQueryCopyWithImpl(this._self, this._then);

  final _AlertQuery _self;
  final $Res Function(_AlertQuery) _then;

/// Create a copy of AlertQuery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? scope = null,Object? statuses = null,Object? severities = null,Object? machineId = freezed,Object? nodeId = freezed,Object? from = freezed,Object? to = freezed,}) {
  return _then(_AlertQuery(
scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as SiteScope,statuses: null == statuses ? _self._statuses : statuses // ignore: cast_nullable_to_non_nullable
as Set<AlertStatus>,severities: null == severities ? _self._severities : severities // ignore: cast_nullable_to_non_nullable
as Set<AlertSeverity>,machineId: freezed == machineId ? _self.machineId : machineId // ignore: cast_nullable_to_non_nullable
as String?,nodeId: freezed == nodeId ? _self.nodeId : nodeId // ignore: cast_nullable_to_non_nullable
as String?,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime?,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of AlertQuery
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SiteScopeCopyWith<$Res> get scope {
  
  return $SiteScopeCopyWith<$Res>(_self.scope, (value) {
    return _then(_self.copyWith(scope: value));
  });
}
}

/// @nodoc
mixin _$NodeQuery {

 SiteScope get scope; Set<NodeStatus> get statuses; String? get firmware; bool get outdatedOnly; bool get pendingLogsOnly;
/// Create a copy of NodeQuery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NodeQueryCopyWith<NodeQuery> get copyWith => _$NodeQueryCopyWithImpl<NodeQuery>(this as NodeQuery, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NodeQuery;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NodeQuery&&(identical(other.scope, _this.scope) || other.scope == _this.scope)&&const DeepCollectionEquality().equals(other.statuses, _this.statuses)&&(identical(other.firmware, _this.firmware) || other.firmware == _this.firmware)&&(identical(other.outdatedOnly, _this.outdatedOnly) || other.outdatedOnly == _this.outdatedOnly)&&(identical(other.pendingLogsOnly, _this.pendingLogsOnly) || other.pendingLogsOnly == _this.pendingLogsOnly));
}


@override
int get hashCode {
  final _this = this as NodeQuery;
  return Object.hash(runtimeType,_this.scope,const DeepCollectionEquality().hash(_this.statuses),_this.firmware,_this.outdatedOnly,_this.pendingLogsOnly);
}

@override
String toString() {
  final _this = this as NodeQuery;
  return 'NodeQuery(scope: ${_this.scope}, statuses: ${_this.statuses}, firmware: ${_this.firmware}, outdatedOnly: ${_this.outdatedOnly}, pendingLogsOnly: ${_this.pendingLogsOnly})';
}


}

/// @nodoc
abstract mixin class $NodeQueryCopyWith<$Res>  {
  factory $NodeQueryCopyWith(NodeQuery value, $Res Function(NodeQuery) _then) = _$NodeQueryCopyWithImpl;
@useResult
$Res call({
 SiteScope scope, Set<NodeStatus> statuses, String? firmware, bool outdatedOnly, bool pendingLogsOnly
});


$SiteScopeCopyWith<$Res> get scope;

}
/// @nodoc
class _$NodeQueryCopyWithImpl<$Res>
    implements $NodeQueryCopyWith<$Res> {
  _$NodeQueryCopyWithImpl(this._self, this._then);

  final NodeQuery _self;
  final $Res Function(NodeQuery) _then;

/// Create a copy of NodeQuery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? scope = null,Object? statuses = null,Object? firmware = freezed,Object? outdatedOnly = null,Object? pendingLogsOnly = null,}) {
  return _then(NodeQuery(
scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as SiteScope,statuses: null == statuses ? _self.statuses : statuses // ignore: cast_nullable_to_non_nullable
as Set<NodeStatus>,firmware: freezed == firmware ? _self.firmware : firmware // ignore: cast_nullable_to_non_nullable
as String?,outdatedOnly: null == outdatedOnly ? _self.outdatedOnly : outdatedOnly // ignore: cast_nullable_to_non_nullable
as bool,pendingLogsOnly: null == pendingLogsOnly ? _self.pendingLogsOnly : pendingLogsOnly // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of NodeQuery
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SiteScopeCopyWith<$Res> get scope {
  
  return $SiteScopeCopyWith<$Res>(_self.scope, (value) {
    return _then(_self.copyWith(scope: value));
  });
}
}


/// Adds pattern-matching-related methods to [NodeQuery].
extension NodeQueryPatterns on NodeQuery {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NodeQuery value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NodeQuery() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NodeQuery value)  $default,){
final _that = this;
switch (_that) {
case _NodeQuery():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NodeQuery value)?  $default,){
final _that = this;
switch (_that) {
case _NodeQuery() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SiteScope scope,  Set<NodeStatus> statuses,  String? firmware,  bool outdatedOnly,  bool pendingLogsOnly)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NodeQuery() when $default != null:
return $default(_that.scope,_that.statuses,_that.firmware,_that.outdatedOnly,_that.pendingLogsOnly);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SiteScope scope,  Set<NodeStatus> statuses,  String? firmware,  bool outdatedOnly,  bool pendingLogsOnly)  $default,) {final _that = this;
switch (_that) {
case _NodeQuery():
return $default(_that.scope,_that.statuses,_that.firmware,_that.outdatedOnly,_that.pendingLogsOnly);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SiteScope scope,  Set<NodeStatus> statuses,  String? firmware,  bool outdatedOnly,  bool pendingLogsOnly)?  $default,) {final _that = this;
switch (_that) {
case _NodeQuery() when $default != null:
return $default(_that.scope,_that.statuses,_that.firmware,_that.outdatedOnly,_that.pendingLogsOnly);case _:
  return null;

}
}

}

/// @nodoc


class _NodeQuery extends NodeQuery {
  const _NodeQuery({this.scope = const SiteScope(),  Set<NodeStatus> statuses = const <NodeStatus>{}, this.firmware, this.outdatedOnly = false, this.pendingLogsOnly = false}): _statuses = statuses,super._();
  

@override@JsonKey() final  SiteScope scope;
 final  Set<NodeStatus> _statuses;
@override@JsonKey() Set<NodeStatus> get statuses {
  if (_statuses is EqualUnmodifiableSetView) return _statuses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_statuses);
}

@override final  String? firmware;
@override@JsonKey() final  bool outdatedOnly;
@override@JsonKey() final  bool pendingLogsOnly;

/// Create a copy of NodeQuery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NodeQueryCopyWith<_NodeQuery> get copyWith => __$NodeQueryCopyWithImpl<_NodeQuery>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NodeQuery&&(identical(other.scope, scope) || other.scope == scope)&&const DeepCollectionEquality().equals(other.statuses, _statuses)&&(identical(other.firmware, firmware) || other.firmware == firmware)&&(identical(other.outdatedOnly, outdatedOnly) || other.outdatedOnly == outdatedOnly)&&(identical(other.pendingLogsOnly, pendingLogsOnly) || other.pendingLogsOnly == pendingLogsOnly));
}


@override
int get hashCode {
    return Object.hash(runtimeType,scope,const DeepCollectionEquality().hash(_statuses),firmware,outdatedOnly,pendingLogsOnly);
}

@override
String toString() {
    return 'NodeQuery(scope: $scope, statuses: $statuses, firmware: $firmware, outdatedOnly: $outdatedOnly, pendingLogsOnly: $pendingLogsOnly)';
}


}

/// @nodoc
abstract mixin class _$NodeQueryCopyWith<$Res> implements $NodeQueryCopyWith<$Res> {
  factory _$NodeQueryCopyWith(_NodeQuery value, $Res Function(_NodeQuery) _then) = __$NodeQueryCopyWithImpl;
@override @useResult
$Res call({
 SiteScope scope, Set<NodeStatus> statuses, String? firmware, bool outdatedOnly, bool pendingLogsOnly
});


@override $SiteScopeCopyWith<$Res> get scope;

}
/// @nodoc
class __$NodeQueryCopyWithImpl<$Res>
    implements _$NodeQueryCopyWith<$Res> {
  __$NodeQueryCopyWithImpl(this._self, this._then);

  final _NodeQuery _self;
  final $Res Function(_NodeQuery) _then;

/// Create a copy of NodeQuery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? scope = null,Object? statuses = null,Object? firmware = freezed,Object? outdatedOnly = null,Object? pendingLogsOnly = null,}) {
  return _then(_NodeQuery(
scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as SiteScope,statuses: null == statuses ? _self._statuses : statuses // ignore: cast_nullable_to_non_nullable
as Set<NodeStatus>,firmware: freezed == firmware ? _self.firmware : firmware // ignore: cast_nullable_to_non_nullable
as String?,outdatedOnly: null == outdatedOnly ? _self.outdatedOnly : outdatedOnly // ignore: cast_nullable_to_non_nullable
as bool,pendingLogsOnly: null == pendingLogsOnly ? _self.pendingLogsOnly : pendingLogsOnly // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of NodeQuery
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SiteScopeCopyWith<$Res> get scope {
  
  return $SiteScopeCopyWith<$Res>(_self.scope, (value) {
    return _then(_self.copyWith(scope: value));
  });
}
}

/// @nodoc
mixin _$AuditQuery {

 String get search; String? get action; DateTime? get from; DateTime? get to;
/// Create a copy of AuditQuery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuditQueryCopyWith<AuditQuery> get copyWith => _$AuditQueryCopyWithImpl<AuditQuery>(this as AuditQuery, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AuditQuery;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuditQuery&&(identical(other.search, _this.search) || other.search == _this.search)&&(identical(other.action, _this.action) || other.action == _this.action)&&(identical(other.from, _this.from) || other.from == _this.from)&&(identical(other.to, _this.to) || other.to == _this.to));
}


@override
int get hashCode {
  final _this = this as AuditQuery;
  return Object.hash(runtimeType,_this.search,_this.action,_this.from,_this.to);
}

@override
String toString() {
  final _this = this as AuditQuery;
  return 'AuditQuery(search: ${_this.search}, action: ${_this.action}, from: ${_this.from}, to: ${_this.to})';
}


}

/// @nodoc
abstract mixin class $AuditQueryCopyWith<$Res>  {
  factory $AuditQueryCopyWith(AuditQuery value, $Res Function(AuditQuery) _then) = _$AuditQueryCopyWithImpl;
@useResult
$Res call({
 String search, String? action, DateTime? from, DateTime? to
});




}
/// @nodoc
class _$AuditQueryCopyWithImpl<$Res>
    implements $AuditQueryCopyWith<$Res> {
  _$AuditQueryCopyWithImpl(this._self, this._then);

  final AuditQuery _self;
  final $Res Function(AuditQuery) _then;

/// Create a copy of AuditQuery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? search = null,Object? action = freezed,Object? from = freezed,Object? to = freezed,}) {
  return _then(AuditQuery(
search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String?,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime?,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [AuditQuery].
extension AuditQueryPatterns on AuditQuery {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuditQuery value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuditQuery() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuditQuery value)  $default,){
final _that = this;
switch (_that) {
case _AuditQuery():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuditQuery value)?  $default,){
final _that = this;
switch (_that) {
case _AuditQuery() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String search,  String? action,  DateTime? from,  DateTime? to)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuditQuery() when $default != null:
return $default(_that.search,_that.action,_that.from,_that.to);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String search,  String? action,  DateTime? from,  DateTime? to)  $default,) {final _that = this;
switch (_that) {
case _AuditQuery():
return $default(_that.search,_that.action,_that.from,_that.to);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String search,  String? action,  DateTime? from,  DateTime? to)?  $default,) {final _that = this;
switch (_that) {
case _AuditQuery() when $default != null:
return $default(_that.search,_that.action,_that.from,_that.to);case _:
  return null;

}
}

}

/// @nodoc


class _AuditQuery implements AuditQuery {
  const _AuditQuery({this.search = '', this.action, this.from, this.to});
  

@override@JsonKey() final  String search;
@override final  String? action;
@override final  DateTime? from;
@override final  DateTime? to;

/// Create a copy of AuditQuery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuditQueryCopyWith<_AuditQuery> get copyWith => __$AuditQueryCopyWithImpl<_AuditQuery>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuditQuery&&(identical(other.search, search) || other.search == search)&&(identical(other.action, action) || other.action == action)&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to));
}


@override
int get hashCode {
    return Object.hash(runtimeType,search,action,from,to);
}

@override
String toString() {
    return 'AuditQuery(search: $search, action: $action, from: $from, to: $to)';
}


}

/// @nodoc
abstract mixin class _$AuditQueryCopyWith<$Res> implements $AuditQueryCopyWith<$Res> {
  factory _$AuditQueryCopyWith(_AuditQuery value, $Res Function(_AuditQuery) _then) = __$AuditQueryCopyWithImpl;
@override @useResult
$Res call({
 String search, String? action, DateTime? from, DateTime? to
});




}
/// @nodoc
class __$AuditQueryCopyWithImpl<$Res>
    implements _$AuditQueryCopyWith<$Res> {
  __$AuditQueryCopyWithImpl(this._self, this._then);

  final _AuditQuery _self;
  final $Res Function(_AuditQuery) _then;

/// Create a copy of AuditQuery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? search = null,Object? action = freezed,Object? from = freezed,Object? to = freezed,}) {
  return _then(_AuditQuery(
search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String?,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime?,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
