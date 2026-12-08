// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'day_water.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DayWater {

 int get drunkMl; int get goalGlasses; int get glassMl;
/// Create a copy of DayWater
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DayWaterCopyWith<DayWater> get copyWith => _$DayWaterCopyWithImpl<DayWater>(this as DayWater, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DayWater;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DayWater&&(identical(other.drunkMl, _this.drunkMl) || other.drunkMl == _this.drunkMl)&&(identical(other.goalGlasses, _this.goalGlasses) || other.goalGlasses == _this.goalGlasses)&&(identical(other.glassMl, _this.glassMl) || other.glassMl == _this.glassMl));
}


@override
int get hashCode {
  final _this = this as DayWater;
  return Object.hash(runtimeType,_this.drunkMl,_this.goalGlasses,_this.glassMl);
}

@override
String toString() {
  final _this = this as DayWater;
  return 'DayWater(drunkMl: ${_this.drunkMl}, goalGlasses: ${_this.goalGlasses}, glassMl: ${_this.glassMl})';
}


}

/// @nodoc
abstract mixin class $DayWaterCopyWith<$Res>  {
  factory $DayWaterCopyWith(DayWater value, $Res Function(DayWater) _then) = _$DayWaterCopyWithImpl;
@useResult
$Res call({
 int drunkMl, int goalGlasses, int glassMl
});




}
/// @nodoc
class _$DayWaterCopyWithImpl<$Res>
    implements $DayWaterCopyWith<$Res> {
  _$DayWaterCopyWithImpl(this._self, this._then);

  final DayWater _self;
  final $Res Function(DayWater) _then;

/// Create a copy of DayWater
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? drunkMl = null,Object? goalGlasses = null,Object? glassMl = null,}) {
  return _then(DayWater(
drunkMl: null == drunkMl ? _self.drunkMl : drunkMl // ignore: cast_nullable_to_non_nullable
as int,goalGlasses: null == goalGlasses ? _self.goalGlasses : goalGlasses // ignore: cast_nullable_to_non_nullable
as int,glassMl: null == glassMl ? _self.glassMl : glassMl // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DayWater].
extension DayWaterPatterns on DayWater {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DayWater value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DayWater() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DayWater value)  $default,){
final _that = this;
switch (_that) {
case _DayWater():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DayWater value)?  $default,){
final _that = this;
switch (_that) {
case _DayWater() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int drunkMl,  int goalGlasses,  int glassMl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DayWater() when $default != null:
return $default(_that.drunkMl,_that.goalGlasses,_that.glassMl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int drunkMl,  int goalGlasses,  int glassMl)  $default,) {final _that = this;
switch (_that) {
case _DayWater():
return $default(_that.drunkMl,_that.goalGlasses,_that.glassMl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int drunkMl,  int goalGlasses,  int glassMl)?  $default,) {final _that = this;
switch (_that) {
case _DayWater() when $default != null:
return $default(_that.drunkMl,_that.goalGlasses,_that.glassMl);case _:
  return null;

}
}

}

/// @nodoc


class _DayWater extends DayWater {
  const _DayWater({required this.drunkMl, required this.goalGlasses, required this.glassMl}): super._();
  

@override final  int drunkMl;
@override final  int goalGlasses;
@override final  int glassMl;

/// Create a copy of DayWater
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DayWaterCopyWith<_DayWater> get copyWith => __$DayWaterCopyWithImpl<_DayWater>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DayWater&&(identical(other.drunkMl, drunkMl) || other.drunkMl == drunkMl)&&(identical(other.goalGlasses, goalGlasses) || other.goalGlasses == goalGlasses)&&(identical(other.glassMl, glassMl) || other.glassMl == glassMl));
}


@override
int get hashCode {
    return Object.hash(runtimeType,drunkMl,goalGlasses,glassMl);
}

@override
String toString() {
    return 'DayWater(drunkMl: $drunkMl, goalGlasses: $goalGlasses, glassMl: $glassMl)';
}


}

/// @nodoc
abstract mixin class _$DayWaterCopyWith<$Res> implements $DayWaterCopyWith<$Res> {
  factory _$DayWaterCopyWith(_DayWater value, $Res Function(_DayWater) _then) = __$DayWaterCopyWithImpl;
@override @useResult
$Res call({
 int drunkMl, int goalGlasses, int glassMl
});




}
/// @nodoc
class __$DayWaterCopyWithImpl<$Res>
    implements _$DayWaterCopyWith<$Res> {
  __$DayWaterCopyWithImpl(this._self, this._then);

  final _DayWater _self;
  final $Res Function(_DayWater) _then;

/// Create a copy of DayWater
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? drunkMl = null,Object? goalGlasses = null,Object? glassMl = null,}) {
  return _then(_DayWater(
drunkMl: null == drunkMl ? _self.drunkMl : drunkMl // ignore: cast_nullable_to_non_nullable
as int,goalGlasses: null == goalGlasses ? _self.goalGlasses : goalGlasses // ignore: cast_nullable_to_non_nullable
as int,glassMl: null == glassMl ? _self.glassMl : glassMl // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
