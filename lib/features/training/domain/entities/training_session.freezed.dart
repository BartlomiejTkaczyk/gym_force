// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'training_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LoggedSet {

 double? get weightKg; int? get reps;/// How it felt; null until the user says.
 SetRating? get rating;/// When its result was saved.
 DateTime? get savedAt;
/// Create a copy of LoggedSet
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoggedSetCopyWith<LoggedSet> get copyWith => _$LoggedSetCopyWithImpl<LoggedSet>(this as LoggedSet, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LoggedSet;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoggedSet&&(identical(other.weightKg, _this.weightKg) || other.weightKg == _this.weightKg)&&(identical(other.reps, _this.reps) || other.reps == _this.reps)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.savedAt, _this.savedAt) || other.savedAt == _this.savedAt));
}


@override
int get hashCode {
  final _this = this as LoggedSet;
  return Object.hash(runtimeType,_this.weightKg,_this.reps,_this.rating,_this.savedAt);
}

@override
String toString() {
  final _this = this as LoggedSet;
  return 'LoggedSet(weightKg: ${_this.weightKg}, reps: ${_this.reps}, rating: ${_this.rating}, savedAt: ${_this.savedAt})';
}


}

/// @nodoc
abstract mixin class $LoggedSetCopyWith<$Res>  {
  factory $LoggedSetCopyWith(LoggedSet value, $Res Function(LoggedSet) _then) = _$LoggedSetCopyWithImpl;
@useResult
$Res call({
 double? weightKg, int? reps, SetRating? rating, DateTime? savedAt
});




}
/// @nodoc
class _$LoggedSetCopyWithImpl<$Res>
    implements $LoggedSetCopyWith<$Res> {
  _$LoggedSetCopyWithImpl(this._self, this._then);

  final LoggedSet _self;
  final $Res Function(LoggedSet) _then;

/// Create a copy of LoggedSet
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? weightKg = freezed,Object? reps = freezed,Object? rating = freezed,Object? savedAt = freezed,}) {
  return _then(LoggedSet(
weightKg: freezed == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double?,reps: freezed == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as int?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as SetRating?,savedAt: freezed == savedAt ? _self.savedAt : savedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [LoggedSet].
extension LoggedSetPatterns on LoggedSet {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoggedSet value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoggedSet() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoggedSet value)  $default,){
final _that = this;
switch (_that) {
case _LoggedSet():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoggedSet value)?  $default,){
final _that = this;
switch (_that) {
case _LoggedSet() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double? weightKg,  int? reps,  SetRating? rating,  DateTime? savedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoggedSet() when $default != null:
return $default(_that.weightKg,_that.reps,_that.rating,_that.savedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double? weightKg,  int? reps,  SetRating? rating,  DateTime? savedAt)  $default,) {final _that = this;
switch (_that) {
case _LoggedSet():
return $default(_that.weightKg,_that.reps,_that.rating,_that.savedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double? weightKg,  int? reps,  SetRating? rating,  DateTime? savedAt)?  $default,) {final _that = this;
switch (_that) {
case _LoggedSet() when $default != null:
return $default(_that.weightKg,_that.reps,_that.rating,_that.savedAt);case _:
  return null;

}
}

}

/// @nodoc


class _LoggedSet extends LoggedSet {
  const _LoggedSet({this.weightKg, this.reps, this.rating, this.savedAt}): super._();
  

@override final  double? weightKg;
@override final  int? reps;
/// How it felt; null until the user says.
@override final  SetRating? rating;
/// When its result was saved.
@override final  DateTime? savedAt;

/// Create a copy of LoggedSet
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoggedSetCopyWith<_LoggedSet> get copyWith => __$LoggedSetCopyWithImpl<_LoggedSet>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoggedSet&&(identical(other.weightKg, weightKg) || other.weightKg == weightKg)&&(identical(other.reps, reps) || other.reps == reps)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.savedAt, savedAt) || other.savedAt == savedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,weightKg,reps,rating,savedAt);
}

@override
String toString() {
    return 'LoggedSet(weightKg: $weightKg, reps: $reps, rating: $rating, savedAt: $savedAt)';
}


}

