// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'training_plan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExercisePhoto {

/// A UUID. A photo swapped for another gets a new id.
 String get id;/// What the photo shows; empty when not described.
 String get caption;
/// Create a copy of ExercisePhoto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExercisePhotoCopyWith<ExercisePhoto> get copyWith => _$ExercisePhotoCopyWithImpl<ExercisePhoto>(this as ExercisePhoto, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ExercisePhoto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExercisePhoto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.caption, _this.caption) || other.caption == _this.caption));
}


@override
int get hashCode {
  final _this = this as ExercisePhoto;
  return Object.hash(runtimeType,_this.id,_this.caption);
}

@override
String toString() {
  final _this = this as ExercisePhoto;
  return 'ExercisePhoto(id: ${_this.id}, caption: ${_this.caption})';
}


}

/// @nodoc
abstract mixin class $ExercisePhotoCopyWith<$Res>  {
  factory $ExercisePhotoCopyWith(ExercisePhoto value, $Res Function(ExercisePhoto) _then) = _$ExercisePhotoCopyWithImpl;
@useResult
$Res call({
 String id, String caption
});




}
/// @nodoc
class _$ExercisePhotoCopyWithImpl<$Res>
    implements $ExercisePhotoCopyWith<$Res> {
  _$ExercisePhotoCopyWithImpl(this._self, this._then);

  final ExercisePhoto _self;
  final $Res Function(ExercisePhoto) _then;

/// Create a copy of ExercisePhoto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? caption = null,}) {
  return _then(ExercisePhoto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,caption: null == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ExercisePhoto].
extension ExercisePhotoPatterns on ExercisePhoto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExercisePhoto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExercisePhoto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExercisePhoto value)  $default,){
final _that = this;
switch (_that) {
case _ExercisePhoto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExercisePhoto value)?  $default,){
final _that = this;
switch (_that) {
case _ExercisePhoto() when $default != null:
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
case _ExercisePhoto() when $default != null:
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
case _ExercisePhoto():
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
case _ExercisePhoto() when $default != null:
return $default(_that.id,_that.caption);case _:
  return null;

}
}

}

/// @nodoc


class _ExercisePhoto implements ExercisePhoto {
  const _ExercisePhoto({required this.id, required this.caption});
  

/// A UUID. A photo swapped for another gets a new id.
@override final  String id;
/// What the photo shows; empty when not described.
@override final  String caption;

/// Create a copy of ExercisePhoto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExercisePhotoCopyWith<_ExercisePhoto> get copyWith => __$ExercisePhotoCopyWithImpl<_ExercisePhoto>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExercisePhoto&&(identical(other.id, id) || other.id == id)&&(identical(other.caption, caption) || other.caption == caption));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,caption);
}

@override
String toString() {
    return 'ExercisePhoto(id: $id, caption: $caption)';
}


}

/// @nodoc
abstract mixin class _$ExercisePhotoCopyWith<$Res> implements $ExercisePhotoCopyWith<$Res> {
  factory _$ExercisePhotoCopyWith(_ExercisePhoto value, $Res Function(_ExercisePhoto) _then) = __$ExercisePhotoCopyWithImpl;
@override @useResult
$Res call({
 String id, String caption
});




}
/// @nodoc
class __$ExercisePhotoCopyWithImpl<$Res>
    implements _$ExercisePhotoCopyWith<$Res> {
  __$ExercisePhotoCopyWithImpl(this._self, this._then);

  final _ExercisePhoto _self;
  final $Res Function(_ExercisePhoto) _then;

/// Create a copy of ExercisePhoto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? caption = null,}) {
  return _then(_ExercisePhoto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,caption: null == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$PlanExercise {

/// A UUID.
 String get id; String get name; int get sets;/// The repetitions of a set as typed, e.g. "10" or "8–10".
 String get reps;/// How to do the exercise, one step per line; empty when not described.
 String get howTo; String? get videoUrl;/// The rest between sets.
 int get restSeconds;/// In the order of the gallery; [maxPhotos] at most.
 List<ExercisePhoto> get photos;
/// Create a copy of PlanExercise
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlanExerciseCopyWith<PlanExercise> get copyWith => _$PlanExerciseCopyWithImpl<PlanExercise>(this as PlanExercise, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PlanExercise;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlanExercise&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.sets, _this.sets) || other.sets == _this.sets)&&(identical(other.reps, _this.reps) || other.reps == _this.reps)&&(identical(other.howTo, _this.howTo) || other.howTo == _this.howTo)&&(identical(other.videoUrl, _this.videoUrl) || other.videoUrl == _this.videoUrl)&&(identical(other.restSeconds, _this.restSeconds) || other.restSeconds == _this.restSeconds)&&const DeepCollectionEquality().equals(other.photos, _this.photos));
}


