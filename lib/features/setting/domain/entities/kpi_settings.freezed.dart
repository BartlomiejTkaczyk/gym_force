// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'kpi_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$KpiSettings {

/// The day of the first measurements; null until the user sets it.
 DateTime? get planStartDate;/// How far the weight may move and still count as steady.
 int get steadyWeightGrams;/// The loss up to which the weight counts as slightly lower.
 int get slightLossGrams; int get weightPeriodWeeks;/// The days of the week to weigh on, by [DateTime.weekday].
 Set<int> get weighDays; int get waistPeriodWeeks; int get waistLossMinMm; int get waistLossMaxMm; int get waistEveryDays;/// The least and the most the arm, the chest and the thigh should gain.
 int get circumferenceGainMinMm; int get circumferenceGainMaxMm; int get circumferencePeriodWeeks; int get circumferenceEveryDays;/// Whether the earlier body photos show without being asked for.
 bool get showPreviousPhotos; int get photosEveryDays;
/// Create a copy of KpiSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KpiSettingsCopyWith<KpiSettings> get copyWith => _$KpiSettingsCopyWithImpl<KpiSettings>(this as KpiSettings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as KpiSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KpiSettings&&(identical(other.planStartDate, _this.planStartDate) || other.planStartDate == _this.planStartDate)&&(identical(other.steadyWeightGrams, _this.steadyWeightGrams) || other.steadyWeightGrams == _this.steadyWeightGrams)&&(identical(other.slightLossGrams, _this.slightLossGrams) || other.slightLossGrams == _this.slightLossGrams)&&(identical(other.weightPeriodWeeks, _this.weightPeriodWeeks) || other.weightPeriodWeeks == _this.weightPeriodWeeks)&&const DeepCollectionEquality().equals(other.weighDays, _this.weighDays)&&(identical(other.waistPeriodWeeks, _this.waistPeriodWeeks) || other.waistPeriodWeeks == _this.waistPeriodWeeks)&&(identical(other.waistLossMinMm, _this.waistLossMinMm) || other.waistLossMinMm == _this.waistLossMinMm)&&(identical(other.waistLossMaxMm, _this.waistLossMaxMm) || other.waistLossMaxMm == _this.waistLossMaxMm)&&(identical(other.waistEveryDays, _this.waistEveryDays) || other.waistEveryDays == _this.waistEveryDays)&&(identical(other.circumferenceGainMinMm, _this.circumferenceGainMinMm) || other.circumferenceGainMinMm == _this.circumferenceGainMinMm)&&(identical(other.circumferenceGainMaxMm, _this.circumferenceGainMaxMm) || other.circumferenceGainMaxMm == _this.circumferenceGainMaxMm)&&(identical(other.circumferencePeriodWeeks, _this.circumferencePeriodWeeks) || other.circumferencePeriodWeeks == _this.circumferencePeriodWeeks)&&(identical(other.circumferenceEveryDays, _this.circumferenceEveryDays) || other.circumferenceEveryDays == _this.circumferenceEveryDays)&&(identical(other.showPreviousPhotos, _this.showPreviousPhotos) || other.showPreviousPhotos == _this.showPreviousPhotos)&&(identical(other.photosEveryDays, _this.photosEveryDays) || other.photosEveryDays == _this.photosEveryDays));
}


@override
int get hashCode {
  final _this = this as KpiSettings;
  return Object.hash(runtimeType,_this.planStartDate,_this.steadyWeightGrams,_this.slightLossGrams,_this.weightPeriodWeeks,const DeepCollectionEquality().hash(_this.weighDays),_this.waistPeriodWeeks,_this.waistLossMinMm,_this.waistLossMaxMm,_this.waistEveryDays,_this.circumferenceGainMinMm,_this.circumferenceGainMaxMm,_this.circumferencePeriodWeeks,_this.circumferenceEveryDays,_this.showPreviousPhotos,_this.photosEveryDays);
}

