// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'weight_measurement.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WeightMeasurement {

 DateTime get date; int get grams;
/// Create a copy of WeightMeasurement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeightMeasurementCopyWith<WeightMeasurement> get copyWith => _$WeightMeasurementCopyWithImpl<WeightMeasurement>(this as WeightMeasurement, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WeightMeasurement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeightMeasurement&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.grams, _this.grams) || other.grams == _this.grams));
}


@override
int get hashCode {
  final _this = this as WeightMeasurement;
  return Object.hash(runtimeType,_this.date,_this.grams);
}

@override
String toString() {
  final _this = this as WeightMeasurement;
  return 'WeightMeasurement(date: ${_this.date}, grams: ${_this.grams})';
}


}

/// @nodoc
abstract mixin class $WeightMeasurementCopyWith<$Res>  {
  factory $WeightMeasurementCopyWith(WeightMeasurement value, $Res Function(WeightMeasurement) _then) = _$WeightMeasurementCopyWithImpl;
@useResult
$Res call({
 DateTime date, int grams
});




}
/// @nodoc
class _$WeightMeasurementCopyWithImpl<$Res>
    implements $WeightMeasurementCopyWith<$Res> {
  _$WeightMeasurementCopyWithImpl(this._self, this._then);

  final WeightMeasurement _self;
  final $Res Function(WeightMeasurement) _then;

/// Create a copy of WeightMeasurement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? grams = null,}) {
  return _then(WeightMeasurement(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,grams: null == grams ? _self.grams : grams // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [WeightMeasurement].
extension WeightMeasurementPatterns on WeightMeasurement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeightMeasurement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeightMeasurement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeightMeasurement value)  $default,){
final _that = this;
switch (_that) {
case _WeightMeasurement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeightMeasurement value)?  $default,){
final _that = this;
switch (_that) {
case _WeightMeasurement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  int grams)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeightMeasurement() when $default != null:
return $default(_that.date,_that.grams);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  int grams)  $default,) {final _that = this;
switch (_that) {
case _WeightMeasurement():
return $default(_that.date,_that.grams);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  int grams)?  $default,) {final _that = this;
switch (_that) {
case _WeightMeasurement() when $default != null:
return $default(_that.date,_that.grams);case _:
  return null;

}
}

}

/// @nodoc


class _WeightMeasurement extends WeightMeasurement {
  const _WeightMeasurement({required this.date, required this.grams}): super._();
  

@override final  DateTime date;
@override final  int grams;

/// Create a copy of WeightMeasurement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeightMeasurementCopyWith<_WeightMeasurement> get copyWith => __$WeightMeasurementCopyWithImpl<_WeightMeasurement>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeightMeasurement&&(identical(other.date, date) || other.date == date)&&(identical(other.grams, grams) || other.grams == grams));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date,grams);
}

@override
String toString() {
    return 'WeightMeasurement(date: $date, grams: $grams)';
}


}

/// @nodoc
abstract mixin class _$WeightMeasurementCopyWith<$Res> implements $WeightMeasurementCopyWith<$Res> {
  factory _$WeightMeasurementCopyWith(_WeightMeasurement value, $Res Function(_WeightMeasurement) _then) = __$WeightMeasurementCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, int grams
});




}
/// @nodoc
class __$WeightMeasurementCopyWithImpl<$Res>
    implements _$WeightMeasurementCopyWith<$Res> {
  __$WeightMeasurementCopyWithImpl(this._self, this._then);

  final _WeightMeasurement _self;
  final $Res Function(_WeightMeasurement) _then;

/// Create a copy of WeightMeasurement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? grams = null,}) {
  return _then(_WeightMeasurement(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,grams: null == grams ? _self.grams : grams // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