/// @nodoc
abstract mixin class _$LoggedSetCopyWith<$Res> implements $LoggedSetCopyWith<$Res> {
  factory _$LoggedSetCopyWith(_LoggedSet value, $Res Function(_LoggedSet) _then) = __$LoggedSetCopyWithImpl;
@override @useResult
$Res call({
 double? weightKg, int? reps, SetRating? rating, DateTime? savedAt
});




}
/// @nodoc
class __$LoggedSetCopyWithImpl<$Res>
    implements _$LoggedSetCopyWith<$Res> {
  __$LoggedSetCopyWithImpl(this._self, this._then);

  final _LoggedSet _self;
  final $Res Function(_LoggedSet) _then;

/// Create a copy of LoggedSet
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? weightKg = freezed,Object? reps = freezed,Object? rating = freezed,Object? savedAt = freezed,}) {
  return _then(_LoggedSet(
weightKg: freezed == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double?,reps: freezed == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as int?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as SetRating?,savedAt: freezed == savedAt ? _self.savedAt : savedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$SetRest {

 DateTime get startedAt; DateTime get endsAt;
/// Create a copy of SetRest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetRestCopyWith<SetRest> get copyWith => _$SetRestCopyWithImpl<SetRest>(this as SetRest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SetRest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SetRest&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt));
}


@override
int get hashCode {
  final _this = this as SetRest;
  return Object.hash(runtimeType,_this.startedAt,_this.endsAt);
}

@override
String toString() {
  final _this = this as SetRest;
  return 'SetRest(startedAt: ${_this.startedAt}, endsAt: ${_this.endsAt})';
}


}

/// @nodoc
abstract mixin class $SetRestCopyWith<$Res>  {
  factory $SetRestCopyWith(SetRest value, $Res Function(SetRest) _then) = _$SetRestCopyWithImpl;
@useResult
$Res call({
 DateTime startedAt, DateTime endsAt
});




}
/// @nodoc
class _$SetRestCopyWithImpl<$Res>
    implements $SetRestCopyWith<$Res> {
  _$SetRestCopyWithImpl(this._self, this._then);

  final SetRest _self;
  final $Res Function(SetRest) _then;

/// Create a copy of SetRest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? startedAt = null,Object? endsAt = null,}) {
  return _then(SetRest(
startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [SetRest].
extension SetRestPatterns on SetRest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SetRest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SetRest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SetRest value)  $default,){
final _that = this;
switch (_that) {
case _SetRest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SetRest value)?  $default,){
final _that = this;
switch (_that) {
case _SetRest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime startedAt,  DateTime endsAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SetRest() when $default != null:
return $default(_that.startedAt,_that.endsAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime startedAt,  DateTime endsAt)  $default,) {final _that = this;
switch (_that) {
case _SetRest():
return $default(_that.startedAt,_that.endsAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime startedAt,  DateTime endsAt)?  $default,) {final _that = this;
switch (_that) {
case _SetRest() when $default != null:
return $default(_that.startedAt,_that.endsAt);case _:
  return null;

}
}

}

/// @nodoc


class _SetRest extends SetRest {
  const _SetRest({required this.startedAt, required this.endsAt}): super._();
  

@override final  DateTime startedAt;
@override final  DateTime endsAt;

/// Create a copy of SetRest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetRestCopyWith<_SetRest> get copyWith => __$SetRestCopyWithImpl<_SetRest>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetRest&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,startedAt,endsAt);
}

@override
String toString() {
    return 'SetRest(startedAt: $startedAt, endsAt: $endsAt)';
}


}

/// @nodoc
abstract mixin class _$SetRestCopyWith<$Res> implements $SetRestCopyWith<$Res> {
  factory _$SetRestCopyWith(_SetRest value, $Res Function(_SetRest) _then) = __$SetRestCopyWithImpl;
@override @useResult
$Res call({
 DateTime startedAt, DateTime endsAt
});




}
/// @nodoc
class __$SetRestCopyWithImpl<$Res>
    implements _$SetRestCopyWith<$Res> {
  __$SetRestCopyWithImpl(this._self, this._then);

  final _SetRest _self;
  final $Res Function(_SetRest) _then;

/// Create a copy of SetRest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? startedAt = null,Object? endsAt = null,}) {
  return _then(_SetRest(
startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$ExerciseLog {

/// One per set of the plan.
 List<LoggedSet> get sets;/// The rest after each set but the last; null until it starts.
 List<SetRest?> get rests;
/// Create a copy of ExerciseLog
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExerciseLogCopyWith<ExerciseLog> get copyWith => _$ExerciseLogCopyWithImpl<ExerciseLog>(this as ExerciseLog, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ExerciseLog;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExerciseLog&&const DeepCollectionEquality().equals(other.sets, _this.sets)&&const DeepCollectionEquality().equals(other.rests, _this.rests));
}


@override
int get hashCode {
  final _this = this as ExerciseLog;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.sets),const DeepCollectionEquality().hash(_this.rests));
}

@override
String toString() {
  final _this = this as ExerciseLog;
  return 'ExerciseLog(sets: ${_this.sets}, rests: ${_this.rests})';
}


}

/// @nodoc
abstract mixin class $ExerciseLogCopyWith<$Res>  {
  factory $ExerciseLogCopyWith(ExerciseLog value, $Res Function(ExerciseLog) _then) = _$ExerciseLogCopyWithImpl;
@useResult
$Res call({
 List<LoggedSet> sets, List<SetRest?> rests
});




}
/// @nodoc
class _$ExerciseLogCopyWithImpl<$Res>
    implements $ExerciseLogCopyWith<$Res> {
  _$ExerciseLogCopyWithImpl(this._self, this._then);

  final ExerciseLog _self;
  final $Res Function(ExerciseLog) _then;

/// Create a copy of ExerciseLog
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sets = null,Object? rests = null,}) {
  return _then(ExerciseLog(
sets: null == sets ? _self.sets : sets // ignore: cast_nullable_to_non_nullable
as List<LoggedSet>,rests: null == rests ? _self.rests : rests // ignore: cast_nullable_to_non_nullable
as List<SetRest?>,
  ));
}

}


/// Adds pattern-matching-related methods to [ExerciseLog].
extension ExerciseLogPatterns on ExerciseLog {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExerciseLog value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExerciseLog() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExerciseLog value)  $default,){
final _that = this;
switch (_that) {
case _ExerciseLog():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExerciseLog value)?  $default,){
final _that = this;
switch (_that) {
case _ExerciseLog() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<LoggedSet> sets,  List<SetRest?> rests)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExerciseLog() when $default != null:
return $default(_that.sets,_that.rests);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<LoggedSet> sets,  List<SetRest?> rests)  $default,) {final _that = this;
switch (_that) {
case _ExerciseLog():
return $default(_that.sets,_that.rests);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<LoggedSet> sets,  List<SetRest?> rests)?  $default,) {final _that = this;
switch (_that) {
case _ExerciseLog() when $default != null:
return $default(_that.sets,_that.rests);case _:
  return null;

}
}

}

