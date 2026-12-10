// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_plan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PastSet {

 double get weightKg; int get reps;/// Null when it was not rated.
 SetRating? get rating;
/// Create a copy of PastSet
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PastSetCopyWith<PastSet> get copyWith => _$PastSetCopyWithImpl<PastSet>(this as PastSet, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PastSet;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PastSet&&(identical(other.weightKg, _this.weightKg) || other.weightKg == _this.weightKg)&&(identical(other.reps, _this.reps) || other.reps == _this.reps)&&(identical(other.rating, _this.rating) || other.rating == _this.rating));
}


@override
int get hashCode {
  final _this = this as PastSet;
  return Object.hash(runtimeType,_this.weightKg,_this.reps,_this.rating);
}

@override
String toString() {
  final _this = this as PastSet;
  return 'PastSet(weightKg: ${_this.weightKg}, reps: ${_this.reps}, rating: ${_this.rating})';
}


}

/// @nodoc
abstract mixin class $PastSetCopyWith<$Res>  {
  factory $PastSetCopyWith(PastSet value, $Res Function(PastSet) _then) = _$PastSetCopyWithImpl;
@useResult
$Res call({
 double weightKg, int reps, SetRating? rating
});




}
/// @nodoc
class _$PastSetCopyWithImpl<$Res>
    implements $PastSetCopyWith<$Res> {
  _$PastSetCopyWithImpl(this._self, this._then);

  final PastSet _self;
  final $Res Function(PastSet) _then;

/// Create a copy of PastSet
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? weightKg = null,Object? reps = null,Object? rating = freezed,}) {
  return _then(PastSet(
weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,reps: null == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as int,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as SetRating?,
  ));
}

}


/// Adds pattern-matching-related methods to [PastSet].
extension PastSetPatterns on PastSet {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PastSet value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PastSet() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PastSet value)  $default,){
final _that = this;
switch (_that) {
case _PastSet():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PastSet value)?  $default,){
final _that = this;
switch (_that) {
case _PastSet() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double weightKg,  int reps,  SetRating? rating)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PastSet() when $default != null:
return $default(_that.weightKg,_that.reps,_that.rating);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double weightKg,  int reps,  SetRating? rating)  $default,) {final _that = this;
switch (_that) {
case _PastSet():
return $default(_that.weightKg,_that.reps,_that.rating);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double weightKg,  int reps,  SetRating? rating)?  $default,) {final _that = this;
switch (_that) {
case _PastSet() when $default != null:
return $default(_that.weightKg,_that.reps,_that.rating);case _:
  return null;

}
}

}

/// @nodoc


class _PastSet implements PastSet {
  const _PastSet({required this.weightKg, required this.reps, this.rating});
  

@override final  double weightKg;
@override final  int reps;
/// Null when it was not rated.
@override final  SetRating? rating;

/// Create a copy of PastSet
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PastSetCopyWith<_PastSet> get copyWith => __$PastSetCopyWithImpl<_PastSet>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PastSet&&(identical(other.weightKg, weightKg) || other.weightKg == weightKg)&&(identical(other.reps, reps) || other.reps == reps)&&(identical(other.rating, rating) || other.rating == rating));
}


@override
int get hashCode {
    return Object.hash(runtimeType,weightKg,reps,rating);
}

@override
String toString() {
    return 'PastSet(weightKg: $weightKg, reps: $reps, rating: $rating)';
}


}

/// @nodoc
abstract mixin class _$PastSetCopyWith<$Res> implements $PastSetCopyWith<$Res> {
  factory _$PastSetCopyWith(_PastSet value, $Res Function(_PastSet) _then) = __$PastSetCopyWithImpl;
@override @useResult
$Res call({
 double weightKg, int reps, SetRating? rating
});




}
/// @nodoc
class __$PastSetCopyWithImpl<$Res>
    implements _$PastSetCopyWith<$Res> {
  __$PastSetCopyWithImpl(this._self, this._then);

  final _PastSet _self;
  final $Res Function(_PastSet) _then;

/// Create a copy of PastSet
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? weightKg = null,Object? reps = null,Object? rating = freezed,}) {
  return _then(_PastSet(
weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,reps: null == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as int,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as SetRating?,
  ));
}


}

/// @nodoc
mixin _$PastExercise {

 DateTime get date;/// In the order they were done.
 List<PastSet> get sets;
/// Create a copy of PastExercise
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PastExerciseCopyWith<PastExercise> get copyWith => _$PastExerciseCopyWithImpl<PastExercise>(this as PastExercise, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PastExercise;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PastExercise&&(identical(other.date, _this.date) || other.date == _this.date)&&const DeepCollectionEquality().equals(other.sets, _this.sets));
}


