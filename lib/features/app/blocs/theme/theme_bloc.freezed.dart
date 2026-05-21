// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'theme_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ThemeEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ThemeEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ThemeEvent()';
}


}

/// @nodoc
class $ThemeEventCopyWith<$Res>  {
$ThemeEventCopyWith(ThemeEvent _, $Res Function(ThemeEvent) __);
}


/// Adds pattern-matching-related methods to [ThemeEvent].
extension ThemeEventPatterns on ThemeEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ThemeModeChanged value)?  modeChanged,TResult Function( ThemeModeFollowsSystemChanged value)?  modeFollowsSystemChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ThemeModeChanged() when modeChanged != null:
return modeChanged(_that);case ThemeModeFollowsSystemChanged() when modeFollowsSystemChanged != null:
return modeFollowsSystemChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ThemeModeChanged value)  modeChanged,required TResult Function( ThemeModeFollowsSystemChanged value)  modeFollowsSystemChanged,}){
final _that = this;
switch (_that) {
case ThemeModeChanged():
return modeChanged(_that);case ThemeModeFollowsSystemChanged():
return modeFollowsSystemChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ThemeModeChanged value)?  modeChanged,TResult? Function( ThemeModeFollowsSystemChanged value)?  modeFollowsSystemChanged,}){
final _that = this;
switch (_that) {
case ThemeModeChanged() when modeChanged != null:
return modeChanged(_that);case ThemeModeFollowsSystemChanged() when modeFollowsSystemChanged != null:
return modeFollowsSystemChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool isDarkMode)?  modeChanged,TResult Function( bool isFollowsSystem)?  modeFollowsSystemChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ThemeModeChanged() when modeChanged != null:
return modeChanged(_that.isDarkMode);case ThemeModeFollowsSystemChanged() when modeFollowsSystemChanged != null:
return modeFollowsSystemChanged(_that.isFollowsSystem);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool isDarkMode)  modeChanged,required TResult Function( bool isFollowsSystem)  modeFollowsSystemChanged,}) {final _that = this;
switch (_that) {
case ThemeModeChanged():
return modeChanged(_that.isDarkMode);case ThemeModeFollowsSystemChanged():
return modeFollowsSystemChanged(_that.isFollowsSystem);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool isDarkMode)?  modeChanged,TResult? Function( bool isFollowsSystem)?  modeFollowsSystemChanged,}) {final _that = this;
switch (_that) {
case ThemeModeChanged() when modeChanged != null:
return modeChanged(_that.isDarkMode);case ThemeModeFollowsSystemChanged() when modeFollowsSystemChanged != null:
return modeFollowsSystemChanged(_that.isFollowsSystem);case _:
  return null;

}
}

}

/// @nodoc


class ThemeModeChanged implements ThemeEvent {
  const ThemeModeChanged({required this.isDarkMode});
  

 final  bool isDarkMode;

/// Create a copy of ThemeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ThemeModeChangedCopyWith<ThemeModeChanged> get copyWith => _$ThemeModeChangedCopyWithImpl<ThemeModeChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ThemeModeChanged&&(identical(other.isDarkMode, isDarkMode) || other.isDarkMode == isDarkMode));
}


@override
int get hashCode => Object.hash(runtimeType,isDarkMode);

@override
String toString() {
  return 'ThemeEvent.modeChanged(isDarkMode: $isDarkMode)';
}


}

