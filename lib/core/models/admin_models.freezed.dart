// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GeneralSettings {

 String get organisation; String get timezone;
/// Create a copy of GeneralSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GeneralSettingsCopyWith<GeneralSettings> get copyWith => _$GeneralSettingsCopyWithImpl<GeneralSettings>(this as GeneralSettings, _$identity);

  /// Serializes this GeneralSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GeneralSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GeneralSettings&&(identical(other.organisation, _this.organisation) || other.organisation == _this.organisation)&&(identical(other.timezone, _this.timezone) || other.timezone == _this.timezone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GeneralSettings;
  return Object.hash(runtimeType,_this.organisation,_this.timezone);
}

@override
String toString() {
  final _this = this as GeneralSettings;
  return 'GeneralSettings(organisation: ${_this.organisation}, timezone: ${_this.timezone})';
}


}

/// @nodoc
abstract mixin class $GeneralSettingsCopyWith<$Res>  {
  factory $GeneralSettingsCopyWith(GeneralSettings value, $Res Function(GeneralSettings) _then) = _$GeneralSettingsCopyWithImpl;
@useResult
$Res call({
 String organisation, String timezone
});




}
/// @nodoc
class _$GeneralSettingsCopyWithImpl<$Res>
    implements $GeneralSettingsCopyWith<$Res> {
  _$GeneralSettingsCopyWithImpl(this._self, this._then);

  final GeneralSettings _self;
  final $Res Function(GeneralSettings) _then;

/// Create a copy of GeneralSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? organisation = null,Object? timezone = null,}) {
  return _then(GeneralSettings(
organisation: null == organisation ? _self.organisation : organisation // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [GeneralSettings].
extension GeneralSettingsPatterns on GeneralSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GeneralSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GeneralSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GeneralSettings value)  $default,){
final _that = this;
switch (_that) {
case _GeneralSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GeneralSettings value)?  $default,){
final _that = this;
switch (_that) {
case _GeneralSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String organisation,  String timezone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GeneralSettings() when $default != null:
return $default(_that.organisation,_that.timezone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String organisation,  String timezone)  $default,) {final _that = this;
switch (_that) {
case _GeneralSettings():
return $default(_that.organisation,_that.timezone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String organisation,  String timezone)?  $default,) {final _that = this;
switch (_that) {
case _GeneralSettings() when $default != null:
return $default(_that.organisation,_that.timezone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GeneralSettings implements GeneralSettings {
  const _GeneralSettings({required this.organisation, this.timezone = 'Asia/Karachi'});
  factory _GeneralSettings.fromJson(Map<String, dynamic> json) => _$GeneralSettingsFromJson(json);

@override final  String organisation;
@override@JsonKey() final  String timezone;

/// Create a copy of GeneralSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GeneralSettingsCopyWith<_GeneralSettings> get copyWith => __$GeneralSettingsCopyWithImpl<_GeneralSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GeneralSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GeneralSettings&&(identical(other.organisation, organisation) || other.organisation == organisation)&&(identical(other.timezone, timezone) || other.timezone == timezone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,organisation,timezone);
}

@override
String toString() {
    return 'GeneralSettings(organisation: $organisation, timezone: $timezone)';
}


}

/// @nodoc
abstract mixin class _$GeneralSettingsCopyWith<$Res> implements $GeneralSettingsCopyWith<$Res> {
  factory _$GeneralSettingsCopyWith(_GeneralSettings value, $Res Function(_GeneralSettings) _then) = __$GeneralSettingsCopyWithImpl;
@override @useResult
$Res call({
 String organisation, String timezone
});




}
/// @nodoc
class __$GeneralSettingsCopyWithImpl<$Res>
    implements _$GeneralSettingsCopyWith<$Res> {
  __$GeneralSettingsCopyWithImpl(this._self, this._then);

  final _GeneralSettings _self;
  final $Res Function(_GeneralSettings) _then;

/// Create a copy of GeneralSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? organisation = null,Object? timezone = null,}) {
  return _then(_GeneralSettings(
organisation: null == organisation ? _self.organisation : organisation // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$DetectionSettings {

 ThresholdMethod get thresholdMethod; double get k; int get persistenceWindows; int get heartbeatTimeoutS; WarningRule get warningRule;
/// Create a copy of DetectionSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetectionSettingsCopyWith<DetectionSettings> get copyWith => _$DetectionSettingsCopyWithImpl<DetectionSettings>(this as DetectionSettings, _$identity);

  /// Serializes this DetectionSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DetectionSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DetectionSettings&&(identical(other.thresholdMethod, _this.thresholdMethod) || other.thresholdMethod == _this.thresholdMethod)&&(identical(other.k, _this.k) || other.k == _this.k)&&(identical(other.persistenceWindows, _this.persistenceWindows) || other.persistenceWindows == _this.persistenceWindows)&&(identical(other.heartbeatTimeoutS, _this.heartbeatTimeoutS) || other.heartbeatTimeoutS == _this.heartbeatTimeoutS)&&(identical(other.warningRule, _this.warningRule) || other.warningRule == _this.warningRule));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DetectionSettings;
  return Object.hash(runtimeType,_this.thresholdMethod,_this.k,_this.persistenceWindows,_this.heartbeatTimeoutS,_this.warningRule);
}

@override
String toString() {
  final _this = this as DetectionSettings;
  return 'DetectionSettings(thresholdMethod: ${_this.thresholdMethod}, k: ${_this.k}, persistenceWindows: ${_this.persistenceWindows}, heartbeatTimeoutS: ${_this.heartbeatTimeoutS}, warningRule: ${_this.warningRule})';
}


}

/// @nodoc
abstract mixin class $DetectionSettingsCopyWith<$Res>  {
  factory $DetectionSettingsCopyWith(DetectionSettings value, $Res Function(DetectionSettings) _then) = _$DetectionSettingsCopyWithImpl;
@useResult
$Res call({
 ThresholdMethod thresholdMethod, double k, int persistenceWindows, int heartbeatTimeoutS, WarningRule warningRule
});




}
/// @nodoc
class _$DetectionSettingsCopyWithImpl<$Res>
    implements $DetectionSettingsCopyWith<$Res> {
  _$DetectionSettingsCopyWithImpl(this._self, this._then);

  final DetectionSettings _self;
  final $Res Function(DetectionSettings) _then;

/// Create a copy of DetectionSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? thresholdMethod = null,Object? k = null,Object? persistenceWindows = null,Object? heartbeatTimeoutS = null,Object? warningRule = null,}) {
  return _then(DetectionSettings(
thresholdMethod: null == thresholdMethod ? _self.thresholdMethod : thresholdMethod // ignore: cast_nullable_to_non_nullable
as ThresholdMethod,k: null == k ? _self.k : k // ignore: cast_nullable_to_non_nullable
as double,persistenceWindows: null == persistenceWindows ? _self.persistenceWindows : persistenceWindows // ignore: cast_nullable_to_non_nullable
as int,heartbeatTimeoutS: null == heartbeatTimeoutS ? _self.heartbeatTimeoutS : heartbeatTimeoutS // ignore: cast_nullable_to_non_nullable
as int,warningRule: null == warningRule ? _self.warningRule : warningRule // ignore: cast_nullable_to_non_nullable
as WarningRule,
  ));
}

}


/// Adds pattern-matching-related methods to [DetectionSettings].
extension DetectionSettingsPatterns on DetectionSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DetectionSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DetectionSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DetectionSettings value)  $default,){
final _that = this;
switch (_that) {
case _DetectionSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DetectionSettings value)?  $default,){
final _that = this;
switch (_that) {
case _DetectionSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ThresholdMethod thresholdMethod,  double k,  int persistenceWindows,  int heartbeatTimeoutS,  WarningRule warningRule)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DetectionSettings() when $default != null:
return $default(_that.thresholdMethod,_that.k,_that.persistenceWindows,_that.heartbeatTimeoutS,_that.warningRule);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ThresholdMethod thresholdMethod,  double k,  int persistenceWindows,  int heartbeatTimeoutS,  WarningRule warningRule)  $default,) {final _that = this;
switch (_that) {
case _DetectionSettings():
return $default(_that.thresholdMethod,_that.k,_that.persistenceWindows,_that.heartbeatTimeoutS,_that.warningRule);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ThresholdMethod thresholdMethod,  double k,  int persistenceWindows,  int heartbeatTimeoutS,  WarningRule warningRule)?  $default,) {final _that = this;
switch (_that) {
case _DetectionSettings() when $default != null:
return $default(_that.thresholdMethod,_that.k,_that.persistenceWindows,_that.heartbeatTimeoutS,_that.warningRule);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DetectionSettings implements DetectionSettings {
  const _DetectionSettings({this.thresholdMethod = ThresholdMethod.meanKStd, this.k = 3.0, this.persistenceWindows = 3, this.heartbeatTimeoutS = 120, this.warningRule = WarningRule.both});
  factory _DetectionSettings.fromJson(Map<String, dynamic> json) => _$DetectionSettingsFromJson(json);

@override@JsonKey() final  ThresholdMethod thresholdMethod;
@override@JsonKey() final  double k;
@override@JsonKey() final  int persistenceWindows;
@override@JsonKey() final  int heartbeatTimeoutS;
@override@JsonKey() final  WarningRule warningRule;

/// Create a copy of DetectionSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DetectionSettingsCopyWith<_DetectionSettings> get copyWith => __$DetectionSettingsCopyWithImpl<_DetectionSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DetectionSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DetectionSettings&&(identical(other.thresholdMethod, thresholdMethod) || other.thresholdMethod == thresholdMethod)&&(identical(other.k, k) || other.k == k)&&(identical(other.persistenceWindows, persistenceWindows) || other.persistenceWindows == persistenceWindows)&&(identical(other.heartbeatTimeoutS, heartbeatTimeoutS) || other.heartbeatTimeoutS == heartbeatTimeoutS)&&(identical(other.warningRule, warningRule) || other.warningRule == warningRule));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,thresholdMethod,k,persistenceWindows,heartbeatTimeoutS,warningRule);
}

@override
String toString() {
    return 'DetectionSettings(thresholdMethod: $thresholdMethod, k: $k, persistenceWindows: $persistenceWindows, heartbeatTimeoutS: $heartbeatTimeoutS, warningRule: $warningRule)';
}


}

/// @nodoc
abstract mixin class _$DetectionSettingsCopyWith<$Res> implements $DetectionSettingsCopyWith<$Res> {
  factory _$DetectionSettingsCopyWith(_DetectionSettings value, $Res Function(_DetectionSettings) _then) = __$DetectionSettingsCopyWithImpl;
@override @useResult
$Res call({
 ThresholdMethod thresholdMethod, double k, int persistenceWindows, int heartbeatTimeoutS, WarningRule warningRule
});




}
/// @nodoc
class __$DetectionSettingsCopyWithImpl<$Res>
    implements _$DetectionSettingsCopyWith<$Res> {
  __$DetectionSettingsCopyWithImpl(this._self, this._then);

  final _DetectionSettings _self;
  final $Res Function(_DetectionSettings) _then;

/// Create a copy of DetectionSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? thresholdMethod = null,Object? k = null,Object? persistenceWindows = null,Object? heartbeatTimeoutS = null,Object? warningRule = null,}) {
  return _then(_DetectionSettings(
thresholdMethod: null == thresholdMethod ? _self.thresholdMethod : thresholdMethod // ignore: cast_nullable_to_non_nullable
as ThresholdMethod,k: null == k ? _self.k : k // ignore: cast_nullable_to_non_nullable
as double,persistenceWindows: null == persistenceWindows ? _self.persistenceWindows : persistenceWindows // ignore: cast_nullable_to_non_nullable
as int,heartbeatTimeoutS: null == heartbeatTimeoutS ? _self.heartbeatTimeoutS : heartbeatTimeoutS // ignore: cast_nullable_to_non_nullable
as int,warningRule: null == warningRule ? _self.warningRule : warningRule // ignore: cast_nullable_to_non_nullable
as WarningRule,
  ));
}


}


/// @nodoc
mixin _$ChannelSet {

 bool get inApp; bool get push; bool get email;
/// Create a copy of ChannelSet
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChannelSetCopyWith<ChannelSet> get copyWith => _$ChannelSetCopyWithImpl<ChannelSet>(this as ChannelSet, _$identity);

  /// Serializes this ChannelSet to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChannelSet;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChannelSet&&(identical(other.inApp, _this.inApp) || other.inApp == _this.inApp)&&(identical(other.push, _this.push) || other.push == _this.push)&&(identical(other.email, _this.email) || other.email == _this.email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChannelSet;
  return Object.hash(runtimeType,_this.inApp,_this.push,_this.email);
}

@override
String toString() {
  final _this = this as ChannelSet;
  return 'ChannelSet(inApp: ${_this.inApp}, push: ${_this.push}, email: ${_this.email})';
}


}

/// @nodoc
abstract mixin class $ChannelSetCopyWith<$Res>  {
  factory $ChannelSetCopyWith(ChannelSet value, $Res Function(ChannelSet) _then) = _$ChannelSetCopyWithImpl;
@useResult
$Res call({
 bool inApp, bool push, bool email
});




}
/// @nodoc
class _$ChannelSetCopyWithImpl<$Res>
    implements $ChannelSetCopyWith<$Res> {
  _$ChannelSetCopyWithImpl(this._self, this._then);

  final ChannelSet _self;
  final $Res Function(ChannelSet) _then;

/// Create a copy of ChannelSet
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? inApp = null,Object? push = null,Object? email = null,}) {
  return _then(ChannelSet(
inApp: null == inApp ? _self.inApp : inApp // ignore: cast_nullable_to_non_nullable
as bool,push: null == push ? _self.push : push // ignore: cast_nullable_to_non_nullable
as bool,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ChannelSet].
extension ChannelSetPatterns on ChannelSet {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChannelSet value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChannelSet() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChannelSet value)  $default,){
final _that = this;
switch (_that) {
case _ChannelSet():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChannelSet value)?  $default,){
final _that = this;
switch (_that) {
case _ChannelSet() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool inApp,  bool push,  bool email)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChannelSet() when $default != null:
return $default(_that.inApp,_that.push,_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool inApp,  bool push,  bool email)  $default,) {final _that = this;
switch (_that) {
case _ChannelSet():
return $default(_that.inApp,_that.push,_that.email);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool inApp,  bool push,  bool email)?  $default,) {final _that = this;
switch (_that) {
case _ChannelSet() when $default != null:
return $default(_that.inApp,_that.push,_that.email);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChannelSet implements ChannelSet {
  const _ChannelSet({this.inApp = true, this.push = true, this.email = false});
  factory _ChannelSet.fromJson(Map<String, dynamic> json) => _$ChannelSetFromJson(json);

@override@JsonKey() final  bool inApp;
@override@JsonKey() final  bool push;
@override@JsonKey() final  bool email;

/// Create a copy of ChannelSet
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChannelSetCopyWith<_ChannelSet> get copyWith => __$ChannelSetCopyWithImpl<_ChannelSet>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChannelSetToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChannelSet&&(identical(other.inApp, inApp) || other.inApp == inApp)&&(identical(other.push, push) || other.push == push)&&(identical(other.email, email) || other.email == email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,inApp,push,email);
}

@override
String toString() {
    return 'ChannelSet(inApp: $inApp, push: $push, email: $email)';
}


}

/// @nodoc
abstract mixin class _$ChannelSetCopyWith<$Res> implements $ChannelSetCopyWith<$Res> {
  factory _$ChannelSetCopyWith(_ChannelSet value, $Res Function(_ChannelSet) _then) = __$ChannelSetCopyWithImpl;
@override @useResult
$Res call({
 bool inApp, bool push, bool email
});




}
/// @nodoc
class __$ChannelSetCopyWithImpl<$Res>
    implements _$ChannelSetCopyWith<$Res> {
  __$ChannelSetCopyWithImpl(this._self, this._then);

  final _ChannelSet _self;
  final $Res Function(_ChannelSet) _then;

/// Create a copy of ChannelSet
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? inApp = null,Object? push = null,Object? email = null,}) {
  return _then(_ChannelSet(
inApp: null == inApp ? _self.inApp : inApp // ignore: cast_nullable_to_non_nullable
as bool,push: null == push ? _self.push : push // ignore: cast_nullable_to_non_nullable
as bool,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$NotificationMatrix {

 ChannelSet get anomaly; ChannelSet get warning; ChannelSet get offline;
/// Create a copy of NotificationMatrix
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationMatrixCopyWith<NotificationMatrix> get copyWith => _$NotificationMatrixCopyWithImpl<NotificationMatrix>(this as NotificationMatrix, _$identity);

  /// Serializes this NotificationMatrix to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NotificationMatrix;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationMatrix&&(identical(other.anomaly, _this.anomaly) || other.anomaly == _this.anomaly)&&(identical(other.warning, _this.warning) || other.warning == _this.warning)&&(identical(other.offline, _this.offline) || other.offline == _this.offline));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NotificationMatrix;
  return Object.hash(runtimeType,_this.anomaly,_this.warning,_this.offline);
}

@override
String toString() {
  final _this = this as NotificationMatrix;
  return 'NotificationMatrix(anomaly: ${_this.anomaly}, warning: ${_this.warning}, offline: ${_this.offline})';
}


}

/// @nodoc
abstract mixin class $NotificationMatrixCopyWith<$Res>  {
  factory $NotificationMatrixCopyWith(NotificationMatrix value, $Res Function(NotificationMatrix) _then) = _$NotificationMatrixCopyWithImpl;
@useResult
$Res call({
 ChannelSet anomaly, ChannelSet warning, ChannelSet offline
});


$ChannelSetCopyWith<$Res> get anomaly;$ChannelSetCopyWith<$Res> get warning;$ChannelSetCopyWith<$Res> get offline;

}
/// @nodoc
class _$NotificationMatrixCopyWithImpl<$Res>
    implements $NotificationMatrixCopyWith<$Res> {
  _$NotificationMatrixCopyWithImpl(this._self, this._then);

  final NotificationMatrix _self;
  final $Res Function(NotificationMatrix) _then;

/// Create a copy of NotificationMatrix
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? anomaly = null,Object? warning = null,Object? offline = null,}) {
  return _then(NotificationMatrix(
anomaly: null == anomaly ? _self.anomaly : anomaly // ignore: cast_nullable_to_non_nullable
as ChannelSet,warning: null == warning ? _self.warning : warning // ignore: cast_nullable_to_non_nullable
as ChannelSet,offline: null == offline ? _self.offline : offline // ignore: cast_nullable_to_non_nullable
as ChannelSet,
  ));
}
/// Create a copy of NotificationMatrix
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChannelSetCopyWith<$Res> get anomaly {
  
  return $ChannelSetCopyWith<$Res>(_self.anomaly, (value) {
    return _then(_self.copyWith(anomaly: value));
  });
}/// Create a copy of NotificationMatrix
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChannelSetCopyWith<$Res> get warning {
  
  return $ChannelSetCopyWith<$Res>(_self.warning, (value) {
    return _then(_self.copyWith(warning: value));
  });
}/// Create a copy of NotificationMatrix
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChannelSetCopyWith<$Res> get offline {
  
  return $ChannelSetCopyWith<$Res>(_self.offline, (value) {
    return _then(_self.copyWith(offline: value));
  });
}
}


/// Adds pattern-matching-related methods to [NotificationMatrix].
extension NotificationMatrixPatterns on NotificationMatrix {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationMatrix value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationMatrix() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationMatrix value)  $default,){
final _that = this;
switch (_that) {
case _NotificationMatrix():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationMatrix value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationMatrix() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ChannelSet anomaly,  ChannelSet warning,  ChannelSet offline)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationMatrix() when $default != null:
return $default(_that.anomaly,_that.warning,_that.offline);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ChannelSet anomaly,  ChannelSet warning,  ChannelSet offline)  $default,) {final _that = this;
switch (_that) {
case _NotificationMatrix():
return $default(_that.anomaly,_that.warning,_that.offline);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ChannelSet anomaly,  ChannelSet warning,  ChannelSet offline)?  $default,) {final _that = this;
switch (_that) {
case _NotificationMatrix() when $default != null:
return $default(_that.anomaly,_that.warning,_that.offline);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationMatrix extends NotificationMatrix {
  const _NotificationMatrix({this.anomaly = const ChannelSet(inApp: true, push: true, email: true), this.warning = const ChannelSet(inApp: true, push: true, email: false), this.offline = const ChannelSet(inApp: true, push: true, email: true)}): super._();
  factory _NotificationMatrix.fromJson(Map<String, dynamic> json) => _$NotificationMatrixFromJson(json);

@override@JsonKey() final  ChannelSet anomaly;
@override@JsonKey() final  ChannelSet warning;
@override@JsonKey() final  ChannelSet offline;

/// Create a copy of NotificationMatrix
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationMatrixCopyWith<_NotificationMatrix> get copyWith => __$NotificationMatrixCopyWithImpl<_NotificationMatrix>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationMatrixToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationMatrix&&(identical(other.anomaly, anomaly) || other.anomaly == anomaly)&&(identical(other.warning, warning) || other.warning == warning)&&(identical(other.offline, offline) || other.offline == offline));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,anomaly,warning,offline);
}