@override
int get hashCode {
  final _this = this as PastExercise;
  return Object.hash(runtimeType,_this.date,const DeepCollectionEquality().hash(_this.sets));
}

@override
String toString() {
  final _this = this as PastExercise;
  return 'PastExercise(date: ${_this.date}, sets: ${_this.sets})';
}


}

/// @nodoc
abstract mixin class $PastExerciseCopyWith<$Res>  {
  factory $PastExerciseCopyWith(PastExercise value, $Res Function(PastExercise) _then) = _$PastExerciseCopyWithImpl;
@useResult
$Res call({
 DateTime date, List<PastSet> sets
});




}
/// @nodoc
class _$PastExerciseCopyWithImpl<$Res>
    implements $PastExerciseCopyWith<$Res> {
  _$PastExerciseCopyWithImpl(this._self, this._then);

  final PastExercise _self;
  final $Res Function(PastExercise) _then;

/// Create a copy of PastExercise
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? sets = null,}) {
  return _then(PastExercise(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,sets: null == sets ? _self.sets : sets // ignore: cast_nullable_to_non_nullable
as List<PastSet>,
  ));
}

}


/// Adds pattern-matching-related methods to [PastExercise].
extension PastExercisePatterns on PastExercise {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PastExercise value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PastExercise() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PastExercise value)  $default,){
final _that = this;
switch (_that) {
case _PastExercise():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PastExercise value)?  $default,){
final _that = this;
switch (_that) {
case _PastExercise() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  List<PastSet> sets)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PastExercise() when $default != null:
return $default(_that.date,_that.sets);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  List<PastSet> sets)  $default,) {final _that = this;
switch (_that) {
case _PastExercise():
return $default(_that.date,_that.sets);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  List<PastSet> sets)?  $default,) {final _that = this;
switch (_that) {
case _PastExercise() when $default != null:
return $default(_that.date,_that.sets);case _:
  return null;

}
}

}

/// @nodoc


class _PastExercise implements PastExercise {
  const _PastExercise({required this.date, required  List<PastSet> sets}): _sets = sets;
  

@override final  DateTime date;
/// In the order they were done.
 final  List<PastSet> _sets;
/// In the order they were done.
@override List<PastSet> get sets {
  if (_sets is EqualUnmodifiableListView) return _sets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sets);
}


/// Create a copy of PastExercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PastExerciseCopyWith<_PastExercise> get copyWith => __$PastExerciseCopyWithImpl<_PastExercise>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PastExercise&&(identical(other.date, date) || other.date == date)&&const DeepCollectionEquality().equals(other.sets, _sets));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date,const DeepCollectionEquality().hash(_sets));
}

@override
String toString() {
    return 'PastExercise(date: $date, sets: $sets)';
}


}

/// @nodoc
abstract mixin class _$PastExerciseCopyWith<$Res> implements $PastExerciseCopyWith<$Res> {
  factory _$PastExerciseCopyWith(_PastExercise value, $Res Function(_PastExercise) _then) = __$PastExerciseCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, List<PastSet> sets
});




}
/// @nodoc
class __$PastExerciseCopyWithImpl<$Res>
    implements _$PastExerciseCopyWith<$Res> {
  __$PastExerciseCopyWithImpl(this._self, this._then);

  final _PastExercise _self;
  final $Res Function(_PastExercise) _then;

/// Create a copy of PastExercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? sets = null,}) {
  return _then(_PastExercise(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,sets: null == sets ? _self._sets : sets // ignore: cast_nullable_to_non_nullable
as List<PastSet>,
  ));
}


}

/// @nodoc
mixin _$SessionPhoto {

 String get id;/// What the photo shows; empty when not described.
 String get caption;
/// Create a copy of SessionPhoto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionPhotoCopyWith<SessionPhoto> get copyWith => _$SessionPhotoCopyWithImpl<SessionPhoto>(this as SessionPhoto, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SessionPhoto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionPhoto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.caption, _this.caption) || other.caption == _this.caption));
}


@override
int get hashCode {
  final _this = this as SessionPhoto;
  return Object.hash(runtimeType,_this.id,_this.caption);
}

@override
String toString() {
  final _this = this as SessionPhoto;
  return 'SessionPhoto(id: ${_this.id}, caption: ${_this.caption})';
}


}

