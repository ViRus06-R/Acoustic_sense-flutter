// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Line {

 String get id; String get name; String get siteId; bool get archived;
/// Create a copy of Line
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LineCopyWith<Line> get copyWith => _$LineCopyWithImpl<Line>(this as Line, _$identity);

  /// Serializes this Line to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Line;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Line&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.siteId, _this.siteId) || other.siteId == _this.siteId)&&(identical(other.archived, _this.archived) || other.archived == _this.archived));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Line;
  return Object.hash(runtimeType,_this.id,_this.name,_this.siteId,_this.archived);
}

@override
String toString() {
  final _this = this as Line;
  return 'Line(id: ${_this.id}, name: ${_this.name}, siteId: ${_this.siteId}, archived: ${_this.archived})';
}


}

/// @nodoc
abstract mixin class $LineCopyWith<$Res>  {
  factory $LineCopyWith(Line value, $Res Function(Line) _then) = _$LineCopyWithImpl;
@useResult
$Res call({
 String id, String name, String siteId, bool archived
});




}
/// @nodoc
class _$LineCopyWithImpl<$Res>
    implements $LineCopyWith<$Res> {
  _$LineCopyWithImpl(this._self, this._then);

  final Line _self;
  final $Res Function(Line) _then;

/// Create a copy of Line
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? siteId = null,Object? archived = null,}) {
  return _then(Line(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,siteId: null == siteId ? _self.siteId : siteId // ignore: cast_nullable_to_non_nullable
as String,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Line].
extension LinePatterns on Line {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Line value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Line() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Line value)  $default,){
final _that = this;
switch (_that) {
case _Line():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Line value)?  $default,){
final _that = this;
switch (_that) {
case _Line() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String siteId,  bool archived)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Line() when $default != null:
return $default(_that.id,_that.name,_that.siteId,_that.archived);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String siteId,  bool archived)  $default,) {final _that = this;
switch (_that) {
case _Line():
return $default(_that.id,_that.name,_that.siteId,_that.archived);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String siteId,  bool archived)?  $default,) {final _that = this;
switch (_that) {
case _Line() when $default != null:
return $default(_that.id,_that.name,_that.siteId,_that.archived);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Line implements Line {
  const _Line({required this.id, required this.name, required this.siteId, this.archived = false});
  factory _Line.fromJson(Map<String, dynamic> json) => _$LineFromJson(json);

@override final  String id;
@override final  String name;
@override final  String siteId;
@override@JsonKey() final  bool archived;

/// Create a copy of Line
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LineCopyWith<_Line> get copyWith => __$LineCopyWithImpl<_Line>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LineToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Line&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.siteId, siteId) || other.siteId == siteId)&&(identical(other.archived, archived) || other.archived == archived));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,siteId,archived);
}

@override
String toString() {
    return 'Line(id: $id, name: $name, siteId: $siteId, archived: $archived)';
}


}

/// @nodoc
abstract mixin class _$LineCopyWith<$Res> implements $LineCopyWith<$Res> {
  factory _$LineCopyWith(_Line value, $Res Function(_Line) _then) = __$LineCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String siteId, bool archived
});




}
/// @nodoc
class __$LineCopyWithImpl<$Res>
    implements _$LineCopyWith<$Res> {
  __$LineCopyWithImpl(this._self, this._then);

  final _Line _self;
  final $Res Function(_Line) _then;

/// Create a copy of Line
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? siteId = null,Object? archived = null,}) {
  return _then(_Line(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,siteId: null == siteId ? _self.siteId : siteId // ignore: cast_nullable_to_non_nullable
as String,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$Site {

 String get id; String get name; List<Line> get lines; bool get archived;
/// Create a copy of Site
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SiteCopyWith<Site> get copyWith => _$SiteCopyWithImpl<Site>(this as Site, _$identity);

  /// Serializes this Site to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Site;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Site&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.lines, _this.lines)&&(identical(other.archived, _this.archived) || other.archived == _this.archived));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Site;
  return Object.hash(runtimeType,_this.id,_this.name,const DeepCollectionEquality().hash(_this.lines),_this.archived);
}

@override
String toString() {
  final _this = this as Site;
  return 'Site(id: ${_this.id}, name: ${_this.name}, lines: ${_this.lines}, archived: ${_this.archived})';
}


}

/// @nodoc
abstract mixin class $SiteCopyWith<$Res>  {
  factory $SiteCopyWith(Site value, $Res Function(Site) _then) = _$SiteCopyWithImpl;
@useResult
$Res call({
 String id, String name, List<Line> lines, bool archived
});




}
/// @nodoc
class _$SiteCopyWithImpl<$Res>
    implements $SiteCopyWith<$Res> {
  _$SiteCopyWithImpl(this._self, this._then);

  final Site _self;
  final $Res Function(Site) _then;

/// Create a copy of Site
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? lines = null,Object? archived = null,}) {
  return _then(Site(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<Line>,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Site].
extension SitePatterns on Site {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Site value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Site() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Site value)  $default,){
final _that = this;
switch (_that) {
case _Site():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Site value)?  $default,){
final _that = this;
switch (_that) {
case _Site() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  List<Line> lines,  bool archived)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Site() when $default != null:
return $default(_that.id,_that.name,_that.lines,_that.archived);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  List<Line> lines,  bool archived)  $default,) {final _that = this;
switch (_that) {
case _Site():
return $default(_that.id,_that.name,_that.lines,_that.archived);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  List<Line> lines,  bool archived)?  $default,) {final _that = this;
switch (_that) {
case _Site() when $default != null:
return $default(_that.id,_that.name,_that.lines,_that.archived);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Site implements Site {
  const _Site({required this.id, required this.name,  List<Line> lines = const <Line>[], this.archived = false}): _lines = lines;
  factory _Site.fromJson(Map<String, dynamic> json) => _$SiteFromJson(json);

@override final  String id;
@override final  String name;
 final  List<Line> _lines;
@override@JsonKey() List<Line> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}

@override@JsonKey() final  bool archived;

/// Create a copy of Site
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SiteCopyWith<_Site> get copyWith => __$SiteCopyWithImpl<_Site>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SiteToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Site&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.lines, _lines)&&(identical(other.archived, archived) || other.archived == archived));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(_lines),archived);
}

@override
String toString() {
    return 'Site(id: $id, name: $name, lines: $lines, archived: $archived)';
}


}

/// @nodoc
abstract mixin class _$SiteCopyWith<$Res> implements $SiteCopyWith<$Res> {
  factory _$SiteCopyWith(_Site value, $Res Function(_Site) _then) = __$SiteCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, List<Line> lines, bool archived
});




}
/// @nodoc
class __$SiteCopyWithImpl<$Res>
    implements _$SiteCopyWith<$Res> {
  __$SiteCopyWithImpl(this._self, this._then);

  final _Site _self;
  final $Res Function(_Site) _then;

/// Create a copy of Site
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? lines = null,Object? archived = null,}) {
  return _then(_Site(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<Line>,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$Machine {

 String get id; String get name; MachineType get type; String get siteId; String get siteName; String get lineId; String get lineName; String? get nodeId; MachineStatus get status; double get score; double get threshold; DateTime? get lastEventAt; DateTime? get lastSeenAt; List<double> get sparkline; String? get mountingNote; String? get notes; bool get archived;
/// Create a copy of Machine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MachineCopyWith<Machine> get copyWith => _$MachineCopyWithImpl<Machine>(this as Machine, _$identity);

  /// Serializes this Machine to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Machine;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Machine&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.siteId, _this.siteId) || other.siteId == _this.siteId)&&(identical(other.siteName, _this.siteName) || other.siteName == _this.siteName)&&(identical(other.lineId, _this.lineId) || other.lineId == _this.lineId)&&(identical(other.lineName, _this.lineName) || other.lineName == _this.lineName)&&(identical(other.nodeId, _this.nodeId) || other.nodeId == _this.nodeId)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.score, _this.score) || other.score == _this.score)&&(identical(other.threshold, _this.threshold) || other.threshold == _this.threshold)&&(identical(other.lastEventAt, _this.lastEventAt) || other.lastEventAt == _this.lastEventAt)&&(identical(other.lastSeenAt, _this.lastSeenAt) || other.lastSeenAt == _this.lastSeenAt)&&const DeepCollectionEquality().equals(other.sparkline, _this.sparkline)&&(identical(other.mountingNote, _this.mountingNote) || other.mountingNote == _this.mountingNote)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.archived, _this.archived) || other.archived == _this.archived));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Machine;
  return Object.hash(runtimeType,_this.id,_this.name,_this.type,_this.siteId,_this.siteName,_this.lineId,_this.lineName,_this.nodeId,_this.status,_this.score,_this.threshold,_this.lastEventAt,_this.lastSeenAt,const DeepCollectionEquality().hash(_this.sparkline),_this.mountingNote,_this.notes,_this.archived);
}

@override
String toString() {
  final _this = this as Machine;
  return 'Machine(id: ${_this.id}, name: ${_this.name}, type: ${_this.type}, siteId: ${_this.siteId}, siteName: ${_this.siteName}, lineId: ${_this.lineId}, lineName: ${_this.lineName}, nodeId: ${_this.nodeId}, status: ${_this.status}, score: ${_this.score}, threshold: ${_this.threshold}, lastEventAt: ${_this.lastEventAt}, lastSeenAt: ${_this.lastSeenAt}, sparkline: ${_this.sparkline}, mountingNote: ${_this.mountingNote}, notes: ${_this.notes}, archived: ${_this.archived})';
}


}

/// @nodoc
abstract mixin class $MachineCopyWith<$Res>  {
  factory $MachineCopyWith(Machine value, $Res Function(Machine) _then) = _$MachineCopyWithImpl;
@useResult
$Res call({
 String id, String name, MachineType type, String siteId, String siteName, String lineId, String lineName, String? nodeId, MachineStatus status, double score, double threshold, DateTime? lastEventAt, DateTime? lastSeenAt, List<double> sparkline, String? mountingNote, String? notes, bool archived
});




}
/// @nodoc
class _$MachineCopyWithImpl<$Res>
    implements $MachineCopyWith<$Res> {
  _$MachineCopyWithImpl(this._self, this._then);

  final Machine _self;
  final $Res Function(Machine) _then;

/// Create a copy of Machine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? type = null,Object? siteId = null,Object? siteName = null,Object? lineId = null,Object? lineName = null,Object? nodeId = freezed,Object? status = null,Object? score = null,Object? threshold = null,Object? lastEventAt = freezed,Object? lastSeenAt = freezed,Object? sparkline = null,Object? mountingNote = freezed,Object? notes = freezed,Object? archived = null,}) {
  return _then(Machine(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MachineType,siteId: null == siteId ? _self.siteId : siteId // ignore: cast_nullable_to_non_nullable
as String,siteName: null == siteName ? _self.siteName : siteName // ignore: cast_nullable_to_non_nullable
as String,lineId: null == lineId ? _self.lineId : lineId // ignore: cast_nullable_to_non_nullable
as String,lineName: null == lineName ? _self.lineName : lineName // ignore: cast_nullable_to_non_nullable
as String,nodeId: freezed == nodeId ? _self.nodeId : nodeId // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MachineStatus,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,threshold: null == threshold ? _self.threshold : threshold // ignore: cast_nullable_to_non_nullable
as double,lastEventAt: freezed == lastEventAt ? _self.lastEventAt : lastEventAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastSeenAt: freezed == lastSeenAt ? _self.lastSeenAt : lastSeenAt // ignore: cast_nullable_to_non_nullable
as DateTime?,sparkline: null == sparkline ? _self.sparkline : sparkline // ignore: cast_nullable_to_non_nullable
as List<double>,mountingNote: freezed == mountingNote ? _self.mountingNote : mountingNote // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Machine].
extension MachinePatterns on Machine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Machine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Machine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Machine value)  $default,){
final _that = this;
switch (_that) {
case _Machine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Machine value)?  $default,){
final _that = this;
switch (_that) {
case _Machine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  MachineType type,  String siteId,  String siteName,  String lineId,  String lineName,  String? nodeId,  MachineStatus status,  double score,  double threshold,  DateTime? lastEventAt,  DateTime? lastSeenAt,  List<double> sparkline,  String? mountingNote,  String? notes,  bool archived)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Machine() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.siteId,_that.siteName,_that.lineId,_that.lineName,_that.nodeId,_that.status,_that.score,_that.threshold,_that.lastEventAt,_that.lastSeenAt,_that.sparkline,_that.mountingNote,_that.notes,_that.archived);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  MachineType type,  String siteId,  String siteName,  String lineId,  String lineName,  String? nodeId,  MachineStatus status,  double score,  double threshold,  DateTime? lastEventAt,  DateTime? lastSeenAt,  List<double> sparkline,  String? mountingNote,  String? notes,  bool archived)  $default,) {final _that = this;
switch (_that) {
case _Machine():
return $default(_that.id,_that.name,_that.type,_that.siteId,_that.siteName,_that.lineId,_that.lineName,_that.nodeId,_that.status,_that.score,_that.threshold,_that.lastEventAt,_that.lastSeenAt,_that.sparkline,_that.mountingNote,_that.notes,_that.archived);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  MachineType type,  String siteId,  String siteName,  String lineId,  String lineName,  String? nodeId,  MachineStatus status,  double score,  double threshold,  DateTime? lastEventAt,  DateTime? lastSeenAt,  List<double> sparkline,  String? mountingNote,  String? notes,  bool archived)?  $default,) {final _that = this;
switch (_that) {
case _Machine() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.siteId,_that.siteName,_that.lineId,_that.lineName,_that.nodeId,_that.status,_that.score,_that.threshold,_that.lastEventAt,_that.lastSeenAt,_that.sparkline,_that.mountingNote,_that.notes,_that.archived);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Machine extends Machine {
  const _Machine({required this.id, required this.name, required this.type, required this.siteId, this.siteName = '', required this.lineId, this.lineName = '', this.nodeId, required this.status, required this.score, required this.threshold, this.lastEventAt, this.lastSeenAt,  List<double> sparkline = const <double>[], this.mountingNote, this.notes, this.archived = false}): _sparkline = sparkline,super._();
  factory _Machine.fromJson(Map<String, dynamic> json) => _$MachineFromJson(json);

@override final  String id;
@override final  String name;
@override final  MachineType type;
@override final  String siteId;
@override@JsonKey() final  String siteName;
@override final  String lineId;
@override@JsonKey() final  String lineName;
@override final  String? nodeId;
@override final  MachineStatus status;
@override final  double score;
@override final  double threshold;
@override final  DateTime? lastEventAt;
@override final  DateTime? lastSeenAt;
 final  List<double> _sparkline;
@override@JsonKey() List<double> get sparkline {
  if (_sparkline is EqualUnmodifiableListView) return _sparkline;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sparkline);
}

@override final  String? mountingNote;
@override final  String? notes;
@override@JsonKey() final  bool archived;

/// Create a copy of Machine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MachineCopyWith<_Machine> get copyWith => __$MachineCopyWithImpl<_Machine>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MachineToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Machine&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.siteId, siteId) || other.siteId == siteId)&&(identical(other.siteName, siteName) || other.siteName == siteName)&&(identical(other.lineId, lineId) || other.lineId == lineId)&&(identical(other.lineName, lineName) || other.lineName == lineName)&&(identical(other.nodeId, nodeId) || other.nodeId == nodeId)&&(identical(other.status, status) || other.status == status)&&(identical(other.score, score) || other.score == score)&&(identical(other.threshold, threshold) || other.threshold == threshold)&&(identical(other.lastEventAt, lastEventAt) || other.lastEventAt == lastEventAt)&&(identical(other.lastSeenAt, lastSeenAt) || other.lastSeenAt == lastSeenAt)&&const DeepCollectionEquality().equals(other.sparkline, _sparkline)&&(identical(other.mountingNote, mountingNote) || other.mountingNote == mountingNote)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.archived, archived) || other.archived == archived));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,type,siteId,siteName,lineId,lineName,nodeId,status,score,threshold,lastEventAt,lastSeenAt,const DeepCollectionEquality().hash(_sparkline),mountingNote,notes,archived);
}

@override
String toString() {
    return 'Machine(id: $id, name: $name, type: $type, siteId: $siteId, siteName: $siteName, lineId: $lineId, lineName: $lineName, nodeId: $nodeId, status: $status, score: $score, threshold: $threshold, lastEventAt: $lastEventAt, lastSeenAt: $lastSeenAt, sparkline: $sparkline, mountingNote: $mountingNote, notes: $notes, archived: $archived)';
}


}