@override
String toString() {
    return 'NotificationMatrix(anomaly: $anomaly, warning: $warning, offline: $offline)';
}


}

/// @nodoc
abstract mixin class _$NotificationMatrixCopyWith<$Res> implements $NotificationMatrixCopyWith<$Res> {
  factory _$NotificationMatrixCopyWith(_NotificationMatrix value, $Res Function(_NotificationMatrix) _then) = __$NotificationMatrixCopyWithImpl;
@override @useResult
$Res call({
 ChannelSet anomaly, ChannelSet warning, ChannelSet offline
});


@override $ChannelSetCopyWith<$Res> get anomaly;@override $ChannelSetCopyWith<$Res> get warning;@override $ChannelSetCopyWith<$Res> get offline;

}
/// @nodoc
class __$NotificationMatrixCopyWithImpl<$Res>
    implements _$NotificationMatrixCopyWith<$Res> {
  __$NotificationMatrixCopyWithImpl(this._self, this._then);

  final _NotificationMatrix _self;
  final $Res Function(_NotificationMatrix) _then;

/// Create a copy of NotificationMatrix
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? anomaly = null,Object? warning = null,Object? offline = null,}) {
  return _then(_NotificationMatrix(
anomaly: null == anomaly ? _self.anomaly : anomaly // ignore: cast_nullable_to_non_nullable
as ChannelSet,warning: null == warning ? _self.warning : warning // ignore: cast_nullable_to_non_nullable
as ChannelSet,offline: null == offline ? _self.offline : offline // ignore: cast_nullable_to_non_nullable
as ChannelSet,
  ));
}

