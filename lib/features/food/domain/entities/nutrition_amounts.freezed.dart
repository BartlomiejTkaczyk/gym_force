// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'nutrition_amounts.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NutritionAmounts {

 int get caloriesKcal; int get proteinGrams; int get carbsGrams; int get fatGrams;
/// Create a copy of NutritionAmounts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NutritionAmountsCopyWith<NutritionAmounts> get copyWith => _$NutritionAmountsCopyWithImpl<NutritionAmounts>(this as NutritionAmounts, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NutritionAmounts;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NutritionAmounts&&(identical(other.caloriesKcal, _this.caloriesKcal) || other.caloriesKcal == _this.caloriesKcal)&&(identical(other.proteinGrams, _this.proteinGrams) || other.proteinGrams == _this.proteinGrams)&&(identical(other.carbsGrams, _this.carbsGrams) || other.carbsGrams == _this.carbsGrams)&&(identical(other.fatGrams, _this.fatGrams) || other.fatGrams == _this.fatGrams));
}


@override
int get hashCode {
  final _this = this as NutritionAmounts;
  return Object.hash(runtimeType,_this.caloriesKcal,_this.proteinGrams,_this.carbsGrams,_this.fatGrams);
}

@override
String toString() {
  final _this = this as NutritionAmounts;
  return 'NutritionAmounts(caloriesKcal: ${_this.caloriesKcal}, proteinGrams: ${_this.proteinGrams}, carbsGrams: ${_this.carbsGrams}, fatGrams: ${_this.fatGrams})';
}


}

/// @nodoc
abstract mixin class $NutritionAmountsCopyWith<$Res>  {
  factory $NutritionAmountsCopyWith(NutritionAmounts value, $Res Function(NutritionAmounts) _then) = _$NutritionAmountsCopyWithImpl;
@useResult
$Res call({
 int caloriesKcal, int proteinGrams, int carbsGrams, int fatGrams
});




}
/// @nodoc
class _$NutritionAmountsCopyWithImpl<$Res>
    implements $NutritionAmountsCopyWith<$Res> {
  _$NutritionAmountsCopyWithImpl(this._self, this._then);

  final NutritionAmounts _self;
  final $Res Function(NutritionAmounts) _then;

/// Create a copy of NutritionAmounts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? caloriesKcal = null,Object? proteinGrams = null,Object? carbsGrams = null,Object? fatGrams = null,}) {
  return _then(NutritionAmounts(
caloriesKcal: null == caloriesKcal ? _self.caloriesKcal : caloriesKcal // ignore: cast_nullable_to_non_nullable
as int,proteinGrams: null == proteinGrams ? _self.proteinGrams : proteinGrams // ignore: cast_nullable_to_non_nullable
as int,carbsGrams: null == carbsGrams ? _self.carbsGrams : carbsGrams // ignore: cast_nullable_to_non_nullable
as int,fatGrams: null == fatGrams ? _self.fatGrams : fatGrams // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [NutritionAmounts].
extension NutritionAmountsPatterns on NutritionAmounts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NutritionAmounts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NutritionAmounts() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NutritionAmounts value)  $default,){
final _that = this;
switch (_that) {
case _NutritionAmounts():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NutritionAmounts value)?  $default,){
final _that = this;
switch (_that) {
case _NutritionAmounts() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int caloriesKcal,  int proteinGrams,  int carbsGrams,  int fatGrams)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NutritionAmounts() when $default != null:
return $default(_that.caloriesKcal,_that.proteinGrams,_that.carbsGrams,_that.fatGrams);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int caloriesKcal,  int proteinGrams,  int carbsGrams,  int fatGrams)  $default,) {final _that = this;
switch (_that) {
case _NutritionAmounts():
return $default(_that.caloriesKcal,_that.proteinGrams,_that.carbsGrams,_that.fatGrams);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int caloriesKcal,  int proteinGrams,  int carbsGrams,  int fatGrams)?  $default,) {final _that = this;
switch (_that) {
case _NutritionAmounts() when $default != null:
return $default(_that.caloriesKcal,_that.proteinGrams,_that.carbsGrams,_that.fatGrams);case _:
  return null;

}
}

}

/// @nodoc


class _NutritionAmounts implements NutritionAmounts {
  const _NutritionAmounts({required this.caloriesKcal, required this.proteinGrams, required this.carbsGrams, required this.fatGrams});
  

@override final  int caloriesKcal;
@override final  int proteinGrams;
@override final  int carbsGrams;
@override final  int fatGrams;

/// Create a copy of NutritionAmounts
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NutritionAmountsCopyWith<_NutritionAmounts> get copyWith => __$NutritionAmountsCopyWithImpl<_NutritionAmounts>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NutritionAmounts&&(identical(other.caloriesKcal, caloriesKcal) || other.caloriesKcal == caloriesKcal)&&(identical(other.proteinGrams, proteinGrams) || other.proteinGrams == proteinGrams)&&(identical(other.carbsGrams, carbsGrams) || other.carbsGrams == carbsGrams)&&(identical(other.fatGrams, fatGrams) || other.fatGrams == fatGrams));
}


@override
int get hashCode {
    return Object.hash(runtimeType,caloriesKcal,proteinGrams,carbsGrams,fatGrams);
}

@override
String toString() {
    return 'NutritionAmounts(caloriesKcal: $caloriesKcal, proteinGrams: $proteinGrams, carbsGrams: $carbsGrams, fatGrams: $fatGrams)';
}


}

/// @nodoc
abstract mixin class _$NutritionAmountsCopyWith<$Res> implements $NutritionAmountsCopyWith<$Res> {
  factory _$NutritionAmountsCopyWith(_NutritionAmounts value, $Res Function(_NutritionAmounts) _then) = __$NutritionAmountsCopyWithImpl;
@override @useResult
$Res call({
 int caloriesKcal, int proteinGrams, int carbsGrams, int fatGrams
});




}
/// @nodoc
class __$NutritionAmountsCopyWithImpl<$Res>
    implements _$NutritionAmountsCopyWith<$Res> {
  __$NutritionAmountsCopyWithImpl(this._self, this._then);

  final _NutritionAmounts _self;
  final $Res Function(_NutritionAmounts) _then;

/// Create a copy of NutritionAmounts
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? caloriesKcal = null,Object? proteinGrams = null,Object? carbsGrams = null,Object? fatGrams = null,}) {
  return _then(_NutritionAmounts(
caloriesKcal: null == caloriesKcal ? _self.caloriesKcal : caloriesKcal // ignore: cast_nullable_to_non_nullable
as int,proteinGrams: null == proteinGrams ? _self.proteinGrams : proteinGrams // ignore: cast_nullable_to_non_nullable
as int,carbsGrams: null == carbsGrams ? _self.carbsGrams : carbsGrams // ignore: cast_nullable_to_non_nullable
as int,fatGrams: null == fatGrams ? _self.fatGrams : fatGrams // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
