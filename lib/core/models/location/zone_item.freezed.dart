// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'zone_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ZoneItem {

@JsonKey(fromJson: stringFromJson) String get id; String get name;
/// Create a copy of ZoneItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ZoneItemCopyWith<ZoneItem> get copyWith => _$ZoneItemCopyWithImpl<ZoneItem>(this as ZoneItem, _$identity);

  /// Serializes this ZoneItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ZoneItem&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'ZoneItem(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class $ZoneItemCopyWith<$Res>  {
  factory $ZoneItemCopyWith(ZoneItem value, $Res Function(ZoneItem) _then) = _$ZoneItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: stringFromJson) String id, String name
});




}
/// @nodoc
class _$ZoneItemCopyWithImpl<$Res>
    implements $ZoneItemCopyWith<$Res> {
  _$ZoneItemCopyWithImpl(this._self, this._then);

  final ZoneItem _self;
  final $Res Function(ZoneItem) _then;

/// Create a copy of ZoneItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ZoneItem].
extension ZoneItemPatterns on ZoneItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ZoneItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ZoneItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ZoneItem value)  $default,){
final _that = this;
switch (_that) {
case _ZoneItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ZoneItem value)?  $default,){
final _that = this;
switch (_that) {
case _ZoneItem() when $default != null:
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
case _ZoneItem() when $default != null:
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
case _ZoneItem():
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
case _ZoneItem() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _ZoneItem implements ZoneItem {
  const _ZoneItem({@JsonKey(fromJson: stringFromJson) required this.id, required this.name});
  factory _ZoneItem.fromJson(Map<String, dynamic> json) => _$ZoneItemFromJson(json);

@override@JsonKey(fromJson: stringFromJson) final  String id;
@override final  String name;

/// Create a copy of ZoneItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ZoneItemCopyWith<_ZoneItem> get copyWith => __$ZoneItemCopyWithImpl<_ZoneItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ZoneItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ZoneItem&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'ZoneItem(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$ZoneItemCopyWith<$Res> implements $ZoneItemCopyWith<$Res> {
  factory _$ZoneItemCopyWith(_ZoneItem value, $Res Function(_ZoneItem) _then) = __$ZoneItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: stringFromJson) String id, String name
});




}
/// @nodoc
class __$ZoneItemCopyWithImpl<$Res>
    implements _$ZoneItemCopyWith<$Res> {
  __$ZoneItemCopyWithImpl(this._self, this._then);

  final _ZoneItem _self;
  final $Res Function(_ZoneItem) _then;

/// Create a copy of ZoneItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_ZoneItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ZonesListResponse {

 List<ZoneItem> get zones;
/// Create a copy of ZonesListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ZonesListResponseCopyWith<ZonesListResponse> get copyWith => _$ZonesListResponseCopyWithImpl<ZonesListResponse>(this as ZonesListResponse, _$identity);

  /// Serializes this ZonesListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ZonesListResponse&&const DeepCollectionEquality().equals(other.zones, zones));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(zones));

@override
String toString() {
  return 'ZonesListResponse(zones: $zones)';
}


}

/// @nodoc
abstract mixin class $ZonesListResponseCopyWith<$Res>  {
  factory $ZonesListResponseCopyWith(ZonesListResponse value, $Res Function(ZonesListResponse) _then) = _$ZonesListResponseCopyWithImpl;
@useResult
$Res call({
 List<ZoneItem> zones
});




}
/// @nodoc
class _$ZonesListResponseCopyWithImpl<$Res>
    implements $ZonesListResponseCopyWith<$Res> {
  _$ZonesListResponseCopyWithImpl(this._self, this._then);

  final ZonesListResponse _self;
  final $Res Function(ZonesListResponse) _then;

/// Create a copy of ZonesListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? zones = null,}) {
  return _then(_self.copyWith(
zones: null == zones ? _self.zones : zones // ignore: cast_nullable_to_non_nullable
as List<ZoneItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [ZonesListResponse].
extension ZonesListResponsePatterns on ZonesListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ZonesListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ZonesListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ZonesListResponse value)  $default,){
final _that = this;
switch (_that) {
case _ZonesListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ZonesListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ZonesListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ZoneItem> zones)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ZonesListResponse() when $default != null:
return $default(_that.zones);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ZoneItem> zones)  $default,) {final _that = this;
switch (_that) {
case _ZonesListResponse():
return $default(_that.zones);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ZoneItem> zones)?  $default,) {final _that = this;
switch (_that) {
case _ZonesListResponse() when $default != null:
return $default(_that.zones);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _ZonesListResponse implements ZonesListResponse {
  const _ZonesListResponse({required final  List<ZoneItem> zones}): _zones = zones;
  factory _ZonesListResponse.fromJson(Map<String, dynamic> json) => _$ZonesListResponseFromJson(json);

 final  List<ZoneItem> _zones;
@override List<ZoneItem> get zones {
  if (_zones is EqualUnmodifiableListView) return _zones;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_zones);
}


/// Create a copy of ZonesListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ZonesListResponseCopyWith<_ZonesListResponse> get copyWith => __$ZonesListResponseCopyWithImpl<_ZonesListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ZonesListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ZonesListResponse&&const DeepCollectionEquality().equals(other._zones, _zones));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_zones));

@override
String toString() {
  return 'ZonesListResponse(zones: $zones)';
}


}

/// @nodoc
abstract mixin class _$ZonesListResponseCopyWith<$Res> implements $ZonesListResponseCopyWith<$Res> {
  factory _$ZonesListResponseCopyWith(_ZonesListResponse value, $Res Function(_ZonesListResponse) _then) = __$ZonesListResponseCopyWithImpl;
@override @useResult
$Res call({
 List<ZoneItem> zones
});




}
/// @nodoc
class __$ZonesListResponseCopyWithImpl<$Res>
    implements _$ZonesListResponseCopyWith<$Res> {
  __$ZonesListResponseCopyWithImpl(this._self, this._then);

  final _ZonesListResponse _self;
  final $Res Function(_ZonesListResponse) _then;

/// Create a copy of ZonesListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? zones = null,}) {
  return _then(_ZonesListResponse(
zones: null == zones ? _self._zones : zones // ignore: cast_nullable_to_non_nullable
as List<ZoneItem>,
  ));
}


}

// dart format on