/// @nodoc
abstract mixin class _$MachineCopyWith<$Res> implements $MachineCopyWith<$Res> {
  factory _$MachineCopyWith(_Machine value, $Res Function(_Machine) _then) = __$MachineCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, MachineType type, String siteId, String siteName, String lineId, String lineName, String? nodeId, MachineStatus status, double score, double threshold, DateTime? lastEventAt, DateTime? lastSeenAt, List<double> sparkline, String? mountingNote, String? notes, bool archived
});




}
/// @nodoc
class __$MachineCopyWithImpl<$Res>
    implements _$MachineCopyWith<$Res> {
  __$MachineCopyWithImpl(this._self, this._then);

  final _Machine _self;
  final $Res Function(_Machine) _then;

/// Create a copy of Machine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? type = null,Object? siteId = null,Object? siteName = null,Object? lineId = null,Object? lineName = null,Object? nodeId = freezed,Object? status = null,Object? score = null,Object? threshold = null,Object? lastEventAt = freezed,Object? lastSeenAt = freezed,Object? sparkline = null,Object? mountingNote = freezed,Object? notes = freezed,Object? archived = null,}) {
  return _then(_Machine(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MachineType,siteId: null == siteId ? _self.siteId : siteId // ignore: cast_nullable_to_non_nullable
as String,siteName: null == siteName ? _self.siteName : siteName // ignore: cast_nullable_to_non_nullable
as String,lineId: null == lineId ? _self.lineId : lineId // ignore: cast_nullable_to_non_nullable
as String,lineName: null == lineName ? _self.lineName : lineName // ignore: cast_nullable_to_non_nullable
as String,nodeId: freezed == nodeId ? _self.nodeId : nodeId // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MachineStatus,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,threshold: null == threshold ? _self.threshold : threshold // ignore: cast_nullable_to_non_nullable
as double,lastEventAt: freezed == lastEventAt ? _self.lastEventAt : lastEventAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastSeenAt: freezed == lastSeenAt ? _self.lastSeenAt : lastSeenAt // ignore: cast_nullable_to_non_nullable
as DateTime?,sparkline: null == sparkline ? _self._sparkline : sparkline // ignore: cast_nullable_to_non_nullable
as List<double>,mountingNote: freezed == mountingNote ? _self.mountingNote : mountingNote // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$ScorePoint {

 DateTime get t; double get score;
/// Create a copy of ScorePoint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScorePointCopyWith<ScorePoint> get copyWith => _$ScorePointCopyWithImpl<ScorePoint>(this as ScorePoint, _$identity);

  /// Serializes this ScorePoint to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ScorePoint;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScorePoint&&(identical(other.t, _this.t) || other.t == _this.t)&&(identical(other.score, _this.score) || other.score == _this.score));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ScorePoint;
  return Object.hash(runtimeType,_this.t,_this.score);
}

@override
String toString() {
  final _this = this as ScorePoint;
  return 'ScorePoint(t: ${_this.t}, score: ${_this.score})';
}


}

/// @nodoc
abstract mixin class $ScorePointCopyWith<$Res>  {
  factory $ScorePointCopyWith(ScorePoint value, $Res Function(ScorePoint) _then) = _$ScorePointCopyWithImpl;
@useResult
$Res call({
 DateTime t, double score
});




}
/// @nodoc
class _$ScorePointCopyWithImpl<$Res>
    implements $ScorePointCopyWith<$Res> {
  _$ScorePointCopyWithImpl(this._self, this._then);

  final ScorePoint _self;
  final $Res Function(ScorePoint) _then;

/// Create a copy of ScorePoint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? t = null,Object? score = null,}) {
  return _then(ScorePoint(
t: null == t ? _self.t : t // ignore: cast_nullable_to_non_nullable
as DateTime,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ScorePoint].
extension ScorePointPatterns on ScorePoint {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScorePoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScorePoint() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScorePoint value)  $default,){
final _that = this;
switch (_that) {
case _ScorePoint():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScorePoint value)?  $default,){
final _that = this;
switch (_that) {
case _ScorePoint() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime t,  double score)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScorePoint() when $default != null:
return $default(_that.t,_that.score);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime t,  double score)  $default,) {final _that = this;
switch (_that) {
case _ScorePoint():
return $default(_that.t,_that.score);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime t,  double score)?  $default,) {final _that = this;
switch (_that) {
case _ScorePoint() when $default != null:
return $default(_that.t,_that.score);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ScorePoint implements ScorePoint {
  const _ScorePoint({required this.t, required this.score});
  factory _ScorePoint.fromJson(Map<String, dynamic> json) => _$ScorePointFromJson(json);

@override final  DateTime t;
@override final  double score;

/// Create a copy of ScorePoint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScorePointCopyWith<_ScorePoint> get copyWith => __$ScorePointCopyWithImpl<_ScorePoint>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ScorePointToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScorePoint&&(identical(other.t, t) || other.t == t)&&(identical(other.score, score) || other.score == score));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,t,score);
}

@override
String toString() {
    return 'ScorePoint(t: $t, score: $score)';
}


}

/// @nodoc
abstract mixin class _$ScorePointCopyWith<$Res> implements $ScorePointCopyWith<$Res> {
  factory _$ScorePointCopyWith(_ScorePoint value, $Res Function(_ScorePoint) _then) = __$ScorePointCopyWithImpl;
@override @useResult
$Res call({
 DateTime t, double score
});




}
/// @nodoc
class __$ScorePointCopyWithImpl<$Res>
    implements _$ScorePointCopyWith<$Res> {
  __$ScorePointCopyWithImpl(this._self, this._then);

  final _ScorePoint _self;
  final $Res Function(_ScorePoint) _then;

/// Create a copy of ScorePoint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? t = null,Object? score = null,}) {
  return _then(_ScorePoint(
t: null == t ? _self.t : t // ignore: cast_nullable_to_non_nullable
as DateTime,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$ScoreSeries {

 double get threshold; List<ScorePoint> get points;
/// Create a copy of ScoreSeries
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScoreSeriesCopyWith<ScoreSeries> get copyWith => _$ScoreSeriesCopyWithImpl<ScoreSeries>(this as ScoreSeries, _$identity);

  /// Serializes this ScoreSeries to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ScoreSeries;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScoreSeries&&(identical(other.threshold, _this.threshold) || other.threshold == _this.threshold)&&const DeepCollectionEquality().equals(other.points, _this.points));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ScoreSeries;
  return Object.hash(runtimeType,_this.threshold,const DeepCollectionEquality().hash(_this.points));
}

@override
String toString() {
  final _this = this as ScoreSeries;
  return 'ScoreSeries(threshold: ${_this.threshold}, points: ${_this.points})';
}


}

/// @nodoc
abstract mixin class $ScoreSeriesCopyWith<$Res>  {
  factory $ScoreSeriesCopyWith(ScoreSeries value, $Res Function(ScoreSeries) _then) = _$ScoreSeriesCopyWithImpl;
@useResult
$Res call({
 double threshold, List<ScorePoint> points
});




}
/// @nodoc
class _$ScoreSeriesCopyWithImpl<$Res>
    implements $ScoreSeriesCopyWith<$Res> {
  _$ScoreSeriesCopyWithImpl(this._self, this._then);

  final ScoreSeries _self;
  final $Res Function(ScoreSeries) _then;

/// Create a copy of ScoreSeries
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? threshold = null,Object? points = null,}) {
  return _then(ScoreSeries(
threshold: null == threshold ? _self.threshold : threshold // ignore: cast_nullable_to_non_nullable
as double,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as List<ScorePoint>,
  ));
}

}


/// Adds pattern-matching-related methods to [ScoreSeries].
extension ScoreSeriesPatterns on ScoreSeries {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScoreSeries value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScoreSeries() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScoreSeries value)  $default,){
final _that = this;
switch (_that) {
case _ScoreSeries():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScoreSeries value)?  $default,){
final _that = this;
switch (_that) {
case _ScoreSeries() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double threshold,  List<ScorePoint> points)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScoreSeries() when $default != null:
return $default(_that.threshold,_that.points);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double threshold,  List<ScorePoint> points)  $default,) {final _that = this;
switch (_that) {
case _ScoreSeries():
return $default(_that.threshold,_that.points);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double threshold,  List<ScorePoint> points)?  $default,) {final _that = this;
switch (_that) {
case _ScoreSeries() when $default != null:
return $default(_that.threshold,_that.points);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ScoreSeries implements ScoreSeries {
  const _ScoreSeries({required this.threshold,  List<ScorePoint> points = const <ScorePoint>[]}): _points = points;
  factory _ScoreSeries.fromJson(Map<String, dynamic> json) => _$ScoreSeriesFromJson(json);

@override final  double threshold;
 final  List<ScorePoint> _points;
@override@JsonKey() List<ScorePoint> get points {
  if (_points is EqualUnmodifiableListView) return _points;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_points);
}


/// Create a copy of ScoreSeries
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScoreSeriesCopyWith<_ScoreSeries> get copyWith => __$ScoreSeriesCopyWithImpl<_ScoreSeries>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ScoreSeriesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScoreSeries&&(identical(other.threshold, threshold) || other.threshold == threshold)&&const DeepCollectionEquality().equals(other.points, _points));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,threshold,const DeepCollectionEquality().hash(_points));
}

@override
String toString() {
    return 'ScoreSeries(threshold: $threshold, points: $points)';
}


}

/// @nodoc
abstract mixin class _$ScoreSeriesCopyWith<$Res> implements $ScoreSeriesCopyWith<$Res> {
  factory _$ScoreSeriesCopyWith(_ScoreSeries value, $Res Function(_ScoreSeries) _then) = __$ScoreSeriesCopyWithImpl;
@override @useResult
$Res call({
 double threshold, List<ScorePoint> points
});




}
/// @nodoc
class __$ScoreSeriesCopyWithImpl<$Res>
    implements _$ScoreSeriesCopyWith<$Res> {
  __$ScoreSeriesCopyWithImpl(this._self, this._then);

  final _ScoreSeries _self;
  final $Res Function(_ScoreSeries) _then;

/// Create a copy of ScoreSeries
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? threshold = null,Object? points = null,}) {
  return _then(_ScoreSeries(
threshold: null == threshold ? _self.threshold : threshold // ignore: cast_nullable_to_non_nullable
as double,points: null == points ? _self._points : points // ignore: cast_nullable_to_non_nullable
as List<ScorePoint>,
  ));
}


}


/// @nodoc
mixin _$MachineDraft {

 String get name; MachineType get type; String get siteId; String get lineId; String? get nodeId; String? get notes;
/// Create a copy of MachineDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MachineDraftCopyWith<MachineDraft> get copyWith => _$MachineDraftCopyWithImpl<MachineDraft>(this as MachineDraft, _$identity);

  /// Serializes this MachineDraft to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MachineDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MachineDraft&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.siteId, _this.siteId) || other.siteId == _this.siteId)&&(identical(other.lineId, _this.lineId) || other.lineId == _this.lineId)&&(identical(other.nodeId, _this.nodeId) || other.nodeId == _this.nodeId)&&(identical(other.notes, _this.notes) || other.notes == _this.notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MachineDraft;
  return Object.hash(runtimeType,_this.name,_this.type,_this.siteId,_this.lineId,_this.nodeId,_this.notes);
}

