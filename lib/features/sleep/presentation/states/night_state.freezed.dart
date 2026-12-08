// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'night_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NightState {

/// The night going on: "Zaczynam sen" pressed, "Wstaję" not yet.
 Night? get current;/// The night that ended last.
 Night? get last;/// The night that ended before [last]. Kept from "Wstaję" until the
/// rating, so "Jeszcze śpię" can bring it back.
 Night? get previous;
/// Create a copy of NightState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NightStateCopyWith<NightState> get copyWith => _$NightStateCopyWithImpl<NightState>(this as NightState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NightState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NightState&&(identical(other.current, _this.current) || other.current == _this.current)&&(identical(other.last, _this.last) || other.last == _this.last)&&(identical(other.previous, _this.previous) || other.previous == _this.previous));
}


@override
int get hashCode {
  final _this = this as NightState;
  return Object.hash(runtimeType,_this.current,_this.last,_this.previous);
}

@override
String toString() {
  final _this = this as NightState;
  return 'NightState(current: ${_this.current}, last: ${_this.last}, previous: ${_this.previous})';
}


}

/// @nodoc
abstract mixin class $NightStateCopyWith<$Res>  {
  factory $NightStateCopyWith(NightState value, $Res Function(NightState) _then) = _$NightStateCopyWithImpl;
@useResult
$Res call({
 Night? current, Night? last, Night? previous
});


$NightCopyWith<$Res>? get current;$NightCopyWith<$Res>? get last;$NightCopyWith<$Res>? get previous;

}
/// @nodoc
class _$NightStateCopyWithImpl<$Res>
    implements $NightStateCopyWith<$Res> {
  _$NightStateCopyWithImpl(this._self, this._then);

  final NightState _self;
  final $Res Function(NightState) _then;

/// Create a copy of NightState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? current = freezed,Object? last = freezed,Object? previous = freezed,}) {
  return _then(NightState(
current: freezed == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as Night?,last: freezed == last ? _self.last : last // ignore: cast_nullable_to_non_nullable
as Night?,previous: freezed == previous ? _self.previous : previous // ignore: cast_nullable_to_non_nullable
as Night?,
  ));
}
/// Create a copy of NightState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NightCopyWith<$Res>? get current {
    if (_self.current == null) {
    return null;
  }

  return $NightCopyWith<$Res>(_self.current!, (value) {
    return _then(_self.copyWith(current: value));
  });
}/// Create a copy of NightState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NightCopyWith<$Res>? get last {
    if (_self.last == null) {
    return null;
  }

  return $NightCopyWith<$Res>(_self.last!, (value) {
    return _then(_self.copyWith(last: value));
  });
}/// Create a copy of NightState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NightCopyWith<$Res>? get previous {
    if (_self.previous == null) {
    return null;
  }

  return $NightCopyWith<$Res>(_self.previous!, (value) {
    return _then(_self.copyWith(previous: value));
  });
}
}


/// Adds pattern-matching-related methods to [NightState].
extension NightStatePatterns on NightState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NightState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NightState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NightState value)  $default,){
final _that = this;
switch (_that) {
case _NightState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NightState value)?  $default,){
final _that = this;
switch (_that) {
case _NightState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Night? current,  Night? last,  Night? previous)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NightState() when $default != null:
return $default(_that.current,_that.last,_that.previous);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Night? current,  Night? last,  Night? previous)  $default,) {final _that = this;
switch (_that) {
case _NightState():
return $default(_that.current,_that.last,_that.previous);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Night? current,  Night? last,  Night? previous)?  $default,) {final _that = this;
switch (_that) {
case _NightState() when $default != null:
return $default(_that.current,_that.last,_that.previous);case _:
  return null;

}
}

}

/// @nodoc


class _NightState implements NightState {
  const _NightState({this.current, this.last, this.previous});
  

/// The night going on: "Zaczynam sen" pressed, "Wstaję" not yet.
@override final  Night? current;
/// The night that ended last.
@override final  Night? last;
/// The night that ended before [last]. Kept from "Wstaję" until the
/// rating, so "Jeszcze śpię" can bring it back.
@override final  Night? previous;

/// Create a copy of NightState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NightStateCopyWith<_NightState> get copyWith => __$NightStateCopyWithImpl<_NightState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NightState&&(identical(other.current, current) || other.current == current)&&(identical(other.last, last) || other.last == last)&&(identical(other.previous, previous) || other.previous == previous));
}


@override
int get hashCode {
    return Object.hash(runtimeType,current,last,previous);
}

@override
String toString() {
    return 'NightState(current: $current, last: $last, previous: $previous)';
}


}

/// @nodoc
abstract mixin class _$NightStateCopyWith<$Res> implements $NightStateCopyWith<$Res> {
  factory _$NightStateCopyWith(_NightState value, $Res Function(_NightState) _then) = __$NightStateCopyWithImpl;
@override @useResult
$Res call({
 Night? current, Night? last, Night? previous
});


@override $NightCopyWith<$Res>? get current;@override $NightCopyWith<$Res>? get last;@override $NightCopyWith<$Res>? get previous;

}
/// @nodoc
class __$NightStateCopyWithImpl<$Res>
    implements _$NightStateCopyWith<$Res> {
  __$NightStateCopyWithImpl(this._self, this._then);

  final _NightState _self;
  final $Res Function(_NightState) _then;

/// Create a copy of NightState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? current = freezed,Object? last = freezed,Object? previous = freezed,}) {
  return _then(_NightState(
current: freezed == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as Night?,last: freezed == last ? _self.last : last // ignore: cast_nullable_to_non_nullable
as Night?,previous: freezed == previous ? _self.previous : previous // ignore: cast_nullable_to_non_nullable
as Night?,
  ));
}

/// Create a copy of NightState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NightCopyWith<$Res>? get current {
    if (_self.current == null) {
    return null;
  }

  return $NightCopyWith<$Res>(_self.current!, (value) {
    return _then(_self.copyWith(current: value));
  });
}/// Create a copy of NightState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NightCopyWith<$Res>? get last {
    if (_self.last == null) {
    return null;
  }

  return $NightCopyWith<$Res>(_self.last!, (value) {
    return _then(_self.copyWith(last: value));
  });
}/// Create a copy of NightState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NightCopyWith<$Res>? get previous {
    if (_self.previous == null) {
    return null;
  }

  return $NightCopyWith<$Res>(_self.previous!, (value) {
    return _then(_self.copyWith(previous: value));
  });
}
}

// dart format on