/// Create a copy of NotificationMatrix
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChannelSetCopyWith<$Res> get anomaly {
  
  return $ChannelSetCopyWith<$Res>(_self.anomaly, (value) {
    return _then(_self.copyWith(anomaly: value));
  });
}/// Create a copy of NotificationMatrix
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChannelSetCopyWith<$Res> get warning {
  
  return $ChannelSetCopyWith<$Res>(_self.warning, (value) {
    return _then(_self.copyWith(warning: value));
  });
}/// Create a copy of NotificationMatrix
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChannelSetCopyWith<$Res> get offline {
  
  return $ChannelSetCopyWith<$Res>(_self.offline, (value) {
    return _then(_self.copyWith(offline: value));
  });
}
}


/// @nodoc
mixin _$PasswordPolicy {

 int get minLength; bool get requireUpper; bool get requireNumber; bool get requireSymbol;
/// Create a copy of PasswordPolicy
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PasswordPolicyCopyWith<PasswordPolicy> get copyWith => _$PasswordPolicyCopyWithImpl<PasswordPolicy>(this as PasswordPolicy, _$identity);

  /// Serializes this PasswordPolicy to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PasswordPolicy;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PasswordPolicy&&(identical(other.minLength, _this.minLength) || other.minLength == _this.minLength)&&(identical(other.requireUpper, _this.requireUpper) || other.requireUpper == _this.requireUpper)&&(identical(other.requireNumber, _this.requireNumber) || other.requireNumber == _this.requireNumber)&&(identical(other.requireSymbol, _this.requireSymbol) || other.requireSymbol == _this.requireSymbol));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PasswordPolicy;
  return Object.hash(runtimeType,_this.minLength,_this.requireUpper,_this.requireNumber,_this.requireSymbol);
}

@override
String toString() {
  final _this = this as PasswordPolicy;
  return 'PasswordPolicy(minLength: ${_this.minLength}, requireUpper: ${_this.requireUpper}, requireNumber: ${_this.requireNumber}, requireSymbol: ${_this.requireSymbol})';
}


}

/// @nodoc
abstract mixin class $PasswordPolicyCopyWith<$Res>  {
  factory $PasswordPolicyCopyWith(PasswordPolicy value, $Res Function(PasswordPolicy) _then) = _$PasswordPolicyCopyWithImpl;
@useResult
$Res call({
 int minLength, bool requireUpper, bool requireNumber, bool requireSymbol
});




}
/// @nodoc
class _$PasswordPolicyCopyWithImpl<$Res>
    implements $PasswordPolicyCopyWith<$Res> {
  _$PasswordPolicyCopyWithImpl(this._self, this._then);

  final PasswordPolicy _self;
  final $Res Function(PasswordPolicy) _then;

/// Create a copy of PasswordPolicy
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? minLength = null,Object? requireUpper = null,Object? requireNumber = null,Object? requireSymbol = null,}) {
  return _then(PasswordPolicy(
minLength: null == minLength ? _self.minLength : minLength // ignore: cast_nullable_to_non_nullable
as int,requireUpper: null == requireUpper ? _self.requireUpper : requireUpper // ignore: cast_nullable_to_non_nullable
as bool,requireNumber: null == requireNumber ? _self.requireNumber : requireNumber // ignore: cast_nullable_to_non_nullable
as bool,requireSymbol: null == requireSymbol ? _self.requireSymbol : requireSymbol // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PasswordPolicy].
extension PasswordPolicyPatterns on PasswordPolicy {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PasswordPolicy value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PasswordPolicy() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PasswordPolicy value)  $default,){
final _that = this;
switch (_that) {
case _PasswordPolicy():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PasswordPolicy value)?  $default,){
final _that = this;
switch (_that) {
case _PasswordPolicy() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int minLength,  bool requireUpper,  bool requireNumber,  bool requireSymbol)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PasswordPolicy() when $default != null:
return $default(_that.minLength,_that.requireUpper,_that.requireNumber,_that.requireSymbol);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int minLength,  bool requireUpper,  bool requireNumber,  bool requireSymbol)  $default,) {final _that = this;
switch (_that) {
case _PasswordPolicy():
return $default(_that.minLength,_that.requireUpper,_that.requireNumber,_that.requireSymbol);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int minLength,  bool requireUpper,  bool requireNumber,  bool requireSymbol)?  $default,) {final _that = this;
switch (_that) {
case _PasswordPolicy() when $default != null:
return $default(_that.minLength,_that.requireUpper,_that.requireNumber,_that.requireSymbol);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PasswordPolicy implements PasswordPolicy {
  const _PasswordPolicy({this.minLength = 10, this.requireUpper = true, this.requireNumber = true, this.requireSymbol = true});
  factory _PasswordPolicy.fromJson(Map<String, dynamic> json) => _$PasswordPolicyFromJson(json);

@override@JsonKey() final  int minLength;
@override@JsonKey() final  bool requireUpper;
@override@JsonKey() final  bool requireNumber;
@override@JsonKey() final  bool requireSymbol;

/// Create a copy of PasswordPolicy
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PasswordPolicyCopyWith<_PasswordPolicy> get copyWith => __$PasswordPolicyCopyWithImpl<_PasswordPolicy>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PasswordPolicyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PasswordPolicy&&(identical(other.minLength, minLength) || other.minLength == minLength)&&(identical(other.requireUpper, requireUpper) || other.requireUpper == requireUpper)&&(identical(other.requireNumber, requireNumber) || other.requireNumber == requireNumber)&&(identical(other.requireSymbol, requireSymbol) || other.requireSymbol == requireSymbol));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,minLength,requireUpper,requireNumber,requireSymbol);
}

@override
String toString() {
    return 'PasswordPolicy(minLength: $minLength, requireUpper: $requireUpper, requireNumber: $requireNumber, requireSymbol: $requireSymbol)';
}


}

/// @nodoc
abstract mixin class _$PasswordPolicyCopyWith<$Res> implements $PasswordPolicyCopyWith<$Res> {
  factory _$PasswordPolicyCopyWith(_PasswordPolicy value, $Res Function(_PasswordPolicy) _then) = __$PasswordPolicyCopyWithImpl;
@override @useResult
$Res call({
 int minLength, bool requireUpper, bool requireNumber, bool requireSymbol
});




}
/// @nodoc
class __$PasswordPolicyCopyWithImpl<$Res>
    implements _$PasswordPolicyCopyWith<$Res> {
  __$PasswordPolicyCopyWithImpl(this._self, this._then);

  final _PasswordPolicy _self;
  final $Res Function(_PasswordPolicy) _then;

/// Create a copy of PasswordPolicy
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? minLength = null,Object? requireUpper = null,Object? requireNumber = null,Object? requireSymbol = null,}) {
  return _then(_PasswordPolicy(
minLength: null == minLength ? _self.minLength : minLength // ignore: cast_nullable_to_non_nullable
as int,requireUpper: null == requireUpper ? _self.requireUpper : requireUpper // ignore: cast_nullable_to_non_nullable
as bool,requireNumber: null == requireNumber ? _self.requireNumber : requireNumber // ignore: cast_nullable_to_non_nullable
as bool,requireSymbol: null == requireSymbol ? _self.requireSymbol : requireSymbol // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$SecuritySettings {

 PasswordPolicy get passwordPolicy; int get lockoutAttempts; int get lockoutMinutes; int get sessionTimeoutMinutes; SelfRegistration get selfRegistration;
/// Create a copy of SecuritySettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SecuritySettingsCopyWith<SecuritySettings> get copyWith => _$SecuritySettingsCopyWithImpl<SecuritySettings>(this as SecuritySettings, _$identity);

  /// Serializes this SecuritySettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SecuritySettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SecuritySettings&&(identical(other.passwordPolicy, _this.passwordPolicy) || other.passwordPolicy == _this.passwordPolicy)&&(identical(other.lockoutAttempts, _this.lockoutAttempts) || other.lockoutAttempts == _this.lockoutAttempts)&&(identical(other.lockoutMinutes, _this.lockoutMinutes) || other.lockoutMinutes == _this.lockoutMinutes)&&(identical(other.sessionTimeoutMinutes, _this.sessionTimeoutMinutes) || other.sessionTimeoutMinutes == _this.sessionTimeoutMinutes)&&(identical(other.selfRegistration, _this.selfRegistration) || other.selfRegistration == _this.selfRegistration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SecuritySettings;
  return Object.hash(runtimeType,_this.passwordPolicy,_this.lockoutAttempts,_this.lockoutMinutes,_this.sessionTimeoutMinutes,_this.selfRegistration);
}

@override
String toString() {
  final _this = this as SecuritySettings;
  return 'SecuritySettings(passwordPolicy: ${_this.passwordPolicy}, lockoutAttempts: ${_this.lockoutAttempts}, lockoutMinutes: ${_this.lockoutMinutes}, sessionTimeoutMinutes: ${_this.sessionTimeoutMinutes}, selfRegistration: ${_this.selfRegistration})';
}


}

/// @nodoc
abstract mixin class $SecuritySettingsCopyWith<$Res>  {
  factory $SecuritySettingsCopyWith(SecuritySettings value, $Res Function(SecuritySettings) _then) = _$SecuritySettingsCopyWithImpl;
@useResult
$Res call({
 PasswordPolicy passwordPolicy, int lockoutAttempts, int lockoutMinutes, int sessionTimeoutMinutes, SelfRegistration selfRegistration
});


$PasswordPolicyCopyWith<$Res> get passwordPolicy;

}
/// @nodoc
class _$SecuritySettingsCopyWithImpl<$Res>
    implements $SecuritySettingsCopyWith<$Res> {
  _$SecuritySettingsCopyWithImpl(this._self, this._then);

  final SecuritySettings _self;
  final $Res Function(SecuritySettings) _then;

/// Create a copy of SecuritySettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? passwordPolicy = null,Object? lockoutAttempts = null,Object? lockoutMinutes = null,Object? sessionTimeoutMinutes = null,Object? selfRegistration = null,}) {
  return _then(SecuritySettings(
passwordPolicy: null == passwordPolicy ? _self.passwordPolicy : passwordPolicy // ignore: cast_nullable_to_non_nullable
as PasswordPolicy,lockoutAttempts: null == lockoutAttempts ? _self.lockoutAttempts : lockoutAttempts // ignore: cast_nullable_to_non_nullable
as int,lockoutMinutes: null == lockoutMinutes ? _self.lockoutMinutes : lockoutMinutes // ignore: cast_nullable_to_non_nullable
as int,sessionTimeoutMinutes: null == sessionTimeoutMinutes ? _self.sessionTimeoutMinutes : sessionTimeoutMinutes // ignore: cast_nullable_to_non_nullable
as int,selfRegistration: null == selfRegistration ? _self.selfRegistration : selfRegistration // ignore: cast_nullable_to_non_nullable
as SelfRegistration,
  ));
}
/// Create a copy of SecuritySettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PasswordPolicyCopyWith<$Res> get passwordPolicy {
  
  return $PasswordPolicyCopyWith<$Res>(_self.passwordPolicy, (value) {
    return _then(_self.copyWith(passwordPolicy: value));
  });
}
}


