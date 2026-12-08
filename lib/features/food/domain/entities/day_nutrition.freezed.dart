// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'day_nutrition.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DayNutrition {

 NutritionAmounts get eaten; NutritionAmounts get goal;
/// Create a copy of DayNutrition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DayNutritionCopyWith<DayNutrition> get copyWith => _$DayNutritionCopyWithImpl<DayNutrition>(this as DayNutrition, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DayNutrition;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DayNutrition&&(identical(other.eaten, _this.eaten) || other.eaten == _this.eaten)&&(identical(other.goal, _this.goal) || other.goal == _this.goal));
}


@override
int get hashCode {
  final _this = this as DayNutrition;
  return Object.hash(runtimeType,_this.eaten,_this.goal);
}

@override
String toString() {
  final _this = this as DayNutrition;
  return 'DayNutrition(eaten: ${_this.eaten}, goal: ${_this.goal})';
}


}

/// @nodoc
abstract mixin class $DayNutritionCopyWith<$Res>  {
  factory $DayNutritionCopyWith(DayNutrition value, $Res Function(DayNutrition) _then) = _$DayNutritionCopyWithImpl;
@useResult
$Res call({
 NutritionAmounts eaten, NutritionAmounts goal
});


$NutritionAmountsCopyWith<$Res> get eaten;$NutritionAmountsCopyWith<$Res> get goal;

}
/// @nodoc
class _$DayNutritionCopyWithImpl<$Res>
    implements $DayNutritionCopyWith<$Res> {
  _$DayNutritionCopyWithImpl(this._self, this._then);

  final DayNutrition _self;
  final $Res Function(DayNutrition) _then;

/// Create a copy of DayNutrition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eaten = null,Object? goal = null,}) {
  return _then(DayNutrition(
eaten: null == eaten ? _self.eaten : eaten // ignore: cast_nullable_to_non_nullable
as NutritionAmounts,goal: null == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as NutritionAmounts,
  ));
}
/// Create a copy of DayNutrition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NutritionAmountsCopyWith<$Res> get eaten {
  
  return $NutritionAmountsCopyWith<$Res>(_self.eaten, (value) {
    return _then(_self.copyWith(eaten: value));
  });
}/// Create a copy of DayNutrition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NutritionAmountsCopyWith<$Res> get goal {
  
  return $NutritionAmountsCopyWith<$Res>(_self.goal, (value) {
    return _then(_self.copyWith(goal: value));
  });
}
}


/// Adds pattern-matching-related methods to [DayNutrition].
extension DayNutritionPatterns on DayNutrition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DayNutrition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DayNutrition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DayNutrition value)  $default,){
final _that = this;
switch (_that) {
case _DayNutrition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DayNutrition value)?  $default,){
final _that = this;
switch (_that) {
case _DayNutrition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NutritionAmounts eaten,  NutritionAmounts goal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DayNutrition() when $default != null:
return $default(_that.eaten,_that.goal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NutritionAmounts eaten,  NutritionAmounts goal)  $default,) {final _that = this;
switch (_that) {
case _DayNutrition():
return $default(_that.eaten,_that.goal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NutritionAmounts eaten,  NutritionAmounts goal)?  $default,) {final _that = this;
switch (_that) {
case _DayNutrition() when $default != null:
return $default(_that.eaten,_that.goal);case _:
  return null;

}
}

}

/// @nodoc


class _DayNutrition extends DayNutrition {
  const _DayNutrition({required this.eaten, required this.goal}): super._();
  

@override final  NutritionAmounts eaten;
@override final  NutritionAmounts goal;

/// Create a copy of DayNutrition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DayNutritionCopyWith<_DayNutrition> get copyWith => __$DayNutritionCopyWithImpl<_DayNutrition>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DayNutrition&&(identical(other.eaten, eaten) || other.eaten == eaten)&&(identical(other.goal, goal) || other.goal == goal));
}


@override
int get hashCode {
    return Object.hash(runtimeType,eaten,goal);
}

@override
String toString() {
    return 'DayNutrition(eaten: $eaten, goal: $goal)';
}


}

/// @nodoc
abstract mixin class _$DayNutritionCopyWith<$Res> implements $DayNutritionCopyWith<$Res> {
  factory _$DayNutritionCopyWith(_DayNutrition value, $Res Function(_DayNutrition) _then) = __$DayNutritionCopyWithImpl;
@override @useResult
$Res call({
 NutritionAmounts eaten, NutritionAmounts goal
});


@override $NutritionAmountsCopyWith<$Res> get eaten;@override $NutritionAmountsCopyWith<$Res> get goal;

}
/// @nodoc
class __$DayNutritionCopyWithImpl<$Res>
    implements _$DayNutritionCopyWith<$Res> {
  __$DayNutritionCopyWithImpl(this._self, this._then);

  final _DayNutrition _self;
  final $Res Function(_DayNutrition) _then;

/// Create a copy of DayNutrition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eaten = null,Object? goal = null,}) {
  return _then(_DayNutrition(
eaten: null == eaten ? _self.eaten : eaten // ignore: cast_nullable_to_non_nullable
as NutritionAmounts,goal: null == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as NutritionAmounts,
  ));
}

/// Create a copy of DayNutrition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NutritionAmountsCopyWith<$Res> get eaten {
  
  return $NutritionAmountsCopyWith<$Res>(_self.eaten, (value) {
    return _then(_self.copyWith(eaten: value));
  });
}/// Create a copy of DayNutrition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NutritionAmountsCopyWith<$Res> get goal {
  
  return $NutritionAmountsCopyWith<$Res>(_self.goal, (value) {
    return _then(_self.copyWith(goal: value));
  });
}
}

// dart format on
