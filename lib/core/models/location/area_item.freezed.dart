// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'area_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AreaItem {

@JsonKey(fromJson: stringFromJson) String get id; String get name;
/// Create a copy of AreaItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AreaItemCopyWith<AreaItem> get copyWith => _$AreaItemCopyWithImpl<AreaItem>(this as AreaItem, _$identity);

  /// Serializes this AreaItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AreaItem&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'AreaItem(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class $AreaItemCopyWith<$Res>  {
  factory $AreaItemCopyWith(AreaItem value, $Res Function(AreaItem) _then) = _$AreaItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: stringFromJson) String id, String name
});




}
/// @nodoc
class _$AreaItemCopyWithImpl<$Res>
    implements $AreaItemCopyWith<$Res> {
  _$AreaItemCopyWithImpl(this._self, this._then);

  final AreaItem _self;
  final $Res Function(AreaItem) _then;

/// Create a copy of AreaItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AreaItem].
extension AreaItemPatterns on AreaItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AreaItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AreaItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AreaItem value)  $default,){
final _that = this;
switch (_that) {
case _AreaItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AreaItem value)?  $default,){
final _that = this;
switch (_that) {
case _AreaItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringFromJson)  String id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AreaItem() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringFromJson)  String id,  String name)  $default,) {final _that = this;
switch (_that) {
case _AreaItem():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: stringFromJson)  String id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _AreaItem() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _AreaItem implements AreaItem {
  const _AreaItem({@JsonKey(fromJson: stringFromJson) required this.id, required this.name});
  factory _AreaItem.fromJson(Map<String, dynamic> json) => _$AreaItemFromJson(json);

@override@JsonKey(fromJson: stringFromJson) final  String id;
@override final  String name;

/// Create a copy of AreaItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AreaItemCopyWith<_AreaItem> get copyWith => __$AreaItemCopyWithImpl<_AreaItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AreaItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AreaItem&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'AreaItem(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$AreaItemCopyWith<$Res> implements $AreaItemCopyWith<$Res> {
  factory _$AreaItemCopyWith(_AreaItem value, $Res Function(_AreaItem) _then) = __$AreaItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: stringFromJson) String id, String name
});




}
/// @nodoc
class __$AreaItemCopyWithImpl<$Res>
    implements _$AreaItemCopyWith<$Res> {
  __$AreaItemCopyWithImpl(this._self, this._then);

  final _AreaItem _self;
  final $Res Function(_AreaItem) _then;

/// Create a copy of AreaItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_AreaItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AreasListResponse {

 List<AreaItem> get areas;
/// Create a copy of AreasListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AreasListResponseCopyWith<AreasListResponse> get copyWith => _$AreasListResponseCopyWithImpl<AreasListResponse>(this as AreasListResponse, _$identity);

  /// Serializes this AreasListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AreasListResponse&&const DeepCollectionEquality().equals(other.areas, areas));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(areas));

@override
String toString() {
  return 'AreasListResponse(areas: $areas)';
}


}

/// @nodoc
abstract mixin class $AreasListResponseCopyWith<$Res>  {
  factory $AreasListResponseCopyWith(AreasListResponse value, $Res Function(AreasListResponse) _then) = _$AreasListResponseCopyWithImpl;
@useResult
$Res call({
 List<AreaItem> areas
});




}
/// @nodoc
class _$AreasListResponseCopyWithImpl<$Res>
    implements $AreasListResponseCopyWith<$Res> {
  _$AreasListResponseCopyWithImpl(this._self, this._then);

  final AreasListResponse _self;
  final $Res Function(AreasListResponse) _then;

/// Create a copy of AreasListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? areas = null,}) {
  return _then(_self.copyWith(
areas: null == areas ? _self.areas : areas // ignore: cast_nullable_to_non_nullable
as List<AreaItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [AreasListResponse].
extension AreasListResponsePatterns on AreasListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AreasListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AreasListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AreasListResponse value)  $default,){
final _that = this;
switch (_that) {
case _AreasListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AreasListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _AreasListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AreaItem> areas)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AreasListResponse() when $default != null:
return $default(_that.areas);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AreaItem> areas)  $default,) {final _that = this;
switch (_that) {
case _AreasListResponse():
return $default(_that.areas);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AreaItem> areas)?  $default,) {final _that = this;
switch (_that) {
case _AreasListResponse() when $default != null:
return $default(_that.areas);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _AreasListResponse implements AreasListResponse {
  const _AreasListResponse({required final  List<AreaItem> areas}): _areas = areas;
  factory _AreasListResponse.fromJson(Map<String, dynamic> json) => _$AreasListResponseFromJson(json);

 final  List<AreaItem> _areas;
@override List<AreaItem> get areas {
  if (_areas is EqualUnmodifiableListView) return _areas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_areas);
}


/// Create a copy of AreasListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AreasListResponseCopyWith<_AreasListResponse> get copyWith => __$AreasListResponseCopyWithImpl<_AreasListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AreasListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AreasListResponse&&const DeepCollectionEquality().equals(other._areas, _areas));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_areas));

@override
String toString() {
  return 'AreasListResponse(areas: $areas)';
}


}

/// @nodoc
abstract mixin class _$AreasListResponseCopyWith<$Res> implements $AreasListResponseCopyWith<$Res> {
  factory _$AreasListResponseCopyWith(_AreasListResponse value, $Res Function(_AreasListResponse) _then) = __$AreasListResponseCopyWithImpl;
@override @useResult
$Res call({
 List<AreaItem> areas
});




}
/// @nodoc
class __$AreasListResponseCopyWithImpl<$Res>
    implements _$AreasListResponseCopyWith<$Res> {
  __$AreasListResponseCopyWithImpl(this._self, this._then);

  final _AreasListResponse _self;
  final $Res Function(_AreasListResponse) _then;

/// Create a copy of AreasListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? areas = null,}) {
  return _then(_AreasListResponse(
areas: null == areas ? _self._areas : areas // ignore: cast_nullable_to_non_nullable
as List<AreaItem>,
  ));
}


}

// dart format on