/// Adds pattern-matching-related methods to [SecuritySettings].
extension SecuritySettingsPatterns on SecuritySettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SecuritySettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SecuritySettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SecuritySettings value)  $default,){
final _that = this;
switch (_that) {
case _SecuritySettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SecuritySettings value)?  $default,){
final _that = this;
switch (_that) {
case _SecuritySettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PasswordPolicy passwordPolicy,  int lockoutAttempts,  int lockoutMinutes,  int sessionTimeoutMinutes,  SelfRegistration selfRegistration)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SecuritySettings() when $default != null:
return $default(_that.passwordPolicy,_that.lockoutAttempts,_that.lockoutMinutes,_that.sessionTimeoutMinutes,_that.selfRegistration);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PasswordPolicy passwordPolicy,  int lockoutAttempts,  int lockoutMinutes,  int sessionTimeoutMinutes,  SelfRegistration selfRegistration)  $default,) {final _that = this;
switch (_that) {
case _SecuritySettings():
return $default(_that.passwordPolicy,_that.lockoutAttempts,_that.lockoutMinutes,_that.sessionTimeoutMinutes,_that.selfRegistration);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PasswordPolicy passwordPolicy,  int lockoutAttempts,  int lockoutMinutes,  int sessionTimeoutMinutes,  SelfRegistration selfRegistration)?  $default,) {final _that = this;
switch (_that) {
case _SecuritySettings() when $default != null:
return $default(_that.passwordPolicy,_that.lockoutAttempts,_that.lockoutMinutes,_that.sessionTimeoutMinutes,_that.selfRegistration);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SecuritySettings implements SecuritySettings {
  const _SecuritySettings({this.passwordPolicy = const PasswordPolicy(), this.lockoutAttempts = 5, this.lockoutMinutes = 15, this.sessionTimeoutMinutes = 30, this.selfRegistration = SelfRegistration.requestAccess});
  factory _SecuritySettings.fromJson(Map<String, dynamic> json) => _$SecuritySettingsFromJson(json);

@override@JsonKey() final  PasswordPolicy passwordPolicy;
@override@JsonKey() final  int lockoutAttempts;
@override@JsonKey() final  int lockoutMinutes;
@override@JsonKey() final  int sessionTimeoutMinutes;
@override@JsonKey() final  SelfRegistration selfRegistration;

/// Create a copy of SecuritySettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SecuritySettingsCopyWith<_SecuritySettings> get copyWith => __$SecuritySettingsCopyWithImpl<_SecuritySettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SecuritySettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SecuritySettings&&(identical(other.passwordPolicy, passwordPolicy) || other.passwordPolicy == passwordPolicy)&&(identical(other.lockoutAttempts, lockoutAttempts) || other.lockoutAttempts == lockoutAttempts)&&(identical(other.lockoutMinutes, lockoutMinutes) || other.lockoutMinutes == lockoutMinutes)&&(identical(other.sessionTimeoutMinutes, sessionTimeoutMinutes) || other.sessionTimeoutMinutes == sessionTimeoutMinutes)&&(identical(other.selfRegistration, selfRegistration) || other.selfRegistration == selfRegistration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,passwordPolicy,lockoutAttempts,lockoutMinutes,sessionTimeoutMinutes,selfRegistration);
}

@override
String toString() {
    return 'SecuritySettings(passwordPolicy: $passwordPolicy, lockoutAttempts: $lockoutAttempts, lockoutMinutes: $lockoutMinutes, sessionTimeoutMinutes: $sessionTimeoutMinutes, selfRegistration: $selfRegistration)';
}


}

/// @nodoc
abstract mixin class _$SecuritySettingsCopyWith<$Res> implements $SecuritySettingsCopyWith<$Res> {
  factory _$SecuritySettingsCopyWith(_SecuritySettings value, $Res Function(_SecuritySettings) _then) = __$SecuritySettingsCopyWithImpl;
@override @useResult
$Res call({
 PasswordPolicy passwordPolicy, int lockoutAttempts, int lockoutMinutes, int sessionTimeoutMinutes, SelfRegistration selfRegistration
});


@override $PasswordPolicyCopyWith<$Res> get passwordPolicy;

}
/// @nodoc
class __$SecuritySettingsCopyWithImpl<$Res>
    implements _$SecuritySettingsCopyWith<$Res> {
  __$SecuritySettingsCopyWithImpl(this._self, this._then);

  final _SecuritySettings _self;
  final $Res Function(_SecuritySettings) _then;

/// Create a copy of SecuritySettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? passwordPolicy = null,Object? lockoutAttempts = null,Object? lockoutMinutes = null,Object? sessionTimeoutMinutes = null,Object? selfRegistration = null,}) {
  return _then(_SecuritySettings(
passwordPolicy: null == passwordPolicy ? _self.passwordPolicy : passwordPolicy // ignore: cast_nullable_to_non_nullable
as PasswordPolicy,lockoutAttempts: null == lockoutAttempts ? _self.lockoutAttempts : lockoutAttempts // ignore: cast_nullable_to_non_nullable
as int,lockoutMinutes: null == lockoutMinutes ? _self.lockoutMinutes : lockoutMinutes // ignore: cast_nullable_to_non_nullable
as int,sessionTimeoutMinutes: null == sessionTimeoutMinutes ? _self.sessionTimeoutMinutes : sessionTimeoutMinutes // ignore: cast_nullable_to_non_nullable
as int,selfRegistration: null == selfRegistration ? _self.selfRegistration : selfRegistration // ignore: cast_nullable_to_non_nullable
as SelfRegistration,
  ));
}

/// Create a copy of SecuritySettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PasswordPolicyCopyWith<$Res> get passwordPolicy {
  
  return $PasswordPolicyCopyWith<$Res>(_self.passwordPolicy, (value) {
    return _then(_self.copyWith(passwordPolicy: value));
  });
}
}


/// @nodoc
mixin _$RetentionSettings {

 int get retentionDays;
/// Create a copy of RetentionSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RetentionSettingsCopyWith<RetentionSettings> get copyWith => _$RetentionSettingsCopyWithImpl<RetentionSettings>(this as RetentionSettings, _$identity);

  /// Serializes this RetentionSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RetentionSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RetentionSettings&&(identical(other.retentionDays, _this.retentionDays) || other.retentionDays == _this.retentionDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RetentionSettings;
  return Object.hash(runtimeType,_this.retentionDays);
}

@override
String toString() {
  final _this = this as RetentionSettings;
  return 'RetentionSettings(retentionDays: ${_this.retentionDays})';
}


}