@override
int get hashCode {
  final _this = this as PlanExercise;
  return Object.hash(runtimeType,_this.id,_this.name,_this.sets,_this.reps,_this.howTo,_this.videoUrl,_this.restSeconds,const DeepCollectionEquality().hash(_this.photos));
}

@override
String toString() {
  final _this = this as PlanExercise;
  return 'PlanExercise(id: ${_this.id}, name: ${_this.name}, sets: ${_this.sets}, reps: ${_this.reps}, howTo: ${_this.howTo}, videoUrl: ${_this.videoUrl}, restSeconds: ${_this.restSeconds}, photos: ${_this.photos})';
}


}

/// @nodoc
abstract mixin class $PlanExerciseCopyWith<$Res>  {
  factory $PlanExerciseCopyWith(PlanExercise value, $Res Function(PlanExercise) _then) = _$PlanExerciseCopyWithImpl;
@useResult
$Res call({
 String id, String name, int sets, String reps, String howTo, String? videoUrl, int restSeconds, List<ExercisePhoto> photos
});




}
/// @nodoc
class _$PlanExerciseCopyWithImpl<$Res>
    implements $PlanExerciseCopyWith<$Res> {
  _$PlanExerciseCopyWithImpl(this._self, this._then);

  final PlanExercise _self;
  final $Res Function(PlanExercise) _then;

/// Create a copy of PlanExercise
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? sets = null,Object? reps = null,Object? howTo = null,Object? videoUrl = freezed,Object? restSeconds = null,Object? photos = null,}) {
  return _then(PlanExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sets: null == sets ? _self.sets : sets // ignore: cast_nullable_to_non_nullable
as int,reps: null == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as String,howTo: null == howTo ? _self.howTo : howTo // ignore: cast_nullable_to_non_nullable
as String,videoUrl: freezed == videoUrl ? _self.videoUrl : videoUrl // ignore: cast_nullable_to_non_nullable
as String?,restSeconds: null == restSeconds ? _self.restSeconds : restSeconds // ignore: cast_nullable_to_non_nullable
as int,photos: null == photos ? _self.photos : photos // ignore: cast_nullable_to_non_nullable
as List<ExercisePhoto>,
  ));
}

}


/// Adds pattern-matching-related methods to [PlanExercise].
extension PlanExercisePatterns on PlanExercise {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlanExercise value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlanExercise() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlanExercise value)  $default,){
final _that = this;
switch (_that) {
case _PlanExercise():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlanExercise value)?  $default,){
final _that = this;
switch (_that) {
case _PlanExercise() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  int sets,  String reps,  String howTo,  String? videoUrl,  int restSeconds,  List<ExercisePhoto> photos)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlanExercise() when $default != null:
return $default(_that.id,_that.name,_that.sets,_that.reps,_that.howTo,_that.videoUrl,_that.restSeconds,_that.photos);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  int sets,  String reps,  String howTo,  String? videoUrl,  int restSeconds,  List<ExercisePhoto> photos)  $default,) {final _that = this;
switch (_that) {
case _PlanExercise():
return $default(_that.id,_that.name,_that.sets,_that.reps,_that.howTo,_that.videoUrl,_that.restSeconds,_that.photos);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  int sets,  String reps,  String howTo,  String? videoUrl,  int restSeconds,  List<ExercisePhoto> photos)?  $default,) {final _that = this;
switch (_that) {
case _PlanExercise() when $default != null:
return $default(_that.id,_that.name,_that.sets,_that.reps,_that.howTo,_that.videoUrl,_that.restSeconds,_that.photos);case _:
  return null;

}
}

}

/// @nodoc


