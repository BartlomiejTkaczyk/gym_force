// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'day_supplement.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DaySupplement {

 String get id; String get name;/// As the user wrote it, e.g. "5 g" or "1 kapsułka".
 String get dose; SupplementShape get shape; SupplementColor get color;/// The time of the daily reminder; null without one.
 int? get reminderMinuteOfDay; bool get taken;
/// Create a copy of DaySupplement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DaySupplementCopyWith<DaySupplement> get copyWith => _$DaySupplementCopyWithImpl<DaySupplement>(this as DaySupplement, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DaySupplement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DaySupplement&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.dose, _this.dose) || other.dose == _this.dose)&&(identical(other.shape, _this.shape) || other.shape == _this.shape)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.reminderMinuteOfDay, _this.reminderMinuteOfDay) || other.reminderMinuteOfDay == _this.reminderMinuteOfDay)&&(identical(other.taken, _this.taken) || other.taken == _this.taken));
}


@override
int get hashCode {
  final _this = this as DaySupplement;
  return Object.hash(runtimeType,_this.id,_this.name,_this.dose,_this.shape,_this.color,_this.reminderMinuteOfDay,_this.taken);
}

@override
String toString() {
  final _this = this as DaySupplement;
  return 'DaySupplement(id: ${_this.id}, name: ${_this.name}, dose: ${_this.dose}, shape: ${_this.shape}, color: ${_this.color}, reminderMinuteOfDay: ${_this.reminderMinuteOfDay}, taken: ${_this.taken})';
}


}

/// @nodoc
abstract mixin class $DaySupplementCopyWith<$Res>  {
  factory $DaySupplementCopyWith(DaySupplement value, $Res Function(DaySupplement) _then) = _$DaySupplementCopyWithImpl;
@useResult
$Res call({
 String id, String name, String dose, SupplementShape shape, SupplementColor color, int? reminderMinuteOfDay, bool taken
});




}
/// @nodoc
class _$DaySupplementCopyWithImpl<$Res>
    implements $DaySupplementCopyWith<$Res> {
  _$DaySupplementCopyWithImpl(this._self, this._then);

  final DaySupplement _self;
  final $Res Function(DaySupplement) _then;

/// Create a copy of DaySupplement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? dose = null,Object? shape = null,Object? color = null,Object? reminderMinuteOfDay = freezed,Object? taken = null,}) {
  return _then(DaySupplement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,dose: null == dose ? _self.dose : dose // ignore: cast_nullable_to_non_nullable
as String,shape: null == shape ? _self.shape : shape // ignore: cast_nullable_to_non_nullable
as SupplementShape,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as SupplementColor,reminderMinuteOfDay: freezed == reminderMinuteOfDay ? _self.reminderMinuteOfDay : reminderMinuteOfDay // ignore: cast_nullable_to_non_nullable
as int?,taken: null == taken ? _self.taken : taken // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DaySupplement].
extension DaySupplementPatterns on DaySupplement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DaySupplement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DaySupplement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DaySupplement value)  $default,){
final _that = this;
switch (_that) {
case _DaySupplement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DaySupplement value)?  $default,){
final _that = this;
switch (_that) {
case _DaySupplement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String dose,  SupplementShape shape,  SupplementColor color,  int? reminderMinuteOfDay,  bool taken)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DaySupplement() when $default != null:
return $default(_that.id,_that.name,_that.dose,_that.shape,_that.color,_that.reminderMinuteOfDay,_that.taken);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String dose,  SupplementShape shape,  SupplementColor color,  int? reminderMinuteOfDay,  bool taken)  $default,) {final _that = this;
switch (_that) {
case _DaySupplement():
return $default(_that.id,_that.name,_that.dose,_that.shape,_that.color,_that.reminderMinuteOfDay,_that.taken);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String dose,  SupplementShape shape,  SupplementColor color,  int? reminderMinuteOfDay,  bool taken)?  $default,) {final _that = this;
switch (_that) {
case _DaySupplement() when $default != null:
return $default(_that.id,_that.name,_that.dose,_that.shape,_that.color,_that.reminderMinuteOfDay,_that.taken);case _:
  return null;

}
}

}

/// @nodoc


class _DaySupplement extends DaySupplement {
  const _DaySupplement({required this.id, required this.name, required this.dose, required this.shape, required this.color, this.reminderMinuteOfDay, required this.taken}): super._();
  

@override final  String id;
@override final  String name;
/// As the user wrote it, e.g. "5 g" or "1 kapsułka".
@override final  String dose;
@override final  SupplementShape shape;
@override final  SupplementColor color;
/// The time of the daily reminder; null without one.
@override final  int? reminderMinuteOfDay;
@override final  bool taken;

/// Create a copy of DaySupplement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DaySupplementCopyWith<_DaySupplement> get copyWith => __$DaySupplementCopyWithImpl<_DaySupplement>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DaySupplement&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.dose, dose) || other.dose == dose)&&(identical(other.shape, shape) || other.shape == shape)&&(identical(other.color, color) || other.color == color)&&(identical(other.reminderMinuteOfDay, reminderMinuteOfDay) || other.reminderMinuteOfDay == reminderMinuteOfDay)&&(identical(other.taken, taken) || other.taken == taken));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,dose,shape,color,reminderMinuteOfDay,taken);
}

@override
String toString() {
    return 'DaySupplement(id: $id, name: $name, dose: $dose, shape: $shape, color: $color, reminderMinuteOfDay: $reminderMinuteOfDay, taken: $taken)';
}


}

/// @nodoc
abstract mixin class _$DaySupplementCopyWith<$Res> implements $DaySupplementCopyWith<$Res> {
  factory _$DaySupplementCopyWith(_DaySupplement value, $Res Function(_DaySupplement) _then) = __$DaySupplementCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String dose, SupplementShape shape, SupplementColor color, int? reminderMinuteOfDay, bool taken
});




}
/// @nodoc
class __$DaySupplementCopyWithImpl<$Res>
    implements _$DaySupplementCopyWith<$Res> {
  __$DaySupplementCopyWithImpl(this._self, this._then);

  final _DaySupplement _self;
  final $Res Function(_DaySupplement) _then;

/// Create a copy of DaySupplement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? dose = null,Object? shape = null,Object? color = null,Object? reminderMinuteOfDay = freezed,Object? taken = null,}) {
  return _then(_DaySupplement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,dose: null == dose ? _self.dose : dose // ignore: cast_nullable_to_non_nullable
as String,shape: null == shape ? _self.shape : shape // ignore: cast_nullable_to_non_nullable
as SupplementShape,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as SupplementColor,reminderMinuteOfDay: freezed == reminderMinuteOfDay ? _self.reminderMinuteOfDay : reminderMinuteOfDay // ignore: cast_nullable_to_non_nullable
as int?,taken: null == taken ? _self.taken : taken // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
