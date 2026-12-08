// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'food_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FoodSettings {

 int get caloriesKcal; int get proteinGrams; int get carbsGrams; int get fatGrams; int get waterGlasses; int get glassMl;
/// Create a copy of FoodSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodSettingsCopyWith<FoodSettings> get copyWith => _$FoodSettingsCopyWithImpl<FoodSettings>(this as FoodSettings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as FoodSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodSettings&&(identical(other.caloriesKcal, _this.caloriesKcal) || other.caloriesKcal == _this.caloriesKcal)&&(identical(other.proteinGrams, _this.proteinGrams) || other.proteinGrams == _this.proteinGrams)&&(identical(other.carbsGrams, _this.carbsGrams) || other.carbsGrams == _this.carbsGrams)&&(identical(other.fatGrams, _this.fatGrams) || other.fatGrams == _this.fatGrams)&&(identical(other.waterGlasses, _this.waterGlasses) || other.waterGlasses == _this.waterGlasses)&&(identical(other.glassMl, _this.glassMl) || other.glassMl == _this.glassMl));
}


@override
int get hashCode {
  final _this = this as FoodSettings;
  return Object.hash(runtimeType,_this.caloriesKcal,_this.proteinGrams,_this.carbsGrams,_this.fatGrams,_this.waterGlasses,_this.glassMl);
}

@override
String toString() {
  final _this = this as FoodSettings;
  return 'FoodSettings(caloriesKcal: ${_this.caloriesKcal}, proteinGrams: ${_this.proteinGrams}, carbsGrams: ${_this.carbsGrams}, fatGrams: ${_this.fatGrams}, waterGlasses: ${_this.waterGlasses}, glassMl: ${_this.glassMl})';
}


}