class _PlanExercise extends PlanExercise {
  const _PlanExercise({required this.id, required this.name, required this.sets, required this.reps, required this.howTo, this.videoUrl, required this.restSeconds,  List<ExercisePhoto> photos = const []}): _photos = photos,super._();
  

/// A UUID.
@override final  String id;
@override final  String name;
@override final  int sets;
/// The repetitions of a set as typed, e.g. "10" or "8–10".
@override final  String reps;
/// How to do the exercise, one step per line; empty when not described.
@override final  String howTo;
@override final  String? videoUrl;
/// The rest between sets.
@override final  int restSeconds;
/// In the order of the gallery; [maxPhotos] at most.
 final  List<ExercisePhoto> _photos;
/// In the order of the gallery; [maxPhotos] at most.
@override@JsonKey() List<ExercisePhoto> get photos {
  if (_photos is EqualUnmodifiableListView) return _photos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photos);
}


/// Create a copy of PlanExercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlanExerciseCopyWith<_PlanExercise> get copyWith => __$PlanExerciseCopyWithImpl<_PlanExercise>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlanExercise&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.sets, sets) || other.sets == sets)&&(identical(other.reps, reps) || other.reps == reps)&&(identical(other.howTo, howTo) || other.howTo == howTo)&&(identical(other.videoUrl, videoUrl) || other.videoUrl == videoUrl)&&(identical(other.restSeconds, restSeconds) || other.restSeconds == restSeconds)&&const DeepCollectionEquality().equals(other.photos, _photos));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,sets,reps,howTo,videoUrl,restSeconds,const DeepCollectionEquality().hash(_photos));
}

@override
String toString() {
    return 'PlanExercise(id: $id, name: $name, sets: $sets, reps: $reps, howTo: $howTo, videoUrl: $videoUrl, restSeconds: $restSeconds, photos: $photos)';
}


}

/// @nodoc
abstract mixin class _$PlanExerciseCopyWith<$Res> implements $PlanExerciseCopyWith<$Res> {
  factory _$PlanExerciseCopyWith(_PlanExercise value, $Res Function(_PlanExercise) _then) = __$PlanExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int sets, String reps, String howTo, String? videoUrl, int restSeconds, List<ExercisePhoto> photos
});




}
/// @nodoc
class __$PlanExerciseCopyWithImpl<$Res>
    implements _$PlanExerciseCopyWith<$Res> {
  __$PlanExerciseCopyWithImpl(this._self, this._then);

  final _PlanExercise _self;
  final $Res Function(_PlanExercise) _then;

/// Create a copy of PlanExercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? sets = null,Object? reps = null,Object? howTo = null,Object? videoUrl = freezed,Object? restSeconds = null,Object? photos = null,}) {
  return _then(_PlanExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sets: null == sets ? _self.sets : sets // ignore: cast_nullable_to_non_nullable
as int,reps: null == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as String,howTo: null == howTo ? _self.howTo : howTo // ignore: cast_nullable_to_non_nullable
as String,videoUrl: freezed == videoUrl ? _self.videoUrl : videoUrl // ignore: cast_nullable_to_non_nullable
as String?,restSeconds: null == restSeconds ? _self.restSeconds : restSeconds // ignore: cast_nullable_to_non_nullable
as int,photos: null == photos ? _self._photos : photos // ignore: cast_nullable_to_non_nullable
as List<ExercisePhoto>,
  ));
}


}

/// @nodoc
mixin _$TrainingPlan {

 TrainingPlanId get id;/// The muscle groups, e.g. "Nogi, plecy, klatka"; empty when not set.
 String get focus;/// In the order they come in the training.
 List<PlanExercise> get exercises;
/// Create a copy of TrainingPlan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrainingPlanCopyWith<TrainingPlan> get copyWith => _$TrainingPlanCopyWithImpl<TrainingPlan>(this as TrainingPlan, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TrainingPlan;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrainingPlan&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.focus, _this.focus) || other.focus == _this.focus)&&const DeepCollectionEquality().equals(other.exercises, _this.exercises));
}


@override
int get hashCode {
  final _this = this as TrainingPlan;
  return Object.hash(runtimeType,_this.id,_this.focus,const DeepCollectionEquality().hash(_this.exercises));
}

@override
String toString() {
  final _this = this as TrainingPlan;
  return 'TrainingPlan(id: ${_this.id}, focus: ${_this.focus}, exercises: ${_this.exercises})';
}


}