/// @nodoc


class _ExerciseLog extends ExerciseLog {
  const _ExerciseLog({required  List<LoggedSet> sets, required  List<SetRest?> rests}): _sets = sets,_rests = rests,super._();
  

/// One per set of the plan.
 final  List<LoggedSet> _sets;
/// One per set of the plan.
@override List<LoggedSet> get sets {
  if (_sets is EqualUnmodifiableListView) return _sets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sets);
}

/// The rest after each set but the last; null until it starts.
 final  List<SetRest?> _rests;
/// The rest after each set but the last; null until it starts.
@override List<SetRest?> get rests {
  if (_rests is EqualUnmodifiableListView) return _rests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rests);
}


/// Create a copy of ExerciseLog
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExerciseLogCopyWith<_ExerciseLog> get copyWith => __$ExerciseLogCopyWithImpl<_ExerciseLog>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExerciseLog&&const DeepCollectionEquality().equals(other.sets, _sets)&&const DeepCollectionEquality().equals(other.rests, _rests));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_sets),const DeepCollectionEquality().hash(_rests));
}

@override
String toString() {
    return 'ExerciseLog(sets: $sets, rests: $rests)';
}


}

/// @nodoc
abstract mixin class _$ExerciseLogCopyWith<$Res> implements $ExerciseLogCopyWith<$Res> {
  factory _$ExerciseLogCopyWith(_ExerciseLog value, $Res Function(_ExerciseLog) _then) = __$ExerciseLogCopyWithImpl;
@override @useResult
$Res call({
 List<LoggedSet> sets, List<SetRest?> rests
});




}
/// @nodoc
class __$ExerciseLogCopyWithImpl<$Res>
    implements _$ExerciseLogCopyWith<$Res> {
  __$ExerciseLogCopyWithImpl(this._self, this._then);

  final _ExerciseLog _self;
  final $Res Function(_ExerciseLog) _then;

/// Create a copy of ExerciseLog
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sets = null,Object? rests = null,}) {
  return _then(_ExerciseLog(
sets: null == sets ? _self._sets : sets // ignore: cast_nullable_to_non_nullable
as List<LoggedSet>,rests: null == rests ? _self._rests : rests // ignore: cast_nullable_to_non_nullable
as List<SetRest?>,
  ));
}


}

