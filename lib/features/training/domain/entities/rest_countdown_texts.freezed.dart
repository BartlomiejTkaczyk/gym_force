// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rest_countdown_texts.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RestCountdownTexts {

/// While the rest goes on, e.g. "Przerwa · Suwnica".
 String get title;/// Once the rest is over, e.g. "Koniec przerwy".
 String get overTitle;/// In place of the time left once the rest is over, e.g. "Teraz".
 String get now;/// Above [nextSet], e.g. "Dalej".
 String get next;/// The set after the rest, e.g. "Seria 2".
 String get nextSet;/// The set to do once the rest is over, e.g. "Czas na serię 2".
 String get setNow;/// The button that ends the rest, e.g. "Pomiń".
 String get skip;/// What VoiceOver says for the track of sets while the rest goes on,
/// e.g. "Przerwa przed serią 2 z 3".
 String get trackLabel;/// What VoiceOver says for the track once the rest is over, e.g.
/// "Czas na serię 2 z 3".
 String get trackOverLabel;
/// Create a copy of RestCountdownTexts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RestCountdownTextsCopyWith<RestCountdownTexts> get copyWith => _$RestCountdownTextsCopyWithImpl<RestCountdownTexts>(this as RestCountdownTexts, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RestCountdownTexts;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RestCountdownTexts&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.overTitle, _this.overTitle) || other.overTitle == _this.overTitle)&&(identical(other.now, _this.now) || other.now == _this.now)&&(identical(other.next, _this.next) || other.next == _this.next)&&(identical(other.nextSet, _this.nextSet) || other.nextSet == _this.nextSet)&&(identical(other.setNow, _this.setNow) || other.setNow == _this.setNow)&&(identical(other.skip, _this.skip) || other.skip == _this.skip)&&(identical(other.trackLabel, _this.trackLabel) || other.trackLabel == _this.trackLabel)&&(identical(other.trackOverLabel, _this.trackOverLabel) || other.trackOverLabel == _this.trackOverLabel));
}


@override
int get hashCode {
  final _this = this as RestCountdownTexts;
  return Object.hash(runtimeType,_this.title,_this.overTitle,_this.now,_this.next,_this.nextSet,_this.setNow,_this.skip,_this.trackLabel,_this.trackOverLabel);
}

@override
String toString() {
  final _this = this as RestCountdownTexts;
  return 'RestCountdownTexts(title: ${_this.title}, overTitle: ${_this.overTitle}, now: ${_this.now}, next: ${_this.next}, nextSet: ${_this.nextSet}, setNow: ${_this.setNow}, skip: ${_this.skip}, trackLabel: ${_this.trackLabel}, trackOverLabel: ${_this.trackOverLabel})';
}


}