/// @nodoc
abstract mixin class $RetentionSettingsCopyWith<$Res>  {
  factory $RetentionSettingsCopyWith(RetentionSettings value, $Res Function(RetentionSettings) _then) = _$RetentionSettingsCopyWithImpl;
@useResult
$Res call({
 int retentionDays
});




}
/// @nodoc
class _$RetentionSettingsCopyWithImpl<$Res>
    implements $RetentionSettingsCopyWith<$Res> {
  _$RetentionSettingsCopyWithImpl(this._self, this._then);

  final RetentionSettings _self;
  final $Res Function(RetentionSettings) _then;

/// Create a copy of RetentionSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? retentionDays = null,}) {
  return _then(RetentionSettings(
retentionDays: null == retentionDays ? _self.retentionDays : retentionDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [RetentionSettings].
extension RetentionSettingsPatterns on RetentionSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RetentionSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RetentionSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RetentionSettings value)  $default,){
final _that = this;
switch (_that) {
case _RetentionSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RetentionSettings value)?  $default,){
final _that = this;
switch (_that) {
case _RetentionSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int retentionDays)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RetentionSettings() when $default != null:
return $default(_that.retentionDays);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int retentionDays)  $default,) {final _that = this;
switch (_that) {
case _RetentionSettings():
return $default(_that.retentionDays);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int retentionDays)?  $default,) {final _that = this;
switch (_that) {
case _RetentionSettings() when $default != null:
return $default(_that.retentionDays);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RetentionSettings implements RetentionSettings {
  const _RetentionSettings({this.retentionDays = 365});
  factory _RetentionSettings.fromJson(Map<String, dynamic> json) => _$RetentionSettingsFromJson(json);

@override@JsonKey() final  int retentionDays;

/// Create a copy of RetentionSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RetentionSettingsCopyWith<_RetentionSettings> get copyWith => __$RetentionSettingsCopyWithImpl<_RetentionSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RetentionSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RetentionSettings&&(identical(other.retentionDays, retentionDays) || other.retentionDays == retentionDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,retentionDays);
}

@override
String toString() {
    return 'RetentionSettings(retentionDays: $retentionDays)';
}


}

/// @nodoc
abstract mixin class _$RetentionSettingsCopyWith<$Res> implements $RetentionSettingsCopyWith<$Res> {
  factory _$RetentionSettingsCopyWith(_RetentionSettings value, $Res Function(_RetentionSettings) _then) = __$RetentionSettingsCopyWithImpl;
@override @useResult
$Res call({
 int retentionDays
});




}
/// @nodoc
class __$RetentionSettingsCopyWithImpl<$Res>
    implements _$RetentionSettingsCopyWith<$Res> {
  __$RetentionSettingsCopyWithImpl(this._self, this._then);

  final _RetentionSettings _self;
  final $Res Function(_RetentionSettings) _then;

/// Create a copy of RetentionSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? retentionDays = null,}) {
  return _then(_RetentionSettings(
retentionDays: null == retentionDays ? _self.retentionDays : retentionDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$OrgSettings {

 GeneralSettings get general; DetectionSettings get detection; NotificationMatrix get notifications; SecuritySettings get security; RetentionSettings get retention;
/// Create a copy of OrgSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrgSettingsCopyWith<OrgSettings> get copyWith => _$OrgSettingsCopyWithImpl<OrgSettings>(this as OrgSettings, _$identity);

  /// Serializes this OrgSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrgSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrgSettings&&(identical(other.general, _this.general) || other.general == _this.general)&&(identical(other.detection, _this.detection) || other.detection == _this.detection)&&(identical(other.notifications, _this.notifications) || other.notifications == _this.notifications)&&(identical(other.security, _this.security) || other.security == _this.security)&&(identical(other.retention, _this.retention) || other.retention == _this.retention));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrgSettings;
  return Object.hash(runtimeType,_this.general,_this.detection,_this.notifications,_this.security,_this.retention);
}

@override
String toString() {
  final _this = this as OrgSettings;
  return 'OrgSettings(general: ${_this.general}, detection: ${_this.detection}, notifications: ${_this.notifications}, security: ${_this.security}, retention: ${_this.retention})';
}


}

/// @nodoc
abstract mixin class $OrgSettingsCopyWith<$Res>  {
  factory $OrgSettingsCopyWith(OrgSettings value, $Res Function(OrgSettings) _then) = _$OrgSettingsCopyWithImpl;
@useResult
$Res call({
 GeneralSettings general, DetectionSettings detection, NotificationMatrix notifications, SecuritySettings security, RetentionSettings retention
});


$GeneralSettingsCopyWith<$Res> get general;$DetectionSettingsCopyWith<$Res> get detection;$NotificationMatrixCopyWith<$Res> get notifications;$SecuritySettingsCopyWith<$Res> get security;$RetentionSettingsCopyWith<$Res> get retention;

}
/// @nodoc
class _$OrgSettingsCopyWithImpl<$Res>
    implements $OrgSettingsCopyWith<$Res> {
  _$OrgSettingsCopyWithImpl(this._self, this._then);

  final OrgSettings _self;
  final $Res Function(OrgSettings) _then;

/// Create a copy of OrgSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? general = null,Object? detection = null,Object? notifications = null,Object? security = null,Object? retention = null,}) {
  return _then(OrgSettings(
general: null == general ? _self.general : general // ignore: cast_nullable_to_non_nullable
as GeneralSettings,detection: null == detection ? _self.detection : detection // ignore: cast_nullable_to_non_nullable
as DetectionSettings,notifications: null == notifications ? _self.notifications : notifications // ignore: cast_nullable_to_non_nullable
as NotificationMatrix,security: null == security ? _self.security : security // ignore: cast_nullable_to_non_nullable
as SecuritySettings,retention: null == retention ? _self.retention : retention // ignore: cast_nullable_to_non_nullable
as RetentionSettings,
  ));
}
/// Create a copy of OrgSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GeneralSettingsCopyWith<$Res> get general {
  
  return $GeneralSettingsCopyWith<$Res>(_self.general, (value) {
    return _then(_self.copyWith(general: value));
  });
}/// Create a copy of OrgSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DetectionSettingsCopyWith<$Res> get detection {
  
  return $DetectionSettingsCopyWith<$Res>(_self.detection, (value) {
    return _then(_self.copyWith(detection: value));
  });
}/// Create a copy of OrgSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationMatrixCopyWith<$Res> get notifications {
  
  return $NotificationMatrixCopyWith<$Res>(_self.notifications, (value) {
    return _then(_self.copyWith(notifications: value));
  });
}/// Create a copy of OrgSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecuritySettingsCopyWith<$Res> get security {
  
  return $SecuritySettingsCopyWith<$Res>(_self.security, (value) {
    return _then(_self.copyWith(security: value));
  });
}/// Create a copy of OrgSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RetentionSettingsCopyWith<$Res> get retention {
  
  return $RetentionSettingsCopyWith<$Res>(_self.retention, (value) {
    return _then(_self.copyWith(retention: value));
  });
}
}


/// Adds pattern-matching-related methods to [OrgSettings].
extension OrgSettingsPatterns on OrgSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrgSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrgSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrgSettings value)  $default,){
final _that = this;
switch (_that) {
case _OrgSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrgSettings value)?  $default,){
final _that = this;
switch (_that) {
case _OrgSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GeneralSettings general,  DetectionSettings detection,  NotificationMatrix notifications,  SecuritySettings security,  RetentionSettings retention)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrgSettings() when $default != null:
return $default(_that.general,_that.detection,_that.notifications,_that.security,_that.retention);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GeneralSettings general,  DetectionSettings detection,  NotificationMatrix notifications,  SecuritySettings security,  RetentionSettings retention)  $default,) {final _that = this;
switch (_that) {
case _OrgSettings():
return $default(_that.general,_that.detection,_that.notifications,_that.security,_that.retention);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GeneralSettings general,  DetectionSettings detection,  NotificationMatrix notifications,  SecuritySettings security,  RetentionSettings retention)?  $default,) {final _that = this;
switch (_that) {
case _OrgSettings() when $default != null:
return $default(_that.general,_that.detection,_that.notifications,_that.security,_that.retention);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrgSettings implements OrgSettings {
  const _OrgSettings({required this.general, this.detection = const DetectionSettings(), this.notifications = const NotificationMatrix(), this.security = const SecuritySettings(), this.retention = const RetentionSettings()});
  factory _OrgSettings.fromJson(Map<String, dynamic> json) => _$OrgSettingsFromJson(json);

@override final  GeneralSettings general;
@override@JsonKey() final  DetectionSettings detection;
@override@JsonKey() final  NotificationMatrix notifications;
@override@JsonKey() final  SecuritySettings security;
@override@JsonKey() final  RetentionSettings retention;

/// Create a copy of OrgSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrgSettingsCopyWith<_OrgSettings> get copyWith => __$OrgSettingsCopyWithImpl<_OrgSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrgSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrgSettings&&(identical(other.general, general) || other.general == general)&&(identical(other.detection, detection) || other.detection == detection)&&(identical(other.notifications, notifications) || other.notifications == notifications)&&(identical(other.security, security) || other.security == security)&&(identical(other.retention, retention) || other.retention == retention));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,general,detection,notifications,security,retention);
}

@override
String toString() {
    return 'OrgSettings(general: $general, detection: $detection, notifications: $notifications, security: $security, retention: $retention)';
}


}

/// @nodoc
abstract mixin class _$OrgSettingsCopyWith<$Res> implements $OrgSettingsCopyWith<$Res> {
  factory _$OrgSettingsCopyWith(_OrgSettings value, $Res Function(_OrgSettings) _then) = __$OrgSettingsCopyWithImpl;
@override @useResult
$Res call({
 GeneralSettings general, DetectionSettings detection, NotificationMatrix notifications, SecuritySettings security, RetentionSettings retention
});


@override $GeneralSettingsCopyWith<$Res> get general;@override $DetectionSettingsCopyWith<$Res> get detection;@override $NotificationMatrixCopyWith<$Res> get notifications;@override $SecuritySettingsCopyWith<$Res> get security;@override $RetentionSettingsCopyWith<$Res> get retention;

}
/// @nodoc
class __$OrgSettingsCopyWithImpl<$Res>
    implements _$OrgSettingsCopyWith<$Res> {
  __$OrgSettingsCopyWithImpl(this._self, this._then);

  final _OrgSettings _self;
  final $Res Function(_OrgSettings) _then;

/// Create a copy of OrgSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? general = null,Object? detection = null,Object? notifications = null,Object? security = null,Object? retention = null,}) {
  return _then(_OrgSettings(
general: null == general ? _self.general : general // ignore: cast_nullable_to_non_nullable
as GeneralSettings,detection: null == detection ? _self.detection : detection // ignore: cast_nullable_to_non_nullable
as DetectionSettings,notifications: null == notifications ? _self.notifications : notifications // ignore: cast_nullable_to_non_nullable
as NotificationMatrix,security: null == security ? _self.security : security // ignore: cast_nullable_to_non_nullable
as SecuritySettings,retention: null == retention ? _self.retention : retention // ignore: cast_nullable_to_non_nullable
as RetentionSettings,
  ));
}

/// Create a copy of OrgSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GeneralSettingsCopyWith<$Res> get general {
  
  return $GeneralSettingsCopyWith<$Res>(_self.general, (value) {
    return _then(_self.copyWith(general: value));
  });
}/// Create a copy of OrgSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DetectionSettingsCopyWith<$Res> get detection {
  
  return $DetectionSettingsCopyWith<$Res>(_self.detection, (value) {
    return _then(_self.copyWith(detection: value));
  });
}/// Create a copy of OrgSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationMatrixCopyWith<$Res> get notifications {
  
  return $NotificationMatrixCopyWith<$Res>(_self.notifications, (value) {
    return _then(_self.copyWith(notifications: value));
  });
}/// Create a copy of OrgSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecuritySettingsCopyWith<$Res> get security {
  
  return $SecuritySettingsCopyWith<$Res>(_self.security, (value) {
    return _then(_self.copyWith(security: value));
  });
}/// Create a copy of OrgSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RetentionSettingsCopyWith<$Res> get retention {
  
  return $RetentionSettingsCopyWith<$Res>(_self.retention, (value) {
    return _then(_self.copyWith(retention: value));
  });
}
}