@override
String toString() {
  final _this = this as KpiSettings;
  return 'KpiSettings(planStartDate: ${_this.planStartDate}, steadyWeightGrams: ${_this.steadyWeightGrams}, slightLossGrams: ${_this.slightLossGrams}, weightPeriodWeeks: ${_this.weightPeriodWeeks}, weighDays: ${_this.weighDays}, waistPeriodWeeks: ${_this.waistPeriodWeeks}, waistLossMinMm: ${_this.waistLossMinMm}, waistLossMaxMm: ${_this.waistLossMaxMm}, waistEveryDays: ${_this.waistEveryDays}, circumferenceGainMinMm: ${_this.circumferenceGainMinMm}, circumferenceGainMaxMm: ${_this.circumferenceGainMaxMm}, circumferencePeriodWeeks: ${_this.circumferencePeriodWeeks}, circumferenceEveryDays: ${_this.circumferenceEveryDays}, showPreviousPhotos: ${_this.showPreviousPhotos}, photosEveryDays: ${_this.photosEveryDays})';
}


}

/// @nodoc
abstract mixin class $KpiSettingsCopyWith<$Res>  {
  factory $KpiSettingsCopyWith(KpiSettings value, $Res Function(KpiSettings) _then) = _$KpiSettingsCopyWithImpl;
@useResult
$Res call({
 DateTime? planStartDate, int steadyWeightGrams, int slightLossGrams, int weightPeriodWeeks, Set<int> weighDays, int waistPeriodWeeks, int waistLossMinMm, int waistLossMaxMm, int waistEveryDays, int circumferenceGainMinMm, int circumferenceGainMaxMm, int circumferencePeriodWeeks, int circumferenceEveryDays, bool showPreviousPhotos, int photosEveryDays
});




}
/// @nodoc
class _$KpiSettingsCopyWithImpl<$Res>
    implements $KpiSettingsCopyWith<$Res> {
  _$KpiSettingsCopyWithImpl(this._self, this._then);

  final KpiSettings _self;
  final $Res Function(KpiSettings) _then;

/// Create a copy of KpiSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? planStartDate = freezed,Object? steadyWeightGrams = null,Object? slightLossGrams = null,Object? weightPeriodWeeks = null,Object? weighDays = null,Object? waistPeriodWeeks = null,Object? waistLossMinMm = null,Object? waistLossMaxMm = null,Object? waistEveryDays = null,Object? circumferenceGainMinMm = null,Object? circumferenceGainMaxMm = null,Object? circumferencePeriodWeeks = null,Object? circumferenceEveryDays = null,Object? showPreviousPhotos = null,Object? photosEveryDays = null,}) {
  return _then(KpiSettings(
planStartDate: freezed == planStartDate ? _self.planStartDate : planStartDate // ignore: cast_nullable_to_non_nullable
as DateTime?,steadyWeightGrams: null == steadyWeightGrams ? _self.steadyWeightGrams : steadyWeightGrams // ignore: cast_nullable_to_non_nullable
as int,slightLossGrams: null == slightLossGrams ? _self.slightLossGrams : slightLossGrams // ignore: cast_nullable_to_non_nullable
as int,weightPeriodWeeks: null == weightPeriodWeeks ? _self.weightPeriodWeeks : weightPeriodWeeks // ignore: cast_nullable_to_non_nullable
as int,weighDays: null == weighDays ? _self.weighDays : weighDays // ignore: cast_nullable_to_non_nullable
as Set<int>,waistPeriodWeeks: null == waistPeriodWeeks ? _self.waistPeriodWeeks : waistPeriodWeeks // ignore: cast_nullable_to_non_nullable
as int,waistLossMinMm: null == waistLossMinMm ? _self.waistLossMinMm : waistLossMinMm // ignore: cast_nullable_to_non_nullable
as int,waistLossMaxMm: null == waistLossMaxMm ? _self.waistLossMaxMm : waistLossMaxMm // ignore: cast_nullable_to_non_nullable
as int,waistEveryDays: null == waistEveryDays ? _self.waistEveryDays : waistEveryDays // ignore: cast_nullable_to_non_nullable
as int,circumferenceGainMinMm: null == circumferenceGainMinMm ? _self.circumferenceGainMinMm : circumferenceGainMinMm // ignore: cast_nullable_to_non_nullable
as int,circumferenceGainMaxMm: null == circumferenceGainMaxMm ? _self.circumferenceGainMaxMm : circumferenceGainMaxMm // ignore: cast_nullable_to_non_nullable
as int,circumferencePeriodWeeks: null == circumferencePeriodWeeks ? _self.circumferencePeriodWeeks : circumferencePeriodWeeks // ignore: cast_nullable_to_non_nullable
as int,circumferenceEveryDays: null == circumferenceEveryDays ? _self.circumferenceEveryDays : circumferenceEveryDays // ignore: cast_nullable_to_non_nullable
as int,showPreviousPhotos: null == showPreviousPhotos ? _self.showPreviousPhotos : showPreviousPhotos // ignore: cast_nullable_to_non_nullable
as bool,photosEveryDays: null == photosEveryDays ? _self.photosEveryDays : photosEveryDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [KpiSettings].
extension KpiSettingsPatterns on KpiSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KpiSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KpiSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KpiSettings value)  $default,){
final _that = this;
switch (_that) {
case _KpiSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KpiSettings value)?  $default,){
final _that = this;
switch (_that) {
case _KpiSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime? planStartDate,  int steadyWeightGrams,  int slightLossGrams,  int weightPeriodWeeks,  Set<int> weighDays,  int waistPeriodWeeks,  int waistLossMinMm,  int waistLossMaxMm,  int waistEveryDays,  int circumferenceGainMinMm,  int circumferenceGainMaxMm,  int circumferencePeriodWeeks,  int circumferenceEveryDays,  bool showPreviousPhotos,  int photosEveryDays)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KpiSettings() when $default != null:
return $default(_that.planStartDate,_that.steadyWeightGrams,_that.slightLossGrams,_that.weightPeriodWeeks,_that.weighDays,_that.waistPeriodWeeks,_that.waistLossMinMm,_that.waistLossMaxMm,_that.waistEveryDays,_that.circumferenceGainMinMm,_that.circumferenceGainMaxMm,_that.circumferencePeriodWeeks,_that.circumferenceEveryDays,_that.showPreviousPhotos,_that.photosEveryDays);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime? planStartDate,  int steadyWeightGrams,  int slightLossGrams,  int weightPeriodWeeks,  Set<int> weighDays,  int waistPeriodWeeks,  int waistLossMinMm,  int waistLossMaxMm,  int waistEveryDays,  int circumferenceGainMinMm,  int circumferenceGainMaxMm,  int circumferencePeriodWeeks,  int circumferenceEveryDays,  bool showPreviousPhotos,  int photosEveryDays)  $default,) {final _that = this;
switch (_that) {
case _KpiSettings():
return $default(_that.planStartDate,_that.steadyWeightGrams,_that.slightLossGrams,_that.weightPeriodWeeks,_that.weighDays,_that.waistPeriodWeeks,_that.waistLossMinMm,_that.waistLossMaxMm,_that.waistEveryDays,_that.circumferenceGainMinMm,_that.circumferenceGainMaxMm,_that.circumferencePeriodWeeks,_that.circumferenceEveryDays,_that.showPreviousPhotos,_that.photosEveryDays);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime? planStartDate,  int steadyWeightGrams,  int slightLossGrams,  int weightPeriodWeeks,  Set<int> weighDays,  int waistPeriodWeeks,  int waistLossMinMm,  int waistLossMaxMm,  int waistEveryDays,  int circumferenceGainMinMm,  int circumferenceGainMaxMm,  int circumferencePeriodWeeks,  int circumferenceEveryDays,  bool showPreviousPhotos,  int photosEveryDays)?  $default,) {final _that = this;
switch (_that) {
case _KpiSettings() when $default != null:
return $default(_that.planStartDate,_that.steadyWeightGrams,_that.slightLossGrams,_that.weightPeriodWeeks,_that.weighDays,_that.waistPeriodWeeks,_that.waistLossMinMm,_that.waistLossMaxMm,_that.waistEveryDays,_that.circumferenceGainMinMm,_that.circumferenceGainMaxMm,_that.circumferencePeriodWeeks,_that.circumferenceEveryDays,_that.showPreviousPhotos,_that.photosEveryDays);case _:
  return null;

}
}

}