/// @nodoc
abstract mixin class $SessionPhotoCopyWith<$Res>  {
  factory $SessionPhotoCopyWith(SessionPhoto value, $Res Function(SessionPhoto) _then) = _$SessionPhotoCopyWithImpl;
@useResult
$Res call({
 String id, String caption
});




}
/// @nodoc
class _$SessionPhotoCopyWithImpl<$Res>
    implements $SessionPhotoCopyWith<$Res> {
  _$SessionPhotoCopyWithImpl(this._self, this._then);

  final SessionPhoto _self;
  final $Res Function(SessionPhoto) _then;

/// Create a copy of SessionPhoto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? caption = null,}) {
  return _then(SessionPhoto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,caption: null == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionPhoto].
extension SessionPhotoPatterns on SessionPhoto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionPhoto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionPhoto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionPhoto value)  $default,){
final _that = this;
switch (_that) {
case _SessionPhoto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionPhoto value)?  $default,){
final _that = this;
switch (_that) {
case _SessionPhoto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String caption)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionPhoto() when $default != null:
return $default(_that.id,_that.caption);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String caption)  $default,) {final _that = this;
switch (_that) {
case _SessionPhoto():
return $default(_that.id,_that.caption);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String caption)?  $default,) {final _that = this;
switch (_that) {
case _SessionPhoto() when $default != null:
return $default(_that.id,_that.caption);case _:
  return null;

}
}

}

/// @nodoc


class _SessionPhoto implements SessionPhoto {
  const _SessionPhoto({required this.id, required this.caption});
  

@override final  String id;
/// What the photo shows; empty when not described.
@override final  String caption;

/// Create a copy of SessionPhoto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionPhotoCopyWith<_SessionPhoto> get copyWith => __$SessionPhotoCopyWithImpl<_SessionPhoto>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionPhoto&&(identical(other.id, id) || other.id == id)&&(identical(other.caption, caption) || other.caption == caption));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,caption);
}

@override
String toString() {
    return 'SessionPhoto(id: $id, caption: $caption)';
}


}

/// @nodoc
abstract mixin class _$SessionPhotoCopyWith<$Res> implements $SessionPhotoCopyWith<$Res> {
  factory _$SessionPhotoCopyWith(_SessionPhoto value, $Res Function(_SessionPhoto) _then) = __$SessionPhotoCopyWithImpl;
@override @useResult
$Res call({
 String id, String caption
});




}
/// @nodoc
class __$SessionPhotoCopyWithImpl<$Res>
    implements _$SessionPhotoCopyWith<$Res> {
  __$SessionPhotoCopyWithImpl(this._self, this._then);

  final _SessionPhoto _self;
  final $Res Function(_SessionPhoto) _then;

/// Create a copy of SessionPhoto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? caption = null,}) {
  return _then(_SessionPhoto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,caption: null == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$SessionExercise {

 String get id; String get name; int get sets;/// The repetitions of a set as typed in the plan, e.g. "10" or "8–10".
 String get reps;/// How to do the exercise, step by step; empty when not described.
 List<String> get steps; String? get videoUrl;/// The rest after each set but the last.
 int get restSeconds;/// In the order of the gallery.
 List<SessionPhoto> get photos;/// The earlier trainings with this exercise, the latest first.
 List<PastExercise> get history;
/// Create a copy of SessionExercise
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionExerciseCopyWith<SessionExercise> get copyWith => _$SessionExerciseCopyWithImpl<SessionExercise>(this as SessionExercise, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SessionExercise;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionExercise&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.sets, _this.sets) || other.sets == _this.sets)&&(identical(other.reps, _this.reps) || other.reps == _this.reps)&&const DeepCollectionEquality().equals(other.steps, _this.steps)&&(identical(other.videoUrl, _this.videoUrl) || other.videoUrl == _this.videoUrl)&&(identical(other.restSeconds, _this.restSeconds) || other.restSeconds == _this.restSeconds)&&const DeepCollectionEquality().equals(other.photos, _this.photos)&&const DeepCollectionEquality().equals(other.history, _this.history));
}


@override
int get hashCode {
  final _this = this as SessionExercise;
  return Object.hash(runtimeType,_this.id,_this.name,_this.sets,_this.reps,const DeepCollectionEquality().hash(_this.steps),_this.videoUrl,_this.restSeconds,const DeepCollectionEquality().hash(_this.photos),const DeepCollectionEquality().hash(_this.history));
}

