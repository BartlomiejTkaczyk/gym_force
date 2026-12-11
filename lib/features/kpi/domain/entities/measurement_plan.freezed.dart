// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'measurement_plan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MeasurementPlan {

/// The day of the first measurements; null until the user sets it.
 DateTime? get planStartDate;/// The days of the week to weigh on, by [DateTime.weekday].
 Set<int> get weighDays; int get waistEveryDays; int get circumferenceEveryDays; int get photosEveryDays;/// Whether the earlier body photos show without being asked for.
 bool get showPreviousPhotos;
/// Create a copy of MeasurementPlan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeasurementPlanCopyWith<MeasurementPlan> get copyWith => _$MeasurementPlanCopyWithImpl<MeasurementPlan>(this as MeasurementPlan, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MeasurementPlan;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeasurementPlan&&(identical(other.planStartDate, _this.planStartDate) || other.planStartDate == _this.planStartDate)&&const DeepCollectionEquality().equals(other.weighDays, _this.weighDays)&&(identical(other.waistEveryDays, _this.waistEveryDays) || other.waistEveryDays == _this.waistEveryDays)&&(identical(other.circumferenceEveryDays, _this.circumferenceEveryDays) || other.circumferenceEveryDays == _this.circumferenceEveryDays)&&(identical(other.photosEveryDays, _this.photosEveryDays) || other.photosEveryDays == _this.photosEveryDays)&&(identical(other.showPreviousPhotos, _this.showPreviousPhotos) || other.showPreviousPhotos == _this.showPreviousPhotos));
}


@override
int get hashCode {
  final _this = this as MeasurementPlan;
  return Object.hash(runtimeType,_this.planStartDate,const DeepCollectionEquality().hash(_this.weighDays),_this.waistEveryDays,_this.circumferenceEveryDays,_this.photosEveryDays,_this.showPreviousPhotos);
}

@override
String toString() {
  final _this = this as MeasurementPlan;
  return 'MeasurementPlan(planStartDate: ${_this.planStartDate}, weighDays: ${_this.weighDays}, waistEveryDays: ${_this.waistEveryDays}, circumferenceEveryDays: ${_this.circumferenceEveryDays}, photosEveryDays: ${_this.photosEveryDays}, showPreviousPhotos: ${_this.showPreviousPhotos})';
}


}

/// @nodoc
abstract mixin class $MeasurementPlanCopyWith<$Res>  {
  factory $MeasurementPlanCopyWith(MeasurementPlan value, $Res Function(MeasurementPlan) _then) = _$MeasurementPlanCopyWithImpl;
@useResult
$Res call({
 DateTime? planStartDate, Set<int> weighDays, int waistEveryDays, int circumferenceEveryDays, int photosEveryDays, bool showPreviousPhotos
});




}
/// @nodoc
class _$MeasurementPlanCopyWithImpl<$Res>
    implements $MeasurementPlanCopyWith<$Res> {
  _$MeasurementPlanCopyWithImpl(this._self, this._then);

  final MeasurementPlan _self;
  final $Res Function(MeasurementPlan) _then;

/// Create a copy of MeasurementPlan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? planStartDate = freezed,Object? weighDays = null,Object? waistEveryDays = null,Object? circumferenceEveryDays = null,Object? photosEveryDays = null,Object? showPreviousPhotos = null,}) {
  return _then(MeasurementPlan(
planStartDate: freezed == planStartDate ? _self.planStartDate : planStartDate // ignore: cast_nullable_to_non_nullable
as DateTime?,weighDays: null == weighDays ? _self.weighDays : weighDays // ignore: cast_nullable_to_non_nullable
as Set<int>,waistEveryDays: null == waistEveryDays ? _self.waistEveryDays : waistEveryDays // ignore: cast_nullable_to_non_nullable
as int,circumferenceEveryDays: null == circumferenceEveryDays ? _self.circumferenceEveryDays : circumferenceEveryDays // ignore: cast_nullable_to_non_nullable
as int,photosEveryDays: null == photosEveryDays ? _self.photosEveryDays : photosEveryDays // ignore: cast_nullable_to_non_nullable
as int,showPreviousPhotos: null == showPreviousPhotos ? _self.showPreviousPhotos : showPreviousPhotos // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MeasurementPlan].
extension MeasurementPlanPatterns on MeasurementPlan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeasurementPlan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeasurementPlan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeasurementPlan value)  $default,){
final _that = this;
switch (_that) {
case _MeasurementPlan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeasurementPlan value)?  $default,){
final _that = this;
switch (_that) {
case _MeasurementPlan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime? planStartDate,  Set<int> weighDays,  int waistEveryDays,  int circumferenceEveryDays,  int photosEveryDays,  bool showPreviousPhotos)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeasurementPlan() when $default != null:
return $default(_that.planStartDate,_that.weighDays,_that.waistEveryDays,_that.circumferenceEveryDays,_that.photosEveryDays,_that.showPreviousPhotos);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime? planStartDate,  Set<int> weighDays,  int waistEveryDays,  int circumferenceEveryDays,  int photosEveryDays,  bool showPreviousPhotos)  $default,) {final _that = this;
switch (_that) {
case _MeasurementPlan():
return $default(_that.planStartDate,_that.weighDays,_that.waistEveryDays,_that.circumferenceEveryDays,_that.photosEveryDays,_that.showPreviousPhotos);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime? planStartDate,  Set<int> weighDays,  int waistEveryDays,  int circumferenceEveryDays,  int photosEveryDays,  bool showPreviousPhotos)?  $default,) {final _that = this;
switch (_that) {
case _MeasurementPlan() when $default != null:
return $default(_that.planStartDate,_that.weighDays,_that.waistEveryDays,_that.circumferenceEveryDays,_that.photosEveryDays,_that.showPreviousPhotos);case _:
  return null;

}
}

}