/// @nodoc
abstract mixin class $RestCountdownTextsCopyWith<$Res>  {
  factory $RestCountdownTextsCopyWith(RestCountdownTexts value, $Res Function(RestCountdownTexts) _then) = _$RestCountdownTextsCopyWithImpl;
@useResult
$Res call({
 String title, String overTitle, String now, String next, String nextSet, String setNow, String skip, String trackLabel, String trackOverLabel
});




}
/// @nodoc
class _$RestCountdownTextsCopyWithImpl<$Res>
    implements $RestCountdownTextsCopyWith<$Res> {
  _$RestCountdownTextsCopyWithImpl(this._self, this._then);

  final RestCountdownTexts _self;
  final $Res Function(RestCountdownTexts) _then;

/// Create a copy of RestCountdownTexts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? overTitle = null,Object? now = null,Object? next = null,Object? nextSet = null,Object? setNow = null,Object? skip = null,Object? trackLabel = null,Object? trackOverLabel = null,}) {
  return _then(RestCountdownTexts(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,overTitle: null == overTitle ? _self.overTitle : overTitle // ignore: cast_nullable_to_non_nullable
as String,now: null == now ? _self.now : now // ignore: cast_nullable_to_non_nullable
as String,next: null == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as String,nextSet: null == nextSet ? _self.nextSet : nextSet // ignore: cast_nullable_to_non_nullable
as String,setNow: null == setNow ? _self.setNow : setNow // ignore: cast_nullable_to_non_nullable
as String,skip: null == skip ? _self.skip : skip // ignore: cast_nullable_to_non_nullable
as String,trackLabel: null == trackLabel ? _self.trackLabel : trackLabel // ignore: cast_nullable_to_non_nullable
as String,trackOverLabel: null == trackOverLabel ? _self.trackOverLabel : trackOverLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RestCountdownTexts].
extension RestCountdownTextsPatterns on RestCountdownTexts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RestCountdownTexts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RestCountdownTexts() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RestCountdownTexts value)  $default,){
final _that = this;
switch (_that) {
case _RestCountdownTexts():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RestCountdownTexts value)?  $default,){
final _that = this;
switch (_that) {
case _RestCountdownTexts() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String overTitle,  String now,  String next,  String nextSet,  String setNow,  String skip,  String trackLabel,  String trackOverLabel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RestCountdownTexts() when $default != null:
return $default(_that.title,_that.overTitle,_that.now,_that.next,_that.nextSet,_that.setNow,_that.skip,_that.trackLabel,_that.trackOverLabel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String overTitle,  String now,  String next,  String nextSet,  String setNow,  String skip,  String trackLabel,  String trackOverLabel)  $default,) {final _that = this;
switch (_that) {
case _RestCountdownTexts():
return $default(_that.title,_that.overTitle,_that.now,_that.next,_that.nextSet,_that.setNow,_that.skip,_that.trackLabel,_that.trackOverLabel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String overTitle,  String now,  String next,  String nextSet,  String setNow,  String skip,  String trackLabel,  String trackOverLabel)?  $default,) {final _that = this;
switch (_that) {
case _RestCountdownTexts() when $default != null:
return $default(_that.title,_that.overTitle,_that.now,_that.next,_that.nextSet,_that.setNow,_that.skip,_that.trackLabel,_that.trackOverLabel);case _:
  return null;

}
}

}

/// @nodoc


class _RestCountdownTexts implements RestCountdownTexts {
  const _RestCountdownTexts({required this.title, required this.overTitle, required this.now, required this.next, required this.nextSet, required this.setNow, required this.skip, required this.trackLabel, required this.trackOverLabel});
  

/// While the rest goes on, e.g. "Przerwa · Suwnica".
@override final  String title;
/// Once the rest is over, e.g. "Koniec przerwy".
@override final  String overTitle;
/// In place of the time left once the rest is over, e.g. "Teraz".
@override final  String now;
/// Above [nextSet], e.g. "Dalej".
@override final  String next;
/// The set after the rest, e.g. "Seria 2".
@override final  String nextSet;
/// The set to do once the rest is over, e.g. "Czas na serię 2".
@override final  String setNow;
/// The button that ends the rest, e.g. "Pomiń".
@override final  String skip;
/// What VoiceOver says for the track of sets while the rest goes on,
/// e.g. "Przerwa przed serią 2 z 3".
@override final  String trackLabel;
/// What VoiceOver says for the track once the rest is over, e.g.
/// "Czas na serię 2 z 3".
@override final  String trackOverLabel;

/// Create a copy of RestCountdownTexts
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RestCountdownTextsCopyWith<_RestCountdownTexts> get copyWith => __$RestCountdownTextsCopyWithImpl<_RestCountdownTexts>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RestCountdownTexts&&(identical(other.title, title) || other.title == title)&&(identical(other.overTitle, overTitle) || other.overTitle == overTitle)&&(identical(other.now, now) || other.now == now)&&(identical(other.next, next) || other.next == next)&&(identical(other.nextSet, nextSet) || other.nextSet == nextSet)&&(identical(other.setNow, setNow) || other.setNow == setNow)&&(identical(other.skip, skip) || other.skip == skip)&&(identical(other.trackLabel, trackLabel) || other.trackLabel == trackLabel)&&(identical(other.trackOverLabel, trackOverLabel) || other.trackOverLabel == trackOverLabel));
}


@override
int get hashCode {
    return Object.hash(runtimeType,title,overTitle,now,next,nextSet,setNow,skip,trackLabel,trackOverLabel);
}

@override
String toString() {
    return 'RestCountdownTexts(title: $title, overTitle: $overTitle, now: $now, next: $next, nextSet: $nextSet, setNow: $setNow, skip: $skip, trackLabel: $trackLabel, trackOverLabel: $trackOverLabel)';
}


}

/// @nodoc
abstract mixin class _$RestCountdownTextsCopyWith<$Res> implements $RestCountdownTextsCopyWith<$Res> {
  factory _$RestCountdownTextsCopyWith(_RestCountdownTexts value, $Res Function(_RestCountdownTexts) _then) = __$RestCountdownTextsCopyWithImpl;
@override @useResult
$Res call({
 String title, String overTitle, String now, String next, String nextSet, String setNow, String skip, String trackLabel, String trackOverLabel
});




}
/// @nodoc
class __$RestCountdownTextsCopyWithImpl<$Res>
    implements _$RestCountdownTextsCopyWith<$Res> {
  __$RestCountdownTextsCopyWithImpl(this._self, this._then);

  final _RestCountdownTexts _self;
  final $Res Function(_RestCountdownTexts) _then;

/// Create a copy of RestCountdownTexts
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? overTitle = null,Object? now = null,Object? next = null,Object? nextSet = null,Object? setNow = null,Object? skip = null,Object? trackLabel = null,Object? trackOverLabel = null,}) {
  return _then(_RestCountdownTexts(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,overTitle: null == overTitle ? _self.overTitle : overTitle // ignore: cast_nullable_to_non_nullable
as String,now: null == now ? _self.now : now // ignore: cast_nullable_to_non_nullable
as String,next: null == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as String,nextSet: null == nextSet ? _self.nextSet : nextSet // ignore: cast_nullable_to_non_nullable
as String,setNow: null == setNow ? _self.setNow : setNow // ignore: cast_nullable_to_non_nullable
as String,skip: null == skip ? _self.skip : skip // ignore: cast_nullable_to_non_nullable
as String,trackLabel: null == trackLabel ? _self.trackLabel : trackLabel // ignore: cast_nullable_to_non_nullable
as String,trackOverLabel: null == trackOverLabel ? _self.trackOverLabel : trackOverLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
