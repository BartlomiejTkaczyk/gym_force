// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'week_plan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WeekTraining {

/// [DateTime.monday] (1) to [DateTime.sunday] (7); null while the
/// training has no day yet.
 int? get weekday;/// Minutes since midnight, e.g. 1080 for 18:00; null without a day.
 int? get startMinuteOfDay; WeekTrainingStatus get status;/// When it was started; null when it was not, also for one set done by
/// hand.
 DateTime? get startedAt;/// When it was ended or set done.
 DateTime? get finishedAt;/// The id under which what became of it is kept, with what was done in
/// it; null while it is planned.
 String? get logId;/// Whether it is an extra training: one done on a day without a
/// training in the plan, beside the trainings of the week.
 bool get isExtra;
/// Create a copy of WeekTraining
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeekTrainingCopyWith<WeekTraining> get copyWith => _$WeekTrainingCopyWithImpl<WeekTraining>(this as WeekTraining, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WeekTraining;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeekTraining&&(identical(other.weekday, _this.weekday) || other.weekday == _this.weekday)&&(identical(other.startMinuteOfDay, _this.startMinuteOfDay) || other.startMinuteOfDay == _this.startMinuteOfDay)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.finishedAt, _this.finishedAt) || other.finishedAt == _this.finishedAt)&&(identical(other.logId, _this.logId) || other.logId == _this.logId)&&(identical(other.isExtra, _this.isExtra) || other.isExtra == _this.isExtra));
}


@override
int get hashCode {
  final _this = this as WeekTraining;
  return Object.hash(runtimeType,_this.weekday,_this.startMinuteOfDay,_this.status,_this.startedAt,_this.finishedAt,_this.logId,_this.isExtra);
}

@override
String toString() {
  final _this = this as WeekTraining;
  return 'WeekTraining(weekday: ${_this.weekday}, startMinuteOfDay: ${_this.startMinuteOfDay}, status: ${_this.status}, startedAt: ${_this.startedAt}, finishedAt: ${_this.finishedAt}, logId: ${_this.logId}, isExtra: ${_this.isExtra})';
}


}

/// @nodoc
abstract mixin class $WeekTrainingCopyWith<$Res>  {
  factory $WeekTrainingCopyWith(WeekTraining value, $Res Function(WeekTraining) _then) = _$WeekTrainingCopyWithImpl;
@useResult
$Res call({
 int? weekday, int? startMinuteOfDay, WeekTrainingStatus status, DateTime? startedAt, DateTime? finishedAt, String? logId, bool isExtra
});




}
/// @nodoc
class _$WeekTrainingCopyWithImpl<$Res>
    implements $WeekTrainingCopyWith<$Res> {
  _$WeekTrainingCopyWithImpl(this._self, this._then);

  final WeekTraining _self;
  final $Res Function(WeekTraining) _then;

/// Create a copy of WeekTraining
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? weekday = freezed,Object? startMinuteOfDay = freezed,Object? status = null,Object? startedAt = freezed,Object? finishedAt = freezed,Object? logId = freezed,Object? isExtra = null,}) {
  return _then(WeekTraining(
weekday: freezed == weekday ? _self.weekday : weekday // ignore: cast_nullable_to_non_nullable
as int?,startMinuteOfDay: freezed == startMinuteOfDay ? _self.startMinuteOfDay : startMinuteOfDay // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as WeekTrainingStatus,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,finishedAt: freezed == finishedAt ? _self.finishedAt : finishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,logId: freezed == logId ? _self.logId : logId // ignore: cast_nullable_to_non_nullable
as String?,isExtra: null == isExtra ? _self.isExtra : isExtra // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WeekTraining].
extension WeekTrainingPatterns on WeekTraining {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeekTraining value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeekTraining() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeekTraining value)  $default,){
final _that = this;
switch (_that) {
case _WeekTraining():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeekTraining value)?  $default,){
final _that = this;
switch (_that) {
case _WeekTraining() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? weekday,  int? startMinuteOfDay,  WeekTrainingStatus status,  DateTime? startedAt,  DateTime? finishedAt,  String? logId,  bool isExtra)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeekTraining() when $default != null:
return $default(_that.weekday,_that.startMinuteOfDay,_that.status,_that.startedAt,_that.finishedAt,_that.logId,_that.isExtra);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? weekday,  int? startMinuteOfDay,  WeekTrainingStatus status,  DateTime? startedAt,  DateTime? finishedAt,  String? logId,  bool isExtra)  $default,) {final _that = this;
switch (_that) {
case _WeekTraining():
return $default(_that.weekday,_that.startMinuteOfDay,_that.status,_that.startedAt,_that.finishedAt,_that.logId,_that.isExtra);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? weekday,  int? startMinuteOfDay,  WeekTrainingStatus status,  DateTime? startedAt,  DateTime? finishedAt,  String? logId,  bool isExtra)?  $default,) {final _that = this;
switch (_that) {
case _WeekTraining() when $default != null:
return $default(_that.weekday,_that.startMinuteOfDay,_that.status,_that.startedAt,_that.finishedAt,_that.logId,_that.isExtra);case _:
  return null;

}
}

}