/// @nodoc
mixin _$BrokerStatus {

 bool get connected; int get uptimeSec; int get nodesOnline; int get nodesTotal; String get host; DateTime? get checkedAt; int? get latencyMs;
/// Create a copy of BrokerStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BrokerStatusCopyWith<BrokerStatus> get copyWith => _$BrokerStatusCopyWithImpl<BrokerStatus>(this as BrokerStatus, _$identity);

  /// Serializes this BrokerStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BrokerStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BrokerStatus&&(identical(other.connected, _this.connected) || other.connected == _this.connected)&&(identical(other.uptimeSec, _this.uptimeSec) || other.uptimeSec == _this.uptimeSec)&&(identical(other.nodesOnline, _this.nodesOnline) || other.nodesOnline == _this.nodesOnline)&&(identical(other.nodesTotal, _this.nodesTotal) || other.nodesTotal == _this.nodesTotal)&&(identical(other.host, _this.host) || other.host == _this.host)&&(identical(other.checkedAt, _this.checkedAt) || other.checkedAt == _this.checkedAt)&&(identical(other.latencyMs, _this.latencyMs) || other.latencyMs == _this.latencyMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BrokerStatus;
  return Object.hash(runtimeType,_this.connected,_this.uptimeSec,_this.nodesOnline,_this.nodesTotal,_this.host,_this.checkedAt,_this.latencyMs);
}

@override
String toString() {
  final _this = this as BrokerStatus;
  return 'BrokerStatus(connected: ${_this.connected}, uptimeSec: ${_this.uptimeSec}, nodesOnline: ${_this.nodesOnline}, nodesTotal: ${_this.nodesTotal}, host: ${_this.host}, checkedAt: ${_this.checkedAt}, latencyMs: ${_this.latencyMs})';
}


}