/// @nodoc


class _KpiSettings extends KpiSettings {
  const _KpiSettings({required this.planStartDate, required this.steadyWeightGrams, required this.slightLossGrams, required this.weightPeriodWeeks, required  Set<int> weighDays, required this.waistPeriodWeeks, required this.waistLossMinMm, required this.waistLossMaxMm, required this.waistEveryDays, required this.circumferenceGainMinMm, required this.circumferenceGainMaxMm, required this.circumferencePeriodWeeks, required this.circumferenceEveryDays, required this.showPreviousPhotos, required this.photosEveryDays}): _weighDays = weighDays,super._();
  

/// The day of the first measurements; null until the user sets it.
@override final  DateTime? planStartDate;
/// How far the weight may move and still count as steady.
@override final  int steadyWeightGrams;
/// The loss up to which the weight counts as slightly lower.
@override final  int slightLossGrams;
@override final  int weightPeriodWeeks;
/// The days of the week to weigh on, by [DateTime.weekday].
 final  Set<int> _weighDays;
/// The days of the week to weigh on, by [DateTime.weekday].
@override Set<int> get weighDays {
  if (_weighDays is EqualUnmodifiableSetView) return _weighDays;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_weighDays);
}

@override final  int waistPeriodWeeks;
@override final  int waistLossMinMm;
@override final  int waistLossMaxMm;
@override final  int waistEveryDays;
/// The least and the most the arm, the chest and the thigh should gain.
@override final  int circumferenceGainMinMm;
@override final  int circumferenceGainMaxMm;
@override final  int circumferencePeriodWeeks;
@override final  int circumferenceEveryDays;
/// Whether the earlier body photos show without being asked for.
@override final  bool showPreviousPhotos;
@override final  int photosEveryDays;