/// @nodoc
abstract mixin class $ThemeModeChangedCopyWith<$Res> implements $ThemeEventCopyWith<$Res> {
  factory $ThemeModeChangedCopyWith(ThemeModeChanged value, $Res Function(ThemeModeChanged) _then) = _$ThemeModeChangedCopyWithImpl;
@useResult
$Res call({
 bool isDarkMode
});




}
/// @nodoc
class _$ThemeModeChangedCopyWithImpl<$Res>
    implements $ThemeModeChangedCopyWith<$Res> {
  _$ThemeModeChangedCopyWithImpl(this._self, this._then);

  final ThemeModeChanged _self;
  final $Res Function(ThemeModeChanged) _then;

/// Create a copy of ThemeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? isDarkMode = null,}) {
  return _then(ThemeModeChanged(
isDarkMode: null == isDarkMode ? _self.isDarkMode : isDarkMode // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ThemeModeFollowsSystemChanged implements ThemeEvent {
  const ThemeModeFollowsSystemChanged({required this.isFollowsSystem});
  

 final  bool isFollowsSystem;

/// Create a copy of ThemeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ThemeModeFollowsSystemChangedCopyWith<ThemeModeFollowsSystemChanged> get copyWith => _$ThemeModeFollowsSystemChangedCopyWithImpl<ThemeModeFollowsSystemChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ThemeModeFollowsSystemChanged&&(identical(other.isFollowsSystem, isFollowsSystem) || other.isFollowsSystem == isFollowsSystem));
}


@override
int get hashCode => Object.hash(runtimeType,isFollowsSystem);

@override
String toString() {
  return 'ThemeEvent.modeFollowsSystemChanged(isFollowsSystem: $isFollowsSystem)';
}


}

/// @nodoc
abstract mixin class $ThemeModeFollowsSystemChangedCopyWith<$Res> implements $ThemeEventCopyWith<$Res> {
  factory $ThemeModeFollowsSystemChangedCopyWith(ThemeModeFollowsSystemChanged value, $Res Function(ThemeModeFollowsSystemChanged) _then) = _$ThemeModeFollowsSystemChangedCopyWithImpl;
@useResult
$Res call({
 bool isFollowsSystem
});




}
/// @nodoc
class _$ThemeModeFollowsSystemChangedCopyWithImpl<$Res>
    implements $ThemeModeFollowsSystemChangedCopyWith<$Res> {
  _$ThemeModeFollowsSystemChangedCopyWithImpl(this._self, this._then);

  final ThemeModeFollowsSystemChanged _self;
  final $Res Function(ThemeModeFollowsSystemChanged) _then;

/// Create a copy of ThemeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? isFollowsSystem = null,}) {
  return _then(ThemeModeFollowsSystemChanged(
isFollowsSystem: null == isFollowsSystem ? _self.isFollowsSystem : isFollowsSystem // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$ThemeState {

 bool get isDarkMode; bool get isFollowSystemMode;
/// Create a copy of ThemeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ThemeStateCopyWith<ThemeState> get copyWith => _$ThemeStateCopyWithImpl<ThemeState>(this as ThemeState, _$identity);

  /// Serializes this ThemeState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ThemeState&&(identical(other.isDarkMode, isDarkMode) || other.isDarkMode == isDarkMode)&&(identical(other.isFollowSystemMode, isFollowSystemMode) || other.isFollowSystemMode == isFollowSystemMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isDarkMode,isFollowSystemMode);

@override
String toString() {
  return 'ThemeState(isDarkMode: $isDarkMode, isFollowSystemMode: $isFollowSystemMode)';
}


}

/// @nodoc
abstract mixin class $ThemeStateCopyWith<$Res>  {
  factory $ThemeStateCopyWith(ThemeState value, $Res Function(ThemeState) _then) = _$ThemeStateCopyWithImpl;
@useResult
$Res call({
 bool isDarkMode, bool isFollowSystemMode
});




}
/// @nodoc
class _$ThemeStateCopyWithImpl<$Res>
    implements $ThemeStateCopyWith<$Res> {
  _$ThemeStateCopyWithImpl(this._self, this._then);

  final ThemeState _self;
  final $Res Function(ThemeState) _then;

/// Create a copy of ThemeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isDarkMode = null,Object? isFollowSystemMode = null,}) {
  return _then(_self.copyWith(
isDarkMode: null == isDarkMode ? _self.isDarkMode : isDarkMode // ignore: cast_nullable_to_non_nullable
as bool,isFollowSystemMode: null == isFollowSystemMode ? _self.isFollowSystemMode : isFollowSystemMode // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ThemeState].
extension ThemeStatePatterns on ThemeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ThemeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ThemeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ThemeState value)  $default,){
final _that = this;
switch (_that) {
case _ThemeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ThemeState value)?  $default,){
final _that = this;
switch (_that) {
case _ThemeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isDarkMode,  bool isFollowSystemMode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ThemeState() when $default != null:
return $default(_that.isDarkMode,_that.isFollowSystemMode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isDarkMode,  bool isFollowSystemMode)  $default,) {final _that = this;
switch (_that) {
case _ThemeState():
return $default(_that.isDarkMode,_that.isFollowSystemMode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isDarkMode,  bool isFollowSystemMode)?  $default,) {final _that = this;
switch (_that) {
case _ThemeState() when $default != null:
return $default(_that.isDarkMode,_that.isFollowSystemMode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ThemeState implements ThemeState {
  const _ThemeState({this.isDarkMode = false, this.isFollowSystemMode = true});
  factory _ThemeState.fromJson(Map<String, dynamic> json) => _$ThemeStateFromJson(json);

@override@JsonKey() final  bool isDarkMode;
@override@JsonKey() final  bool isFollowSystemMode;

/// Create a copy of ThemeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ThemeStateCopyWith<_ThemeState> get copyWith => __$ThemeStateCopyWithImpl<_ThemeState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ThemeStateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ThemeState&&(identical(other.isDarkMode, isDarkMode) || other.isDarkMode == isDarkMode)&&(identical(other.isFollowSystemMode, isFollowSystemMode) || other.isFollowSystemMode == isFollowSystemMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isDarkMode,isFollowSystemMode);

@override
String toString() {
  return 'ThemeState(isDarkMode: $isDarkMode, isFollowSystemMode: $isFollowSystemMode)';
}


}

/// @nodoc
abstract mixin class _$ThemeStateCopyWith<$Res> implements $ThemeStateCopyWith<$Res> {
  factory _$ThemeStateCopyWith(_ThemeState value, $Res Function(_ThemeState) _then) = __$ThemeStateCopyWithImpl;
@override @useResult
$Res call({
 bool isDarkMode, bool isFollowSystemMode
});




}
/// @nodoc
class __$ThemeStateCopyWithImpl<$Res>
    implements _$ThemeStateCopyWith<$Res> {
  __$ThemeStateCopyWithImpl(this._self, this._then);

  final _ThemeState _self;
  final $Res Function(_ThemeState) _then;

/// Create a copy of ThemeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isDarkMode = null,Object? isFollowSystemMode = null,}) {
  return _then(_ThemeState(
isDarkMode: null == isDarkMode ? _self.isDarkMode : isDarkMode // ignore: cast_nullable_to_non_nullable
as bool,isFollowSystemMode: null == isFollowSystemMode ? _self.isFollowSystemMode : isFollowSystemMode // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