/// @nodoc
abstract mixin class $BrokerStatusCopyWith<$Res>  {
  factory $BrokerStatusCopyWith(BrokerStatus value, $Res Function(BrokerStatus) _then) = _$BrokerStatusCopyWithImpl;
@useResult
$Res call({
 bool connected, int uptimeSec, int nodesOnline, int nodesTotal, String host, DateTime? checkedAt, int? latencyMs
});




}
/// @nodoc
class _$BrokerStatusCopyWithImpl<$Res>
    implements $BrokerStatusCopyWith<$Res> {
  _$BrokerStatusCopyWithImpl(this._self, this._then);

  final BrokerStatus _self;
  final $Res Function(BrokerStatus) _then;

/// Create a copy of BrokerStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? connected = null,Object? uptimeSec = null,Object? nodesOnline = null,Object? nodesTotal = null,Object? host = null,Object? checkedAt = freezed,Object? latencyMs = freezed,}) {
  return _then(BrokerStatus(
connected: null == connected ? _self.connected : connected // ignore: cast_nullable_to_non_nullable
as bool,uptimeSec: null == uptimeSec ? _self.uptimeSec : uptimeSec // ignore: cast_nullable_to_non_nullable
as int,nodesOnline: null == nodesOnline ? _self.nodesOnline : nodesOnline // ignore: cast_nullable_to_non_nullable
as int,nodesTotal: null == nodesTotal ? _self.nodesTotal : nodesTotal // ignore: cast_nullable_to_non_nullable
as int,host: null == host ? _self.host : host // ignore: cast_nullable_to_non_nullable
as String,checkedAt: freezed == checkedAt ? _self.checkedAt : checkedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,latencyMs: freezed == latencyMs ? _self.latencyMs : latencyMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [BrokerStatus].
extension BrokerStatusPatterns on BrokerStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BrokerStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BrokerStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BrokerStatus value)  $default,){
final _that = this;
switch (_that) {
case _BrokerStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BrokerStatus value)?  $default,){
final _that = this;
switch (_that) {
case _BrokerStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool connected,  int uptimeSec,  int nodesOnline,  int nodesTotal,  String host,  DateTime? checkedAt,  int? latencyMs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BrokerStatus() when $default != null:
return $default(_that.connected,_that.uptimeSec,_that.nodesOnline,_that.nodesTotal,_that.host,_that.checkedAt,_that.latencyMs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool connected,  int uptimeSec,  int nodesOnline,  int nodesTotal,  String host,  DateTime? checkedAt,  int? latencyMs)  $default,) {final _that = this;
switch (_that) {
case _BrokerStatus():
return $default(_that.connected,_that.uptimeSec,_that.nodesOnline,_that.nodesTotal,_that.host,_that.checkedAt,_that.latencyMs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool connected,  int uptimeSec,  int nodesOnline,  int nodesTotal,  String host,  DateTime? checkedAt,  int? latencyMs)?  $default,) {final _that = this;
switch (_that) {
case _BrokerStatus() when $default != null:
return $default(_that.connected,_that.uptimeSec,_that.nodesOnline,_that.nodesTotal,_that.host,_that.checkedAt,_that.latencyMs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BrokerStatus implements BrokerStatus {
  const _BrokerStatus({required this.connected, required this.uptimeSec, required this.nodesOnline, required this.nodesTotal, this.host = '', this.checkedAt, this.latencyMs});
  factory _BrokerStatus.fromJson(Map<String, dynamic> json) => _$BrokerStatusFromJson(json);

@override final  bool connected;
@override final  int uptimeSec;
@override final  int nodesOnline;
@override final  int nodesTotal;
@override@JsonKey() final  String host;
@override final  DateTime? checkedAt;
@override final  int? latencyMs;

/// Create a copy of BrokerStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BrokerStatusCopyWith<_BrokerStatus> get copyWith => __$BrokerStatusCopyWithImpl<_BrokerStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BrokerStatusToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BrokerStatus&&(identical(other.connected, connected) || other.connected == connected)&&(identical(other.uptimeSec, uptimeSec) || other.uptimeSec == uptimeSec)&&(identical(other.nodesOnline, nodesOnline) || other.nodesOnline == nodesOnline)&&(identical(other.nodesTotal, nodesTotal) || other.nodesTotal == nodesTotal)&&(identical(other.host, host) || other.host == host)&&(identical(other.checkedAt, checkedAt) || other.checkedAt == checkedAt)&&(identical(other.latencyMs, latencyMs) || other.latencyMs == latencyMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,connected,uptimeSec,nodesOnline,nodesTotal,host,checkedAt,latencyMs);
}

@override
String toString() {
    return 'BrokerStatus(connected: $connected, uptimeSec: $uptimeSec, nodesOnline: $nodesOnline, nodesTotal: $nodesTotal, host: $host, checkedAt: $checkedAt, latencyMs: $latencyMs)';
}


}

/// @nodoc
abstract mixin class _$BrokerStatusCopyWith<$Res> implements $BrokerStatusCopyWith<$Res> {
  factory _$BrokerStatusCopyWith(_BrokerStatus value, $Res Function(_BrokerStatus) _then) = __$BrokerStatusCopyWithImpl;
@override @useResult
$Res call({
 bool connected, int uptimeSec, int nodesOnline, int nodesTotal, String host, DateTime? checkedAt, int? latencyMs
});




}
/// @nodoc
class __$BrokerStatusCopyWithImpl<$Res>
    implements _$BrokerStatusCopyWith<$Res> {
  __$BrokerStatusCopyWithImpl(this._self, this._then);

  final _BrokerStatus _self;
  final $Res Function(_BrokerStatus) _then;

/// Create a copy of BrokerStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? connected = null,Object? uptimeSec = null,Object? nodesOnline = null,Object? nodesTotal = null,Object? host = null,Object? checkedAt = freezed,Object? latencyMs = freezed,}) {
  return _then(_BrokerStatus(
connected: null == connected ? _self.connected : connected // ignore: cast_nullable_to_non_nullable
as bool,uptimeSec: null == uptimeSec ? _self.uptimeSec : uptimeSec // ignore: cast_nullable_to_non_nullable
as int,nodesOnline: null == nodesOnline ? _self.nodesOnline : nodesOnline // ignore: cast_nullable_to_non_nullable
as int,nodesTotal: null == nodesTotal ? _self.nodesTotal : nodesTotal // ignore: cast_nullable_to_non_nullable
as int,host: null == host ? _self.host : host // ignore: cast_nullable_to_non_nullable
as String,checkedAt: freezed == checkedAt ? _self.checkedAt : checkedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,latencyMs: freezed == latencyMs ? _self.latencyMs : latencyMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$ReportRequest {

 ReportType get type; ReportPeriod get period; DateTime get from; DateTime get to; String? get siteId; String? get lineId; List<String> get machineIds; AlertSeverity? get severity;
/// Create a copy of ReportRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReportRequestCopyWith<ReportRequest> get copyWith => _$ReportRequestCopyWithImpl<ReportRequest>(this as ReportRequest, _$identity);

  /// Serializes this ReportRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReportRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportRequest&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.period, _this.period) || other.period == _this.period)&&(identical(other.from, _this.from) || other.from == _this.from)&&(identical(other.to, _this.to) || other.to == _this.to)&&(identical(other.siteId, _this.siteId) || other.siteId == _this.siteId)&&(identical(other.lineId, _this.lineId) || other.lineId == _this.lineId)&&const DeepCollectionEquality().equals(other.machineIds, _this.machineIds)&&(identical(other.severity, _this.severity) || other.severity == _this.severity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReportRequest;
  return Object.hash(runtimeType,_this.type,_this.period,_this.from,_this.to,_this.siteId,_this.lineId,const DeepCollectionEquality().hash(_this.machineIds),_this.severity);
}

@override
String toString() {
  final _this = this as ReportRequest;
  return 'ReportRequest(type: ${_this.type}, period: ${_this.period}, from: ${_this.from}, to: ${_this.to}, siteId: ${_this.siteId}, lineId: ${_this.lineId}, machineIds: ${_this.machineIds}, severity: ${_this.severity})';
}


}

/// @nodoc
abstract mixin class $ReportRequestCopyWith<$Res>  {
  factory $ReportRequestCopyWith(ReportRequest value, $Res Function(ReportRequest) _then) = _$ReportRequestCopyWithImpl;
@useResult
$Res call({
 ReportType type, ReportPeriod period, DateTime from, DateTime to, String? siteId, String? lineId, List<String> machineIds, AlertSeverity? severity
});




}
/// @nodoc
class _$ReportRequestCopyWithImpl<$Res>
    implements $ReportRequestCopyWith<$Res> {
  _$ReportRequestCopyWithImpl(this._self, this._then);

  final ReportRequest _self;
  final $Res Function(ReportRequest) _then;

/// Create a copy of ReportRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? period = null,Object? from = null,Object? to = null,Object? siteId = freezed,Object? lineId = freezed,Object? machineIds = null,Object? severity = freezed,}) {
  return _then(ReportRequest(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ReportType,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as ReportPeriod,from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime,siteId: freezed == siteId ? _self.siteId : siteId // ignore: cast_nullable_to_non_nullable
as String?,lineId: freezed == lineId ? _self.lineId : lineId // ignore: cast_nullable_to_non_nullable
as String?,machineIds: null == machineIds ? _self.machineIds : machineIds // ignore: cast_nullable_to_non_nullable
as List<String>,severity: freezed == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as AlertSeverity?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReportRequest].
extension ReportRequestPatterns on ReportRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReportRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReportRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReportRequest value)  $default,){
final _that = this;
switch (_that) {
case _ReportRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReportRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ReportRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ReportType type,  ReportPeriod period,  DateTime from,  DateTime to,  String? siteId,  String? lineId,  List<String> machineIds,  AlertSeverity? severity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReportRequest() when $default != null:
return $default(_that.type,_that.period,_that.from,_that.to,_that.siteId,_that.lineId,_that.machineIds,_that.severity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ReportType type,  ReportPeriod period,  DateTime from,  DateTime to,  String? siteId,  String? lineId,  List<String> machineIds,  AlertSeverity? severity)  $default,) {final _that = this;
switch (_that) {
case _ReportRequest():
return $default(_that.type,_that.period,_that.from,_that.to,_that.siteId,_that.lineId,_that.machineIds,_that.severity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ReportType type,  ReportPeriod period,  DateTime from,  DateTime to,  String? siteId,  String? lineId,  List<String> machineIds,  AlertSeverity? severity)?  $default,) {final _that = this;
switch (_that) {
case _ReportRequest() when $default != null:
return $default(_that.type,_that.period,_that.from,_that.to,_that.siteId,_that.lineId,_that.machineIds,_that.severity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReportRequest implements ReportRequest {
  const _ReportRequest({required this.type, required this.period, required this.from, required this.to, this.siteId, this.lineId,  List<String> machineIds = const <String>[], this.severity}): _machineIds = machineIds;
  factory _ReportRequest.fromJson(Map<String, dynamic> json) => _$ReportRequestFromJson(json);

@override final  ReportType type;
@override final  ReportPeriod period;
@override final  DateTime from;
@override final  DateTime to;
@override final  String? siteId;
@override final  String? lineId;
 final  List<String> _machineIds;
@override@JsonKey() List<String> get machineIds {
  if (_machineIds is EqualUnmodifiableListView) return _machineIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_machineIds);
}

@override final  AlertSeverity? severity;

/// Create a copy of ReportRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReportRequestCopyWith<_ReportRequest> get copyWith => __$ReportRequestCopyWithImpl<_ReportRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReportRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReportRequest&&(identical(other.type, type) || other.type == type)&&(identical(other.period, period) || other.period == period)&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.siteId, siteId) || other.siteId == siteId)&&(identical(other.lineId, lineId) || other.lineId == lineId)&&const DeepCollectionEquality().equals(other.machineIds, _machineIds)&&(identical(other.severity, severity) || other.severity == severity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,period,from,to,siteId,lineId,const DeepCollectionEquality().hash(_machineIds),severity);
}

@override
String toString() {
    return 'ReportRequest(type: $type, period: $period, from: $from, to: $to, siteId: $siteId, lineId: $lineId, machineIds: $machineIds, severity: $severity)';
}


}

/// @nodoc
abstract mixin class _$ReportRequestCopyWith<$Res> implements $ReportRequestCopyWith<$Res> {
  factory _$ReportRequestCopyWith(_ReportRequest value, $Res Function(_ReportRequest) _then) = __$ReportRequestCopyWithImpl;
@override @useResult
$Res call({
 ReportType type, ReportPeriod period, DateTime from, DateTime to, String? siteId, String? lineId, List<String> machineIds, AlertSeverity? severity
});




}
/// @nodoc
class __$ReportRequestCopyWithImpl<$Res>
    implements _$ReportRequestCopyWith<$Res> {
  __$ReportRequestCopyWithImpl(this._self, this._then);

  final _ReportRequest _self;
  final $Res Function(_ReportRequest) _then;

/// Create a copy of ReportRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? period = null,Object? from = null,Object? to = null,Object? siteId = freezed,Object? lineId = freezed,Object? machineIds = null,Object? severity = freezed,}) {
  return _then(_ReportRequest(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ReportType,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as ReportPeriod,from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime,siteId: freezed == siteId ? _self.siteId : siteId // ignore: cast_nullable_to_non_nullable
as String?,lineId: freezed == lineId ? _self.lineId : lineId // ignore: cast_nullable_to_non_nullable
as String?,machineIds: null == machineIds ? _self._machineIds : machineIds // ignore: cast_nullable_to_non_nullable
as List<String>,severity: freezed == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as AlertSeverity?,
  ));
}


}


/// @nodoc
mixin _$ReportStat {

 String get label; String get value;
/// Create a copy of ReportStat
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReportStatCopyWith<ReportStat> get copyWith => _$ReportStatCopyWithImpl<ReportStat>(this as ReportStat, _$identity);

  /// Serializes this ReportStat to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReportStat;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportStat&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.value, _this.value) || other.value == _this.value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReportStat;
  return Object.hash(runtimeType,_this.label,_this.value);
}

@override
String toString() {
  final _this = this as ReportStat;
  return 'ReportStat(label: ${_this.label}, value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $ReportStatCopyWith<$Res>  {
  factory $ReportStatCopyWith(ReportStat value, $Res Function(ReportStat) _then) = _$ReportStatCopyWithImpl;
@useResult
$Res call({
 String label, String value
});




}
/// @nodoc
class _$ReportStatCopyWithImpl<$Res>
    implements $ReportStatCopyWith<$Res> {
  _$ReportStatCopyWithImpl(this._self, this._then);

  final ReportStat _self;
  final $Res Function(ReportStat) _then;

/// Create a copy of ReportStat
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? value = null,}) {
  return _then(ReportStat(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ReportStat].
extension ReportStatPatterns on ReportStat {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReportStat value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReportStat() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReportStat value)  $default,){
final _that = this;
switch (_that) {
case _ReportStat():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReportStat value)?  $default,){
final _that = this;
switch (_that) {
case _ReportStat() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  String value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReportStat() when $default != null:
return $default(_that.label,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  String value)  $default,) {final _that = this;
switch (_that) {
case _ReportStat():
return $default(_that.label,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  String value)?  $default,) {final _that = this;
switch (_that) {
case _ReportStat() when $default != null:
return $default(_that.label,_that.value);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReportStat implements ReportStat {
  const _ReportStat({required this.label, required this.value});
  factory _ReportStat.fromJson(Map<String, dynamic> json) => _$ReportStatFromJson(json);

@override final  String label;
@override final  String value;

/// Create a copy of ReportStat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReportStatCopyWith<_ReportStat> get copyWith => __$ReportStatCopyWithImpl<_ReportStat>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReportStatToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReportStat&&(identical(other.label, label) || other.label == label)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,label,value);
}

@override
String toString() {
    return 'ReportStat(label: $label, value: $value)';
}


}

/// @nodoc
abstract mixin class _$ReportStatCopyWith<$Res> implements $ReportStatCopyWith<$Res> {
  factory _$ReportStatCopyWith(_ReportStat value, $Res Function(_ReportStat) _then) = __$ReportStatCopyWithImpl;
@override @useResult
$Res call({
 String label, String value
});




}
/// @nodoc
class __$ReportStatCopyWithImpl<$Res>
    implements _$ReportStatCopyWith<$Res> {
  __$ReportStatCopyWithImpl(this._self, this._then);

  final _ReportStat _self;
  final $Res Function(_ReportStat) _then;

/// Create a copy of ReportStat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? value = null,}) {
  return _then(_ReportStat(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ReportBar {

 String get label; double get value;
/// Create a copy of ReportBar
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReportBarCopyWith<ReportBar> get copyWith => _$ReportBarCopyWithImpl<ReportBar>(this as ReportBar, _$identity);

  /// Serializes this ReportBar to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReportBar;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportBar&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.value, _this.value) || other.value == _this.value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReportBar;
  return Object.hash(runtimeType,_this.label,_this.value);
}

@override
String toString() {
  final _this = this as ReportBar;
  return 'ReportBar(label: ${_this.label}, value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $ReportBarCopyWith<$Res>  {
  factory $ReportBarCopyWith(ReportBar value, $Res Function(ReportBar) _then) = _$ReportBarCopyWithImpl;
@useResult
$Res call({
 String label, double value
});




}
/// @nodoc
class _$ReportBarCopyWithImpl<$Res>
    implements $ReportBarCopyWith<$Res> {
  _$ReportBarCopyWithImpl(this._self, this._then);

  final ReportBar _self;
  final $Res Function(ReportBar) _then;

/// Create a copy of ReportBar
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? value = null,}) {
  return _then(ReportBar(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ReportBar].
extension ReportBarPatterns on ReportBar {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReportBar value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReportBar() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReportBar value)  $default,){
final _that = this;
switch (_that) {
case _ReportBar():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReportBar value)?  $default,){
final _that = this;
switch (_that) {
case _ReportBar() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  double value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReportBar() when $default != null:
return $default(_that.label,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  double value)  $default,) {final _that = this;
switch (_that) {
case _ReportBar():
return $default(_that.label,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  double value)?  $default,) {final _that = this;
switch (_that) {
case _ReportBar() when $default != null:
return $default(_that.label,_that.value);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReportBar implements ReportBar {
  const _ReportBar({required this.label, required this.value});
  factory _ReportBar.fromJson(Map<String, dynamic> json) => _$ReportBarFromJson(json);

@override final  String label;
@override final  double value;

/// Create a copy of ReportBar
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReportBarCopyWith<_ReportBar> get copyWith => __$ReportBarCopyWithImpl<_ReportBar>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReportBarToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReportBar&&(identical(other.label, label) || other.label == label)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,label,value);
}

@override
String toString() {
    return 'ReportBar(label: $label, value: $value)';
}


}

/// @nodoc
abstract mixin class _$ReportBarCopyWith<$Res> implements $ReportBarCopyWith<$Res> {
  factory _$ReportBarCopyWith(_ReportBar value, $Res Function(_ReportBar) _then) = __$ReportBarCopyWithImpl;
@override @useResult
$Res call({
 String label, double value
});




}
/// @nodoc
class __$ReportBarCopyWithImpl<$Res>
    implements _$ReportBarCopyWith<$Res> {
  __$ReportBarCopyWithImpl(this._self, this._then);

  final _ReportBar _self;
  final $Res Function(_ReportBar) _then;

/// Create a copy of ReportBar
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? value = null,}) {
  return _then(_ReportBar(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$ReportResult {

 String get id; String get title; ReportRequest get request; DateTime get generatedAt; List<String> get filters; List<ReportStat> get summary; String get chartTitle; List<ReportBar> get chart; List<String> get columns; List<List<String>> get rows;
/// Create a copy of ReportResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReportResultCopyWith<ReportResult> get copyWith => _$ReportResultCopyWithImpl<ReportResult>(this as ReportResult, _$identity);

  /// Serializes this ReportResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReportResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportResult&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.request, _this.request) || other.request == _this.request)&&(identical(other.generatedAt, _this.generatedAt) || other.generatedAt == _this.generatedAt)&&const DeepCollectionEquality().equals(other.filters, _this.filters)&&const DeepCollectionEquality().equals(other.summary, _this.summary)&&(identical(other.chartTitle, _this.chartTitle) || other.chartTitle == _this.chartTitle)&&const DeepCollectionEquality().equals(other.chart, _this.chart)&&const DeepCollectionEquality().equals(other.columns, _this.columns)&&const DeepCollectionEquality().equals(other.rows, _this.rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReportResult;
  return Object.hash(runtimeType,_this.id,_this.title,_this.request,_this.generatedAt,const DeepCollectionEquality().hash(_this.filters),const DeepCollectionEquality().hash(_this.summary),_this.chartTitle,const DeepCollectionEquality().hash(_this.chart),const DeepCollectionEquality().hash(_this.columns),const DeepCollectionEquality().hash(_this.rows));
}

@override
String toString() {
  final _this = this as ReportResult;
  return 'ReportResult(id: ${_this.id}, title: ${_this.title}, request: ${_this.request}, generatedAt: ${_this.generatedAt}, filters: ${_this.filters}, summary: ${_this.summary}, chartTitle: ${_this.chartTitle}, chart: ${_this.chart}, columns: ${_this.columns}, rows: ${_this.rows})';
}


}

/// @nodoc
abstract mixin class $ReportResultCopyWith<$Res>  {
  factory $ReportResultCopyWith(ReportResult value, $Res Function(ReportResult) _then) = _$ReportResultCopyWithImpl;
@useResult
$Res call({
 String id, String title, ReportRequest request, DateTime generatedAt, List<String> filters, List<ReportStat> summary, String chartTitle, List<ReportBar> chart, List<String> columns, List<List<String>> rows
});


$ReportRequestCopyWith<$Res> get request;

}
/// @nodoc
class _$ReportResultCopyWithImpl<$Res>
    implements $ReportResultCopyWith<$Res> {
  _$ReportResultCopyWithImpl(this._self, this._then);

  final ReportResult _self;
  final $Res Function(ReportResult) _then;

/// Create a copy of ReportResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? request = null,Object? generatedAt = null,Object? filters = null,Object? summary = null,Object? chartTitle = null,Object? chart = null,Object? columns = null,Object? rows = null,}) {
  return _then(ReportResult(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,request: null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as ReportRequest,generatedAt: null == generatedAt ? _self.generatedAt : generatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,filters: null == filters ? _self.filters : filters // ignore: cast_nullable_to_non_nullable
as List<String>,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as List<ReportStat>,chartTitle: null == chartTitle ? _self.chartTitle : chartTitle // ignore: cast_nullable_to_non_nullable
as String,chart: null == chart ? _self.chart : chart // ignore: cast_nullable_to_non_nullable
as List<ReportBar>,columns: null == columns ? _self.columns : columns // ignore: cast_nullable_to_non_nullable
as List<String>,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<List<String>>,
  ));
}
/// Create a copy of ReportResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReportRequestCopyWith<$Res> get request {
  
  return $ReportRequestCopyWith<$Res>(_self.request, (value) {
    return _then(_self.copyWith(request: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReportResult].
extension ReportResultPatterns on ReportResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReportResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReportResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReportResult value)  $default,){
final _that = this;
switch (_that) {
case _ReportResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReportResult value)?  $default,){
final _that = this;
switch (_that) {
case _ReportResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  ReportRequest request,  DateTime generatedAt,  List<String> filters,  List<ReportStat> summary,  String chartTitle,  List<ReportBar> chart,  List<String> columns,  List<List<String>> rows)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReportResult() when $default != null:
return $default(_that.id,_that.title,_that.request,_that.generatedAt,_that.filters,_that.summary,_that.chartTitle,_that.chart,_that.columns,_that.rows);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  ReportRequest request,  DateTime generatedAt,  List<String> filters,  List<ReportStat> summary,  String chartTitle,  List<ReportBar> chart,  List<String> columns,  List<List<String>> rows)  $default,) {final _that = this;
switch (_that) {
case _ReportResult():
return $default(_that.id,_that.title,_that.request,_that.generatedAt,_that.filters,_that.summary,_that.chartTitle,_that.chart,_that.columns,_that.rows);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  ReportRequest request,  DateTime generatedAt,  List<String> filters,  List<ReportStat> summary,  String chartTitle,  List<ReportBar> chart,  List<String> columns,  List<List<String>> rows)?  $default,) {final _that = this;
switch (_that) {
case _ReportResult() when $default != null:
return $default(_that.id,_that.title,_that.request,_that.generatedAt,_that.filters,_that.summary,_that.chartTitle,_that.chart,_that.columns,_that.rows);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReportResult implements ReportResult {
  const _ReportResult({required this.id, required this.title, required this.request, required this.generatedAt,  List<String> filters = const <String>[],  List<ReportStat> summary = const <ReportStat>[], this.chartTitle = '',  List<ReportBar> chart = const <ReportBar>[],  List<String> columns = const <String>[],  List<List<String>> rows = const <List<String>>[]}): _filters = filters,_summary = summary,_chart = chart,_columns = columns,_rows = rows;
  factory _ReportResult.fromJson(Map<String, dynamic> json) => _$ReportResultFromJson(json);

@override final  String id;
@override final  String title;
@override final  ReportRequest request;
@override final  DateTime generatedAt;
 final  List<String> _filters;
@override@JsonKey() List<String> get filters {
  if (_filters is EqualUnmodifiableListView) return _filters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_filters);
}

 final  List<ReportStat> _summary;
@override@JsonKey() List<ReportStat> get summary {
  if (_summary is EqualUnmodifiableListView) return _summary;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_summary);
}

@override@JsonKey() final  String chartTitle;
 final  List<ReportBar> _chart;
@override@JsonKey() List<ReportBar> get chart {
  if (_chart is EqualUnmodifiableListView) return _chart;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chart);
}

 final  List<String> _columns;
@override@JsonKey() List<String> get columns {
  if (_columns is EqualUnmodifiableListView) return _columns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_columns);
}

 final  List<List<String>> _rows;
@override@JsonKey() List<List<String>> get rows {
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rows);
}


/// Create a copy of ReportResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReportResultCopyWith<_ReportResult> get copyWith => __$ReportResultCopyWithImpl<_ReportResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReportResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReportResult&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.request, request) || other.request == request)&&(identical(other.generatedAt, generatedAt) || other.generatedAt == generatedAt)&&const DeepCollectionEquality().equals(other.filters, _filters)&&const DeepCollectionEquality().equals(other.summary, _summary)&&(identical(other.chartTitle, chartTitle) || other.chartTitle == chartTitle)&&const DeepCollectionEquality().equals(other.chart, _chart)&&const DeepCollectionEquality().equals(other.columns, _columns)&&const DeepCollectionEquality().equals(other.rows, _rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,request,generatedAt,const DeepCollectionEquality().hash(_filters),const DeepCollectionEquality().hash(_summary),chartTitle,const DeepCollectionEquality().hash(_chart),const DeepCollectionEquality().hash(_columns),const DeepCollectionEquality().hash(_rows));
}

@override
String toString() {
    return 'ReportResult(id: $id, title: $title, request: $request, generatedAt: $generatedAt, filters: $filters, summary: $summary, chartTitle: $chartTitle, chart: $chart, columns: $columns, rows: $rows)';
}


}

/// @nodoc
abstract mixin class _$ReportResultCopyWith<$Res> implements $ReportResultCopyWith<$Res> {
  factory _$ReportResultCopyWith(_ReportResult value, $Res Function(_ReportResult) _then) = __$ReportResultCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, ReportRequest request, DateTime generatedAt, List<String> filters, List<ReportStat> summary, String chartTitle, List<ReportBar> chart, List<String> columns, List<List<String>> rows
});


@override $ReportRequestCopyWith<$Res> get request;

}
/// @nodoc
class __$ReportResultCopyWithImpl<$Res>
    implements _$ReportResultCopyWith<$Res> {
  __$ReportResultCopyWithImpl(this._self, this._then);

  final _ReportResult _self;
  final $Res Function(_ReportResult) _then;

/// Create a copy of ReportResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? request = null,Object? generatedAt = null,Object? filters = null,Object? summary = null,Object? chartTitle = null,Object? chart = null,Object? columns = null,Object? rows = null,}) {
  return _then(_ReportResult(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,request: null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as ReportRequest,generatedAt: null == generatedAt ? _self.generatedAt : generatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,filters: null == filters ? _self._filters : filters // ignore: cast_nullable_to_non_nullable
as List<String>,summary: null == summary ? _self._summary : summary // ignore: cast_nullable_to_non_nullable
as List<ReportStat>,chartTitle: null == chartTitle ? _self.chartTitle : chartTitle // ignore: cast_nullable_to_non_nullable
as String,chart: null == chart ? _self._chart : chart // ignore: cast_nullable_to_non_nullable
as List<ReportBar>,columns: null == columns ? _self._columns : columns // ignore: cast_nullable_to_non_nullable
as List<String>,rows: null == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<List<String>>,
  ));
}

/// Create a copy of ReportResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReportRequestCopyWith<$Res> get request {
  
  return $ReportRequestCopyWith<$Res>(_self.request, (value) {
    return _then(_self.copyWith(request: value));
  });
}
}

// dart format on
