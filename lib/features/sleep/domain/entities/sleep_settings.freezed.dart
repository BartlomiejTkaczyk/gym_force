// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sleep_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SleepSettings {

 int get goalMinutes; int get fallAsleepMinutes;
/// Create a copy of SleepSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SleepSettingsCopyWith<SleepSettings> get copyWith => _$SleepSettingsCopyWithImpl<SleepSettings>(this as SleepSettings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SleepSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SleepSettings&&(identical(other.goalMinutes, _this.goalMinutes) || other.goalMinutes == _this.goalMinutes)&&(identical(other.fallAsleepMinutes, _this.fallAsleepMinutes) || other.fallAsleepMinutes == _this.fallAsleepMinutes));
}


@override
int get hashCode {
  final _this = this as SleepSettings;
  return Object.hash(runtimeType,_this.goalMinutes,_this.fallAsleepMinutes);
}

@override
String toString() {
  final _this = this as SleepSettings;
  return 'SleepSettings(goalMinutes: ${_this.goalMinutes}, fallAsleepMinutes: ${_this.fallAsleepMinutes})';
}


}

/// @nodoc
abstract mixin class $SleepSettingsCopyWith<$Res>  {
  factory $SleepSettingsCopyWith(SleepSettings value, $Res Function(SleepSettings) _then) = _$SleepSettingsCopyWithImpl;
@useResult
$Res call({
 int goalMinutes, int fallAsleepMinutes
});




}
/// @nodoc
class _$SleepSettingsCopyWithImpl<$Res>
    implements $SleepSettingsCopyWith<$Res> {
  _$SleepSettingsCopyWithImpl(this._self, this._then);

  final SleepSettings _self;
  final $Res Function(SleepSettings) _then;

/// Create a copy of SleepSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? goalMinutes = null,Object? fallAsleepMinutes = null,}) {
  return _then(SleepSettings(
goalMinutes: null == goalMinutes ? _self.goalMinutes : goalMinutes // ignore: cast_nullable_to_non_nullable
as int,fallAsleepMinutes: null == fallAsleepMinutes ? _self.fallAsleepMinutes : fallAsleepMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SleepSettings].
extension SleepSettingsPatterns on SleepSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SleepSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SleepSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SleepSettings value)  $default,){
final _that = this;
switch (_that) {
case _SleepSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SleepSettings value)?  $default,){
final _that = this;
switch (_that) {
case _SleepSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int goalMinutes,  int fallAsleepMinutes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SleepSettings() when $default != null:
return $default(_that.goalMinutes,_that.fallAsleepMinutes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int goalMinutes,  int fallAsleepMinutes)  $default,) {final _that = this;
switch (_that) {
case _SleepSettings():
return $default(_that.goalMinutes,_that.fallAsleepMinutes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int goalMinutes,  int fallAsleepMinutes)?  $default,) {final _that = this;
switch (_that) {
case _SleepSettings() when $default != null:
return $default(_that.goalMinutes,_that.fallAsleepMinutes);case _:
  return null;

}
}

}

/// @nodoc


class _SleepSettings extends SleepSettings {
  const _SleepSettings({required this.goalMinutes, required this.fallAsleepMinutes}): super._();
  

@override final  int goalMinutes;
@override final  int fallAsleepMinutes;

/// Create a copy of SleepSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SleepSettingsCopyWith<_SleepSettings> get copyWith => __$SleepSettingsCopyWithImpl<_SleepSettings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SleepSettings&&(identical(other.goalMinutes, goalMinutes) || other.goalMinutes == goalMinutes)&&(identical(other.fallAsleepMinutes, fallAsleepMinutes) || other.fallAsleepMinutes == fallAsleepMinutes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,goalMinutes,fallAsleepMinutes);
}

@override
String toString() {
    return 'SleepSettings(goalMinutes: $goalMinutes, fallAsleepMinutes: $fallAsleepMinutes)';
}


}

/// @nodoc
abstract mixin class _$SleepSettingsCopyWith<$Res> implements $SleepSettingsCopyWith<$Res> {
  factory _$SleepSettingsCopyWith(_SleepSettings value, $Res Function(_SleepSettings) _then) = __$SleepSettingsCopyWithImpl;
@override @useResult
$Res call({
 int goalMinutes, int fallAsleepMinutes
});




}
/// @nodoc
class __$SleepSettingsCopyWithImpl<$Res>
    implements _$SleepSettingsCopyWith<$Res> {
  __$SleepSettingsCopyWithImpl(this._self, this._then);

  final _SleepSettings _self;
  final $Res Function(_SleepSettings) _then;

/// Create a copy of SleepSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? goalMinutes = null,Object? fallAsleepMinutes = null,}) {
  return _then(_SleepSettings(
goalMinutes: null == goalMinutes ? _self.goalMinutes : goalMinutes // ignore: cast_nullable_to_non_nullable
as int,fallAsleepMinutes: null == fallAsleepMinutes ? _self.fallAsleepMinutes : fallAsleepMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