@override
String toString() {
  final _this = this as SessionExercise;
  return 'SessionExercise(id: ${_this.id}, name: ${_this.name}, sets: ${_this.sets}, reps: ${_this.reps}, steps: ${_this.steps}, videoUrl: ${_this.videoUrl}, restSeconds: ${_this.restSeconds}, photos: ${_this.photos}, history: ${_this.history})';
}


}

/// @nodoc
abstract mixin class $SessionExerciseCopyWith<$Res>  {
  factory $SessionExerciseCopyWith(SessionExercise value, $Res Function(SessionExercise) _then) = _$SessionExerciseCopyWithImpl;
@useResult
$Res call({
 String id, String name, int sets, String reps, List<String> steps, String? videoUrl, int restSeconds, List<SessionPhoto> photos, List<PastExercise> history
});




}
/// @nodoc
class _$SessionExerciseCopyWithImpl<$Res>
    implements $SessionExerciseCopyWith<$Res> {
  _$SessionExerciseCopyWithImpl(this._self, this._then);

  final SessionExercise _self;
  final $Res Function(SessionExercise) _then;

/// Create a copy of SessionExercise
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? sets = null,Object? reps = null,Object? steps = null,Object? videoUrl = freezed,Object? restSeconds = null,Object? photos = null,Object? history = null,}) {
  return _then(SessionExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sets: null == sets ? _self.sets : sets // ignore: cast_nullable_to_non_nullable
as int,reps: null == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as String,steps: null == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as List<String>,videoUrl: freezed == videoUrl ? _self.videoUrl : videoUrl // ignore: cast_nullable_to_non_nullable
as String?,restSeconds: null == restSeconds ? _self.restSeconds : restSeconds // ignore: cast_nullable_to_non_nullable
as int,photos: null == photos ? _self.photos : photos // ignore: cast_nullable_to_non_nullable
as List<SessionPhoto>,history: null == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as List<PastExercise>,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionExercise].
extension SessionExercisePatterns on SessionExercise {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionExercise value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionExercise() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionExercise value)  $default,){
final _that = this;
switch (_that) {
case _SessionExercise():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionExercise value)?  $default,){
final _that = this;
switch (_that) {
case _SessionExercise() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  int sets,  String reps,  List<String> steps,  String? videoUrl,  int restSeconds,  List<SessionPhoto> photos,  List<PastExercise> history)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionExercise() when $default != null:
return $default(_that.id,_that.name,_that.sets,_that.reps,_that.steps,_that.videoUrl,_that.restSeconds,_that.photos,_that.history);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  int sets,  String reps,  List<String> steps,  String? videoUrl,  int restSeconds,  List<SessionPhoto> photos,  List<PastExercise> history)  $default,) {final _that = this;
switch (_that) {
case _SessionExercise():
return $default(_that.id,_that.name,_that.sets,_that.reps,_that.steps,_that.videoUrl,_that.restSeconds,_that.photos,_that.history);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  int sets,  String reps,  List<String> steps,  String? videoUrl,  int restSeconds,  List<SessionPhoto> photos,  List<PastExercise> history)?  $default,) {final _that = this;
switch (_that) {
case _SessionExercise() when $default != null:
return $default(_that.id,_that.name,_that.sets,_that.reps,_that.steps,_that.videoUrl,_that.restSeconds,_that.photos,_that.history);case _:
  return null;

}
}

}

/// @nodoc


class _SessionExercise extends SessionExercise {
  const _SessionExercise({required this.id, required this.name, required this.sets, required this.reps,  List<String> steps = const [], this.videoUrl, required this.restSeconds,  List<SessionPhoto> photos = const [],  List<PastExercise> history = const []}): _steps = steps,_photos = photos,_history = history,super._();
  

@override final  String id;
@override final  String name;
@override final  int sets;
/// The repetitions of a set as typed in the plan, e.g. "10" or "8–10".
@override final  String reps;
/// How to do the exercise, step by step; empty when not described.
 final  List<String> _steps;
/// How to do the exercise, step by step; empty when not described.
@override@JsonKey() List<String> get steps {
  if (_steps is EqualUnmodifiableListView) return _steps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_steps);
}

@override final  String? videoUrl;
/// The rest after each set but the last.
@override final  int restSeconds;
/// In the order of the gallery.
 final  List<SessionPhoto> _photos;
/// In the order of the gallery.
@override@JsonKey() List<SessionPhoto> get photos {
  if (_photos is EqualUnmodifiableListView) return _photos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photos);
}

/// The earlier trainings with this exercise, the latest first.
 final  List<PastExercise> _history;