/// @nodoc


class _MeasurementPlan implements MeasurementPlan {
  const _MeasurementPlan({required this.planStartDate, required  Set<int> weighDays, required this.waistEveryDays, required this.circumferenceEveryDays, required this.photosEveryDays, required this.showPreviousPhotos}): _weighDays = weighDays;
  

/// The day of the first measurements; null until the user sets it.
@override final  DateTime? planStartDate;
/// The days of the week to weigh on, by [DateTime.weekday].
 final  Set<int> _weighDays;
/// The days of the week to weigh on, by [DateTime.weekday].
@override Set<int> get weighDays {
  if (_weighDays is EqualUnmodifiableSetView) return _weighDays;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_weighDays);
}

@override final  int waistEveryDays;
@override final  int circumferenceEveryDays;
@override final  int photosEveryDays;
/// Whether the earlier body photos show without being asked for.
@override final  bool showPreviousPhotos;

/// Create a copy of MeasurementPlan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeasurementPlanCopyWith<_MeasurementPlan> get copyWith => __$MeasurementPlanCopyWithImpl<_MeasurementPlan>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeasurementPlan&&(identical(other.planStartDate, planStartDate) || other.planStartDate == planStartDate)&&const DeepCollectionEquality().equals(other.weighDays, _weighDays)&&(identical(other.waistEveryDays, waistEveryDays) || other.waistEveryDays == waistEveryDays)&&(identical(other.circumferenceEveryDays, circumferenceEveryDays) || other.circumferenceEveryDays == circumferenceEveryDays)&&(identical(other.photosEveryDays, photosEveryDays) || other.photosEveryDays == photosEveryDays)&&(identical(other.showPreviousPhotos, showPreviousPhotos) || other.showPreviousPhotos == showPreviousPhotos));
}


@override
int get hashCode {
    return Object.hash(runtimeType,planStartDate,const DeepCollectionEquality().hash(_weighDays),waistEveryDays,circumferenceEveryDays,photosEveryDays,showPreviousPhotos);
}

@override
String toString() {
    return 'MeasurementPlan(planStartDate: $planStartDate, weighDays: $weighDays, waistEveryDays: $waistEveryDays, circumferenceEveryDays: $circumferenceEveryDays, photosEveryDays: $photosEveryDays, showPreviousPhotos: $showPreviousPhotos)';
}


}

/// @nodoc
abstract mixin class _$MeasurementPlanCopyWith<$Res> implements $MeasurementPlanCopyWith<$Res> {
  factory _$MeasurementPlanCopyWith(_MeasurementPlan value, $Res Function(_MeasurementPlan) _then) = __$MeasurementPlanCopyWithImpl;
@override @useResult
$Res call({
 DateTime? planStartDate, Set<int> weighDays, int waistEveryDays, int circumferenceEveryDays, int photosEveryDays, bool showPreviousPhotos
});




}
/// @nodoc
class __$MeasurementPlanCopyWithImpl<$Res>
    implements _$MeasurementPlanCopyWith<$Res> {
  __$MeasurementPlanCopyWithImpl(this._self, this._then);

  final _MeasurementPlan _self;
  final $Res Function(_MeasurementPlan) _then;

/// Create a copy of MeasurementPlan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? planStartDate = freezed,Object? weighDays = null,Object? waistEveryDays = null,Object? circumferenceEveryDays = null,Object? photosEveryDays = null,Object? showPreviousPhotos = null,}) {
  return _then(_MeasurementPlan(
planStartDate: freezed == planStartDate ? _self.planStartDate : planStartDate // ignore: cast_nullable_to_non_nullable
as DateTime?,weighDays: null == weighDays ? _self._weighDays : weighDays // ignore: cast_nullable_to_non_nullable
as Set<int>,waistEveryDays: null == waistEveryDays ? _self.waistEveryDays : waistEveryDays // ignore: cast_nullable_to_non_nullable
as int,circumferenceEveryDays: null == circumferenceEveryDays ? _self.circumferenceEveryDays : circumferenceEveryDays // ignore: cast_nullable_to_non_nullable
as int,photosEveryDays: null == photosEveryDays ? _self.photosEveryDays : photosEveryDays // ignore: cast_nullable_to_non_nullable
as int,showPreviousPhotos: null == showPreviousPhotos ? _self.showPreviousPhotos : showPreviousPhotos // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