/// @nodoc
abstract mixin class $FoodSettingsCopyWith<$Res>  {
  factory $FoodSettingsCopyWith(FoodSettings value, $Res Function(FoodSettings) _then) = _$FoodSettingsCopyWithImpl;
@useResult
$Res call({
 int caloriesKcal, int proteinGrams, int carbsGrams, int fatGrams, int waterGlasses, int glassMl
});




}
/// @nodoc
class _$FoodSettingsCopyWithImpl<$Res>
    implements $FoodSettingsCopyWith<$Res> {
  _$FoodSettingsCopyWithImpl(this._self, this._then);

  final FoodSettings _self;
  final $Res Function(FoodSettings) _then;

/// Create a copy of FoodSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? caloriesKcal = null,Object? proteinGrams = null,Object? carbsGrams = null,Object? fatGrams = null,Object? waterGlasses = null,Object? glassMl = null,}) {
  return _then(FoodSettings(
caloriesKcal: null == caloriesKcal ? _self.caloriesKcal : caloriesKcal // ignore: cast_nullable_to_non_nullable
as int,proteinGrams: null == proteinGrams ? _self.proteinGrams : proteinGrams // ignore: cast_nullable_to_non_nullable
as int,carbsGrams: null == carbsGrams ? _self.carbsGrams : carbsGrams // ignore: cast_nullable_to_non_nullable
as int,fatGrams: null == fatGrams ? _self.fatGrams : fatGrams // ignore: cast_nullable_to_non_nullable
as int,waterGlasses: null == waterGlasses ? _self.waterGlasses : waterGlasses // ignore: cast_nullable_to_non_nullable
as int,glassMl: null == glassMl ? _self.glassMl : glassMl // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [FoodSettings].
extension FoodSettingsPatterns on FoodSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodSettings value)  $default,){
final _that = this;
switch (_that) {
case _FoodSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodSettings value)?  $default,){
final _that = this;
switch (_that) {
case _FoodSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int caloriesKcal,  int proteinGrams,  int carbsGrams,  int fatGrams,  int waterGlasses,  int glassMl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodSettings() when $default != null:
return $default(_that.caloriesKcal,_that.proteinGrams,_that.carbsGrams,_that.fatGrams,_that.waterGlasses,_that.glassMl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int caloriesKcal,  int proteinGrams,  int carbsGrams,  int fatGrams,  int waterGlasses,  int glassMl)  $default,) {final _that = this;
switch (_that) {
case _FoodSettings():
return $default(_that.caloriesKcal,_that.proteinGrams,_that.carbsGrams,_that.fatGrams,_that.waterGlasses,_that.glassMl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int caloriesKcal,  int proteinGrams,  int carbsGrams,  int fatGrams,  int waterGlasses,  int glassMl)?  $default,) {final _that = this;
switch (_that) {
case _FoodSettings() when $default != null:
return $default(_that.caloriesKcal,_that.proteinGrams,_that.carbsGrams,_that.fatGrams,_that.waterGlasses,_that.glassMl);case _:
  return null;

}
}

}

/// @nodoc


class _FoodSettings extends FoodSettings {
  const _FoodSettings({required this.caloriesKcal, required this.proteinGrams, required this.carbsGrams, required this.fatGrams, required this.waterGlasses, required this.glassMl}): super._();
  

@override final  int caloriesKcal;
@override final  int proteinGrams;
@override final  int carbsGrams;
@override final  int fatGrams;
@override final  int waterGlasses;
@override final  int glassMl;

/// Create a copy of FoodSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodSettingsCopyWith<_FoodSettings> get copyWith => __$FoodSettingsCopyWithImpl<_FoodSettings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodSettings&&(identical(other.caloriesKcal, caloriesKcal) || other.caloriesKcal == caloriesKcal)&&(identical(other.proteinGrams, proteinGrams) || other.proteinGrams == proteinGrams)&&(identical(other.carbsGrams, carbsGrams) || other.carbsGrams == carbsGrams)&&(identical(other.fatGrams, fatGrams) || other.fatGrams == fatGrams)&&(identical(other.waterGlasses, waterGlasses) || other.waterGlasses == waterGlasses)&&(identical(other.glassMl, glassMl) || other.glassMl == glassMl));
}


@override
int get hashCode {
    return Object.hash(runtimeType,caloriesKcal,proteinGrams,carbsGrams,fatGrams,waterGlasses,glassMl);
}

@override
String toString() {
    return 'FoodSettings(caloriesKcal: $caloriesKcal, proteinGrams: $proteinGrams, carbsGrams: $carbsGrams, fatGrams: $fatGrams, waterGlasses: $waterGlasses, glassMl: $glassMl)';
}


}

/// @nodoc
abstract mixin class _$FoodSettingsCopyWith<$Res> implements $FoodSettingsCopyWith<$Res> {
  factory _$FoodSettingsCopyWith(_FoodSettings value, $Res Function(_FoodSettings) _then) = __$FoodSettingsCopyWithImpl;
@override @useResult
$Res call({
 int caloriesKcal, int proteinGrams, int carbsGrams, int fatGrams, int waterGlasses, int glassMl
});




}
/// @nodoc
class __$FoodSettingsCopyWithImpl<$Res>
    implements _$FoodSettingsCopyWith<$Res> {
  __$FoodSettingsCopyWithImpl(this._self, this._then);

  final _FoodSettings _self;
  final $Res Function(_FoodSettings) _then;

/// Create a copy of FoodSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? caloriesKcal = null,Object? proteinGrams = null,Object? carbsGrams = null,Object? fatGrams = null,Object? waterGlasses = null,Object? glassMl = null,}) {
  return _then(_FoodSettings(
caloriesKcal: null == caloriesKcal ? _self.caloriesKcal : caloriesKcal // ignore: cast_nullable_to_non_nullable
as int,proteinGrams: null == proteinGrams ? _self.proteinGrams : proteinGrams // ignore: cast_nullable_to_non_nullable
as int,carbsGrams: null == carbsGrams ? _self.carbsGrams : carbsGrams // ignore: cast_nullable_to_non_nullable
as int,fatGrams: null == fatGrams ? _self.fatGrams : fatGrams // ignore: cast_nullable_to_non_nullable
as int,waterGlasses: null == waterGlasses ? _self.waterGlasses : waterGlasses // ignore: cast_nullable_to_non_nullable
as int,glassMl: null == glassMl ? _self.glassMl : glassMl // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