/// Create a copy of KpiSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KpiSettingsCopyWith<_KpiSettings> get copyWith => __$KpiSettingsCopyWithImpl<_KpiSettings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _KpiSettings&&(identical(other.planStartDate, planStartDate) || other.planStartDate == planStartDate)&&(identical(other.steadyWeightGrams, steadyWeightGrams) || other.steadyWeightGrams == steadyWeightGrams)&&(identical(other.slightLossGrams, slightLossGrams) || other.slightLossGrams == slightLossGrams)&&(identical(other.weightPeriodWeeks, weightPeriodWeeks) || other.weightPeriodWeeks == weightPeriodWeeks)&&const DeepCollectionEquality().equals(other.weighDays, _weighDays)&&(identical(other.waistPeriodWeeks, waistPeriodWeeks) || other.waistPeriodWeeks == waistPeriodWeeks)&&(identical(other.waistLossMinMm, waistLossMinMm) || other.waistLossMinMm == waistLossMinMm)&&(identical(other.waistLossMaxMm, waistLossMaxMm) || other.waistLossMaxMm == waistLossMaxMm)&&(identical(other.waistEveryDays, waistEveryDays) || other.waistEveryDays == waistEveryDays)&&(identical(other.circumferenceGainMinMm, circumferenceGainMinMm) || other.circumferenceGainMinMm == circumferenceGainMinMm)&&(identical(other.circumferenceGainMaxMm, circumferenceGainMaxMm) || other.circumferenceGainMaxMm == circumferenceGainMaxMm)&&(identical(other.circumferencePeriodWeeks, circumferencePeriodWeeks) || other.circumferencePeriodWeeks == circumferencePeriodWeeks)&&(identical(other.circumferenceEveryDays, circumferenceEveryDays) || other.circumferenceEveryDays == circumferenceEveryDays)&&(identical(other.showPreviousPhotos, showPreviousPhotos) || other.showPreviousPhotos == showPreviousPhotos)&&(identical(other.photosEveryDays, photosEveryDays) || other.photosEveryDays == photosEveryDays));
}


@override
int get hashCode {
    return Object.hash(runtimeType,planStartDate,steadyWeightGrams,slightLossGrams,weightPeriodWeeks,const DeepCollectionEquality().hash(_weighDays),waistPeriodWeeks,waistLossMinMm,waistLossMaxMm,waistEveryDays,circumferenceGainMinMm,circumferenceGainMaxMm,circumferencePeriodWeeks,circumferenceEveryDays,showPreviousPhotos,photosEveryDays);
}

@override
String toString() {
    return 'KpiSettings(planStartDate: $planStartDate, steadyWeightGrams: $steadyWeightGrams, slightLossGrams: $slightLossGrams, weightPeriodWeeks: $weightPeriodWeeks, weighDays: $weighDays, waistPeriodWeeks: $waistPeriodWeeks, waistLossMinMm: $waistLossMinMm, waistLossMaxMm: $waistLossMaxMm, waistEveryDays: $waistEveryDays, circumferenceGainMinMm: $circumferenceGainMinMm, circumferenceGainMaxMm: $circumferenceGainMaxMm, circumferencePeriodWeeks: $circumferencePeriodWeeks, circumferenceEveryDays: $circumferenceEveryDays, showPreviousPhotos: $showPreviousPhotos, photosEveryDays: $photosEveryDays)';
}


}

