// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'training_week.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TrainingDay {

/// [DateTime.monday] (1) to [DateTime.sunday] (7).
 int get weekday;/// Minutes since midnight, e.g. 1080 for 18:00.
 int get startMinuteOfDay;
/// Create a copy of TrainingDay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrainingDayCopyWith<TrainingDay> get copyWith => _$TrainingDayCopyWithImpl<TrainingDay>(this as TrainingDay, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TrainingDay;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrainingDay&&(identical(other.weekday, _this.weekday) || other.weekday == _this.weekday)&&(identical(other.startMinuteOfDay, _this.startMinuteOfDay) || other.startMinuteOfDay == _this.startMinuteOfDay));
}


@override
int get hashCode {
  final _this = this as TrainingDay;
  return Object.hash(runtimeType,_this.weekday,_this.startMinuteOfDay);
}

@override
String toString() {
  final _this = this as TrainingDay;
  return 'TrainingDay(weekday: ${_this.weekday}, startMinuteOfDay: ${_this.startMinuteOfDay})';
}


}

/// @nodoc
abstract mixin class $TrainingDayCopyWith<$Res>  {
  factory $TrainingDayCopyWith(TrainingDay value, $Res Function(TrainingDay) _then) = _$TrainingDayCopyWithImpl;
@useResult
$Res call({
 int weekday, int startMinuteOfDay
});




}
/// @nodoc
class _$TrainingDayCopyWithImpl<$Res>
    implements $TrainingDayCopyWith<$Res> {
  _$TrainingDayCopyWithImpl(this._self, this._then);

  final TrainingDay _self;
  final $Res Function(TrainingDay) _then;

/// Create a copy of TrainingDay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? weekday = null,Object? startMinuteOfDay = null,}) {
  return _then(TrainingDay(
weekday: null == weekday ? _self.weekday : weekday // ignore: cast_nullable_to_non_nullable
as int,startMinuteOfDay: null == startMinuteOfDay ? _self.startMinuteOfDay : startMinuteOfDay // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TrainingDay].
extension TrainingDayPatterns on TrainingDay {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrainingDay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrainingDay() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrainingDay value)  $default,){
final _that = this;
switch (_that) {
case _TrainingDay():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrainingDay value)?  $default,){
final _that = this;
switch (_that) {
case _TrainingDay() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int weekday,  int startMinuteOfDay)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrainingDay() when $default != null:
return $default(_that.weekday,_that.startMinuteOfDay);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int weekday,  int startMinuteOfDay)  $default,) {final _that = this;
switch (_that) {
case _TrainingDay():
return $default(_that.weekday,_that.startMinuteOfDay);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int weekday,  int startMinuteOfDay)?  $default,) {final _that = this;
switch (_that) {
case _TrainingDay() when $default != null:
return $default(_that.weekday,_that.startMinuteOfDay);case _:
  return null;

}
}

}

/// @nodoc


class _TrainingDay implements TrainingDay {
  const _TrainingDay({required this.weekday, required this.startMinuteOfDay});
  

/// [DateTime.monday] (1) to [DateTime.sunday] (7).
@override final  int weekday;
/// Minutes since midnight, e.g. 1080 for 18:00.
@override final  int startMinuteOfDay;

/// Create a copy of TrainingDay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrainingDayCopyWith<_TrainingDay> get copyWith => __$TrainingDayCopyWithImpl<_TrainingDay>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrainingDay&&(identical(other.weekday, weekday) || other.weekday == weekday)&&(identical(other.startMinuteOfDay, startMinuteOfDay) || other.startMinuteOfDay == startMinuteOfDay));
}


@override
int get hashCode {
    return Object.hash(runtimeType,weekday,startMinuteOfDay);
}

@override
String toString() {
    return 'TrainingDay(weekday: $weekday, startMinuteOfDay: $startMinuteOfDay)';
}


}

/// @nodoc
abstract mixin class _$TrainingDayCopyWith<$Res> implements $TrainingDayCopyWith<$Res> {
  factory _$TrainingDayCopyWith(_TrainingDay value, $Res Function(_TrainingDay) _then) = __$TrainingDayCopyWithImpl;
@override @useResult
$Res call({
 int weekday, int startMinuteOfDay
});




}
/// @nodoc
class __$TrainingDayCopyWithImpl<$Res>
    implements _$TrainingDayCopyWith<$Res> {
  __$TrainingDayCopyWithImpl(this._self, this._then);

  final _TrainingDay _self;
  final $Res Function(_TrainingDay) _then;

/// Create a copy of TrainingDay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? weekday = null,Object? startMinuteOfDay = null,}) {
  return _then(_TrainingDay(
weekday: null == weekday ? _self.weekday : weekday // ignore: cast_nullable_to_non_nullable
as int,startMinuteOfDay: null == startMinuteOfDay ? _self.startMinuteOfDay : startMinuteOfDay // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$TrainingWeek {

/// The Monday the week starts on.
 DateTime get start; int get trainingCount;/// Monday first, one per day at most.
 List<TrainingDay> get days;
/// Create a copy of TrainingWeek
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrainingWeekCopyWith<TrainingWeek> get copyWith => _$TrainingWeekCopyWithImpl<TrainingWeek>(this as TrainingWeek, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TrainingWeek;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrainingWeek&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.trainingCount, _this.trainingCount) || other.trainingCount == _this.trainingCount)&&const DeepCollectionEquality().equals(other.days, _this.days));
}