@override
String toString() {
  final _this = this as MachineDraft;
  return 'MachineDraft(name: ${_this.name}, type: ${_this.type}, siteId: ${_this.siteId}, lineId: ${_this.lineId}, nodeId: ${_this.nodeId}, notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $MachineDraftCopyWith<$Res>  {
  factory $MachineDraftCopyWith(MachineDraft value, $Res Function(MachineDraft) _then) = _$MachineDraftCopyWithImpl;
@useResult
$Res call({
 String name, MachineType type, String siteId, String lineId, String? nodeId, String? notes
});




}
/// @nodoc
class _$MachineDraftCopyWithImpl<$Res>
    implements $MachineDraftCopyWith<$Res> {
  _$MachineDraftCopyWithImpl(this._self, this._then);

  final MachineDraft _self;
  final $Res Function(MachineDraft) _then;

/// Create a copy of MachineDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? type = null,Object? siteId = null,Object? lineId = null,Object? nodeId = freezed,Object? notes = freezed,}) {
  return _then(MachineDraft(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MachineType,siteId: null == siteId ? _self.siteId : siteId // ignore: cast_nullable_to_non_nullable
as String,lineId: null == lineId ? _self.lineId : lineId // ignore: cast_nullable_to_non_nullable
as String,nodeId: freezed == nodeId ? _self.nodeId : nodeId // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MachineDraft].
extension MachineDraftPatterns on MachineDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MachineDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MachineDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MachineDraft value)  $default,){
final _that = this;
switch (_that) {
case _MachineDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MachineDraft value)?  $default,){
final _that = this;
switch (_that) {
case _MachineDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  MachineType type,  String siteId,  String lineId,  String? nodeId,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MachineDraft() when $default != null:
return $default(_that.name,_that.type,_that.siteId,_that.lineId,_that.nodeId,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  MachineType type,  String siteId,  String lineId,  String? nodeId,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _MachineDraft():
return $default(_that.name,_that.type,_that.siteId,_that.lineId,_that.nodeId,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  MachineType type,  String siteId,  String lineId,  String? nodeId,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _MachineDraft() when $default != null:
return $default(_that.name,_that.type,_that.siteId,_that.lineId,_that.nodeId,_that.notes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MachineDraft implements MachineDraft {
  const _MachineDraft({required this.name, required this.type, required this.siteId, required this.lineId, this.nodeId, this.notes});
  factory _MachineDraft.fromJson(Map<String, dynamic> json) => _$MachineDraftFromJson(json);

@override final  String name;
@override final  MachineType type;
@override final  String siteId;
@override final  String lineId;
@override final  String? nodeId;
@override final  String? notes;

/// Create a copy of MachineDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MachineDraftCopyWith<_MachineDraft> get copyWith => __$MachineDraftCopyWithImpl<_MachineDraft>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MachineDraftToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MachineDraft&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.siteId, siteId) || other.siteId == siteId)&&(identical(other.lineId, lineId) || other.lineId == lineId)&&(identical(other.nodeId, nodeId) || other.nodeId == nodeId)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,type,siteId,lineId,nodeId,notes);
}

@override
String toString() {
    return 'MachineDraft(name: $name, type: $type, siteId: $siteId, lineId: $lineId, nodeId: $nodeId, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$MachineDraftCopyWith<$Res> implements $MachineDraftCopyWith<$Res> {
  factory _$MachineDraftCopyWith(_MachineDraft value, $Res Function(_MachineDraft) _then) = __$MachineDraftCopyWithImpl;
@override @useResult
$Res call({
 String name, MachineType type, String siteId, String lineId, String? nodeId, String? notes
});




}
/// @nodoc
class __$MachineDraftCopyWithImpl<$Res>
    implements _$MachineDraftCopyWith<$Res> {
  __$MachineDraftCopyWithImpl(this._self, this._then);

  final _MachineDraft _self;
  final $Res Function(_MachineDraft) _then;

/// Create a copy of MachineDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? type = null,Object? siteId = null,Object? lineId = null,Object? nodeId = freezed,Object? notes = freezed,}) {
  return _then(_MachineDraft(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MachineType,siteId: null == siteId ? _self.siteId : siteId // ignore: cast_nullable_to_non_nullable
as String,lineId: null == lineId ? _self.lineId : lineId // ignore: cast_nullable_to_non_nullable
as String,nodeId: freezed == nodeId ? _self.nodeId : nodeId // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$EdgeNode {

 String get id; String get siteId; String get siteName; String? get lineId; String get lineName; String? get machineId; String? get machineName; NodeStatus get status; DateTime? get lastHeartbeat; String get firmware; String get latestFirmware; String get model; double get threshold; DateTime? get thresholdCalibratedAt; double get inferenceMs; int get rssi; int get offlineEventsPending; String? get mountingNote; bool get recalibrationRequested; int get persistenceWindows; int get heartbeatIntervalS; double get uptimePct;
/// Create a copy of EdgeNode
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EdgeNodeCopyWith<EdgeNode> get copyWith => _$EdgeNodeCopyWithImpl<EdgeNode>(this as EdgeNode, _$identity);

  /// Serializes this EdgeNode to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EdgeNode;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EdgeNode&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.siteId, _this.siteId) || other.siteId == _this.siteId)&&(identical(other.siteName, _this.siteName) || other.siteName == _this.siteName)&&(identical(other.lineId, _this.lineId) || other.lineId == _this.lineId)&&(identical(other.lineName, _this.lineName) || other.lineName == _this.lineName)&&(identical(other.machineId, _this.machineId) || other.machineId == _this.machineId)&&(identical(other.machineName, _this.machineName) || other.machineName == _this.machineName)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.lastHeartbeat, _this.lastHeartbeat) || other.lastHeartbeat == _this.lastHeartbeat)&&(identical(other.firmware, _this.firmware) || other.firmware == _this.firmware)&&(identical(other.latestFirmware, _this.latestFirmware) || other.latestFirmware == _this.latestFirmware)&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.threshold, _this.threshold) || other.threshold == _this.threshold)&&(identical(other.thresholdCalibratedAt, _this.thresholdCalibratedAt) || other.thresholdCalibratedAt == _this.thresholdCalibratedAt)&&(identical(other.inferenceMs, _this.inferenceMs) || other.inferenceMs == _this.inferenceMs)&&(identical(other.rssi, _this.rssi) || other.rssi == _this.rssi)&&(identical(other.offlineEventsPending, _this.offlineEventsPending) || other.offlineEventsPending == _this.offlineEventsPending)&&(identical(other.mountingNote, _this.mountingNote) || other.mountingNote == _this.mountingNote)&&(identical(other.recalibrationRequested, _this.recalibrationRequested) || other.recalibrationRequested == _this.recalibrationRequested)&&(identical(other.persistenceWindows, _this.persistenceWindows) || other.persistenceWindows == _this.persistenceWindows)&&(identical(other.heartbeatIntervalS, _this.heartbeatIntervalS) || other.heartbeatIntervalS == _this.heartbeatIntervalS)&&(identical(other.uptimePct, _this.uptimePct) || other.uptimePct == _this.uptimePct));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EdgeNode;
  return Object.hashAll([runtimeType,_this.id,_this.siteId,_this.siteName,_this.lineId,_this.lineName,_this.machineId,_this.machineName,_this.status,_this.lastHeartbeat,_this.firmware,_this.latestFirmware,_this.model,_this.threshold,_this.thresholdCalibratedAt,_this.inferenceMs,_this.rssi,_this.offlineEventsPending,_this.mountingNote,_this.recalibrationRequested,_this.persistenceWindows,_this.heartbeatIntervalS,_this.uptimePct]);
}

@override
String toString() {
  final _this = this as EdgeNode;
  return 'EdgeNode(id: ${_this.id}, siteId: ${_this.siteId}, siteName: ${_this.siteName}, lineId: ${_this.lineId}, lineName: ${_this.lineName}, machineId: ${_this.machineId}, machineName: ${_this.machineName}, status: ${_this.status}, lastHeartbeat: ${_this.lastHeartbeat}, firmware: ${_this.firmware}, latestFirmware: ${_this.latestFirmware}, model: ${_this.model}, threshold: ${_this.threshold}, thresholdCalibratedAt: ${_this.thresholdCalibratedAt}, inferenceMs: ${_this.inferenceMs}, rssi: ${_this.rssi}, offlineEventsPending: ${_this.offlineEventsPending}, mountingNote: ${_this.mountingNote}, recalibrationRequested: ${_this.recalibrationRequested}, persistenceWindows: ${_this.persistenceWindows}, heartbeatIntervalS: ${_this.heartbeatIntervalS}, uptimePct: ${_this.uptimePct})';
}


}

/// @nodoc
abstract mixin class $EdgeNodeCopyWith<$Res>  {
  factory $EdgeNodeCopyWith(EdgeNode value, $Res Function(EdgeNode) _then) = _$EdgeNodeCopyWithImpl;
@useResult
$Res call({
 String id, String siteId, String siteName, String? lineId, String lineName, String? machineId, String? machineName, NodeStatus status, DateTime? lastHeartbeat, String firmware, String latestFirmware, String model, double threshold, DateTime? thresholdCalibratedAt, double inferenceMs, int rssi, int offlineEventsPending, String? mountingNote, bool recalibrationRequested, int persistenceWindows, int heartbeatIntervalS, double uptimePct
});




}
/// @nodoc
class _$EdgeNodeCopyWithImpl<$Res>
    implements $EdgeNodeCopyWith<$Res> {
  _$EdgeNodeCopyWithImpl(this._self, this._then);

  final EdgeNode _self;
  final $Res Function(EdgeNode) _then;

/// Create a copy of EdgeNode
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? siteId = null,Object? siteName = null,Object? lineId = freezed,Object? lineName = null,Object? machineId = freezed,Object? machineName = freezed,Object? status = null,Object? lastHeartbeat = freezed,Object? firmware = null,Object? latestFirmware = null,Object? model = null,Object? threshold = null,Object? thresholdCalibratedAt = freezed,Object? inferenceMs = null,Object? rssi = null,Object? offlineEventsPending = null,Object? mountingNote = freezed,Object? recalibrationRequested = null,Object? persistenceWindows = null,Object? heartbeatIntervalS = null,Object? uptimePct = null,}) {
  return _then(EdgeNode(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,siteId: null == siteId ? _self.siteId : siteId // ignore: cast_nullable_to_non_nullable
as String,siteName: null == siteName ? _self.siteName : siteName // ignore: cast_nullable_to_non_nullable
as String,lineId: freezed == lineId ? _self.lineId : lineId // ignore: cast_nullable_to_non_nullable
as String?,lineName: null == lineName ? _self.lineName : lineName // ignore: cast_nullable_to_non_nullable
as String,machineId: freezed == machineId ? _self.machineId : machineId // ignore: cast_nullable_to_non_nullable
as String?,machineName: freezed == machineName ? _self.machineName : machineName // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as NodeStatus,lastHeartbeat: freezed == lastHeartbeat ? _self.lastHeartbeat : lastHeartbeat // ignore: cast_nullable_to_non_nullable
as DateTime?,firmware: null == firmware ? _self.firmware : firmware // ignore: cast_nullable_to_non_nullable
as String,latestFirmware: null == latestFirmware ? _self.latestFirmware : latestFirmware // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,threshold: null == threshold ? _self.threshold : threshold // ignore: cast_nullable_to_non_nullable
as double,thresholdCalibratedAt: freezed == thresholdCalibratedAt ? _self.thresholdCalibratedAt : thresholdCalibratedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,inferenceMs: null == inferenceMs ? _self.inferenceMs : inferenceMs // ignore: cast_nullable_to_non_nullable
as double,rssi: null == rssi ? _self.rssi : rssi // ignore: cast_nullable_to_non_nullable
as int,offlineEventsPending: null == offlineEventsPending ? _self.offlineEventsPending : offlineEventsPending // ignore: cast_nullable_to_non_nullable
as int,mountingNote: freezed == mountingNote ? _self.mountingNote : mountingNote // ignore: cast_nullable_to_non_nullable
as String?,recalibrationRequested: null == recalibrationRequested ? _self.recalibrationRequested : recalibrationRequested // ignore: cast_nullable_to_non_nullable
as bool,persistenceWindows: null == persistenceWindows ? _self.persistenceWindows : persistenceWindows // ignore: cast_nullable_to_non_nullable
as int,heartbeatIntervalS: null == heartbeatIntervalS ? _self.heartbeatIntervalS : heartbeatIntervalS // ignore: cast_nullable_to_non_nullable
as int,uptimePct: null == uptimePct ? _self.uptimePct : uptimePct // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [EdgeNode].
extension EdgeNodePatterns on EdgeNode {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EdgeNode value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EdgeNode() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EdgeNode value)  $default,){
final _that = this;
switch (_that) {
case _EdgeNode():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EdgeNode value)?  $default,){
final _that = this;
switch (_that) {
case _EdgeNode() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String siteId,  String siteName,  String? lineId,  String lineName,  String? machineId,  String? machineName,  NodeStatus status,  DateTime? lastHeartbeat,  String firmware,  String latestFirmware,  String model,  double threshold,  DateTime? thresholdCalibratedAt,  double inferenceMs,  int rssi,  int offlineEventsPending,  String? mountingNote,  bool recalibrationRequested,  int persistenceWindows,  int heartbeatIntervalS,  double uptimePct)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EdgeNode() when $default != null:
return $default(_that.id,_that.siteId,_that.siteName,_that.lineId,_that.lineName,_that.machineId,_that.machineName,_that.status,_that.lastHeartbeat,_that.firmware,_that.latestFirmware,_that.model,_that.threshold,_that.thresholdCalibratedAt,_that.inferenceMs,_that.rssi,_that.offlineEventsPending,_that.mountingNote,_that.recalibrationRequested,_that.persistenceWindows,_that.heartbeatIntervalS,_that.uptimePct);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String siteId,  String siteName,  String? lineId,  String lineName,  String? machineId,  String? machineName,  NodeStatus status,  DateTime? lastHeartbeat,  String firmware,  String latestFirmware,  String model,  double threshold,  DateTime? thresholdCalibratedAt,  double inferenceMs,  int rssi,  int offlineEventsPending,  String? mountingNote,  bool recalibrationRequested,  int persistenceWindows,  int heartbeatIntervalS,  double uptimePct)  $default,) {final _that = this;
switch (_that) {
case _EdgeNode():
return $default(_that.id,_that.siteId,_that.siteName,_that.lineId,_that.lineName,_that.machineId,_that.machineName,_that.status,_that.lastHeartbeat,_that.firmware,_that.latestFirmware,_that.model,_that.threshold,_that.thresholdCalibratedAt,_that.inferenceMs,_that.rssi,_that.offlineEventsPending,_that.mountingNote,_that.recalibrationRequested,_that.persistenceWindows,_that.heartbeatIntervalS,_that.uptimePct);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String siteId,  String siteName,  String? lineId,  String lineName,  String? machineId,  String? machineName,  NodeStatus status,  DateTime? lastHeartbeat,  String firmware,  String latestFirmware,  String model,  double threshold,  DateTime? thresholdCalibratedAt,  double inferenceMs,  int rssi,  int offlineEventsPending,  String? mountingNote,  bool recalibrationRequested,  int persistenceWindows,  int heartbeatIntervalS,  double uptimePct)?  $default,) {final _that = this;
switch (_that) {
case _EdgeNode() when $default != null:
return $default(_that.id,_that.siteId,_that.siteName,_that.lineId,_that.lineName,_that.machineId,_that.machineName,_that.status,_that.lastHeartbeat,_that.firmware,_that.latestFirmware,_that.model,_that.threshold,_that.thresholdCalibratedAt,_that.inferenceMs,_that.rssi,_that.offlineEventsPending,_that.mountingNote,_that.recalibrationRequested,_that.persistenceWindows,_that.heartbeatIntervalS,_that.uptimePct);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EdgeNode extends EdgeNode {
  const _EdgeNode({required this.id, required this.siteId, this.siteName = '', this.lineId, this.lineName = '', this.machineId, this.machineName, required this.status, this.lastHeartbeat, required this.firmware, this.latestFirmware = '', this.model = 'AE-MFCC v3 · int8 · 58 KB', required this.threshold, this.thresholdCalibratedAt, this.inferenceMs = 0, this.rssi = -60, this.offlineEventsPending = 0, this.mountingNote, this.recalibrationRequested = false, this.persistenceWindows = 3, this.heartbeatIntervalS = 30, this.uptimePct = 100}): super._();
  factory _EdgeNode.fromJson(Map<String, dynamic> json) => _$EdgeNodeFromJson(json);

@override final  String id;
@override final  String siteId;
@override@JsonKey() final  String siteName;
@override final  String? lineId;
@override@JsonKey() final  String lineName;
@override final  String? machineId;
@override final  String? machineName;
@override final  NodeStatus status;
@override final  DateTime? lastHeartbeat;
@override final  String firmware;
@override@JsonKey() final  String latestFirmware;
@override@JsonKey() final  String model;
@override final  double threshold;
@override final  DateTime? thresholdCalibratedAt;
@override@JsonKey() final  double inferenceMs;
@override@JsonKey() final  int rssi;
@override@JsonKey() final  int offlineEventsPending;
@override final  String? mountingNote;
@override@JsonKey() final  bool recalibrationRequested;
@override@JsonKey() final  int persistenceWindows;
@override@JsonKey() final  int heartbeatIntervalS;
@override@JsonKey() final  double uptimePct;

/// Create a copy of EdgeNode
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EdgeNodeCopyWith<_EdgeNode> get copyWith => __$EdgeNodeCopyWithImpl<_EdgeNode>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EdgeNodeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EdgeNode&&(identical(other.id, id) || other.id == id)&&(identical(other.siteId, siteId) || other.siteId == siteId)&&(identical(other.siteName, siteName) || other.siteName == siteName)&&(identical(other.lineId, lineId) || other.lineId == lineId)&&(identical(other.lineName, lineName) || other.lineName == lineName)&&(identical(other.machineId, machineId) || other.machineId == machineId)&&(identical(other.machineName, machineName) || other.machineName == machineName)&&(identical(other.status, status) || other.status == status)&&(identical(other.lastHeartbeat, lastHeartbeat) || other.lastHeartbeat == lastHeartbeat)&&(identical(other.firmware, firmware) || other.firmware == firmware)&&(identical(other.latestFirmware, latestFirmware) || other.latestFirmware == latestFirmware)&&(identical(other.model, model) || other.model == model)&&(identical(other.threshold, threshold) || other.threshold == threshold)&&(identical(other.thresholdCalibratedAt, thresholdCalibratedAt) || other.thresholdCalibratedAt == thresholdCalibratedAt)&&(identical(other.inferenceMs, inferenceMs) || other.inferenceMs == inferenceMs)&&(identical(other.rssi, rssi) || other.rssi == rssi)&&(identical(other.offlineEventsPending, offlineEventsPending) || other.offlineEventsPending == offlineEventsPending)&&(identical(other.mountingNote, mountingNote) || other.mountingNote == mountingNote)&&(identical(other.recalibrationRequested, recalibrationRequested) || other.recalibrationRequested == recalibrationRequested)&&(identical(other.persistenceWindows, persistenceWindows) || other.persistenceWindows == persistenceWindows)&&(identical(other.heartbeatIntervalS, heartbeatIntervalS) || other.heartbeatIntervalS == heartbeatIntervalS)&&(identical(other.uptimePct, uptimePct) || other.uptimePct == uptimePct));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,siteId,siteName,lineId,lineName,machineId,machineName,status,lastHeartbeat,firmware,latestFirmware,model,threshold,thresholdCalibratedAt,inferenceMs,rssi,offlineEventsPending,mountingNote,recalibrationRequested,persistenceWindows,heartbeatIntervalS,uptimePct]);
}

@override
String toString() {
    return 'EdgeNode(id: $id, siteId: $siteId, siteName: $siteName, lineId: $lineId, lineName: $lineName, machineId: $machineId, machineName: $machineName, status: $status, lastHeartbeat: $lastHeartbeat, firmware: $firmware, latestFirmware: $latestFirmware, model: $model, threshold: $threshold, thresholdCalibratedAt: $thresholdCalibratedAt, inferenceMs: $inferenceMs, rssi: $rssi, offlineEventsPending: $offlineEventsPending, mountingNote: $mountingNote, recalibrationRequested: $recalibrationRequested, persistenceWindows: $persistenceWindows, heartbeatIntervalS: $heartbeatIntervalS, uptimePct: $uptimePct)';
}


}

/// @nodoc
abstract mixin class _$EdgeNodeCopyWith<$Res> implements $EdgeNodeCopyWith<$Res> {
  factory _$EdgeNodeCopyWith(_EdgeNode value, $Res Function(_EdgeNode) _then) = __$EdgeNodeCopyWithImpl;
@override @useResult
$Res call({
 String id, String siteId, String siteName, String? lineId, String lineName, String? machineId, String? machineName, NodeStatus status, DateTime? lastHeartbeat, String firmware, String latestFirmware, String model, double threshold, DateTime? thresholdCalibratedAt, double inferenceMs, int rssi, int offlineEventsPending, String? mountingNote, bool recalibrationRequested, int persistenceWindows, int heartbeatIntervalS, double uptimePct
});




}
/// @nodoc
class __$EdgeNodeCopyWithImpl<$Res>
    implements _$EdgeNodeCopyWith<$Res> {
  __$EdgeNodeCopyWithImpl(this._self, this._then);

  final _EdgeNode _self;
  final $Res Function(_EdgeNode) _then;

/// Create a copy of EdgeNode
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? siteId = null,Object? siteName = null,Object? lineId = freezed,Object? lineName = null,Object? machineId = freezed,Object? machineName = freezed,Object? status = null,Object? lastHeartbeat = freezed,Object? firmware = null,Object? latestFirmware = null,Object? model = null,Object? threshold = null,Object? thresholdCalibratedAt = freezed,Object? inferenceMs = null,Object? rssi = null,Object? offlineEventsPending = null,Object? mountingNote = freezed,Object? recalibrationRequested = null,Object? persistenceWindows = null,Object? heartbeatIntervalS = null,Object? uptimePct = null,}) {
  return _then(_EdgeNode(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,siteId: null == siteId ? _self.siteId : siteId // ignore: cast_nullable_to_non_nullable
as String,siteName: null == siteName ? _self.siteName : siteName // ignore: cast_nullable_to_non_nullable
as String,lineId: freezed == lineId ? _self.lineId : lineId // ignore: cast_nullable_to_non_nullable
as String?,lineName: null == lineName ? _self.lineName : lineName // ignore: cast_nullable_to_non_nullable
as String,machineId: freezed == machineId ? _self.machineId : machineId // ignore: cast_nullable_to_non_nullable
as String?,machineName: freezed == machineName ? _self.machineName : machineName // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as NodeStatus,lastHeartbeat: freezed == lastHeartbeat ? _self.lastHeartbeat : lastHeartbeat // ignore: cast_nullable_to_non_nullable
as DateTime?,firmware: null == firmware ? _self.firmware : firmware // ignore: cast_nullable_to_non_nullable
as String,latestFirmware: null == latestFirmware ? _self.latestFirmware : latestFirmware // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,threshold: null == threshold ? _self.threshold : threshold // ignore: cast_nullable_to_non_nullable
as double,thresholdCalibratedAt: freezed == thresholdCalibratedAt ? _self.thresholdCalibratedAt : thresholdCalibratedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,inferenceMs: null == inferenceMs ? _self.inferenceMs : inferenceMs // ignore: cast_nullable_to_non_nullable
as double,rssi: null == rssi ? _self.rssi : rssi // ignore: cast_nullable_to_non_nullable
as int,offlineEventsPending: null == offlineEventsPending ? _self.offlineEventsPending : offlineEventsPending // ignore: cast_nullable_to_non_nullable
as int,mountingNote: freezed == mountingNote ? _self.mountingNote : mountingNote // ignore: cast_nullable_to_non_nullable
as String?,recalibrationRequested: null == recalibrationRequested ? _self.recalibrationRequested : recalibrationRequested // ignore: cast_nullable_to_non_nullable
as bool,persistenceWindows: null == persistenceWindows ? _self.persistenceWindows : persistenceWindows // ignore: cast_nullable_to_non_nullable
as int,heartbeatIntervalS: null == heartbeatIntervalS ? _self.heartbeatIntervalS : heartbeatIntervalS // ignore: cast_nullable_to_non_nullable
as int,uptimePct: null == uptimePct ? _self.uptimePct : uptimePct // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$NodeSummary {

 int get total; int get online; int get offline; int get degraded; int get offlineLogsPending; int get firmwareOutdated;
/// Create a copy of NodeSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NodeSummaryCopyWith<NodeSummary> get copyWith => _$NodeSummaryCopyWithImpl<NodeSummary>(this as NodeSummary, _$identity);

  /// Serializes this NodeSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NodeSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NodeSummary&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.online, _this.online) || other.online == _this.online)&&(identical(other.offline, _this.offline) || other.offline == _this.offline)&&(identical(other.degraded, _this.degraded) || other.degraded == _this.degraded)&&(identical(other.offlineLogsPending, _this.offlineLogsPending) || other.offlineLogsPending == _this.offlineLogsPending)&&(identical(other.firmwareOutdated, _this.firmwareOutdated) || other.firmwareOutdated == _this.firmwareOutdated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NodeSummary;
  return Object.hash(runtimeType,_this.total,_this.online,_this.offline,_this.degraded,_this.offlineLogsPending,_this.firmwareOutdated);
}

@override
String toString() {
  final _this = this as NodeSummary;
  return 'NodeSummary(total: ${_this.total}, online: ${_this.online}, offline: ${_this.offline}, degraded: ${_this.degraded}, offlineLogsPending: ${_this.offlineLogsPending}, firmwareOutdated: ${_this.firmwareOutdated})';
}


}

/// @nodoc
abstract mixin class $NodeSummaryCopyWith<$Res>  {
  factory $NodeSummaryCopyWith(NodeSummary value, $Res Function(NodeSummary) _then) = _$NodeSummaryCopyWithImpl;
@useResult
$Res call({
 int total, int online, int offline, int degraded, int offlineLogsPending, int firmwareOutdated
});




}
/// @nodoc
class _$NodeSummaryCopyWithImpl<$Res>
    implements $NodeSummaryCopyWith<$Res> {
  _$NodeSummaryCopyWithImpl(this._self, this._then);

  final NodeSummary _self;
  final $Res Function(NodeSummary) _then;

/// Create a copy of NodeSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? total = null,Object? online = null,Object? offline = null,Object? degraded = null,Object? offlineLogsPending = null,Object? firmwareOutdated = null,}) {
  return _then(NodeSummary(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,online: null == online ? _self.online : online // ignore: cast_nullable_to_non_nullable
as int,offline: null == offline ? _self.offline : offline // ignore: cast_nullable_to_non_nullable
as int,degraded: null == degraded ? _self.degraded : degraded // ignore: cast_nullable_to_non_nullable
as int,offlineLogsPending: null == offlineLogsPending ? _self.offlineLogsPending : offlineLogsPending // ignore: cast_nullable_to_non_nullable
as int,firmwareOutdated: null == firmwareOutdated ? _self.firmwareOutdated : firmwareOutdated // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [NodeSummary].
extension NodeSummaryPatterns on NodeSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NodeSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NodeSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NodeSummary value)  $default,){
final _that = this;
switch (_that) {
case _NodeSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NodeSummary value)?  $default,){
final _that = this;
switch (_that) {
case _NodeSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int total,  int online,  int offline,  int degraded,  int offlineLogsPending,  int firmwareOutdated)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NodeSummary() when $default != null:
return $default(_that.total,_that.online,_that.offline,_that.degraded,_that.offlineLogsPending,_that.firmwareOutdated);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int total,  int online,  int offline,  int degraded,  int offlineLogsPending,  int firmwareOutdated)  $default,) {final _that = this;
switch (_that) {
case _NodeSummary():
return $default(_that.total,_that.online,_that.offline,_that.degraded,_that.offlineLogsPending,_that.firmwareOutdated);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int total,  int online,  int offline,  int degraded,  int offlineLogsPending,  int firmwareOutdated)?  $default,) {final _that = this;
switch (_that) {
case _NodeSummary() when $default != null:
return $default(_that.total,_that.online,_that.offline,_that.degraded,_that.offlineLogsPending,_that.firmwareOutdated);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NodeSummary implements NodeSummary {
  const _NodeSummary({this.total = 0, this.online = 0, this.offline = 0, this.degraded = 0, this.offlineLogsPending = 0, this.firmwareOutdated = 0});
  factory _NodeSummary.fromJson(Map<String, dynamic> json) => _$NodeSummaryFromJson(json);

@override@JsonKey() final  int total;
@override@JsonKey() final  int online;
@override@JsonKey() final  int offline;
@override@JsonKey() final  int degraded;
@override@JsonKey() final  int offlineLogsPending;
@override@JsonKey() final  int firmwareOutdated;

/// Create a copy of NodeSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NodeSummaryCopyWith<_NodeSummary> get copyWith => __$NodeSummaryCopyWithImpl<_NodeSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NodeSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NodeSummary&&(identical(other.total, total) || other.total == total)&&(identical(other.online, online) || other.online == online)&&(identical(other.offline, offline) || other.offline == offline)&&(identical(other.degraded, degraded) || other.degraded == degraded)&&(identical(other.offlineLogsPending, offlineLogsPending) || other.offlineLogsPending == offlineLogsPending)&&(identical(other.firmwareOutdated, firmwareOutdated) || other.firmwareOutdated == firmwareOutdated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,total,online,offline,degraded,offlineLogsPending,firmwareOutdated);
}

@override
String toString() {
    return 'NodeSummary(total: $total, online: $online, offline: $offline, degraded: $degraded, offlineLogsPending: $offlineLogsPending, firmwareOutdated: $firmwareOutdated)';
}


}

/// @nodoc
abstract mixin class _$NodeSummaryCopyWith<$Res> implements $NodeSummaryCopyWith<$Res> {
  factory _$NodeSummaryCopyWith(_NodeSummary value, $Res Function(_NodeSummary) _then) = __$NodeSummaryCopyWithImpl;
@override @useResult
$Res call({
 int total, int online, int offline, int degraded, int offlineLogsPending, int firmwareOutdated
});




}
/// @nodoc
class __$NodeSummaryCopyWithImpl<$Res>
    implements _$NodeSummaryCopyWith<$Res> {
  __$NodeSummaryCopyWithImpl(this._self, this._then);

  final _NodeSummary _self;
  final $Res Function(_NodeSummary) _then;

/// Create a copy of NodeSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? total = null,Object? online = null,Object? offline = null,Object? degraded = null,Object? offlineLogsPending = null,Object? firmwareOutdated = null,}) {
  return _then(_NodeSummary(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,online: null == online ? _self.online : online // ignore: cast_nullable_to_non_nullable
as int,offline: null == offline ? _self.offline : offline // ignore: cast_nullable_to_non_nullable
as int,degraded: null == degraded ? _self.degraded : degraded // ignore: cast_nullable_to_non_nullable
as int,offlineLogsPending: null == offlineLogsPending ? _self.offlineLogsPending : offlineLogsPending // ignore: cast_nullable_to_non_nullable
as int,firmwareOutdated: null == firmwareOutdated ? _self.firmwareOutdated : firmwareOutdated // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$NodeMetricPoint {

 DateTime get t; int get rssi; double get uptimePct; int get heartbeats;
/// Create a copy of NodeMetricPoint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NodeMetricPointCopyWith<NodeMetricPoint> get copyWith => _$NodeMetricPointCopyWithImpl<NodeMetricPoint>(this as NodeMetricPoint, _$identity);

  /// Serializes this NodeMetricPoint to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NodeMetricPoint;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NodeMetricPoint&&(identical(other.t, _this.t) || other.t == _this.t)&&(identical(other.rssi, _this.rssi) || other.rssi == _this.rssi)&&(identical(other.uptimePct, _this.uptimePct) || other.uptimePct == _this.uptimePct)&&(identical(other.heartbeats, _this.heartbeats) || other.heartbeats == _this.heartbeats));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NodeMetricPoint;
  return Object.hash(runtimeType,_this.t,_this.rssi,_this.uptimePct,_this.heartbeats);
}

@override
String toString() {
  final _this = this as NodeMetricPoint;
  return 'NodeMetricPoint(t: ${_this.t}, rssi: ${_this.rssi}, uptimePct: ${_this.uptimePct}, heartbeats: ${_this.heartbeats})';
}


}

/// @nodoc
abstract mixin class $NodeMetricPointCopyWith<$Res>  {
  factory $NodeMetricPointCopyWith(NodeMetricPoint value, $Res Function(NodeMetricPoint) _then) = _$NodeMetricPointCopyWithImpl;
@useResult
$Res call({
 DateTime t, int rssi, double uptimePct, int heartbeats
});




}
/// @nodoc
class _$NodeMetricPointCopyWithImpl<$Res>
    implements $NodeMetricPointCopyWith<$Res> {
  _$NodeMetricPointCopyWithImpl(this._self, this._then);

  final NodeMetricPoint _self;
  final $Res Function(NodeMetricPoint) _then;

/// Create a copy of NodeMetricPoint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? t = null,Object? rssi = null,Object? uptimePct = null,Object? heartbeats = null,}) {
  return _then(NodeMetricPoint(
t: null == t ? _self.t : t // ignore: cast_nullable_to_non_nullable
as DateTime,rssi: null == rssi ? _self.rssi : rssi // ignore: cast_nullable_to_non_nullable
as int,uptimePct: null == uptimePct ? _self.uptimePct : uptimePct // ignore: cast_nullable_to_non_nullable
as double,heartbeats: null == heartbeats ? _self.heartbeats : heartbeats // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [NodeMetricPoint].
extension NodeMetricPointPatterns on NodeMetricPoint {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NodeMetricPoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NodeMetricPoint() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NodeMetricPoint value)  $default,){
final _that = this;
switch (_that) {
case _NodeMetricPoint():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NodeMetricPoint value)?  $default,){
final _that = this;
switch (_that) {
case _NodeMetricPoint() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime t,  int rssi,  double uptimePct,  int heartbeats)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NodeMetricPoint() when $default != null:
return $default(_that.t,_that.rssi,_that.uptimePct,_that.heartbeats);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime t,  int rssi,  double uptimePct,  int heartbeats)  $default,) {final _that = this;
switch (_that) {
case _NodeMetricPoint():
return $default(_that.t,_that.rssi,_that.uptimePct,_that.heartbeats);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime t,  int rssi,  double uptimePct,  int heartbeats)?  $default,) {final _that = this;
switch (_that) {
case _NodeMetricPoint() when $default != null:
return $default(_that.t,_that.rssi,_that.uptimePct,_that.heartbeats);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NodeMetricPoint implements NodeMetricPoint {
  const _NodeMetricPoint({required this.t, required this.rssi, this.uptimePct = 100, this.heartbeats = 0});
  factory _NodeMetricPoint.fromJson(Map<String, dynamic> json) => _$NodeMetricPointFromJson(json);

@override final  DateTime t;
@override final  int rssi;
@override@JsonKey() final  double uptimePct;
@override@JsonKey() final  int heartbeats;

/// Create a copy of NodeMetricPoint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NodeMetricPointCopyWith<_NodeMetricPoint> get copyWith => __$NodeMetricPointCopyWithImpl<_NodeMetricPoint>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NodeMetricPointToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NodeMetricPoint&&(identical(other.t, t) || other.t == t)&&(identical(other.rssi, rssi) || other.rssi == rssi)&&(identical(other.uptimePct, uptimePct) || other.uptimePct == uptimePct)&&(identical(other.heartbeats, heartbeats) || other.heartbeats == heartbeats));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,t,rssi,uptimePct,heartbeats);
}

@override
String toString() {
    return 'NodeMetricPoint(t: $t, rssi: $rssi, uptimePct: $uptimePct, heartbeats: $heartbeats)';
}


}

/// @nodoc
abstract mixin class _$NodeMetricPointCopyWith<$Res> implements $NodeMetricPointCopyWith<$Res> {
  factory _$NodeMetricPointCopyWith(_NodeMetricPoint value, $Res Function(_NodeMetricPoint) _then) = __$NodeMetricPointCopyWithImpl;
@override @useResult
$Res call({
 DateTime t, int rssi, double uptimePct, int heartbeats
});




}
/// @nodoc
class __$NodeMetricPointCopyWithImpl<$Res>
    implements _$NodeMetricPointCopyWith<$Res> {
  __$NodeMetricPointCopyWithImpl(this._self, this._then);

  final _NodeMetricPoint _self;
  final $Res Function(_NodeMetricPoint) _then;

/// Create a copy of NodeMetricPoint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? t = null,Object? rssi = null,Object? uptimePct = null,Object? heartbeats = null,}) {
  return _then(_NodeMetricPoint(
t: null == t ? _self.t : t // ignore: cast_nullable_to_non_nullable
as DateTime,rssi: null == rssi ? _self.rssi : rssi // ignore: cast_nullable_to_non_nullable
as int,uptimePct: null == uptimePct ? _self.uptimePct : uptimePct // ignore: cast_nullable_to_non_nullable
as double,heartbeats: null == heartbeats ? _self.heartbeats : heartbeats // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$OfflineSyncEntry {

 DateTime get syncedAt; int get events; DateTime get from; DateTime get to;
/// Create a copy of OfflineSyncEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfflineSyncEntryCopyWith<OfflineSyncEntry> get copyWith => _$OfflineSyncEntryCopyWithImpl<OfflineSyncEntry>(this as OfflineSyncEntry, _$identity);

  /// Serializes this OfflineSyncEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OfflineSyncEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfflineSyncEntry&&(identical(other.syncedAt, _this.syncedAt) || other.syncedAt == _this.syncedAt)&&(identical(other.events, _this.events) || other.events == _this.events)&&(identical(other.from, _this.from) || other.from == _this.from)&&(identical(other.to, _this.to) || other.to == _this.to));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OfflineSyncEntry;
  return Object.hash(runtimeType,_this.syncedAt,_this.events,_this.from,_this.to);
}

@override
String toString() {
  final _this = this as OfflineSyncEntry;
  return 'OfflineSyncEntry(syncedAt: ${_this.syncedAt}, events: ${_this.events}, from: ${_this.from}, to: ${_this.to})';
}


}

/// @nodoc
abstract mixin class $OfflineSyncEntryCopyWith<$Res>  {
  factory $OfflineSyncEntryCopyWith(OfflineSyncEntry value, $Res Function(OfflineSyncEntry) _then) = _$OfflineSyncEntryCopyWithImpl;
@useResult
$Res call({
 DateTime syncedAt, int events, DateTime from, DateTime to
});




}
/// @nodoc
class _$OfflineSyncEntryCopyWithImpl<$Res>
    implements $OfflineSyncEntryCopyWith<$Res> {
  _$OfflineSyncEntryCopyWithImpl(this._self, this._then);

  final OfflineSyncEntry _self;
  final $Res Function(OfflineSyncEntry) _then;

/// Create a copy of OfflineSyncEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? syncedAt = null,Object? events = null,Object? from = null,Object? to = null,}) {
  return _then(OfflineSyncEntry(
syncedAt: null == syncedAt ? _self.syncedAt : syncedAt // ignore: cast_nullable_to_non_nullable
as DateTime,events: null == events ? _self.events : events // ignore: cast_nullable_to_non_nullable
as int,from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [OfflineSyncEntry].
extension OfflineSyncEntryPatterns on OfflineSyncEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OfflineSyncEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OfflineSyncEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OfflineSyncEntry value)  $default,){
final _that = this;
switch (_that) {
case _OfflineSyncEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OfflineSyncEntry value)?  $default,){
final _that = this;
switch (_that) {
case _OfflineSyncEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime syncedAt,  int events,  DateTime from,  DateTime to)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OfflineSyncEntry() when $default != null:
return $default(_that.syncedAt,_that.events,_that.from,_that.to);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime syncedAt,  int events,  DateTime from,  DateTime to)  $default,) {final _that = this;
switch (_that) {
case _OfflineSyncEntry():
return $default(_that.syncedAt,_that.events,_that.from,_that.to);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime syncedAt,  int events,  DateTime from,  DateTime to)?  $default,) {final _that = this;
switch (_that) {
case _OfflineSyncEntry() when $default != null:
return $default(_that.syncedAt,_that.events,_that.from,_that.to);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OfflineSyncEntry implements OfflineSyncEntry {
  const _OfflineSyncEntry({required this.syncedAt, required this.events, required this.from, required this.to});
  factory _OfflineSyncEntry.fromJson(Map<String, dynamic> json) => _$OfflineSyncEntryFromJson(json);

@override final  DateTime syncedAt;
@override final  int events;
@override final  DateTime from;
@override final  DateTime to;

/// Create a copy of OfflineSyncEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfflineSyncEntryCopyWith<_OfflineSyncEntry> get copyWith => __$OfflineSyncEntryCopyWithImpl<_OfflineSyncEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OfflineSyncEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OfflineSyncEntry&&(identical(other.syncedAt, syncedAt) || other.syncedAt == syncedAt)&&(identical(other.events, events) || other.events == events)&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,syncedAt,events,from,to);
}

@override
String toString() {
    return 'OfflineSyncEntry(syncedAt: $syncedAt, events: $events, from: $from, to: $to)';
}


}

/// @nodoc
abstract mixin class _$OfflineSyncEntryCopyWith<$Res> implements $OfflineSyncEntryCopyWith<$Res> {
  factory _$OfflineSyncEntryCopyWith(_OfflineSyncEntry value, $Res Function(_OfflineSyncEntry) _then) = __$OfflineSyncEntryCopyWithImpl;
@override @useResult
$Res call({
 DateTime syncedAt, int events, DateTime from, DateTime to
});




}
/// @nodoc
class __$OfflineSyncEntryCopyWithImpl<$Res>
    implements _$OfflineSyncEntryCopyWith<$Res> {
  __$OfflineSyncEntryCopyWithImpl(this._self, this._then);

  final _OfflineSyncEntry _self;
  final $Res Function(_OfflineSyncEntry) _then;

/// Create a copy of OfflineSyncEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? syncedAt = null,Object? events = null,Object? from = null,Object? to = null,}) {
  return _then(_OfflineSyncEntry(
syncedAt: null == syncedAt ? _self.syncedAt : syncedAt // ignore: cast_nullable_to_non_nullable
as DateTime,events: null == events ? _self.events : events // ignore: cast_nullable_to_non_nullable
as int,from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$NodeConfig {

 double get threshold; int get persistenceWindows; int get heartbeatIntervalS;
/// Create a copy of NodeConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NodeConfigCopyWith<NodeConfig> get copyWith => _$NodeConfigCopyWithImpl<NodeConfig>(this as NodeConfig, _$identity);

  /// Serializes this NodeConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NodeConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NodeConfig&&(identical(other.threshold, _this.threshold) || other.threshold == _this.threshold)&&(identical(other.persistenceWindows, _this.persistenceWindows) || other.persistenceWindows == _this.persistenceWindows)&&(identical(other.heartbeatIntervalS, _this.heartbeatIntervalS) || other.heartbeatIntervalS == _this.heartbeatIntervalS));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NodeConfig;
  return Object.hash(runtimeType,_this.threshold,_this.persistenceWindows,_this.heartbeatIntervalS);
}

@override
String toString() {
  final _this = this as NodeConfig;
  return 'NodeConfig(threshold: ${_this.threshold}, persistenceWindows: ${_this.persistenceWindows}, heartbeatIntervalS: ${_this.heartbeatIntervalS})';
}


}

/// @nodoc
abstract mixin class $NodeConfigCopyWith<$Res>  {
  factory $NodeConfigCopyWith(NodeConfig value, $Res Function(NodeConfig) _then) = _$NodeConfigCopyWithImpl;
@useResult
$Res call({
 double threshold, int persistenceWindows, int heartbeatIntervalS
});




}
/// @nodoc
class _$NodeConfigCopyWithImpl<$Res>
    implements $NodeConfigCopyWith<$Res> {
  _$NodeConfigCopyWithImpl(this._self, this._then);

  final NodeConfig _self;
  final $Res Function(NodeConfig) _then;

/// Create a copy of NodeConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? threshold = null,Object? persistenceWindows = null,Object? heartbeatIntervalS = null,}) {
  return _then(NodeConfig(
threshold: null == threshold ? _self.threshold : threshold // ignore: cast_nullable_to_non_nullable
as double,persistenceWindows: null == persistenceWindows ? _self.persistenceWindows : persistenceWindows // ignore: cast_nullable_to_non_nullable
as int,heartbeatIntervalS: null == heartbeatIntervalS ? _self.heartbeatIntervalS : heartbeatIntervalS // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [NodeConfig].
extension NodeConfigPatterns on NodeConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NodeConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NodeConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NodeConfig value)  $default,){
final _that = this;
switch (_that) {
case _NodeConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NodeConfig value)?  $default,){
final _that = this;
switch (_that) {
case _NodeConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double threshold,  int persistenceWindows,  int heartbeatIntervalS)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NodeConfig() when $default != null:
return $default(_that.threshold,_that.persistenceWindows,_that.heartbeatIntervalS);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double threshold,  int persistenceWindows,  int heartbeatIntervalS)  $default,) {final _that = this;
switch (_that) {
case _NodeConfig():
return $default(_that.threshold,_that.persistenceWindows,_that.heartbeatIntervalS);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double threshold,  int persistenceWindows,  int heartbeatIntervalS)?  $default,) {final _that = this;
switch (_that) {
case _NodeConfig() when $default != null:
return $default(_that.threshold,_that.persistenceWindows,_that.heartbeatIntervalS);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NodeConfig implements NodeConfig {
  const _NodeConfig({required this.threshold, required this.persistenceWindows, required this.heartbeatIntervalS});
  factory _NodeConfig.fromJson(Map<String, dynamic> json) => _$NodeConfigFromJson(json);

@override final  double threshold;
@override final  int persistenceWindows;
@override final  int heartbeatIntervalS;

/// Create a copy of NodeConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NodeConfigCopyWith<_NodeConfig> get copyWith => __$NodeConfigCopyWithImpl<_NodeConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NodeConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NodeConfig&&(identical(other.threshold, threshold) || other.threshold == threshold)&&(identical(other.persistenceWindows, persistenceWindows) || other.persistenceWindows == persistenceWindows)&&(identical(other.heartbeatIntervalS, heartbeatIntervalS) || other.heartbeatIntervalS == heartbeatIntervalS));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,threshold,persistenceWindows,heartbeatIntervalS);
}

@override
String toString() {
    return 'NodeConfig(threshold: $threshold, persistenceWindows: $persistenceWindows, heartbeatIntervalS: $heartbeatIntervalS)';
}


}

/// @nodoc
abstract mixin class _$NodeConfigCopyWith<$Res> implements $NodeConfigCopyWith<$Res> {
  factory _$NodeConfigCopyWith(_NodeConfig value, $Res Function(_NodeConfig) _then) = __$NodeConfigCopyWithImpl;
@override @useResult
$Res call({
 double threshold, int persistenceWindows, int heartbeatIntervalS
});




}
/// @nodoc
class __$NodeConfigCopyWithImpl<$Res>
    implements _$NodeConfigCopyWith<$Res> {
  __$NodeConfigCopyWithImpl(this._self, this._then);

  final _NodeConfig _self;
  final $Res Function(_NodeConfig) _then;

/// Create a copy of NodeConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? threshold = null,Object? persistenceWindows = null,Object? heartbeatIntervalS = null,}) {
  return _then(_NodeConfig(
threshold: null == threshold ? _self.threshold : threshold // ignore: cast_nullable_to_non_nullable
as double,persistenceWindows: null == persistenceWindows ? _self.persistenceWindows : persistenceWindows // ignore: cast_nullable_to_non_nullable
as int,heartbeatIntervalS: null == heartbeatIntervalS ? _self.heartbeatIntervalS : heartbeatIntervalS // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$NodeDraft {

 String get id; String get siteId; String? get lineId; String? get machineId; String? get mountingNote;
/// Create a copy of NodeDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NodeDraftCopyWith<NodeDraft> get copyWith => _$NodeDraftCopyWithImpl<NodeDraft>(this as NodeDraft, _$identity);

  /// Serializes this NodeDraft to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NodeDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NodeDraft&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.siteId, _this.siteId) || other.siteId == _this.siteId)&&(identical(other.lineId, _this.lineId) || other.lineId == _this.lineId)&&(identical(other.machineId, _this.machineId) || other.machineId == _this.machineId)&&(identical(other.mountingNote, _this.mountingNote) || other.mountingNote == _this.mountingNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NodeDraft;
  return Object.hash(runtimeType,_this.id,_this.siteId,_this.lineId,_this.machineId,_this.mountingNote);
}

@override
String toString() {
  final _this = this as NodeDraft;
  return 'NodeDraft(id: ${_this.id}, siteId: ${_this.siteId}, lineId: ${_this.lineId}, machineId: ${_this.machineId}, mountingNote: ${_this.mountingNote})';
}


}

/// @nodoc
abstract mixin class $NodeDraftCopyWith<$Res>  {
  factory $NodeDraftCopyWith(NodeDraft value, $Res Function(NodeDraft) _then) = _$NodeDraftCopyWithImpl;
@useResult
$Res call({
 String id, String siteId, String? lineId, String? machineId, String? mountingNote
});




}
/// @nodoc
class _$NodeDraftCopyWithImpl<$Res>
    implements $NodeDraftCopyWith<$Res> {
  _$NodeDraftCopyWithImpl(this._self, this._then);

  final NodeDraft _self;
  final $Res Function(NodeDraft) _then;

/// Create a copy of NodeDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? siteId = null,Object? lineId = freezed,Object? machineId = freezed,Object? mountingNote = freezed,}) {
  return _then(NodeDraft(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,siteId: null == siteId ? _self.siteId : siteId // ignore: cast_nullable_to_non_nullable
as String,lineId: freezed == lineId ? _self.lineId : lineId // ignore: cast_nullable_to_non_nullable
as String?,machineId: freezed == machineId ? _self.machineId : machineId // ignore: cast_nullable_to_non_nullable
as String?,mountingNote: freezed == mountingNote ? _self.mountingNote : mountingNote // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NodeDraft].
extension NodeDraftPatterns on NodeDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NodeDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NodeDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NodeDraft value)  $default,){
final _that = this;
switch (_that) {
case _NodeDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NodeDraft value)?  $default,){
final _that = this;
switch (_that) {
case _NodeDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String siteId,  String? lineId,  String? machineId,  String? mountingNote)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NodeDraft() when $default != null:
return $default(_that.id,_that.siteId,_that.lineId,_that.machineId,_that.mountingNote);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String siteId,  String? lineId,  String? machineId,  String? mountingNote)  $default,) {final _that = this;
switch (_that) {
case _NodeDraft():
return $default(_that.id,_that.siteId,_that.lineId,_that.machineId,_that.mountingNote);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String siteId,  String? lineId,  String? machineId,  String? mountingNote)?  $default,) {final _that = this;
switch (_that) {
case _NodeDraft() when $default != null:
return $default(_that.id,_that.siteId,_that.lineId,_that.machineId,_that.mountingNote);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NodeDraft implements NodeDraft {
  const _NodeDraft({required this.id, required this.siteId, this.lineId, this.machineId, this.mountingNote});
  factory _NodeDraft.fromJson(Map<String, dynamic> json) => _$NodeDraftFromJson(json);

@override final  String id;
@override final  String siteId;
@override final  String? lineId;
@override final  String? machineId;
@override final  String? mountingNote;

/// Create a copy of NodeDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NodeDraftCopyWith<_NodeDraft> get copyWith => __$NodeDraftCopyWithImpl<_NodeDraft>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NodeDraftToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NodeDraft&&(identical(other.id, id) || other.id == id)&&(identical(other.siteId, siteId) || other.siteId == siteId)&&(identical(other.lineId, lineId) || other.lineId == lineId)&&(identical(other.machineId, machineId) || other.machineId == machineId)&&(identical(other.mountingNote, mountingNote) || other.mountingNote == mountingNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,siteId,lineId,machineId,mountingNote);
}

@override
String toString() {
    return 'NodeDraft(id: $id, siteId: $siteId, lineId: $lineId, machineId: $machineId, mountingNote: $mountingNote)';
}


}

/// @nodoc
abstract mixin class _$NodeDraftCopyWith<$Res> implements $NodeDraftCopyWith<$Res> {
  factory _$NodeDraftCopyWith(_NodeDraft value, $Res Function(_NodeDraft) _then) = __$NodeDraftCopyWithImpl;
@override @useResult
$Res call({
 String id, String siteId, String? lineId, String? machineId, String? mountingNote
});




}
/// @nodoc
class __$NodeDraftCopyWithImpl<$Res>
    implements _$NodeDraftCopyWith<$Res> {
  __$NodeDraftCopyWithImpl(this._self, this._then);

  final _NodeDraft _self;
  final $Res Function(_NodeDraft) _then;

/// Create a copy of NodeDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? siteId = null,Object? lineId = freezed,Object? machineId = freezed,Object? mountingNote = freezed,}) {
  return _then(_NodeDraft(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,siteId: null == siteId ? _self.siteId : siteId // ignore: cast_nullable_to_non_nullable
as String,lineId: freezed == lineId ? _self.lineId : lineId // ignore: cast_nullable_to_non_nullable
as String?,machineId: freezed == machineId ? _self.machineId : machineId // ignore: cast_nullable_to_non_nullable
as String?,mountingNote: freezed == mountingNote ? _self.mountingNote : mountingNote // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$NodeCredentials {

 String get nodeId; String get username; String get password; String get brokerHost;
/// Create a copy of NodeCredentials
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NodeCredentialsCopyWith<NodeCredentials> get copyWith => _$NodeCredentialsCopyWithImpl<NodeCredentials>(this as NodeCredentials, _$identity);

  /// Serializes this NodeCredentials to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NodeCredentials;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NodeCredentials&&(identical(other.nodeId, _this.nodeId) || other.nodeId == _this.nodeId)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.password, _this.password) || other.password == _this.password)&&(identical(other.brokerHost, _this.brokerHost) || other.brokerHost == _this.brokerHost));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NodeCredentials;
  return Object.hash(runtimeType,_this.nodeId,_this.username,_this.password,_this.brokerHost);
}

@override
String toString() {
  final _this = this as NodeCredentials;
  return 'NodeCredentials(nodeId: ${_this.nodeId}, username: ${_this.username}, password: ${_this.password}, brokerHost: ${_this.brokerHost})';
}


}

/// @nodoc
abstract mixin class $NodeCredentialsCopyWith<$Res>  {
  factory $NodeCredentialsCopyWith(NodeCredentials value, $Res Function(NodeCredentials) _then) = _$NodeCredentialsCopyWithImpl;
@useResult
$Res call({
 String nodeId, String username, String password, String brokerHost
});




}
/// @nodoc
class _$NodeCredentialsCopyWithImpl<$Res>
    implements $NodeCredentialsCopyWith<$Res> {
  _$NodeCredentialsCopyWithImpl(this._self, this._then);

  final NodeCredentials _self;
  final $Res Function(NodeCredentials) _then;

/// Create a copy of NodeCredentials
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nodeId = null,Object? username = null,Object? password = null,Object? brokerHost = null,}) {
  return _then(NodeCredentials(
nodeId: null == nodeId ? _self.nodeId : nodeId // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,brokerHost: null == brokerHost ? _self.brokerHost : brokerHost // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NodeCredentials].
extension NodeCredentialsPatterns on NodeCredentials {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NodeCredentials value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NodeCredentials() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NodeCredentials value)  $default,){
final _that = this;
switch (_that) {
case _NodeCredentials():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NodeCredentials value)?  $default,){
final _that = this;
switch (_that) {
case _NodeCredentials() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String nodeId,  String username,  String password,  String brokerHost)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NodeCredentials() when $default != null:
return $default(_that.nodeId,_that.username,_that.password,_that.brokerHost);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String nodeId,  String username,  String password,  String brokerHost)  $default,) {final _that = this;
switch (_that) {
case _NodeCredentials():
return $default(_that.nodeId,_that.username,_that.password,_that.brokerHost);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String nodeId,  String username,  String password,  String brokerHost)?  $default,) {final _that = this;
switch (_that) {
case _NodeCredentials() when $default != null:
return $default(_that.nodeId,_that.username,_that.password,_that.brokerHost);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NodeCredentials implements NodeCredentials {
  const _NodeCredentials({required this.nodeId, required this.username, required this.password, this.brokerHost = ''});
  factory _NodeCredentials.fromJson(Map<String, dynamic> json) => _$NodeCredentialsFromJson(json);

@override final  String nodeId;
@override final  String username;
@override final  String password;
@override@JsonKey() final  String brokerHost;

/// Create a copy of NodeCredentials
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NodeCredentialsCopyWith<_NodeCredentials> get copyWith => __$NodeCredentialsCopyWithImpl<_NodeCredentials>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NodeCredentialsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NodeCredentials&&(identical(other.nodeId, nodeId) || other.nodeId == nodeId)&&(identical(other.username, username) || other.username == username)&&(identical(other.password, password) || other.password == password)&&(identical(other.brokerHost, brokerHost) || other.brokerHost == brokerHost));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,nodeId,username,password,brokerHost);
}

@override
String toString() {
    return 'NodeCredentials(nodeId: $nodeId, username: $username, password: $password, brokerHost: $brokerHost)';
}


}

/// @nodoc
abstract mixin class _$NodeCredentialsCopyWith<$Res> implements $NodeCredentialsCopyWith<$Res> {
  factory _$NodeCredentialsCopyWith(_NodeCredentials value, $Res Function(_NodeCredentials) _then) = __$NodeCredentialsCopyWithImpl;
@override @useResult
$Res call({
 String nodeId, String username, String password, String brokerHost
});




}
/// @nodoc
class __$NodeCredentialsCopyWithImpl<$Res>
    implements _$NodeCredentialsCopyWith<$Res> {
  __$NodeCredentialsCopyWithImpl(this._self, this._then);

  final _NodeCredentials _self;
  final $Res Function(_NodeCredentials) _then;

/// Create a copy of NodeCredentials
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nodeId = null,Object? username = null,Object? password = null,Object? brokerHost = null,}) {
  return _then(_NodeCredentials(
nodeId: null == nodeId ? _self.nodeId : nodeId // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,brokerHost: null == brokerHost ? _self.brokerHost : brokerHost // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$MaintenanceRecord {

 MaintenanceAction get action; String? get notes; int? get downtimeMinutes; String? get parts; bool get recalibrateAfterFix;
/// Create a copy of MaintenanceRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MaintenanceRecordCopyWith<MaintenanceRecord> get copyWith => _$MaintenanceRecordCopyWithImpl<MaintenanceRecord>(this as MaintenanceRecord, _$identity);

  /// Serializes this MaintenanceRecord to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MaintenanceRecord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MaintenanceRecord&&(identical(other.action, _this.action) || other.action == _this.action)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.downtimeMinutes, _this.downtimeMinutes) || other.downtimeMinutes == _this.downtimeMinutes)&&(identical(other.parts, _this.parts) || other.parts == _this.parts)&&(identical(other.recalibrateAfterFix, _this.recalibrateAfterFix) || other.recalibrateAfterFix == _this.recalibrateAfterFix));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MaintenanceRecord;
  return Object.hash(runtimeType,_this.action,_this.notes,_this.downtimeMinutes,_this.parts,_this.recalibrateAfterFix);
}

@override
String toString() {
  final _this = this as MaintenanceRecord;
  return 'MaintenanceRecord(action: ${_this.action}, notes: ${_this.notes}, downtimeMinutes: ${_this.downtimeMinutes}, parts: ${_this.parts}, recalibrateAfterFix: ${_this.recalibrateAfterFix})';
}


}

/// @nodoc
abstract mixin class $MaintenanceRecordCopyWith<$Res>  {
  factory $MaintenanceRecordCopyWith(MaintenanceRecord value, $Res Function(MaintenanceRecord) _then) = _$MaintenanceRecordCopyWithImpl;
@useResult
$Res call({
 MaintenanceAction action, String? notes, int? downtimeMinutes, String? parts, bool recalibrateAfterFix
});




}
/// @nodoc
class _$MaintenanceRecordCopyWithImpl<$Res>
    implements $MaintenanceRecordCopyWith<$Res> {
  _$MaintenanceRecordCopyWithImpl(this._self, this._then);

  final MaintenanceRecord _self;
  final $Res Function(MaintenanceRecord) _then;

/// Create a copy of MaintenanceRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? action = null,Object? notes = freezed,Object? downtimeMinutes = freezed,Object? parts = freezed,Object? recalibrateAfterFix = null,}) {
  return _then(MaintenanceRecord(
action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as MaintenanceAction,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,downtimeMinutes: freezed == downtimeMinutes ? _self.downtimeMinutes : downtimeMinutes // ignore: cast_nullable_to_non_nullable
as int?,parts: freezed == parts ? _self.parts : parts // ignore: cast_nullable_to_non_nullable
as String?,recalibrateAfterFix: null == recalibrateAfterFix ? _self.recalibrateAfterFix : recalibrateAfterFix // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MaintenanceRecord].
extension MaintenanceRecordPatterns on MaintenanceRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MaintenanceRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MaintenanceRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MaintenanceRecord value)  $default,){
final _that = this;
switch (_that) {
case _MaintenanceRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MaintenanceRecord value)?  $default,){
final _that = this;
switch (_that) {
case _MaintenanceRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MaintenanceAction action,  String? notes,  int? downtimeMinutes,  String? parts,  bool recalibrateAfterFix)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MaintenanceRecord() when $default != null:
return $default(_that.action,_that.notes,_that.downtimeMinutes,_that.parts,_that.recalibrateAfterFix);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MaintenanceAction action,  String? notes,  int? downtimeMinutes,  String? parts,  bool recalibrateAfterFix)  $default,) {final _that = this;
switch (_that) {
case _MaintenanceRecord():
return $default(_that.action,_that.notes,_that.downtimeMinutes,_that.parts,_that.recalibrateAfterFix);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MaintenanceAction action,  String? notes,  int? downtimeMinutes,  String? parts,  bool recalibrateAfterFix)?  $default,) {final _that = this;
switch (_that) {
case _MaintenanceRecord() when $default != null:
return $default(_that.action,_that.notes,_that.downtimeMinutes,_that.parts,_that.recalibrateAfterFix);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MaintenanceRecord implements MaintenanceRecord {
  const _MaintenanceRecord({required this.action, this.notes, this.downtimeMinutes, this.parts, this.recalibrateAfterFix = false});
  factory _MaintenanceRecord.fromJson(Map<String, dynamic> json) => _$MaintenanceRecordFromJson(json);

@override final  MaintenanceAction action;
@override final  String? notes;
@override final  int? downtimeMinutes;
@override final  String? parts;
@override@JsonKey() final  bool recalibrateAfterFix;

/// Create a copy of MaintenanceRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MaintenanceRecordCopyWith<_MaintenanceRecord> get copyWith => __$MaintenanceRecordCopyWithImpl<_MaintenanceRecord>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MaintenanceRecordToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MaintenanceRecord&&(identical(other.action, action) || other.action == action)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.downtimeMinutes, downtimeMinutes) || other.downtimeMinutes == downtimeMinutes)&&(identical(other.parts, parts) || other.parts == parts)&&(identical(other.recalibrateAfterFix, recalibrateAfterFix) || other.recalibrateAfterFix == recalibrateAfterFix));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,action,notes,downtimeMinutes,parts,recalibrateAfterFix);
}

@override
String toString() {
    return 'MaintenanceRecord(action: $action, notes: $notes, downtimeMinutes: $downtimeMinutes, parts: $parts, recalibrateAfterFix: $recalibrateAfterFix)';
}


}

/// @nodoc
abstract mixin class _$MaintenanceRecordCopyWith<$Res> implements $MaintenanceRecordCopyWith<$Res> {
  factory _$MaintenanceRecordCopyWith(_MaintenanceRecord value, $Res Function(_MaintenanceRecord) _then) = __$MaintenanceRecordCopyWithImpl;
@override @useResult
$Res call({
 MaintenanceAction action, String? notes, int? downtimeMinutes, String? parts, bool recalibrateAfterFix
});




}
/// @nodoc
class __$MaintenanceRecordCopyWithImpl<$Res>
    implements _$MaintenanceRecordCopyWith<$Res> {
  __$MaintenanceRecordCopyWithImpl(this._self, this._then);

  final _MaintenanceRecord _self;
  final $Res Function(_MaintenanceRecord) _then;

/// Create a copy of MaintenanceRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? action = null,Object? notes = freezed,Object? downtimeMinutes = freezed,Object? parts = freezed,Object? recalibrateAfterFix = null,}) {
  return _then(_MaintenanceRecord(
action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as MaintenanceAction,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,downtimeMinutes: freezed == downtimeMinutes ? _self.downtimeMinutes : downtimeMinutes // ignore: cast_nullable_to_non_nullable
as int?,parts: freezed == parts ? _self.parts : parts // ignore: cast_nullable_to_non_nullable
as String?,recalibrateAfterFix: null == recalibrateAfterFix ? _self.recalibrateAfterFix : recalibrateAfterFix // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$AlertActivity {

 AlertActivityType get type; DateTime get at; String? get actorName; String? get detail;
/// Create a copy of AlertActivity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlertActivityCopyWith<AlertActivity> get copyWith => _$AlertActivityCopyWithImpl<AlertActivity>(this as AlertActivity, _$identity);

  /// Serializes this AlertActivity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AlertActivity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AlertActivity&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.at, _this.at) || other.at == _this.at)&&(identical(other.actorName, _this.actorName) || other.actorName == _this.actorName)&&(identical(other.detail, _this.detail) || other.detail == _this.detail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AlertActivity;
  return Object.hash(runtimeType,_this.type,_this.at,_this.actorName,_this.detail);
}

@override
String toString() {
  final _this = this as AlertActivity;
  return 'AlertActivity(type: ${_this.type}, at: ${_this.at}, actorName: ${_this.actorName}, detail: ${_this.detail})';
}


}

/// @nodoc
abstract mixin class $AlertActivityCopyWith<$Res>  {
  factory $AlertActivityCopyWith(AlertActivity value, $Res Function(AlertActivity) _then) = _$AlertActivityCopyWithImpl;
@useResult
$Res call({
 AlertActivityType type, DateTime at, String? actorName, String? detail
});




}
/// @nodoc
class _$AlertActivityCopyWithImpl<$Res>
    implements $AlertActivityCopyWith<$Res> {
  _$AlertActivityCopyWithImpl(this._self, this._then);

  final AlertActivity _self;
  final $Res Function(AlertActivity) _then;

/// Create a copy of AlertActivity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? at = null,Object? actorName = freezed,Object? detail = freezed,}) {
  return _then(AlertActivity(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as AlertActivityType,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,actorName: freezed == actorName ? _self.actorName : actorName // ignore: cast_nullable_to_non_nullable
as String?,detail: freezed == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AlertActivity].
extension AlertActivityPatterns on AlertActivity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AlertActivity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AlertActivity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AlertActivity value)  $default,){
final _that = this;
switch (_that) {
case _AlertActivity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AlertActivity value)?  $default,){
final _that = this;
switch (_that) {
case _AlertActivity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AlertActivityType type,  DateTime at,  String? actorName,  String? detail)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AlertActivity() when $default != null:
return $default(_that.type,_that.at,_that.actorName,_that.detail);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AlertActivityType type,  DateTime at,  String? actorName,  String? detail)  $default,) {final _that = this;
switch (_that) {
case _AlertActivity():
return $default(_that.type,_that.at,_that.actorName,_that.detail);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AlertActivityType type,  DateTime at,  String? actorName,  String? detail)?  $default,) {final _that = this;
switch (_that) {
case _AlertActivity() when $default != null:
return $default(_that.type,_that.at,_that.actorName,_that.detail);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AlertActivity implements AlertActivity {
  const _AlertActivity({required this.type, required this.at, this.actorName, this.detail});
  factory _AlertActivity.fromJson(Map<String, dynamic> json) => _$AlertActivityFromJson(json);

@override final  AlertActivityType type;
@override final  DateTime at;
@override final  String? actorName;
@override final  String? detail;

/// Create a copy of AlertActivity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AlertActivityCopyWith<_AlertActivity> get copyWith => __$AlertActivityCopyWithImpl<_AlertActivity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AlertActivityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AlertActivity&&(identical(other.type, type) || other.type == type)&&(identical(other.at, at) || other.at == at)&&(identical(other.actorName, actorName) || other.actorName == actorName)&&(identical(other.detail, detail) || other.detail == detail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,at,actorName,detail);
}

@override
String toString() {
    return 'AlertActivity(type: $type, at: $at, actorName: $actorName, detail: $detail)';
}


}

/// @nodoc
abstract mixin class _$AlertActivityCopyWith<$Res> implements $AlertActivityCopyWith<$Res> {
  factory _$AlertActivityCopyWith(_AlertActivity value, $Res Function(_AlertActivity) _then) = __$AlertActivityCopyWithImpl;
@override @useResult
$Res call({
 AlertActivityType type, DateTime at, String? actorName, String? detail
});




}
/// @nodoc
class __$AlertActivityCopyWithImpl<$Res>
    implements _$AlertActivityCopyWith<$Res> {
  __$AlertActivityCopyWithImpl(this._self, this._then);

  final _AlertActivity _self;
  final $Res Function(_AlertActivity) _then;

/// Create a copy of AlertActivity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? at = null,Object? actorName = freezed,Object? detail = freezed,}) {
  return _then(_AlertActivity(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as AlertActivityType,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,actorName: freezed == actorName ? _self.actorName : actorName // ignore: cast_nullable_to_non_nullable
as String?,detail: freezed == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Alert {

 String get id; String get machineId; String get machineName; String get nodeId; String get siteId; String get lineName; double get score; double get threshold; AlertSeverity get severity; AlertStatus get status; DateTime get detectedAt; int get durationSec; int get consecutiveWindows; DeliveredVia get deliveredVia; String? get assigneeId; String? get assigneeName; MaintenanceRecord? get maintenanceRecord; List<AlertActivity> get timeline;
/// Create a copy of Alert
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlertCopyWith<Alert> get copyWith => _$AlertCopyWithImpl<Alert>(this as Alert, _$identity);

  /// Serializes this Alert to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Alert;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Alert&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.machineId, _this.machineId) || other.machineId == _this.machineId)&&(identical(other.machineName, _this.machineName) || other.machineName == _this.machineName)&&(identical(other.nodeId, _this.nodeId) || other.nodeId == _this.nodeId)&&(identical(other.siteId, _this.siteId) || other.siteId == _this.siteId)&&(identical(other.lineName, _this.lineName) || other.lineName == _this.lineName)&&(identical(other.score, _this.score) || other.score == _this.score)&&(identical(other.threshold, _this.threshold) || other.threshold == _this.threshold)&&(identical(other.severity, _this.severity) || other.severity == _this.severity)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.detectedAt, _this.detectedAt) || other.detectedAt == _this.detectedAt)&&(identical(other.durationSec, _this.durationSec) || other.durationSec == _this.durationSec)&&(identical(other.consecutiveWindows, _this.consecutiveWindows) || other.consecutiveWindows == _this.consecutiveWindows)&&(identical(other.deliveredVia, _this.deliveredVia) || other.deliveredVia == _this.deliveredVia)&&(identical(other.assigneeId, _this.assigneeId) || other.assigneeId == _this.assigneeId)&&(identical(other.assigneeName, _this.assigneeName) || other.assigneeName == _this.assigneeName)&&(identical(other.maintenanceRecord, _this.maintenanceRecord) || other.maintenanceRecord == _this.maintenanceRecord)&&const DeepCollectionEquality().equals(other.timeline, _this.timeline));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Alert;
  return Object.hash(runtimeType,_this.id,_this.machineId,_this.machineName,_this.nodeId,_this.siteId,_this.lineName,_this.score,_this.threshold,_this.severity,_this.status,_this.detectedAt,_this.durationSec,_this.consecutiveWindows,_this.deliveredVia,_this.assigneeId,_this.assigneeName,_this.maintenanceRecord,const DeepCollectionEquality().hash(_this.timeline));
}

@override
String toString() {
  final _this = this as Alert;
  return 'Alert(id: ${_this.id}, machineId: ${_this.machineId}, machineName: ${_this.machineName}, nodeId: ${_this.nodeId}, siteId: ${_this.siteId}, lineName: ${_this.lineName}, score: ${_this.score}, threshold: ${_this.threshold}, severity: ${_this.severity}, status: ${_this.status}, detectedAt: ${_this.detectedAt}, durationSec: ${_this.durationSec}, consecutiveWindows: ${_this.consecutiveWindows}, deliveredVia: ${_this.deliveredVia}, assigneeId: ${_this.assigneeId}, assigneeName: ${_this.assigneeName}, maintenanceRecord: ${_this.maintenanceRecord}, timeline: ${_this.timeline})';
}


}

/// @nodoc
abstract mixin class $AlertCopyWith<$Res>  {
  factory $AlertCopyWith(Alert value, $Res Function(Alert) _then) = _$AlertCopyWithImpl;
@useResult
$Res call({
 String id, String machineId, String machineName, String nodeId, String siteId, String lineName, double score, double threshold, AlertSeverity severity, AlertStatus status, DateTime detectedAt, int durationSec, int consecutiveWindows, DeliveredVia deliveredVia, String? assigneeId, String? assigneeName, MaintenanceRecord? maintenanceRecord, List<AlertActivity> timeline
});


$MaintenanceRecordCopyWith<$Res>? get maintenanceRecord;

}
/// @nodoc
class _$AlertCopyWithImpl<$Res>
    implements $AlertCopyWith<$Res> {
  _$AlertCopyWithImpl(this._self, this._then);

  final Alert _self;
  final $Res Function(Alert) _then;

/// Create a copy of Alert
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? machineId = null,Object? machineName = null,Object? nodeId = null,Object? siteId = null,Object? lineName = null,Object? score = null,Object? threshold = null,Object? severity = null,Object? status = null,Object? detectedAt = null,Object? durationSec = null,Object? consecutiveWindows = null,Object? deliveredVia = null,Object? assigneeId = freezed,Object? assigneeName = freezed,Object? maintenanceRecord = freezed,Object? timeline = null,}) {
  return _then(Alert(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,machineId: null == machineId ? _self.machineId : machineId // ignore: cast_nullable_to_non_nullable
as String,machineName: null == machineName ? _self.machineName : machineName // ignore: cast_nullable_to_non_nullable
as String,nodeId: null == nodeId ? _self.nodeId : nodeId // ignore: cast_nullable_to_non_nullable
as String,siteId: null == siteId ? _self.siteId : siteId // ignore: cast_nullable_to_non_nullable
as String,lineName: null == lineName ? _self.lineName : lineName // ignore: cast_nullable_to_non_nullable
as String,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,threshold: null == threshold ? _self.threshold : threshold // ignore: cast_nullable_to_non_nullable
as double,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as AlertSeverity,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AlertStatus,detectedAt: null == detectedAt ? _self.detectedAt : detectedAt // ignore: cast_nullable_to_non_nullable
as DateTime,durationSec: null == durationSec ? _self.durationSec : durationSec // ignore: cast_nullable_to_non_nullable
as int,consecutiveWindows: null == consecutiveWindows ? _self.consecutiveWindows : consecutiveWindows // ignore: cast_nullable_to_non_nullable
as int,deliveredVia: null == deliveredVia ? _self.deliveredVia : deliveredVia // ignore: cast_nullable_to_non_nullable
as DeliveredVia,assigneeId: freezed == assigneeId ? _self.assigneeId : assigneeId // ignore: cast_nullable_to_non_nullable
as String?,assigneeName: freezed == assigneeName ? _self.assigneeName : assigneeName // ignore: cast_nullable_to_non_nullable
as String?,maintenanceRecord: freezed == maintenanceRecord ? _self.maintenanceRecord : maintenanceRecord // ignore: cast_nullable_to_non_nullable
as MaintenanceRecord?,timeline: null == timeline ? _self.timeline : timeline // ignore: cast_nullable_to_non_nullable
as List<AlertActivity>,
  ));
}
/// Create a copy of Alert
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MaintenanceRecordCopyWith<$Res>? get maintenanceRecord {
    if (_self.maintenanceRecord == null) {
    return null;
  }

  return $MaintenanceRecordCopyWith<$Res>(_self.maintenanceRecord!, (value) {
    return _then(_self.copyWith(maintenanceRecord: value));
  });
}
}


/// Adds pattern-matching-related methods to [Alert].
extension AlertPatterns on Alert {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Alert value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Alert() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Alert value)  $default,){
final _that = this;
switch (_that) {
case _Alert():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Alert value)?  $default,){
final _that = this;
switch (_that) {
case _Alert() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String machineId,  String machineName,  String nodeId,  String siteId,  String lineName,  double score,  double threshold,  AlertSeverity severity,  AlertStatus status,  DateTime detectedAt,  int durationSec,  int consecutiveWindows,  DeliveredVia deliveredVia,  String? assigneeId,  String? assigneeName,  MaintenanceRecord? maintenanceRecord,  List<AlertActivity> timeline)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Alert() when $default != null:
return $default(_that.id,_that.machineId,_that.machineName,_that.nodeId,_that.siteId,_that.lineName,_that.score,_that.threshold,_that.severity,_that.status,_that.detectedAt,_that.durationSec,_that.consecutiveWindows,_that.deliveredVia,_that.assigneeId,_that.assigneeName,_that.maintenanceRecord,_that.timeline);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String machineId,  String machineName,  String nodeId,  String siteId,  String lineName,  double score,  double threshold,  AlertSeverity severity,  AlertStatus status,  DateTime detectedAt,  int durationSec,  int consecutiveWindows,  DeliveredVia deliveredVia,  String? assigneeId,  String? assigneeName,  MaintenanceRecord? maintenanceRecord,  List<AlertActivity> timeline)  $default,) {final _that = this;
switch (_that) {
case _Alert():
return $default(_that.id,_that.machineId,_that.machineName,_that.nodeId,_that.siteId,_that.lineName,_that.score,_that.threshold,_that.severity,_that.status,_that.detectedAt,_that.durationSec,_that.consecutiveWindows,_that.deliveredVia,_that.assigneeId,_that.assigneeName,_that.maintenanceRecord,_that.timeline);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String machineId,  String machineName,  String nodeId,  String siteId,  String lineName,  double score,  double threshold,  AlertSeverity severity,  AlertStatus status,  DateTime detectedAt,  int durationSec,  int consecutiveWindows,  DeliveredVia deliveredVia,  String? assigneeId,  String? assigneeName,  MaintenanceRecord? maintenanceRecord,  List<AlertActivity> timeline)?  $default,) {final _that = this;
switch (_that) {
case _Alert() when $default != null:
return $default(_that.id,_that.machineId,_that.machineName,_that.nodeId,_that.siteId,_that.lineName,_that.score,_that.threshold,_that.severity,_that.status,_that.detectedAt,_that.durationSec,_that.consecutiveWindows,_that.deliveredVia,_that.assigneeId,_that.assigneeName,_that.maintenanceRecord,_that.timeline);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Alert extends Alert {
  const _Alert({required this.id, required this.machineId, required this.machineName, required this.nodeId, required this.siteId, this.lineName = '', required this.score, required this.threshold, required this.severity, required this.status, required this.detectedAt, this.durationSec = 0, this.consecutiveWindows = 1, this.deliveredVia = DeliveredVia.mqttLive, this.assigneeId, this.assigneeName, this.maintenanceRecord,  List<AlertActivity> timeline = const <AlertActivity>[]}): _timeline = timeline,super._();
  factory _Alert.fromJson(Map<String, dynamic> json) => _$AlertFromJson(json);

@override final  String id;
@override final  String machineId;
@override final  String machineName;
@override final  String nodeId;
@override final  String siteId;
@override@JsonKey() final  String lineName;
@override final  double score;
@override final  double threshold;
@override final  AlertSeverity severity;
@override final  AlertStatus status;
@override final  DateTime detectedAt;
@override@JsonKey() final  int durationSec;
@override@JsonKey() final  int consecutiveWindows;
@override@JsonKey() final  DeliveredVia deliveredVia;
@override final  String? assigneeId;
@override final  String? assigneeName;
@override final  MaintenanceRecord? maintenanceRecord;
 final  List<AlertActivity> _timeline;
@override@JsonKey() List<AlertActivity> get timeline {
  if (_timeline is EqualUnmodifiableListView) return _timeline;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_timeline);
}


/// Create a copy of Alert
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AlertCopyWith<_Alert> get copyWith => __$AlertCopyWithImpl<_Alert>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AlertToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Alert&&(identical(other.id, id) || other.id == id)&&(identical(other.machineId, machineId) || other.machineId == machineId)&&(identical(other.machineName, machineName) || other.machineName == machineName)&&(identical(other.nodeId, nodeId) || other.nodeId == nodeId)&&(identical(other.siteId, siteId) || other.siteId == siteId)&&(identical(other.lineName, lineName) || other.lineName == lineName)&&(identical(other.score, score) || other.score == score)&&(identical(other.threshold, threshold) || other.threshold == threshold)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.status, status) || other.status == status)&&(identical(other.detectedAt, detectedAt) || other.detectedAt == detectedAt)&&(identical(other.durationSec, durationSec) || other.durationSec == durationSec)&&(identical(other.consecutiveWindows, consecutiveWindows) || other.consecutiveWindows == consecutiveWindows)&&(identical(other.deliveredVia, deliveredVia) || other.deliveredVia == deliveredVia)&&(identical(other.assigneeId, assigneeId) || other.assigneeId == assigneeId)&&(identical(other.assigneeName, assigneeName) || other.assigneeName == assigneeName)&&(identical(other.maintenanceRecord, maintenanceRecord) || other.maintenanceRecord == maintenanceRecord)&&const DeepCollectionEquality().equals(other.timeline, _timeline));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,machineId,machineName,nodeId,siteId,lineName,score,threshold,severity,status,detectedAt,durationSec,consecutiveWindows,deliveredVia,assigneeId,assigneeName,maintenanceRecord,const DeepCollectionEquality().hash(_timeline));
}

@override
String toString() {
    return 'Alert(id: $id, machineId: $machineId, machineName: $machineName, nodeId: $nodeId, siteId: $siteId, lineName: $lineName, score: $score, threshold: $threshold, severity: $severity, status: $status, detectedAt: $detectedAt, durationSec: $durationSec, consecutiveWindows: $consecutiveWindows, deliveredVia: $deliveredVia, assigneeId: $assigneeId, assigneeName: $assigneeName, maintenanceRecord: $maintenanceRecord, timeline: $timeline)';
}


}

/// @nodoc
abstract mixin class _$AlertCopyWith<$Res> implements $AlertCopyWith<$Res> {
  factory _$AlertCopyWith(_Alert value, $Res Function(_Alert) _then) = __$AlertCopyWithImpl;
@override @useResult
$Res call({
 String id, String machineId, String machineName, String nodeId, String siteId, String lineName, double score, double threshold, AlertSeverity severity, AlertStatus status, DateTime detectedAt, int durationSec, int consecutiveWindows, DeliveredVia deliveredVia, String? assigneeId, String? assigneeName, MaintenanceRecord? maintenanceRecord, List<AlertActivity> timeline
});


@override $MaintenanceRecordCopyWith<$Res>? get maintenanceRecord;

}
/// @nodoc
class __$AlertCopyWithImpl<$Res>
    implements _$AlertCopyWith<$Res> {
  __$AlertCopyWithImpl(this._self, this._then);

  final _Alert _self;
  final $Res Function(_Alert) _then;

/// Create a copy of Alert
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? machineId = null,Object? machineName = null,Object? nodeId = null,Object? siteId = null,Object? lineName = null,Object? score = null,Object? threshold = null,Object? severity = null,Object? status = null,Object? detectedAt = null,Object? durationSec = null,Object? consecutiveWindows = null,Object? deliveredVia = null,Object? assigneeId = freezed,Object? assigneeName = freezed,Object? maintenanceRecord = freezed,Object? timeline = null,}) {
  return _then(_Alert(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,machineId: null == machineId ? _self.machineId : machineId // ignore: cast_nullable_to_non_nullable
as String,machineName: null == machineName ? _self.machineName : machineName // ignore: cast_nullable_to_non_nullable
as String,nodeId: null == nodeId ? _self.nodeId : nodeId // ignore: cast_nullable_to_non_nullable
as String,siteId: null == siteId ? _self.siteId : siteId // ignore: cast_nullable_to_non_nullable
as String,lineName: null == lineName ? _self.lineName : lineName // ignore: cast_nullable_to_non_nullable
as String,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,threshold: null == threshold ? _self.threshold : threshold // ignore: cast_nullable_to_non_nullable
as double,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as AlertSeverity,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AlertStatus,detectedAt: null == detectedAt ? _self.detectedAt : detectedAt // ignore: cast_nullable_to_non_nullable
as DateTime,durationSec: null == durationSec ? _self.durationSec : durationSec // ignore: cast_nullable_to_non_nullable
as int,consecutiveWindows: null == consecutiveWindows ? _self.consecutiveWindows : consecutiveWindows // ignore: cast_nullable_to_non_nullable
as int,deliveredVia: null == deliveredVia ? _self.deliveredVia : deliveredVia // ignore: cast_nullable_to_non_nullable
as DeliveredVia,assigneeId: freezed == assigneeId ? _self.assigneeId : assigneeId // ignore: cast_nullable_to_non_nullable
as String?,assigneeName: freezed == assigneeName ? _self.assigneeName : assigneeName // ignore: cast_nullable_to_non_nullable
as String?,maintenanceRecord: freezed == maintenanceRecord ? _self.maintenanceRecord : maintenanceRecord // ignore: cast_nullable_to_non_nullable
as MaintenanceRecord?,timeline: null == timeline ? _self._timeline : timeline // ignore: cast_nullable_to_non_nullable
as List<AlertActivity>,
  ));
}

/// Create a copy of Alert
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MaintenanceRecordCopyWith<$Res>? get maintenanceRecord {
    if (_self.maintenanceRecord == null) {
    return null;
  }

  return $MaintenanceRecordCopyWith<$Res>(_self.maintenanceRecord!, (value) {
    return _then(_self.copyWith(maintenanceRecord: value));
  });
}
}


/// @nodoc
mixin _$AlertCounts {

 int get open; int get acknowledged; int get resolvedThisMonth;
/// Create a copy of AlertCounts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlertCountsCopyWith<AlertCounts> get copyWith => _$AlertCountsCopyWithImpl<AlertCounts>(this as AlertCounts, _$identity);

  /// Serializes this AlertCounts to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AlertCounts;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AlertCounts&&(identical(other.open, _this.open) || other.open == _this.open)&&(identical(other.acknowledged, _this.acknowledged) || other.acknowledged == _this.acknowledged)&&(identical(other.resolvedThisMonth, _this.resolvedThisMonth) || other.resolvedThisMonth == _this.resolvedThisMonth));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AlertCounts;
  return Object.hash(runtimeType,_this.open,_this.acknowledged,_this.resolvedThisMonth);
}

@override
String toString() {
  final _this = this as AlertCounts;
  return 'AlertCounts(open: ${_this.open}, acknowledged: ${_this.acknowledged}, resolvedThisMonth: ${_this.resolvedThisMonth})';
}


}

/// @nodoc
abstract mixin class $AlertCountsCopyWith<$Res>  {
  factory $AlertCountsCopyWith(AlertCounts value, $Res Function(AlertCounts) _then) = _$AlertCountsCopyWithImpl;
@useResult
$Res call({
 int open, int acknowledged, int resolvedThisMonth
});




}
/// @nodoc
class _$AlertCountsCopyWithImpl<$Res>
    implements $AlertCountsCopyWith<$Res> {
  _$AlertCountsCopyWithImpl(this._self, this._then);

  final AlertCounts _self;
  final $Res Function(AlertCounts) _then;

/// Create a copy of AlertCounts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? open = null,Object? acknowledged = null,Object? resolvedThisMonth = null,}) {
  return _then(AlertCounts(
open: null == open ? _self.open : open // ignore: cast_nullable_to_non_nullable
as int,acknowledged: null == acknowledged ? _self.acknowledged : acknowledged // ignore: cast_nullable_to_non_nullable
as int,resolvedThisMonth: null == resolvedThisMonth ? _self.resolvedThisMonth : resolvedThisMonth // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AlertCounts].
extension AlertCountsPatterns on AlertCounts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AlertCounts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AlertCounts() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AlertCounts value)  $default,){
final _that = this;
switch (_that) {
case _AlertCounts():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AlertCounts value)?  $default,){
final _that = this;
switch (_that) {
case _AlertCounts() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int open,  int acknowledged,  int resolvedThisMonth)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AlertCounts() when $default != null:
return $default(_that.open,_that.acknowledged,_that.resolvedThisMonth);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int open,  int acknowledged,  int resolvedThisMonth)  $default,) {final _that = this;
switch (_that) {
case _AlertCounts():
return $default(_that.open,_that.acknowledged,_that.resolvedThisMonth);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int open,  int acknowledged,  int resolvedThisMonth)?  $default,) {final _that = this;
switch (_that) {
case _AlertCounts() when $default != null:
return $default(_that.open,_that.acknowledged,_that.resolvedThisMonth);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AlertCounts implements AlertCounts {
  const _AlertCounts({this.open = 0, this.acknowledged = 0, this.resolvedThisMonth = 0});
  factory _AlertCounts.fromJson(Map<String, dynamic> json) => _$AlertCountsFromJson(json);

@override@JsonKey() final  int open;
@override@JsonKey() final  int acknowledged;
@override@JsonKey() final  int resolvedThisMonth;

/// Create a copy of AlertCounts
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AlertCountsCopyWith<_AlertCounts> get copyWith => __$AlertCountsCopyWithImpl<_AlertCounts>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AlertCountsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AlertCounts&&(identical(other.open, open) || other.open == open)&&(identical(other.acknowledged, acknowledged) || other.acknowledged == acknowledged)&&(identical(other.resolvedThisMonth, resolvedThisMonth) || other.resolvedThisMonth == resolvedThisMonth));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,open,acknowledged,resolvedThisMonth);
}

@override
String toString() {
    return 'AlertCounts(open: $open, acknowledged: $acknowledged, resolvedThisMonth: $resolvedThisMonth)';
}


}

/// @nodoc
abstract mixin class _$AlertCountsCopyWith<$Res> implements $AlertCountsCopyWith<$Res> {
  factory _$AlertCountsCopyWith(_AlertCounts value, $Res Function(_AlertCounts) _then) = __$AlertCountsCopyWithImpl;
@override @useResult
$Res call({
 int open, int acknowledged, int resolvedThisMonth
});




}
/// @nodoc
class __$AlertCountsCopyWithImpl<$Res>
    implements _$AlertCountsCopyWith<$Res> {
  __$AlertCountsCopyWithImpl(this._self, this._then);

  final _AlertCounts _self;
  final $Res Function(_AlertCounts) _then;

/// Create a copy of AlertCounts
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? open = null,Object? acknowledged = null,Object? resolvedThisMonth = null,}) {
  return _then(_AlertCounts(
open: null == open ? _self.open : open // ignore: cast_nullable_to_non_nullable
as int,acknowledged: null == acknowledged ? _self.acknowledged : acknowledged // ignore: cast_nullable_to_non_nullable
as int,resolvedThisMonth: null == resolvedThisMonth ? _self.resolvedThisMonth : resolvedThisMonth // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$AppUser {

 String get id; String get name; String get email; UserRole get role; List<String> get siteIds; NotifyVia get notifyVia; UserStatus get status; String? get phone; bool get locked; DateTime? get createdAt; DateTime? get lastActiveAt; String? get requestReason; List<String> get requestedSiteIds;
/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppUserCopyWith<AppUser> get copyWith => _$AppUserCopyWithImpl<AppUser>(this as AppUser, _$identity);

  /// Serializes this AppUser to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AppUser;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppUser&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.role, _this.role) || other.role == _this.role)&&const DeepCollectionEquality().equals(other.siteIds, _this.siteIds)&&(identical(other.notifyVia, _this.notifyVia) || other.notifyVia == _this.notifyVia)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.locked, _this.locked) || other.locked == _this.locked)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.lastActiveAt, _this.lastActiveAt) || other.lastActiveAt == _this.lastActiveAt)&&(identical(other.requestReason, _this.requestReason) || other.requestReason == _this.requestReason)&&const DeepCollectionEquality().equals(other.requestedSiteIds, _this.requestedSiteIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppUser;
  return Object.hash(runtimeType,_this.id,_this.name,_this.email,_this.role,const DeepCollectionEquality().hash(_this.siteIds),_this.notifyVia,_this.status,_this.phone,_this.locked,_this.createdAt,_this.lastActiveAt,_this.requestReason,const DeepCollectionEquality().hash(_this.requestedSiteIds));
}

@override
String toString() {
  final _this = this as AppUser;
  return 'AppUser(id: ${_this.id}, name: ${_this.name}, email: ${_this.email}, role: ${_this.role}, siteIds: ${_this.siteIds}, notifyVia: ${_this.notifyVia}, status: ${_this.status}, phone: ${_this.phone}, locked: ${_this.locked}, createdAt: ${_this.createdAt}, lastActiveAt: ${_this.lastActiveAt}, requestReason: ${_this.requestReason}, requestedSiteIds: ${_this.requestedSiteIds})';
}


}

/// @nodoc
abstract mixin class $AppUserCopyWith<$Res>  {
  factory $AppUserCopyWith(AppUser value, $Res Function(AppUser) _then) = _$AppUserCopyWithImpl;
@useResult
$Res call({
 String id, String name, String email, UserRole role, List<String> siteIds, NotifyVia notifyVia, UserStatus status, String? phone, bool locked, DateTime? createdAt, DateTime? lastActiveAt, String? requestReason, List<String> requestedSiteIds
});




}
/// @nodoc
class _$AppUserCopyWithImpl<$Res>
    implements $AppUserCopyWith<$Res> {
  _$AppUserCopyWithImpl(this._self, this._then);

  final AppUser _self;
  final $Res Function(AppUser) _then;

/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? email = null,Object? role = null,Object? siteIds = null,Object? notifyVia = null,Object? status = null,Object? phone = freezed,Object? locked = null,Object? createdAt = freezed,Object? lastActiveAt = freezed,Object? requestReason = freezed,Object? requestedSiteIds = null,}) {
  return _then(AppUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as UserRole,siteIds: null == siteIds ? _self.siteIds : siteIds // ignore: cast_nullable_to_non_nullable
as List<String>,notifyVia: null == notifyVia ? _self.notifyVia : notifyVia // ignore: cast_nullable_to_non_nullable
as NotifyVia,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as UserStatus,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,locked: null == locked ? _self.locked : locked // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastActiveAt: freezed == lastActiveAt ? _self.lastActiveAt : lastActiveAt // ignore: cast_nullable_to_non_nullable
as DateTime?,requestReason: freezed == requestReason ? _self.requestReason : requestReason // ignore: cast_nullable_to_non_nullable
as String?,requestedSiteIds: null == requestedSiteIds ? _self.requestedSiteIds : requestedSiteIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [AppUser].
extension AppUserPatterns on AppUser {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppUser value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppUser() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppUser value)  $default,){
final _that = this;
switch (_that) {
case _AppUser():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppUser value)?  $default,){
final _that = this;
switch (_that) {
case _AppUser() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String email,  UserRole role,  List<String> siteIds,  NotifyVia notifyVia,  UserStatus status,  String? phone,  bool locked,  DateTime? createdAt,  DateTime? lastActiveAt,  String? requestReason,  List<String> requestedSiteIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppUser() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.role,_that.siteIds,_that.notifyVia,_that.status,_that.phone,_that.locked,_that.createdAt,_that.lastActiveAt,_that.requestReason,_that.requestedSiteIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String email,  UserRole role,  List<String> siteIds,  NotifyVia notifyVia,  UserStatus status,  String? phone,  bool locked,  DateTime? createdAt,  DateTime? lastActiveAt,  String? requestReason,  List<String> requestedSiteIds)  $default,) {final _that = this;
switch (_that) {
case _AppUser():
return $default(_that.id,_that.name,_that.email,_that.role,_that.siteIds,_that.notifyVia,_that.status,_that.phone,_that.locked,_that.createdAt,_that.lastActiveAt,_that.requestReason,_that.requestedSiteIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String email,  UserRole role,  List<String> siteIds,  NotifyVia notifyVia,  UserStatus status,  String? phone,  bool locked,  DateTime? createdAt,  DateTime? lastActiveAt,  String? requestReason,  List<String> requestedSiteIds)?  $default,) {final _that = this;
switch (_that) {
case _AppUser() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.role,_that.siteIds,_that.notifyVia,_that.status,_that.phone,_that.locked,_that.createdAt,_that.lastActiveAt,_that.requestReason,_that.requestedSiteIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppUser extends AppUser {
  const _AppUser({required this.id, required this.name, required this.email, required this.role,  List<String> siteIds = const <String>[], this.notifyVia = NotifyVia.push, this.status = UserStatus.active, this.phone, this.locked = false, this.createdAt, this.lastActiveAt, this.requestReason,  List<String> requestedSiteIds = const <String>[]}): _siteIds = siteIds,_requestedSiteIds = requestedSiteIds,super._();
  factory _AppUser.fromJson(Map<String, dynamic> json) => _$AppUserFromJson(json);

@override final  String id;
@override final  String name;
@override final  String email;
@override final  UserRole role;
 final  List<String> _siteIds;
@override@JsonKey() List<String> get siteIds {
  if (_siteIds is EqualUnmodifiableListView) return _siteIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_siteIds);
}

@override@JsonKey() final  NotifyVia notifyVia;
@override@JsonKey() final  UserStatus status;
@override final  String? phone;
@override@JsonKey() final  bool locked;
@override final  DateTime? createdAt;
@override final  DateTime? lastActiveAt;
@override final  String? requestReason;
 final  List<String> _requestedSiteIds;
@override@JsonKey() List<String> get requestedSiteIds {
  if (_requestedSiteIds is EqualUnmodifiableListView) return _requestedSiteIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_requestedSiteIds);
}


/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppUserCopyWith<_AppUser> get copyWith => __$AppUserCopyWithImpl<_AppUser>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppUserToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppUser&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.role, role) || other.role == role)&&const DeepCollectionEquality().equals(other.siteIds, _siteIds)&&(identical(other.notifyVia, notifyVia) || other.notifyVia == notifyVia)&&(identical(other.status, status) || other.status == status)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.locked, locked) || other.locked == locked)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.lastActiveAt, lastActiveAt) || other.lastActiveAt == lastActiveAt)&&(identical(other.requestReason, requestReason) || other.requestReason == requestReason)&&const DeepCollectionEquality().equals(other.requestedSiteIds, _requestedSiteIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,email,role,const DeepCollectionEquality().hash(_siteIds),notifyVia,status,phone,locked,createdAt,lastActiveAt,requestReason,const DeepCollectionEquality().hash(_requestedSiteIds));
}

@override
String toString() {
    return 'AppUser(id: $id, name: $name, email: $email, role: $role, siteIds: $siteIds, notifyVia: $notifyVia, status: $status, phone: $phone, locked: $locked, createdAt: $createdAt, lastActiveAt: $lastActiveAt, requestReason: $requestReason, requestedSiteIds: $requestedSiteIds)';
}


}

/// @nodoc
abstract mixin class _$AppUserCopyWith<$Res> implements $AppUserCopyWith<$Res> {
  factory _$AppUserCopyWith(_AppUser value, $Res Function(_AppUser) _then) = __$AppUserCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String email, UserRole role, List<String> siteIds, NotifyVia notifyVia, UserStatus status, String? phone, bool locked, DateTime? createdAt, DateTime? lastActiveAt, String? requestReason, List<String> requestedSiteIds
});




}
/// @nodoc
class __$AppUserCopyWithImpl<$Res>
    implements _$AppUserCopyWith<$Res> {
  __$AppUserCopyWithImpl(this._self, this._then);

  final _AppUser _self;
  final $Res Function(_AppUser) _then;

/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? email = null,Object? role = null,Object? siteIds = null,Object? notifyVia = null,Object? status = null,Object? phone = freezed,Object? locked = null,Object? createdAt = freezed,Object? lastActiveAt = freezed,Object? requestReason = freezed,Object? requestedSiteIds = null,}) {
  return _then(_AppUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as UserRole,siteIds: null == siteIds ? _self._siteIds : siteIds // ignore: cast_nullable_to_non_nullable
as List<String>,notifyVia: null == notifyVia ? _self.notifyVia : notifyVia // ignore: cast_nullable_to_non_nullable
as NotifyVia,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as UserStatus,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,locked: null == locked ? _self.locked : locked // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastActiveAt: freezed == lastActiveAt ? _self.lastActiveAt : lastActiveAt // ignore: cast_nullable_to_non_nullable
as DateTime?,requestReason: freezed == requestReason ? _self.requestReason : requestReason // ignore: cast_nullable_to_non_nullable
as String?,requestedSiteIds: null == requestedSiteIds ? _self._requestedSiteIds : requestedSiteIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$UserDraft {

 String get name; String get email; UserRole get role; List<String> get siteIds; NotifyVia get notifyVia; String? get phone;
/// Create a copy of UserDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserDraftCopyWith<UserDraft> get copyWith => _$UserDraftCopyWithImpl<UserDraft>(this as UserDraft, _$identity);

  /// Serializes this UserDraft to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserDraft&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.role, _this.role) || other.role == _this.role)&&const DeepCollectionEquality().equals(other.siteIds, _this.siteIds)&&(identical(other.notifyVia, _this.notifyVia) || other.notifyVia == _this.notifyVia)&&(identical(other.phone, _this.phone) || other.phone == _this.phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserDraft;
  return Object.hash(runtimeType,_this.name,_this.email,_this.role,const DeepCollectionEquality().hash(_this.siteIds),_this.notifyVia,_this.phone);
}

@override
String toString() {
  final _this = this as UserDraft;
  return 'UserDraft(name: ${_this.name}, email: ${_this.email}, role: ${_this.role}, siteIds: ${_this.siteIds}, notifyVia: ${_this.notifyVia}, phone: ${_this.phone})';
}


}

/// @nodoc
abstract mixin class $UserDraftCopyWith<$Res>  {
  factory $UserDraftCopyWith(UserDraft value, $Res Function(UserDraft) _then) = _$UserDraftCopyWithImpl;
@useResult
$Res call({
 String name, String email, UserRole role, List<String> siteIds, NotifyVia notifyVia, String? phone
});




}
/// @nodoc
class _$UserDraftCopyWithImpl<$Res>
    implements $UserDraftCopyWith<$Res> {
  _$UserDraftCopyWithImpl(this._self, this._then);

  final UserDraft _self;
  final $Res Function(UserDraft) _then;

/// Create a copy of UserDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? email = null,Object? role = null,Object? siteIds = null,Object? notifyVia = null,Object? phone = freezed,}) {
  return _then(UserDraft(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as UserRole,siteIds: null == siteIds ? _self.siteIds : siteIds // ignore: cast_nullable_to_non_nullable
as List<String>,notifyVia: null == notifyVia ? _self.notifyVia : notifyVia // ignore: cast_nullable_to_non_nullable
as NotifyVia,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserDraft].
extension UserDraftPatterns on UserDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserDraft value)  $default,){
final _that = this;
switch (_that) {
case _UserDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserDraft value)?  $default,){
final _that = this;
switch (_that) {
case _UserDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String email,  UserRole role,  List<String> siteIds,  NotifyVia notifyVia,  String? phone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserDraft() when $default != null:
return $default(_that.name,_that.email,_that.role,_that.siteIds,_that.notifyVia,_that.phone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String email,  UserRole role,  List<String> siteIds,  NotifyVia notifyVia,  String? phone)  $default,) {final _that = this;
switch (_that) {
case _UserDraft():
return $default(_that.name,_that.email,_that.role,_that.siteIds,_that.notifyVia,_that.phone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String email,  UserRole role,  List<String> siteIds,  NotifyVia notifyVia,  String? phone)?  $default,) {final _that = this;
switch (_that) {
case _UserDraft() when $default != null:
return $default(_that.name,_that.email,_that.role,_that.siteIds,_that.notifyVia,_that.phone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserDraft implements UserDraft {
  const _UserDraft({required this.name, required this.email, required this.role,  List<String> siteIds = const <String>[], this.notifyVia = NotifyVia.push, this.phone}): _siteIds = siteIds;
  factory _UserDraft.fromJson(Map<String, dynamic> json) => _$UserDraftFromJson(json);

@override final  String name;
@override final  String email;
@override final  UserRole role;
 final  List<String> _siteIds;
@override@JsonKey() List<String> get siteIds {
  if (_siteIds is EqualUnmodifiableListView) return _siteIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_siteIds);
}

@override@JsonKey() final  NotifyVia notifyVia;
@override final  String? phone;

/// Create a copy of UserDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserDraftCopyWith<_UserDraft> get copyWith => __$UserDraftCopyWithImpl<_UserDraft>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserDraftToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserDraft&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.role, role) || other.role == role)&&const DeepCollectionEquality().equals(other.siteIds, _siteIds)&&(identical(other.notifyVia, notifyVia) || other.notifyVia == notifyVia)&&(identical(other.phone, phone) || other.phone == phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,email,role,const DeepCollectionEquality().hash(_siteIds),notifyVia,phone);
}

@override
String toString() {
    return 'UserDraft(name: $name, email: $email, role: $role, siteIds: $siteIds, notifyVia: $notifyVia, phone: $phone)';
}


}

/// @nodoc
abstract mixin class _$UserDraftCopyWith<$Res> implements $UserDraftCopyWith<$Res> {
  factory _$UserDraftCopyWith(_UserDraft value, $Res Function(_UserDraft) _then) = __$UserDraftCopyWithImpl;
@override @useResult
$Res call({
 String name, String email, UserRole role, List<String> siteIds, NotifyVia notifyVia, String? phone
});




}
/// @nodoc
class __$UserDraftCopyWithImpl<$Res>
    implements _$UserDraftCopyWith<$Res> {
  __$UserDraftCopyWithImpl(this._self, this._then);

  final _UserDraft _self;
  final $Res Function(_UserDraft) _then;

/// Create a copy of UserDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? email = null,Object? role = null,Object? siteIds = null,Object? notifyVia = null,Object? phone = freezed,}) {
  return _then(_UserDraft(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as UserRole,siteIds: null == siteIds ? _self._siteIds : siteIds // ignore: cast_nullable_to_non_nullable
as List<String>,notifyVia: null == notifyVia ? _self.notifyVia : notifyVia // ignore: cast_nullable_to_non_nullable
as NotifyVia,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AuditEntry {

 String get id; DateTime get at; String get actorName; String get action; String get target; String? get detail;
/// Create a copy of AuditEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuditEntryCopyWith<AuditEntry> get copyWith => _$AuditEntryCopyWithImpl<AuditEntry>(this as AuditEntry, _$identity);

  /// Serializes this AuditEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AuditEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuditEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.at, _this.at) || other.at == _this.at)&&(identical(other.actorName, _this.actorName) || other.actorName == _this.actorName)&&(identical(other.action, _this.action) || other.action == _this.action)&&(identical(other.target, _this.target) || other.target == _this.target)&&(identical(other.detail, _this.detail) || other.detail == _this.detail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AuditEntry;
  return Object.hash(runtimeType,_this.id,_this.at,_this.actorName,_this.action,_this.target,_this.detail);
}

@override
String toString() {
  final _this = this as AuditEntry;
  return 'AuditEntry(id: ${_this.id}, at: ${_this.at}, actorName: ${_this.actorName}, action: ${_this.action}, target: ${_this.target}, detail: ${_this.detail})';
}


}

/// @nodoc
abstract mixin class $AuditEntryCopyWith<$Res>  {
  factory $AuditEntryCopyWith(AuditEntry value, $Res Function(AuditEntry) _then) = _$AuditEntryCopyWithImpl;
@useResult
$Res call({
 String id, DateTime at, String actorName, String action, String target, String? detail
});




}
/// @nodoc
class _$AuditEntryCopyWithImpl<$Res>
    implements $AuditEntryCopyWith<$Res> {
  _$AuditEntryCopyWithImpl(this._self, this._then);

  final AuditEntry _self;
  final $Res Function(AuditEntry) _then;

/// Create a copy of AuditEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? at = null,Object? actorName = null,Object? action = null,Object? target = null,Object? detail = freezed,}) {
  return _then(AuditEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,actorName: null == actorName ? _self.actorName : actorName // ignore: cast_nullable_to_non_nullable
as String,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as String,detail: freezed == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AuditEntry].
extension AuditEntryPatterns on AuditEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuditEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuditEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuditEntry value)  $default,){
final _that = this;
switch (_that) {
case _AuditEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuditEntry value)?  $default,){
final _that = this;
switch (_that) {
case _AuditEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  DateTime at,  String actorName,  String action,  String target,  String? detail)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuditEntry() when $default != null:
return $default(_that.id,_that.at,_that.actorName,_that.action,_that.target,_that.detail);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  DateTime at,  String actorName,  String action,  String target,  String? detail)  $default,) {final _that = this;
switch (_that) {
case _AuditEntry():
return $default(_that.id,_that.at,_that.actorName,_that.action,_that.target,_that.detail);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  DateTime at,  String actorName,  String action,  String target,  String? detail)?  $default,) {final _that = this;
switch (_that) {
case _AuditEntry() when $default != null:
return $default(_that.id,_that.at,_that.actorName,_that.action,_that.target,_that.detail);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuditEntry implements AuditEntry {
  const _AuditEntry({required this.id, required this.at, required this.actorName, required this.action, required this.target, this.detail});
  factory _AuditEntry.fromJson(Map<String, dynamic> json) => _$AuditEntryFromJson(json);

@override final  String id;
@override final  DateTime at;
@override final  String actorName;
@override final  String action;
@override final  String target;
@override final  String? detail;

/// Create a copy of AuditEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuditEntryCopyWith<_AuditEntry> get copyWith => __$AuditEntryCopyWithImpl<_AuditEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuditEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuditEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.at, at) || other.at == at)&&(identical(other.actorName, actorName) || other.actorName == actorName)&&(identical(other.action, action) || other.action == action)&&(identical(other.target, target) || other.target == target)&&(identical(other.detail, detail) || other.detail == detail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,at,actorName,action,target,detail);
}

@override
String toString() {
    return 'AuditEntry(id: $id, at: $at, actorName: $actorName, action: $action, target: $target, detail: $detail)';
}


}

/// @nodoc
abstract mixin class _$AuditEntryCopyWith<$Res> implements $AuditEntryCopyWith<$Res> {
  factory _$AuditEntryCopyWith(_AuditEntry value, $Res Function(_AuditEntry) _then) = __$AuditEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, DateTime at, String actorName, String action, String target, String? detail
});




}
/// @nodoc
class __$AuditEntryCopyWithImpl<$Res>
    implements _$AuditEntryCopyWith<$Res> {
  __$AuditEntryCopyWithImpl(this._self, this._then);

  final _AuditEntry _self;
  final $Res Function(_AuditEntry) _then;

/// Create a copy of AuditEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? at = null,Object? actorName = null,Object? action = null,Object? target = null,Object? detail = freezed,}) {
  return _then(_AuditEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,actorName: null == actorName ? _self.actorName : actorName // ignore: cast_nullable_to_non_nullable
as String,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as String,detail: freezed == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AppNotification {

 String get id; String? get alertId; String get title; String get body; AlertSeverity get severity; DateTime get createdAt; bool get read;
/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppNotificationCopyWith<AppNotification> get copyWith => _$AppNotificationCopyWithImpl<AppNotification>(this as AppNotification, _$identity);

  /// Serializes this AppNotification to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AppNotification;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppNotification&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.alertId, _this.alertId) || other.alertId == _this.alertId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.severity, _this.severity) || other.severity == _this.severity)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.read, _this.read) || other.read == _this.read));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppNotification;
  return Object.hash(runtimeType,_this.id,_this.alertId,_this.title,_this.body,_this.severity,_this.createdAt,_this.read);
}

@override
String toString() {
  final _this = this as AppNotification;
  return 'AppNotification(id: ${_this.id}, alertId: ${_this.alertId}, title: ${_this.title}, body: ${_this.body}, severity: ${_this.severity}, createdAt: ${_this.createdAt}, read: ${_this.read})';
}


}

/// @nodoc
abstract mixin class $AppNotificationCopyWith<$Res>  {
  factory $AppNotificationCopyWith(AppNotification value, $Res Function(AppNotification) _then) = _$AppNotificationCopyWithImpl;
@useResult
$Res call({
 String id, String? alertId, String title, String body, AlertSeverity severity, DateTime createdAt, bool read
});




}
/// @nodoc
class _$AppNotificationCopyWithImpl<$Res>
    implements $AppNotificationCopyWith<$Res> {
  _$AppNotificationCopyWithImpl(this._self, this._then);

  final AppNotification _self;
  final $Res Function(AppNotification) _then;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? alertId = freezed,Object? title = null,Object? body = null,Object? severity = null,Object? createdAt = null,Object? read = null,}) {
  return _then(AppNotification(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,alertId: freezed == alertId ? _self.alertId : alertId // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as AlertSeverity,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AppNotification].
extension AppNotificationPatterns on AppNotification {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppNotification value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppNotification() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppNotification value)  $default,){
final _that = this;
switch (_that) {
case _AppNotification():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppNotification value)?  $default,){
final _that = this;
switch (_that) {
case _AppNotification() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? alertId,  String title,  String body,  AlertSeverity severity,  DateTime createdAt,  bool read)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppNotification() when $default != null:
return $default(_that.id,_that.alertId,_that.title,_that.body,_that.severity,_that.createdAt,_that.read);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? alertId,  String title,  String body,  AlertSeverity severity,  DateTime createdAt,  bool read)  $default,) {final _that = this;
switch (_that) {
case _AppNotification():
return $default(_that.id,_that.alertId,_that.title,_that.body,_that.severity,_that.createdAt,_that.read);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? alertId,  String title,  String body,  AlertSeverity severity,  DateTime createdAt,  bool read)?  $default,) {final _that = this;
switch (_that) {
case _AppNotification() when $default != null:
return $default(_that.id,_that.alertId,_that.title,_that.body,_that.severity,_that.createdAt,_that.read);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppNotification implements AppNotification {
  const _AppNotification({required this.id, this.alertId, required this.title, required this.body, required this.severity, required this.createdAt, this.read = false});
  factory _AppNotification.fromJson(Map<String, dynamic> json) => _$AppNotificationFromJson(json);

@override final  String id;
@override final  String? alertId;
@override final  String title;
@override final  String body;
@override final  AlertSeverity severity;
@override final  DateTime createdAt;
@override@JsonKey() final  bool read;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppNotificationCopyWith<_AppNotification> get copyWith => __$AppNotificationCopyWithImpl<_AppNotification>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppNotificationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppNotification&&(identical(other.id, id) || other.id == id)&&(identical(other.alertId, alertId) || other.alertId == alertId)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.read, read) || other.read == read));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,alertId,title,body,severity,createdAt,read);
}

@override
String toString() {
    return 'AppNotification(id: $id, alertId: $alertId, title: $title, body: $body, severity: $severity, createdAt: $createdAt, read: $read)';
}


}

/// @nodoc
abstract mixin class _$AppNotificationCopyWith<$Res> implements $AppNotificationCopyWith<$Res> {
  factory _$AppNotificationCopyWith(_AppNotification value, $Res Function(_AppNotification) _then) = __$AppNotificationCopyWithImpl;
@override @useResult
$Res call({
 String id, String? alertId, String title, String body, AlertSeverity severity, DateTime createdAt, bool read
});




}
/// @nodoc
class __$AppNotificationCopyWithImpl<$Res>
    implements _$AppNotificationCopyWith<$Res> {
  __$AppNotificationCopyWithImpl(this._self, this._then);

  final _AppNotification _self;
  final $Res Function(_AppNotification) _then;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? alertId = freezed,Object? title = null,Object? body = null,Object? severity = null,Object? createdAt = null,Object? read = null,}) {
  return _then(_AppNotification(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,alertId: freezed == alertId ? _self.alertId : alertId // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as AlertSeverity,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$FleetKpis {

 int get monitored; int get healthy; int get warning; int get anomaly; int get offline;
/// Create a copy of FleetKpis
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FleetKpisCopyWith<FleetKpis> get copyWith => _$FleetKpisCopyWithImpl<FleetKpis>(this as FleetKpis, _$identity);

  /// Serializes this FleetKpis to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FleetKpis;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FleetKpis&&(identical(other.monitored, _this.monitored) || other.monitored == _this.monitored)&&(identical(other.healthy, _this.healthy) || other.healthy == _this.healthy)&&(identical(other.warning, _this.warning) || other.warning == _this.warning)&&(identical(other.anomaly, _this.anomaly) || other.anomaly == _this.anomaly)&&(identical(other.offline, _this.offline) || other.offline == _this.offline));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FleetKpis;
  return Object.hash(runtimeType,_this.monitored,_this.healthy,_this.warning,_this.anomaly,_this.offline);
}

@override
String toString() {
  final _this = this as FleetKpis;
  return 'FleetKpis(monitored: ${_this.monitored}, healthy: ${_this.healthy}, warning: ${_this.warning}, anomaly: ${_this.anomaly}, offline: ${_this.offline})';
}


}

/// @nodoc
abstract mixin class $FleetKpisCopyWith<$Res>  {
  factory $FleetKpisCopyWith(FleetKpis value, $Res Function(FleetKpis) _then) = _$FleetKpisCopyWithImpl;
@useResult
$Res call({
 int monitored, int healthy, int warning, int anomaly, int offline
});




}
/// @nodoc
class _$FleetKpisCopyWithImpl<$Res>
    implements $FleetKpisCopyWith<$Res> {
  _$FleetKpisCopyWithImpl(this._self, this._then);

  final FleetKpis _self;
  final $Res Function(FleetKpis) _then;

/// Create a copy of FleetKpis
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? monitored = null,Object? healthy = null,Object? warning = null,Object? anomaly = null,Object? offline = null,}) {
  return _then(FleetKpis(
monitored: null == monitored ? _self.monitored : monitored // ignore: cast_nullable_to_non_nullable
as int,healthy: null == healthy ? _self.healthy : healthy // ignore: cast_nullable_to_non_nullable
as int,warning: null == warning ? _self.warning : warning // ignore: cast_nullable_to_non_nullable
as int,anomaly: null == anomaly ? _self.anomaly : anomaly // ignore: cast_nullable_to_non_nullable
as int,offline: null == offline ? _self.offline : offline // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [FleetKpis].
extension FleetKpisPatterns on FleetKpis {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FleetKpis value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FleetKpis() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FleetKpis value)  $default,){
final _that = this;
switch (_that) {
case _FleetKpis():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FleetKpis value)?  $default,){
final _that = this;
switch (_that) {
case _FleetKpis() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int monitored,  int healthy,  int warning,  int anomaly,  int offline)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FleetKpis() when $default != null:
return $default(_that.monitored,_that.healthy,_that.warning,_that.anomaly,_that.offline);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int monitored,  int healthy,  int warning,  int anomaly,  int offline)  $default,) {final _that = this;
switch (_that) {
case _FleetKpis():
return $default(_that.monitored,_that.healthy,_that.warning,_that.anomaly,_that.offline);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int monitored,  int healthy,  int warning,  int anomaly,  int offline)?  $default,) {final _that = this;
switch (_that) {
case _FleetKpis() when $default != null:
return $default(_that.monitored,_that.healthy,_that.warning,_that.anomaly,_that.offline);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FleetKpis implements FleetKpis {
  const _FleetKpis({this.monitored = 0, this.healthy = 0, this.warning = 0, this.anomaly = 0, this.offline = 0});
  factory _FleetKpis.fromJson(Map<String, dynamic> json) => _$FleetKpisFromJson(json);

@override@JsonKey() final  int monitored;
@override@JsonKey() final  int healthy;
@override@JsonKey() final  int warning;
@override@JsonKey() final  int anomaly;
@override@JsonKey() final  int offline;

/// Create a copy of FleetKpis
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FleetKpisCopyWith<_FleetKpis> get copyWith => __$FleetKpisCopyWithImpl<_FleetKpis>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FleetKpisToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FleetKpis&&(identical(other.monitored, monitored) || other.monitored == monitored)&&(identical(other.healthy, healthy) || other.healthy == healthy)&&(identical(other.warning, warning) || other.warning == warning)&&(identical(other.anomaly, anomaly) || other.anomaly == anomaly)&&(identical(other.offline, offline) || other.offline == offline));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,monitored,healthy,warning,anomaly,offline);
}

@override
String toString() {
    return 'FleetKpis(monitored: $monitored, healthy: $healthy, warning: $warning, anomaly: $anomaly, offline: $offline)';
}


}

