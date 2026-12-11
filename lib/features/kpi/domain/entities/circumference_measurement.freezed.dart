// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'circumference_measurement.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CircumferenceMeasurement {

 DateTime get date; BodyPart get part; int get mm;
/// Create a copy of CircumferenceMeasurement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CircumferenceMeasurementCopyWith<CircumferenceMeasurement> get copyWith => _$CircumferenceMeasurementCopyWithImpl<CircumferenceMeasurement>(this as CircumferenceMeasurement, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CircumferenceMeasurement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CircumferenceMeasurement&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.part, _this.part) || other.part == _this.part)&&(identical(other.mm, _this.mm) || other.mm == _this.mm));
}


@override
int get hashCode {
  final _this = this as CircumferenceMeasurement;
  return Object.hash(runtimeType,_this.date,_this.part,_this.mm);
}

@override
String toString() {
  final _this = this as CircumferenceMeasurement;
  return 'CircumferenceMeasurement(date: ${_this.date}, part: ${_this.part}, mm: ${_this.mm})';
}


}

/// @nodoc
abstract mixin class $CircumferenceMeasurementCopyWith<$Res>  {
  factory $CircumferenceMeasurementCopyWith(CircumferenceMeasurement value, $Res Function(CircumferenceMeasurement) _then) = _$CircumferenceMeasurementCopyWithImpl;
@useResult
$Res call({
 DateTime date, BodyPart part, int mm
});




}
/// @nodoc
class _$CircumferenceMeasurementCopyWithImpl<$Res>
    implements $CircumferenceMeasurementCopyWith<$Res> {
  _$CircumferenceMeasurementCopyWithImpl(this._self, this._then);

  final CircumferenceMeasurement _self;
  final $Res Function(CircumferenceMeasurement) _then;

/// Create a copy of CircumferenceMeasurement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? part = null,Object? mm = null,}) {
  return _then(CircumferenceMeasurement(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,part: null == part ? _self.part : part // ignore: cast_nullable_to_non_nullable
as BodyPart,mm: null == mm ? _self.mm : mm // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CircumferenceMeasurement].
extension CircumferenceMeasurementPatterns on CircumferenceMeasurement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CircumferenceMeasurement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CircumferenceMeasurement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CircumferenceMeasurement value)  $default,){
final _that = this;
switch (_that) {
case _CircumferenceMeasurement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CircumferenceMeasurement value)?  $default,){
final _that = this;
switch (_that) {
case _CircumferenceMeasurement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  BodyPart part,  int mm)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CircumferenceMeasurement() when $default != null:
return $default(_that.date,_that.part,_that.mm);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  BodyPart part,  int mm)  $default,) {final _that = this;
switch (_that) {
case _CircumferenceMeasurement():
return $default(_that.date,_that.part,_that.mm);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  BodyPart part,  int mm)?  $default,) {final _that = this;
switch (_that) {
case _CircumferenceMeasurement() when $default != null:
return $default(_that.date,_that.part,_that.mm);case _:
  return null;

}
}

}

/// @nodoc


class _CircumferenceMeasurement extends CircumferenceMeasurement {
  const _CircumferenceMeasurement({required this.date, required this.part, required this.mm}): super._();
  

@override final  DateTime date;
@override final  BodyPart part;
@override final  int mm;

/// Create a copy of CircumferenceMeasurement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CircumferenceMeasurementCopyWith<_CircumferenceMeasurement> get copyWith => __$CircumferenceMeasurementCopyWithImpl<_CircumferenceMeasurement>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CircumferenceMeasurement&&(identical(other.date, date) || other.date == date)&&(identical(other.part, part) || other.part == part)&&(identical(other.mm, mm) || other.mm == mm));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date,part,mm);
}

@override
String toString() {
    return 'CircumferenceMeasurement(date: $date, part: $part, mm: $mm)';
}


}

/// @nodoc
abstract mixin class _$CircumferenceMeasurementCopyWith<$Res> implements $CircumferenceMeasurementCopyWith<$Res> {
  factory _$CircumferenceMeasurementCopyWith(_CircumferenceMeasurement value, $Res Function(_CircumferenceMeasurement) _then) = __$CircumferenceMeasurementCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, BodyPart part, int mm
});




}
/// @nodoc
class __$CircumferenceMeasurementCopyWithImpl<$Res>
    implements _$CircumferenceMeasurementCopyWith<$Res> {
  __$CircumferenceMeasurementCopyWithImpl(this._self, this._then);

  final _CircumferenceMeasurement _self;
  final $Res Function(_CircumferenceMeasurement) _then;

/// Create a copy of CircumferenceMeasurement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? part = null,Object? mm = null,}) {
  return _then(_CircumferenceMeasurement(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,part: null == part ? _self.part : part // ignore: cast_nullable_to_non_nullable
as BodyPart,mm: null == mm ? _self.mm : mm // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