@override
int get hashCode {
  final _this = this as TrainingWeek;
  return Object.hash(runtimeType,_this.start,_this.trainingCount,const DeepCollectionEquality().hash(_this.days));
}

@override
String toString() {
  final _this = this as TrainingWeek;
  return 'TrainingWeek(start: ${_this.start}, trainingCount: ${_this.trainingCount}, days: ${_this.days})';
}


}

/// @nodoc
abstract mixin class $TrainingWeekCopyWith<$Res>  {
  factory $TrainingWeekCopyWith(TrainingWeek value, $Res Function(TrainingWeek) _then) = _$TrainingWeekCopyWithImpl;
@useResult
$Res call({
 DateTime start, int trainingCount, List<TrainingDay> days
});




}
/// @nodoc
class _$TrainingWeekCopyWithImpl<$Res>
    implements $TrainingWeekCopyWith<$Res> {
  _$TrainingWeekCopyWithImpl(this._self, this._then);

  final TrainingWeek _self;
  final $Res Function(TrainingWeek) _then;

/// Create a copy of TrainingWeek
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? start = null,Object? trainingCount = null,Object? days = null,}) {
  return _then(TrainingWeek(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime,trainingCount: null == trainingCount ? _self.trainingCount : trainingCount // ignore: cast_nullable_to_non_nullable
as int,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<TrainingDay>,
  ));
}

}


/// Adds pattern-matching-related methods to [TrainingWeek].
extension TrainingWeekPatterns on TrainingWeek {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrainingWeek value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrainingWeek() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrainingWeek value)  $default,){
final _that = this;
switch (_that) {
case _TrainingWeek():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrainingWeek value)?  $default,){
final _that = this;
switch (_that) {
case _TrainingWeek() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime start,  int trainingCount,  List<TrainingDay> days)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrainingWeek() when $default != null:
return $default(_that.start,_that.trainingCount,_that.days);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime start,  int trainingCount,  List<TrainingDay> days)  $default,) {final _that = this;
switch (_that) {
case _TrainingWeek():
return $default(_that.start,_that.trainingCount,_that.days);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime start,  int trainingCount,  List<TrainingDay> days)?  $default,) {final _that = this;
switch (_that) {
case _TrainingWeek() when $default != null:
return $default(_that.start,_that.trainingCount,_that.days);case _:
  return null;

}
}

}

/// @nodoc


class _TrainingWeek extends TrainingWeek {
  const _TrainingWeek({required this.start, required this.trainingCount, required  List<TrainingDay> days}): _days = days,super._();
  

/// The Monday the week starts on.
@override final  DateTime start;
@override final  int trainingCount;
/// Monday first, one per day at most.
 final  List<TrainingDay> _days;
/// Monday first, one per day at most.
@override List<TrainingDay> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}


/// Create a copy of TrainingWeek
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrainingWeekCopyWith<_TrainingWeek> get copyWith => __$TrainingWeekCopyWithImpl<_TrainingWeek>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrainingWeek&&(identical(other.start, start) || other.start == start)&&(identical(other.trainingCount, trainingCount) || other.trainingCount == trainingCount)&&const DeepCollectionEquality().equals(other.days, _days));
}


@override
int get hashCode {
    return Object.hash(runtimeType,start,trainingCount,const DeepCollectionEquality().hash(_days));
}

@override
String toString() {
    return 'TrainingWeek(start: $start, trainingCount: $trainingCount, days: $days)';
}


}

/// @nodoc
abstract mixin class _$TrainingWeekCopyWith<$Res> implements $TrainingWeekCopyWith<$Res> {
  factory _$TrainingWeekCopyWith(_TrainingWeek value, $Res Function(_TrainingWeek) _then) = __$TrainingWeekCopyWithImpl;
@override @useResult
$Res call({
 DateTime start, int trainingCount, List<TrainingDay> days
});




}
/// @nodoc
class __$TrainingWeekCopyWithImpl<$Res>
    implements _$TrainingWeekCopyWith<$Res> {
  __$TrainingWeekCopyWithImpl(this._self, this._then);

  final _TrainingWeek _self;
  final $Res Function(_TrainingWeek) _then;

/// Create a copy of TrainingWeek
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? start = null,Object? trainingCount = null,Object? days = null,}) {
  return _then(_TrainingWeek(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime,trainingCount: null == trainingCount ? _self.trainingCount : trainingCount // ignore: cast_nullable_to_non_nullable
as int,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<TrainingDay>,
  ));
}


}

// dart format on