/// @nodoc
abstract mixin class _$FleetKpisCopyWith<$Res> implements $FleetKpisCopyWith<$Res> {
  factory _$FleetKpisCopyWith(_FleetKpis value, $Res Function(_FleetKpis) _then) = __$FleetKpisCopyWithImpl;
@override @useResult
$Res call({
 int monitored, int healthy, int warning, int anomaly, int offline
});




}
/// @nodoc
class __$FleetKpisCopyWithImpl<$Res>
    implements _$FleetKpisCopyWith<$Res> {
  __$FleetKpisCopyWithImpl(this._self, this._then);

  final _FleetKpis _self;
  final $Res Function(_FleetKpis) _then;

/// Create a copy of FleetKpis
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? monitored = null,Object? healthy = null,Object? warning = null,Object? anomaly = null,Object? offline = null,}) {
  return _then(_FleetKpis(
monitored: null == monitored ? _self.monitored : monitored // ignore: cast_nullable_to_non_nullable
as int,healthy: null == healthy ? _self.healthy : healthy // ignore: cast_nullable_to_non_nullable
as int,warning: null == warning ? _self.warning : warning // ignore: cast_nullable_to_non_nullable
as int,anomaly: null == anomaly ? _self.anomaly : anomaly // ignore: cast_nullable_to_non_nullable
as int,offline: null == offline ? _self.offline : offline // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$DashboardData {

 FleetKpis get kpis; List<Machine> get attention; List<Alert> get recentAlerts; ScoreSeries get fleetSeries; DateTime get updatedAt;
/// Create a copy of DashboardData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardDataCopyWith<DashboardData> get copyWith => _$DashboardDataCopyWithImpl<DashboardData>(this as DashboardData, _$identity);

  /// Serializes this DashboardData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DashboardData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardData&&(identical(other.kpis, _this.kpis) || other.kpis == _this.kpis)&&const DeepCollectionEquality().equals(other.attention, _this.attention)&&const DeepCollectionEquality().equals(other.recentAlerts, _this.recentAlerts)&&(identical(other.fleetSeries, _this.fleetSeries) || other.fleetSeries == _this.fleetSeries)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DashboardData;
  return Object.hash(runtimeType,_this.kpis,const DeepCollectionEquality().hash(_this.attention),const DeepCollectionEquality().hash(_this.recentAlerts),_this.fleetSeries,_this.updatedAt);
}

@override
String toString() {
  final _this = this as DashboardData;
  return 'DashboardData(kpis: ${_this.kpis}, attention: ${_this.attention}, recentAlerts: ${_this.recentAlerts}, fleetSeries: ${_this.fleetSeries}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $DashboardDataCopyWith<$Res>  {
  factory $DashboardDataCopyWith(DashboardData value, $Res Function(DashboardData) _then) = _$DashboardDataCopyWithImpl;
@useResult
$Res call({
 FleetKpis kpis, List<Machine> attention, List<Alert> recentAlerts, ScoreSeries fleetSeries, DateTime updatedAt
});


$FleetKpisCopyWith<$Res> get kpis;$ScoreSeriesCopyWith<$Res> get fleetSeries;

}
/// @nodoc
class _$DashboardDataCopyWithImpl<$Res>
    implements $DashboardDataCopyWith<$Res> {
  _$DashboardDataCopyWithImpl(this._self, this._then);

  final DashboardData _self;
  final $Res Function(DashboardData) _then;

/// Create a copy of DashboardData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kpis = null,Object? attention = null,Object? recentAlerts = null,Object? fleetSeries = null,Object? updatedAt = null,}) {
  return _then(DashboardData(
kpis: null == kpis ? _self.kpis : kpis // ignore: cast_nullable_to_non_nullable
as FleetKpis,attention: null == attention ? _self.attention : attention // ignore: cast_nullable_to_non_nullable
as List<Machine>,recentAlerts: null == recentAlerts ? _self.recentAlerts : recentAlerts // ignore: cast_nullable_to_non_nullable
as List<Alert>,fleetSeries: null == fleetSeries ? _self.fleetSeries : fleetSeries // ignore: cast_nullable_to_non_nullable
as ScoreSeries,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
/// Create a copy of DashboardData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FleetKpisCopyWith<$Res> get kpis {
  
  return $FleetKpisCopyWith<$Res>(_self.kpis, (value) {
    return _then(_self.copyWith(kpis: value));
  });
}/// Create a copy of DashboardData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScoreSeriesCopyWith<$Res> get fleetSeries {
  
  return $ScoreSeriesCopyWith<$Res>(_self.fleetSeries, (value) {
    return _then(_self.copyWith(fleetSeries: value));
  });
}
}


/// Adds pattern-matching-related methods to [DashboardData].
extension DashboardDataPatterns on DashboardData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardData value)  $default,){
final _that = this;
switch (_that) {
case _DashboardData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardData value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( FleetKpis kpis,  List<Machine> attention,  List<Alert> recentAlerts,  ScoreSeries fleetSeries,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardData() when $default != null:
return $default(_that.kpis,_that.attention,_that.recentAlerts,_that.fleetSeries,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( FleetKpis kpis,  List<Machine> attention,  List<Alert> recentAlerts,  ScoreSeries fleetSeries,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _DashboardData():
return $default(_that.kpis,_that.attention,_that.recentAlerts,_that.fleetSeries,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( FleetKpis kpis,  List<Machine> attention,  List<Alert> recentAlerts,  ScoreSeries fleetSeries,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _DashboardData() when $default != null:
return $default(_that.kpis,_that.attention,_that.recentAlerts,_that.fleetSeries,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DashboardData implements DashboardData {
  const _DashboardData({required this.kpis,  List<Machine> attention = const <Machine>[],  List<Alert> recentAlerts = const <Alert>[], required this.fleetSeries, required this.updatedAt}): _attention = attention,_recentAlerts = recentAlerts;
  factory _DashboardData.fromJson(Map<String, dynamic> json) => _$DashboardDataFromJson(json);

@override final  FleetKpis kpis;
 final  List<Machine> _attention;
@override@JsonKey() List<Machine> get attention {
  if (_attention is EqualUnmodifiableListView) return _attention;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attention);
}

 final  List<Alert> _recentAlerts;
@override@JsonKey() List<Alert> get recentAlerts {
  if (_recentAlerts is EqualUnmodifiableListView) return _recentAlerts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recentAlerts);
}

@override final  ScoreSeries fleetSeries;
@override final  DateTime updatedAt;

/// Create a copy of DashboardData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardDataCopyWith<_DashboardData> get copyWith => __$DashboardDataCopyWithImpl<_DashboardData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardData&&(identical(other.kpis, kpis) || other.kpis == kpis)&&const DeepCollectionEquality().equals(other.attention, _attention)&&const DeepCollectionEquality().equals(other.recentAlerts, _recentAlerts)&&(identical(other.fleetSeries, fleetSeries) || other.fleetSeries == fleetSeries)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kpis,const DeepCollectionEquality().hash(_attention),const DeepCollectionEquality().hash(_recentAlerts),fleetSeries,updatedAt);
}

@override
String toString() {
    return 'DashboardData(kpis: $kpis, attention: $attention, recentAlerts: $recentAlerts, fleetSeries: $fleetSeries, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$DashboardDataCopyWith<$Res> implements $DashboardDataCopyWith<$Res> {
  factory _$DashboardDataCopyWith(_DashboardData value, $Res Function(_DashboardData) _then) = __$DashboardDataCopyWithImpl;
@override @useResult
$Res call({
 FleetKpis kpis, List<Machine> attention, List<Alert> recentAlerts, ScoreSeries fleetSeries, DateTime updatedAt
});


@override $FleetKpisCopyWith<$Res> get kpis;@override $ScoreSeriesCopyWith<$Res> get fleetSeries;

}
/// @nodoc
class __$DashboardDataCopyWithImpl<$Res>
    implements _$DashboardDataCopyWith<$Res> {
  __$DashboardDataCopyWithImpl(this._self, this._then);

  final _DashboardData _self;
  final $Res Function(_DashboardData) _then;

/// Create a copy of DashboardData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kpis = null,Object? attention = null,Object? recentAlerts = null,Object? fleetSeries = null,Object? updatedAt = null,}) {
  return _then(_DashboardData(
kpis: null == kpis ? _self.kpis : kpis // ignore: cast_nullable_to_non_nullable
as FleetKpis,attention: null == attention ? _self._attention : attention // ignore: cast_nullable_to_non_nullable
as List<Machine>,recentAlerts: null == recentAlerts ? _self._recentAlerts : recentAlerts // ignore: cast_nullable_to_non_nullable
as List<Alert>,fleetSeries: null == fleetSeries ? _self.fleetSeries : fleetSeries // ignore: cast_nullable_to_non_nullable
as ScoreSeries,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of DashboardData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FleetKpisCopyWith<$Res> get kpis {
  
  return $FleetKpisCopyWith<$Res>(_self.kpis, (value) {
    return _then(_self.copyWith(kpis: value));
  });
}/// Create a copy of DashboardData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScoreSeriesCopyWith<$Res> get fleetSeries {
  
  return $ScoreSeriesCopyWith<$Res>(_self.fleetSeries, (value) {
    return _then(_self.copyWith(fleetSeries: value));
  });
}
}

// dart format on