/// @nodoc
mixin _$TrainingSession {

/// The id of the training's log, under which it is kept.
 String get id; SessionPlan get plan;/// The exercise shown; the first one when it is not in the plan.
 String? get openExerciseId;/// By exercise id; an exercise without one has nothing done yet.
 Map<String, ExerciseLog> get logs;
/// Create a copy of TrainingSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrainingSessionCopyWith<TrainingSession> get copyWith => _$TrainingSessionCopyWithImpl<TrainingSession>(this as TrainingSession, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TrainingSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrainingSession&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.plan, _this.plan) || other.plan == _this.plan)&&(identical(other.openExerciseId, _this.openExerciseId) || other.openExerciseId == _this.openExerciseId)&&const DeepCollectionEquality().equals(other.logs, _this.logs));
}


@override
int get hashCode {
  final _this = this as TrainingSession;
  return Object.hash(runtimeType,_this.id,_this.plan,_this.openExerciseId,const DeepCollectionEquality().hash(_this.logs));
}

@override
String toString() {
  final _this = this as TrainingSession;
  return 'TrainingSession(id: ${_this.id}, plan: ${_this.plan}, openExerciseId: ${_this.openExerciseId}, logs: ${_this.logs})';
}


}

/// @nodoc
abstract mixin class $TrainingSessionCopyWith<$Res>  {
  factory $TrainingSessionCopyWith(TrainingSession value, $Res Function(TrainingSession) _then) = _$TrainingSessionCopyWithImpl;
@useResult
$Res call({
 String id, SessionPlan plan, String? openExerciseId, Map<String, ExerciseLog> logs
});


$SessionPlanCopyWith<$Res> get plan;

}
/// @nodoc
class _$TrainingSessionCopyWithImpl<$Res>
    implements $TrainingSessionCopyWith<$Res> {
  _$TrainingSessionCopyWithImpl(this._self, this._then);

  final TrainingSession _self;
  final $Res Function(TrainingSession) _then;

/// Create a copy of TrainingSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? plan = null,Object? openExerciseId = freezed,Object? logs = null,}) {
  return _then(TrainingSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,plan: null == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as SessionPlan,openExerciseId: freezed == openExerciseId ? _self.openExerciseId : openExerciseId // ignore: cast_nullable_to_non_nullable
as String?,logs: null == logs ? _self.logs : logs // ignore: cast_nullable_to_non_nullable
as Map<String, ExerciseLog>,
  ));
}
/// Create a copy of TrainingSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionPlanCopyWith<$Res> get plan {
  
  return $SessionPlanCopyWith<$Res>(_self.plan, (value) {
    return _then(_self.copyWith(plan: value));
  });
}
}