/// @nodoc
abstract mixin class $TrainingPlanCopyWith<$Res>  {
  factory $TrainingPlanCopyWith(TrainingPlan value, $Res Function(TrainingPlan) _then) = _$TrainingPlanCopyWithImpl;
@useResult
$Res call({
 TrainingPlanId id, String focus, List<PlanExercise> exercises
});




}
/// @nodoc
class _$TrainingPlanCopyWithImpl<$Res>
    implements $TrainingPlanCopyWith<$Res> {
  _$TrainingPlanCopyWithImpl(this._self, this._then);

  final TrainingPlan _self;
  final $Res Function(TrainingPlan) _then;

/// Create a copy of TrainingPlan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? focus = null,Object? exercises = null,}) {
  return _then(TrainingPlan(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as TrainingPlanId,focus: null == focus ? _self.focus : focus // ignore: cast_nullable_to_non_nullable
as String,exercises: null == exercises ? _self.exercises : exercises // ignore: cast_nullable_to_non_nullable
as List<PlanExercise>,
  ));
}

}


/// Adds pattern-matching-related methods to [TrainingPlan].
extension TrainingPlanPatterns on TrainingPlan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrainingPlan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrainingPlan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrainingPlan value)  $default,){
final _that = this;
switch (_that) {
case _TrainingPlan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrainingPlan value)?  $default,){
final _that = this;
switch (_that) {
case _TrainingPlan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TrainingPlanId id,  String focus,  List<PlanExercise> exercises)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrainingPlan() when $default != null:
return $default(_that.id,_that.focus,_that.exercises);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TrainingPlanId id,  String focus,  List<PlanExercise> exercises)  $default,) {final _that = this;
switch (_that) {
case _TrainingPlan():
return $default(_that.id,_that.focus,_that.exercises);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TrainingPlanId id,  String focus,  List<PlanExercise> exercises)?  $default,) {final _that = this;
switch (_that) {
case _TrainingPlan() when $default != null:
return $default(_that.id,_that.focus,_that.exercises);case _:
  return null;

}
}

}

/// @nodoc


class _TrainingPlan extends TrainingPlan {
  const _TrainingPlan({required this.id, required this.focus, required  List<PlanExercise> exercises}): _exercises = exercises,super._();
  

@override final  TrainingPlanId id;
/// The muscle groups, e.g. "Nogi, plecy, klatka"; empty when not set.
@override final  String focus;
/// In the order they come in the training.
 final  List<PlanExercise> _exercises;
/// In the order they come in the training.
@override List<PlanExercise> get exercises {
  if (_exercises is EqualUnmodifiableListView) return _exercises;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_exercises);
}


/// Create a copy of TrainingPlan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrainingPlanCopyWith<_TrainingPlan> get copyWith => __$TrainingPlanCopyWithImpl<_TrainingPlan>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrainingPlan&&(identical(other.id, id) || other.id == id)&&(identical(other.focus, focus) || other.focus == focus)&&const DeepCollectionEquality().equals(other.exercises, _exercises));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,focus,const DeepCollectionEquality().hash(_exercises));
}

@override
String toString() {
    return 'TrainingPlan(id: $id, focus: $focus, exercises: $exercises)';
}


}

/// @nodoc
abstract mixin class _$TrainingPlanCopyWith<$Res> implements $TrainingPlanCopyWith<$Res> {
  factory _$TrainingPlanCopyWith(_TrainingPlan value, $Res Function(_TrainingPlan) _then) = __$TrainingPlanCopyWithImpl;
@override @useResult
$Res call({
 TrainingPlanId id, String focus, List<PlanExercise> exercises
});




}
/// @nodoc
class __$TrainingPlanCopyWithImpl<$Res>
    implements _$TrainingPlanCopyWith<$Res> {
  __$TrainingPlanCopyWithImpl(this._self, this._then);

  final _TrainingPlan _self;
  final $Res Function(_TrainingPlan) _then;

/// Create a copy of TrainingPlan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? focus = null,Object? exercises = null,}) {
  return _then(_TrainingPlan(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as TrainingPlanId,focus: null == focus ? _self.focus : focus // ignore: cast_nullable_to_non_nullable
as String,exercises: null == exercises ? _self._exercises : exercises // ignore: cast_nullable_to_non_nullable
as List<PlanExercise>,
  ));
}


}

// dart format on