/// @nodoc


class _WeekTraining extends WeekTraining {
  const _WeekTraining({this.weekday, this.startMinuteOfDay, this.status = WeekTrainingStatus.planned, this.startedAt, this.finishedAt, this.logId, this.isExtra = false}): super._();
  

/// [DateTime.monday] (1) to [DateTime.sunday] (7); null while the
/// training has no day yet.
@override final  int? weekday;
/// Minutes since midnight, e.g. 1080 for 18:00; null without a day.
@override final  int? startMinuteOfDay;
@override@JsonKey() final  WeekTrainingStatus status;
/// When it was started; null when it was not, also for one set done by
/// hand.
@override final  DateTime? startedAt;
/// When it was ended or set done.
@override final  DateTime? finishedAt;
/// The id under which what became of it is kept, with what was done in
/// it; null while it is planned.
@override final  String? logId;
/// Whether it is an extra training: one done on a day without a
/// training in the plan, beside the trainings of the week.
@override@JsonKey() final  bool isExtra;

/// Create a copy of WeekTraining
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeekTrainingCopyWith<_WeekTraining> get copyWith => __$WeekTrainingCopyWithImpl<_WeekTraining>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeekTraining&&(identical(other.weekday, weekday) || other.weekday == weekday)&&(identical(other.startMinuteOfDay, startMinuteOfDay) || other.startMinuteOfDay == startMinuteOfDay)&&(identical(other.status, status) || other.status == status)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.finishedAt, finishedAt) || other.finishedAt == finishedAt)&&(identical(other.logId, logId) || other.logId == logId)&&(identical(other.isExtra, isExtra) || other.isExtra == isExtra));
}


@override
int get hashCode {
    return Object.hash(runtimeType,weekday,startMinuteOfDay,status,startedAt,finishedAt,logId,isExtra);
}

@override
String toString() {
    return 'WeekTraining(weekday: $weekday, startMinuteOfDay: $startMinuteOfDay, status: $status, startedAt: $startedAt, finishedAt: $finishedAt, logId: $logId, isExtra: $isExtra)';
}


}

/// @nodoc
abstract mixin class _$WeekTrainingCopyWith<$Res> implements $WeekTrainingCopyWith<$Res> {
  factory _$WeekTrainingCopyWith(_WeekTraining value, $Res Function(_WeekTraining) _then) = __$WeekTrainingCopyWithImpl;
@override @useResult
$Res call({
 int? weekday, int? startMinuteOfDay, WeekTrainingStatus status, DateTime? startedAt, DateTime? finishedAt, String? logId, bool isExtra
});




}
/// @nodoc
class __$WeekTrainingCopyWithImpl<$Res>
    implements _$WeekTrainingCopyWith<$Res> {
  __$WeekTrainingCopyWithImpl(this._self, this._then);

  final _WeekTraining _self;
  final $Res Function(_WeekTraining) _then;

/// Create a copy of WeekTraining
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? weekday = freezed,Object? startMinuteOfDay = freezed,Object? status = null,Object? startedAt = freezed,Object? finishedAt = freezed,Object? logId = freezed,Object? isExtra = null,}) {
  return _then(_WeekTraining(
weekday: freezed == weekday ? _self.weekday : weekday // ignore: cast_nullable_to_non_nullable
as int?,startMinuteOfDay: freezed == startMinuteOfDay ? _self.startMinuteOfDay : startMinuteOfDay // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as WeekTrainingStatus,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,finishedAt: freezed == finishedAt ? _self.finishedAt : finishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,logId: freezed == logId ? _self.logId : logId // ignore: cast_nullable_to_non_nullable
as String?,isExtra: null == isExtra ? _self.isExtra : isExtra // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$WeekPlan {

/// The Monday the week starts on.
 DateTime get start;/// One per day at most; the ones without a day come in any place.
 List<WeekTraining> get trainings;/// The extra trainings, each on a day without one of [trainings]:
/// going on or done. They are not counted among the trainings of the
/// week.
 List<WeekTraining> get extras;
/// Create a copy of WeekPlan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeekPlanCopyWith<WeekPlan> get copyWith => _$WeekPlanCopyWithImpl<WeekPlan>(this as WeekPlan, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WeekPlan;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeekPlan&&(identical(other.start, _this.start) || other.start == _this.start)&&const DeepCollectionEquality().equals(other.trainings, _this.trainings)&&const DeepCollectionEquality().equals(other.extras, _this.extras));
}


@override
int get hashCode {
  final _this = this as WeekPlan;
  return Object.hash(runtimeType,_this.start,const DeepCollectionEquality().hash(_this.trainings),const DeepCollectionEquality().hash(_this.extras));
}

@override
String toString() {
  final _this = this as WeekPlan;
  return 'WeekPlan(start: ${_this.start}, trainings: ${_this.trainings}, extras: ${_this.extras})';
}


}

/// @nodoc
abstract mixin class $WeekPlanCopyWith<$Res>  {
  factory $WeekPlanCopyWith(WeekPlan value, $Res Function(WeekPlan) _then) = _$WeekPlanCopyWithImpl;
@useResult
$Res call({
 DateTime start, List<WeekTraining> trainings, List<WeekTraining> extras
});




}
/// @nodoc
class _$WeekPlanCopyWithImpl<$Res>
    implements $WeekPlanCopyWith<$Res> {
  _$WeekPlanCopyWithImpl(this._self, this._then);

  final WeekPlan _self;
  final $Res Function(WeekPlan) _then;

/// Create a copy of WeekPlan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? start = null,Object? trainings = null,Object? extras = null,}) {
  return _then(WeekPlan(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime,trainings: null == trainings ? _self.trainings : trainings // ignore: cast_nullable_to_non_nullable
as List<WeekTraining>,extras: null == extras ? _self.extras : extras // ignore: cast_nullable_to_non_nullable
as List<WeekTraining>,
  ));
}

}