/// Adds pattern-matching-related methods to [TrainingSession].
extension TrainingSessionPatterns on TrainingSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrainingSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrainingSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrainingSession value)  $default,){
final _that = this;
switch (_that) {
case _TrainingSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrainingSession value)?  $default,){
final _that = this;
switch (_that) {
case _TrainingSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  SessionPlan plan,  String? openExerciseId,  Map<String, ExerciseLog> logs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrainingSession() when $default != null:
return $default(_that.id,_that.plan,_that.openExerciseId,_that.logs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  SessionPlan plan,  String? openExerciseId,  Map<String, ExerciseLog> logs)  $default,) {final _that = this;
switch (_that) {
case _TrainingSession():
return $default(_that.id,_that.plan,_that.openExerciseId,_that.logs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  SessionPlan plan,  String? openExerciseId,  Map<String, ExerciseLog> logs)?  $default,) {final _that = this;
switch (_that) {
case _TrainingSession() when $default != null:
return $default(_that.id,_that.plan,_that.openExerciseId,_that.logs);case _:
  return null;

}
}

}

/// @nodoc


class _TrainingSession extends TrainingSession {
  const _TrainingSession({required this.id, required this.plan, this.openExerciseId,  Map<String, ExerciseLog> logs = const {}}): _logs = logs,super._();
  

/// The id of the training's log, under which it is kept.
@override final  String id;
@override final  SessionPlan plan;
/// The exercise shown; the first one when it is not in the plan.
@override final  String? openExerciseId;
/// By exercise id; an exercise without one has nothing done yet.
 final  Map<String, ExerciseLog> _logs;
/// By exercise id; an exercise without one has nothing done yet.
@override@JsonKey() Map<String, ExerciseLog> get logs {
  if (_logs is EqualUnmodifiableMapView) return _logs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_logs);
}


/// Create a copy of TrainingSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrainingSessionCopyWith<_TrainingSession> get copyWith => __$TrainingSessionCopyWithImpl<_TrainingSession>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrainingSession&&(identical(other.id, id) || other.id == id)&&(identical(other.plan, plan) || other.plan == plan)&&(identical(other.openExerciseId, openExerciseId) || other.openExerciseId == openExerciseId)&&const DeepCollectionEquality().equals(other.logs, _logs));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,plan,openExerciseId,const DeepCollectionEquality().hash(_logs));
}

@override
String toString() {
    return 'TrainingSession(id: $id, plan: $plan, openExerciseId: $openExerciseId, logs: $logs)';
}


}

/// @nodoc
abstract mixin class _$TrainingSessionCopyWith<$Res> implements $TrainingSessionCopyWith<$Res> {
  factory _$TrainingSessionCopyWith(_TrainingSession value, $Res Function(_TrainingSession) _then) = __$TrainingSessionCopyWithImpl;
@override @useResult
$Res call({
 String id, SessionPlan plan, String? openExerciseId, Map<String, ExerciseLog> logs
});


@override $SessionPlanCopyWith<$Res> get plan;

}
/// @nodoc
class __$TrainingSessionCopyWithImpl<$Res>
    implements _$TrainingSessionCopyWith<$Res> {
  __$TrainingSessionCopyWithImpl(this._self, this._then);

  final _TrainingSession _self;
  final $Res Function(_TrainingSession) _then;

/// Create a copy of TrainingSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? plan = null,Object? openExerciseId = freezed,Object? logs = null,}) {
  return _then(_TrainingSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,plan: null == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as SessionPlan,openExerciseId: freezed == openExerciseId ? _self.openExerciseId : openExerciseId // ignore: cast_nullable_to_non_nullable
as String?,logs: null == logs ? _self._logs : logs // ignore: cast_nullable_to_non_nullable
as Map<String, ExerciseLog>,
  ));
}

/// Create a copy of TrainingSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionPlanCopyWith<$Res> get plan {
  
  return $SessionPlanCopyWith<$Res>(_self.plan, (value) {
    return _then(_self.copyWith(plan: value));
  });
}
}

// dart format on