/// The earlier trainings with this exercise, the latest first.
@override@JsonKey() List<PastExercise> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}


/// Create a copy of SessionExercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionExerciseCopyWith<_SessionExercise> get copyWith => __$SessionExerciseCopyWithImpl<_SessionExercise>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionExercise&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.sets, sets) || other.sets == sets)&&(identical(other.reps, reps) || other.reps == reps)&&const DeepCollectionEquality().equals(other.steps, _steps)&&(identical(other.videoUrl, videoUrl) || other.videoUrl == videoUrl)&&(identical(other.restSeconds, restSeconds) || other.restSeconds == restSeconds)&&const DeepCollectionEquality().equals(other.photos, _photos)&&const DeepCollectionEquality().equals(other.history, _history));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,sets,reps,const DeepCollectionEquality().hash(_steps),videoUrl,restSeconds,const DeepCollectionEquality().hash(_photos),const DeepCollectionEquality().hash(_history));
}

@override
String toString() {
    return 'SessionExercise(id: $id, name: $name, sets: $sets, reps: $reps, steps: $steps, videoUrl: $videoUrl, restSeconds: $restSeconds, photos: $photos, history: $history)';
}


}

/// @nodoc
abstract mixin class _$SessionExerciseCopyWith<$Res> implements $SessionExerciseCopyWith<$Res> {
  factory _$SessionExerciseCopyWith(_SessionExercise value, $Res Function(_SessionExercise) _then) = __$SessionExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int sets, String reps, List<String> steps, String? videoUrl, int restSeconds, List<SessionPhoto> photos, List<PastExercise> history
});




}
/// @nodoc
class __$SessionExerciseCopyWithImpl<$Res>
    implements _$SessionExerciseCopyWith<$Res> {
  __$SessionExerciseCopyWithImpl(this._self, this._then);

  final _SessionExercise _self;
  final $Res Function(_SessionExercise) _then;

/// Create a copy of SessionExercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? sets = null,Object? reps = null,Object? steps = null,Object? videoUrl = freezed,Object? restSeconds = null,Object? photos = null,Object? history = null,}) {
  return _then(_SessionExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sets: null == sets ? _self.sets : sets // ignore: cast_nullable_to_non_nullable
as int,reps: null == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as String,steps: null == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as List<String>,videoUrl: freezed == videoUrl ? _self.videoUrl : videoUrl // ignore: cast_nullable_to_non_nullable
as String?,restSeconds: null == restSeconds ? _self.restSeconds : restSeconds // ignore: cast_nullable_to_non_nullable
as int,photos: null == photos ? _self._photos : photos // ignore: cast_nullable_to_non_nullable
as List<SessionPhoto>,history: null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<PastExercise>,
  ));
}


}

/// @nodoc
mixin _$SessionPlan {

/// 'A' or 'B'.
 String get letter;/// The muscle groups, e.g. "Nogi, plecy, klatka"; empty when not set.
 String get focus;/// In the order they come in the training.
 List<SessionExercise> get exercises;/// The day of the last training before today with a set saved in this
/// plan; null when there was none.
 DateTime? get lastDate;
/// Create a copy of SessionPlan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionPlanCopyWith<SessionPlan> get copyWith => _$SessionPlanCopyWithImpl<SessionPlan>(this as SessionPlan, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SessionPlan;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionPlan&&(identical(other.letter, _this.letter) || other.letter == _this.letter)&&(identical(other.focus, _this.focus) || other.focus == _this.focus)&&const DeepCollectionEquality().equals(other.exercises, _this.exercises)&&(identical(other.lastDate, _this.lastDate) || other.lastDate == _this.lastDate));
}


@override
int get hashCode {
  final _this = this as SessionPlan;
  return Object.hash(runtimeType,_this.letter,_this.focus,const DeepCollectionEquality().hash(_this.exercises),_this.lastDate);
}

@override
String toString() {
  final _this = this as SessionPlan;
  return 'SessionPlan(letter: ${_this.letter}, focus: ${_this.focus}, exercises: ${_this.exercises}, lastDate: ${_this.lastDate})';
}


}

