// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'msg91_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Msg91Info {

 String get requestId; String get type;
/// Create a copy of Msg91Info
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Msg91InfoCopyWith<Msg91Info> get copyWith => _$Msg91InfoCopyWithImpl<Msg91Info>(this as Msg91Info, _$identity);

  /// Serializes this Msg91Info to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Msg91Info&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,requestId,type);

@override
String toString() {
  return 'Msg91Info(requestId: $requestId, type: $type)';
}


}

/// @nodoc
abstract mixin class $Msg91InfoCopyWith<$Res>  {
  factory $Msg91InfoCopyWith(Msg91Info value, $Res Function(Msg91Info) _then) = _$Msg91InfoCopyWithImpl;
@useResult
$Res call({
 String requestId, String type
});




}
/// @nodoc
class _$Msg91InfoCopyWithImpl<$Res>
    implements $Msg91InfoCopyWith<$Res> {
  _$Msg91InfoCopyWithImpl(this._self, this._then);

  final Msg91Info _self;
  final $Res Function(Msg91Info) _then;

/// Create a copy of Msg91Info
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? requestId = null,Object? type = null,}) {
  return _then(_self.copyWith(
requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Msg91Info].
extension Msg91InfoPatterns on Msg91Info {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Msg91Info value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Msg91Info() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Msg91Info value)  $default,){
final _that = this;
switch (_that) {
case _Msg91Info():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Msg91Info value)?  $default,){
final _that = this;
switch (_that) {
case _Msg91Info() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String requestId,  String type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Msg91Info() when $default != null:
return $default(_that.requestId,_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String requestId,  String type)  $default,) {final _that = this;
switch (_that) {
case _Msg91Info():
return $default(_that.requestId,_that.type);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String requestId,  String type)?  $default,) {final _that = this;
switch (_that) {
case _Msg91Info() when $default != null:
return $default(_that.requestId,_that.type);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _Msg91Info implements Msg91Info {
  const _Msg91Info({required this.requestId, required this.type});
  factory _Msg91Info.fromJson(Map<String, dynamic> json) => _$Msg91InfoFromJson(json);

@override final  String requestId;
@override final  String type;

/// Create a copy of Msg91Info
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$Msg91InfoCopyWith<_Msg91Info> get copyWith => __$Msg91InfoCopyWithImpl<_Msg91Info>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$Msg91InfoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Msg91Info&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,requestId,type);

@override
String toString() {
  return 'Msg91Info(requestId: $requestId, type: $type)';
}


}

/// @nodoc
abstract mixin class _$Msg91InfoCopyWith<$Res> implements $Msg91InfoCopyWith<$Res> {
  factory _$Msg91InfoCopyWith(_Msg91Info value, $Res Function(_Msg91Info) _then) = __$Msg91InfoCopyWithImpl;
@override @useResult
$Res call({
 String requestId, String type
});




}
/// @nodoc
class __$Msg91InfoCopyWithImpl<$Res>
    implements _$Msg91InfoCopyWith<$Res> {
  __$Msg91InfoCopyWithImpl(this._self, this._then);

  final _Msg91Info _self;
  final $Res Function(_Msg91Info) _then;

/// Create a copy of Msg91Info
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? requestId = null,Object? type = null,}) {
  return _then(_Msg91Info(
requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
