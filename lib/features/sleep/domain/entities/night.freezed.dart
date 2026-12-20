// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'night.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Night {

 String get id;/// When "Going to sleep" was pressed. A night typed in by hand whole has its
/// time of falling asleep here; one typed in without waking up, the
/// moment it was typed in.
 DateTime get markedAt;/// When the user fell asleep, typed in by hand or moved with "−10" and
/// "+10". It replaces the time counted from [markedAt].
 DateTime? get typedAsleepAt;/// When the user woke up; null while the night goes on.
 DateTime? get wokeAt;/// How the night felt; null until the user says.
 SleepRating? get rating;
/// Create a copy of Night
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NightCopyWith<Night> get copyWith => _$NightCopyWithImpl<Night>(this as Night, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Night;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Night&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.markedAt, _this.markedAt) || other.markedAt == _this.markedAt)&&(identical(other.typedAsleepAt, _this.typedAsleepAt) || other.typedAsleepAt == _this.typedAsleepAt)&&(identical(other.wokeAt, _this.wokeAt) || other.wokeAt == _this.wokeAt)&&(identical(other.rating, _this.rating) || other.rating == _this.rating));
}


@override
int get hashCode {
  final _this = this as Night;
  return Object.hash(runtimeType,_this.id,_this.markedAt,_this.typedAsleepAt,_this.wokeAt,_this.rating);
}

@override
String toString() {
  final _this = this as Night;
  return 'Night(id: ${_this.id}, markedAt: ${_this.markedAt}, typedAsleepAt: ${_this.typedAsleepAt}, wokeAt: ${_this.wokeAt}, rating: ${_this.rating})';
}


}

/// @nodoc
abstract mixin class $NightCopyWith<$Res>  {
  factory $NightCopyWith(Night value, $Res Function(Night) _then) = _$NightCopyWithImpl;
@useResult
$Res call({
 String id, DateTime markedAt, DateTime? typedAsleepAt, DateTime? wokeAt, SleepRating? rating
});




}
/// @nodoc
class _$NightCopyWithImpl<$Res>
    implements $NightCopyWith<$Res> {
  _$NightCopyWithImpl(this._self, this._then);

  final Night _self;
  final $Res Function(Night) _then;

/// Create a copy of Night
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? markedAt = null,Object? typedAsleepAt = freezed,Object? wokeAt = freezed,Object? rating = freezed,}) {
  return _then(Night(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,markedAt: null == markedAt ? _self.markedAt : markedAt // ignore: cast_nullable_to_non_nullable
as DateTime,typedAsleepAt: freezed == typedAsleepAt ? _self.typedAsleepAt : typedAsleepAt // ignore: cast_nullable_to_non_nullable
as DateTime?,wokeAt: freezed == wokeAt ? _self.wokeAt : wokeAt // ignore: cast_nullable_to_non_nullable
as DateTime?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as SleepRating?,
  ));
}

}


/// Adds pattern-matching-related methods to [Night].
extension NightPatterns on Night {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Night value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Night() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Night value)  $default,){
final _that = this;
switch (_that) {
case _Night():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Night value)?  $default,){
final _that = this;
switch (_that) {
case _Night() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  DateTime markedAt,  DateTime? typedAsleepAt,  DateTime? wokeAt,  SleepRating? rating)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Night() when $default != null:
return $default(_that.id,_that.markedAt,_that.typedAsleepAt,_that.wokeAt,_that.rating);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  DateTime markedAt,  DateTime? typedAsleepAt,  DateTime? wokeAt,  SleepRating? rating)  $default,) {final _that = this;
switch (_that) {
case _Night():
return $default(_that.id,_that.markedAt,_that.typedAsleepAt,_that.wokeAt,_that.rating);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  DateTime markedAt,  DateTime? typedAsleepAt,  DateTime? wokeAt,  SleepRating? rating)?  $default,) {final _that = this;
switch (_that) {
case _Night() when $default != null:
return $default(_that.id,_that.markedAt,_that.typedAsleepAt,_that.wokeAt,_that.rating);case _:
  return null;

}
}

}

/// @nodoc


class _Night extends Night {
  const _Night({required this.id, required this.markedAt, this.typedAsleepAt, this.wokeAt, this.rating}): super._();
  

@override final  String id;
/// When "Going to sleep" was pressed. A night typed in by hand whole has its
/// time of falling asleep here; one typed in without waking up, the
/// moment it was typed in.
@override final  DateTime markedAt;
/// When the user fell asleep, typed in by hand or moved with "−10" and
/// "+10". It replaces the time counted from [markedAt].
@override final  DateTime? typedAsleepAt;
/// When the user woke up; null while the night goes on.
@override final  DateTime? wokeAt;
/// How the night felt; null until the user says.
@override final  SleepRating? rating;

/// Create a copy of Night
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NightCopyWith<_Night> get copyWith => __$NightCopyWithImpl<_Night>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Night&&(identical(other.id, id) || other.id == id)&&(identical(other.markedAt, markedAt) || other.markedAt == markedAt)&&(identical(other.typedAsleepAt, typedAsleepAt) || other.typedAsleepAt == typedAsleepAt)&&(identical(other.wokeAt, wokeAt) || other.wokeAt == wokeAt)&&(identical(other.rating, rating) || other.rating == rating));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,markedAt,typedAsleepAt,wokeAt,rating);
}

@override
String toString() {
    return 'Night(id: $id, markedAt: $markedAt, typedAsleepAt: $typedAsleepAt, wokeAt: $wokeAt, rating: $rating)';
}


}

/// @nodoc
abstract mixin class _$NightCopyWith<$Res> implements $NightCopyWith<$Res> {
  factory _$NightCopyWith(_Night value, $Res Function(_Night) _then) = __$NightCopyWithImpl;
@override @useResult
$Res call({
 String id, DateTime markedAt, DateTime? typedAsleepAt, DateTime? wokeAt, SleepRating? rating
});




}
/// @nodoc
class __$NightCopyWithImpl<$Res>
    implements _$NightCopyWith<$Res> {
  __$NightCopyWithImpl(this._self, this._then);

  final _Night _self;
  final $Res Function(_Night) _then;

/// Create a copy of Night
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? markedAt = null,Object? typedAsleepAt = freezed,Object? wokeAt = freezed,Object? rating = freezed,}) {
  return _then(_Night(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,markedAt: null == markedAt ? _self.markedAt : markedAt // ignore: cast_nullable_to_non_nullable
as DateTime,typedAsleepAt: freezed == typedAsleepAt ? _self.typedAsleepAt : typedAsleepAt // ignore: cast_nullable_to_non_nullable
as DateTime?,wokeAt: freezed == wokeAt ? _self.wokeAt : wokeAt // ignore: cast_nullable_to_non_nullable
as DateTime?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as SleepRating?,
  ));
}


}

// dart format on