/// @nodoc
abstract mixin class $SessionPlanCopyWith<$Res>  {
  factory $SessionPlanCopyWith(SessionPlan value, $Res Function(SessionPlan) _then) = _$SessionPlanCopyWithImpl;
@useResult
$Res call({
 String letter, String focus, List<SessionExercise> exercises, DateTime? lastDate
});




}
/// @nodoc
class _$SessionPlanCopyWithImpl<$Res>
    implements $SessionPlanCopyWith<$Res> {
  _$SessionPlanCopyWithImpl(this._self, this._then);

  final SessionPlan _self;
  final $Res Function(SessionPlan) _then;

/// Create a copy of SessionPlan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? letter = null,Object? focus = null,Object? exercises = null,Object? lastDate = freezed,}) {
  return _then(SessionPlan(
letter: null == letter ? _self.letter : letter // ignore: cast_nullable_to_non_nullable
as String,focus: null == focus ? _self.focus : focus // ignore: cast_nullable_to_non_nullable
as String,exercises: null == exercises ? _self.exercises : exercises // ignore: cast_nullable_to_non_nullable
as List<SessionExercise>,lastDate: freezed == lastDate ? _self.lastDate : lastDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionPlan].
extension SessionPlanPatterns on SessionPlan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionPlan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionPlan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionPlan value)  $default,){
final _that = this;
switch (_that) {
case _SessionPlan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionPlan value)?  $default,){
final _that = this;
switch (_that) {
case _SessionPlan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String letter,  String focus,  List<SessionExercise> exercises,  DateTime? lastDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionPlan() when $default != null:
return $default(_that.letter,_that.focus,_that.exercises,_that.lastDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String letter,  String focus,  List<SessionExercise> exercises,  DateTime? lastDate)  $default,) {final _that = this;
switch (_that) {
case _SessionPlan():
return $default(_that.letter,_that.focus,_that.exercises,_that.lastDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String letter,  String focus,  List<SessionExercise> exercises,  DateTime? lastDate)?  $default,) {final _that = this;
switch (_that) {
case _SessionPlan() when $default != null:
return $default(_that.letter,_that.focus,_that.exercises,_that.lastDate);case _:
  return null;

}
}

}

/// @nodoc


class _SessionPlan extends SessionPlan {
  const _SessionPlan({required this.letter, required this.focus, required  List<SessionExercise> exercises, this.lastDate}): _exercises = exercises,super._();
  

/// 'A' or 'B'.
@override final  String letter;
/// The muscle groups, e.g. "Nogi, plecy, klatka"; empty when not set.
@override final  String focus;
/// In the order they come in the training.
 final  List<SessionExercise> _exercises;
/// In the order they come in the training.
@override List<SessionExercise> get exercises {
  if (_exercises is EqualUnmodifiableListView) return _exercises;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_exercises);
}

/// The day of the last training before today with a set saved in this
/// plan; null when there was none.
@override final  DateTime? lastDate;

/// Create a copy of SessionPlan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionPlanCopyWith<_SessionPlan> get copyWith => __$SessionPlanCopyWithImpl<_SessionPlan>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionPlan&&(identical(other.letter, letter) || other.letter == letter)&&(identical(other.focus, focus) || other.focus == focus)&&const DeepCollectionEquality().equals(other.exercises, _exercises)&&(identical(other.lastDate, lastDate) || other.lastDate == lastDate));
}


@override
int get hashCode {
    return Object.hash(runtimeType,letter,focus,const DeepCollectionEquality().hash(_exercises),lastDate);
}

@override
String toString() {
    return 'SessionPlan(letter: $letter, focus: $focus, exercises: $exercises, lastDate: $lastDate)';
}


}

/// @nodoc
abstract mixin class _$SessionPlanCopyWith<$Res> implements $SessionPlanCopyWith<$Res> {
  factory _$SessionPlanCopyWith(_SessionPlan value, $Res Function(_SessionPlan) _then) = __$SessionPlanCopyWithImpl;
@override @useResult
$Res call({
 String letter, String focus, List<SessionExercise> exercises, DateTime? lastDate
});




}
/// @nodoc
class __$SessionPlanCopyWithImpl<$Res>
    implements _$SessionPlanCopyWith<$Res> {
  __$SessionPlanCopyWithImpl(this._self, this._then);

  final _SessionPlan _self;
  final $Res Function(_SessionPlan) _then;

/// Create a copy of SessionPlan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? letter = null,Object? focus = null,Object? exercises = null,Object? lastDate = freezed,}) {
  return _then(_SessionPlan(
letter: null == letter ? _self.letter : letter // ignore: cast_nullable_to_non_nullable
as String,focus: null == focus ? _self.focus : focus // ignore: cast_nullable_to_non_nullable
as String,exercises: null == exercises ? _self._exercises : exercises // ignore: cast_nullable_to_non_nullable
as List<SessionExercise>,lastDate: freezed == lastDate ? _self.lastDate : lastDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