/// Adds pattern-matching-related methods to [WeekPlan].
extension WeekPlanPatterns on WeekPlan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeekPlan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeekPlan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeekPlan value)  $default,){
final _that = this;
switch (_that) {
case _WeekPlan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeekPlan value)?  $default,){
final _that = this;
switch (_that) {
case _WeekPlan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime start,  List<WeekTraining> trainings,  List<WeekTraining> extras)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeekPlan() when $default != null:
return $default(_that.start,_that.trainings,_that.extras);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime start,  List<WeekTraining> trainings,  List<WeekTraining> extras)  $default,) {final _that = this;
switch (_that) {
case _WeekPlan():
return $default(_that.start,_that.trainings,_that.extras);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime start,  List<WeekTraining> trainings,  List<WeekTraining> extras)?  $default,) {final _that = this;
switch (_that) {
case _WeekPlan() when $default != null:
return $default(_that.start,_that.trainings,_that.extras);case _:
  return null;

}
}

}

/// @nodoc


class _WeekPlan extends WeekPlan {
  const _WeekPlan({required this.start, required  List<WeekTraining> trainings,  List<WeekTraining> extras = const []}): _trainings = trainings,_extras = extras,super._();
  

/// The Monday the week starts on.
@override final  DateTime start;
/// One per day at most; the ones without a day come in any place.
 final  List<WeekTraining> _trainings;
/// One per day at most; the ones without a day come in any place.
@override List<WeekTraining> get trainings {
  if (_trainings is EqualUnmodifiableListView) return _trainings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_trainings);
}

/// The extra trainings, each on a day without one of [trainings]:
/// going on or done. They are not counted among the trainings of the
/// week.
 final  List<WeekTraining> _extras;
/// The extra trainings, each on a day without one of [trainings]:
/// going on or done. They are not counted among the trainings of the
/// week.
@override@JsonKey() List<WeekTraining> get extras {
  if (_extras is EqualUnmodifiableListView) return _extras;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_extras);
}


/// Create a copy of WeekPlan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeekPlanCopyWith<_WeekPlan> get copyWith => __$WeekPlanCopyWithImpl<_WeekPlan>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeekPlan&&(identical(other.start, start) || other.start == start)&&const DeepCollectionEquality().equals(other.trainings, _trainings)&&const DeepCollectionEquality().equals(other.extras, _extras));
}


@override
int get hashCode {
    return Object.hash(runtimeType,start,const DeepCollectionEquality().hash(_trainings),const DeepCollectionEquality().hash(_extras));
}

@override
String toString() {
    return 'WeekPlan(start: $start, trainings: $trainings, extras: $extras)';
}


}

/// @nodoc
abstract mixin class _$WeekPlanCopyWith<$Res> implements $WeekPlanCopyWith<$Res> {
  factory _$WeekPlanCopyWith(_WeekPlan value, $Res Function(_WeekPlan) _then) = __$WeekPlanCopyWithImpl;
@override @useResult
$Res call({
 DateTime start, List<WeekTraining> trainings, List<WeekTraining> extras
});




}
/// @nodoc
class __$WeekPlanCopyWithImpl<$Res>
    implements _$WeekPlanCopyWith<$Res> {
  __$WeekPlanCopyWithImpl(this._self, this._then);

  final _WeekPlan _self;
  final $Res Function(_WeekPlan) _then;

/// Create a copy of WeekPlan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? start = null,Object? trainings = null,Object? extras = null,}) {
  return _then(_WeekPlan(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime,trainings: null == trainings ? _self._trainings : trainings // ignore: cast_nullable_to_non_nullable
as List<WeekTraining>,extras: null == extras ? _self._extras : extras // ignore: cast_nullable_to_non_nullable
as List<WeekTraining>,
  ));
}


}

// dart format on