/// @nodoc
abstract mixin class _$KpiSettingsCopyWith<$Res> implements $KpiSettingsCopyWith<$Res> {
  factory _$KpiSettingsCopyWith(_KpiSettings value, $Res Function(_KpiSettings) _then) = __$KpiSettingsCopyWithImpl;
@override @useResult
$Res call({
 DateTime? planStartDate, int steadyWeightGrams, int slightLossGrams, int weightPeriodWeeks, Set<int> weighDays, int waistPeriodWeeks, int waistLossMinMm, int waistLossMaxMm, int waistEveryDays, int circumferenceGainMinMm, int circumferenceGainMaxMm, int circumferencePeriodWeeks, int circumferenceEveryDays, bool showPreviousPhotos, int photosEveryDays
});




}
/// @nodoc
class __$KpiSettingsCopyWithImpl<$Res>
    implements _$KpiSettingsCopyWith<$Res> {
  __$KpiSettingsCopyWithImpl(this._self, this._then);

  final _KpiSettings _self;
  final $Res Function(_KpiSettings) _then;

/// Create a copy of KpiSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? planStartDate = freezed,Object? steadyWeightGrams = null,Object? slightLossGrams = null,Object? weightPeriodWeeks = null,Object? weighDays = null,Object? waistPeriodWeeks = null,Object? waistLossMinMm = null,Object? waistLossMaxMm = null,Object? waistEveryDays = null,Object? circumferenceGainMinMm = null,Object? circumferenceGainMaxMm = null,Object? circumferencePeriodWeeks = null,Object? circumferenceEveryDays = null,Object? showPreviousPhotos = null,Object? photosEveryDays = null,}) {
  return _then(_KpiSettings(
planStartDate: freezed == planStartDate ? _self.planStartDate : planStartDate // ignore: cast_nullable_to_non_nullable
as DateTime?,steadyWeightGrams: null == steadyWeightGrams ? _self.steadyWeightGrams : steadyWeightGrams // ignore: cast_nullable_to_non_nullable
as int,slightLossGrams: null == slightLossGrams ? _self.slightLossGrams : slightLossGrams // ignore: cast_nullable_to_non_nullable
as int,weightPeriodWeeks: null == weightPeriodWeeks ? _self.weightPeriodWeeks : weightPeriodWeeks // ignore: cast_nullable_to_non_nullable
as int,weighDays: null == weighDays ? _self._weighDays : weighDays // ignore: cast_nullable_to_non_nullable
as Set<int>,waistPeriodWeeks: null == waistPeriodWeeks ? _self.waistPeriodWeeks : waistPeriodWeeks // ignore: cast_nullable_to_non_nullable
as int,waistLossMinMm: null == waistLossMinMm ? _self.waistLossMinMm : waistLossMinMm // ignore: cast_nullable_to_non_nullable
as int,waistLossMaxMm: null == waistLossMaxMm ? _self.waistLossMaxMm : waistLossMaxMm // ignore: cast_nullable_to_non_nullable
as int,waistEveryDays: null == waistEveryDays ? _self.waistEveryDays : waistEveryDays // ignore: cast_nullable_to_non_nullable
as int,circumferenceGainMinMm: null == circumferenceGainMinMm ? _self.circumferenceGainMinMm : circumferenceGainMinMm // ignore: cast_nullable_to_non_nullable
as int,circumferenceGainMaxMm: null == circumferenceGainMaxMm ? _self.circumferenceGainMaxMm : circumferenceGainMaxMm // ignore: cast_nullable_to_non_nullable
as int,circumferencePeriodWeeks: null == circumferencePeriodWeeks ? _self.circumferencePeriodWeeks : circumferencePeriodWeeks // ignore: cast_nullable_to_non_nullable
as int,circumferenceEveryDays: null == circumferenceEveryDays ? _self.circumferenceEveryDays : circumferenceEveryDays // ignore: cast_nullable_to_non_nullable
as int,showPreviousPhotos: null == showPreviousPhotos ? _self.showPreviousPhotos : showPreviousPhotos // ignore: cast_nullable_to_non_nullable
as bool,photosEveryDays: null == photosEveryDays ? _self.photosEveryDays : photosEveryDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
