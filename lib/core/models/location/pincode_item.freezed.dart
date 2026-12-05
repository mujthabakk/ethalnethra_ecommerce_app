// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pincode_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PincodeItem {

@JsonKey(fromJson: stringFromJson) String get id;@JsonKey(fromJson: stringFromJson) String get pincode;
/// Create a copy of PincodeItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PincodeItemCopyWith<PincodeItem> get copyWith => _$PincodeItemCopyWithImpl<PincodeItem>(this as PincodeItem, _$identity);

  /// Serializes this PincodeItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PincodeItem&&(identical(other.id, id) || other.id == id)&&(identical(other.pincode, pincode) || other.pincode == pincode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,pincode);

@override
String toString() {
  return 'PincodeItem(id: $id, pincode: $pincode)';
}


}

/// @nodoc
abstract mixin class $PincodeItemCopyWith<$Res>  {
  factory $PincodeItemCopyWith(PincodeItem value, $Res Function(PincodeItem) _then) = _$PincodeItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: stringFromJson) String id,@JsonKey(fromJson: stringFromJson) String pincode
});




}
/// @nodoc
class _$PincodeItemCopyWithImpl<$Res>
    implements $PincodeItemCopyWith<$Res> {
  _$PincodeItemCopyWithImpl(this._self, this._then);

  final PincodeItem _self;
  final $Res Function(PincodeItem) _then;

/// Create a copy of PincodeItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? pincode = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,pincode: null == pincode ? _self.pincode : pincode // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PincodeItem].
extension PincodeItemPatterns on PincodeItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PincodeItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PincodeItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PincodeItem value)  $default,){
final _that = this;
switch (_that) {
case _PincodeItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PincodeItem value)?  $default,){
final _that = this;
switch (_that) {
case _PincodeItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringFromJson)  String id, @JsonKey(fromJson: stringFromJson)  String pincode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PincodeItem() when $default != null:
return $default(_that.id,_that.pincode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringFromJson)  String id, @JsonKey(fromJson: stringFromJson)  String pincode)  $default,) {final _that = this;
switch (_that) {
case _PincodeItem():
return $default(_that.id,_that.pincode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: stringFromJson)  String id, @JsonKey(fromJson: stringFromJson)  String pincode)?  $default,) {final _that = this;
switch (_that) {
case _PincodeItem() when $default != null:
return $default(_that.id,_that.pincode);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _PincodeItem implements PincodeItem {
  const _PincodeItem({@JsonKey(fromJson: stringFromJson) required this.id, @JsonKey(fromJson: stringFromJson) required this.pincode});
  factory _PincodeItem.fromJson(Map<String, dynamic> json) => _$PincodeItemFromJson(json);

@override@JsonKey(fromJson: stringFromJson) final  String id;
@override@JsonKey(fromJson: stringFromJson) final  String pincode;

/// Create a copy of PincodeItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PincodeItemCopyWith<_PincodeItem> get copyWith => __$PincodeItemCopyWithImpl<_PincodeItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PincodeItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PincodeItem&&(identical(other.id, id) || other.id == id)&&(identical(other.pincode, pincode) || other.pincode == pincode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,pincode);

@override
String toString() {
  return 'PincodeItem(id: $id, pincode: $pincode)';
}


}

/// @nodoc
abstract mixin class _$PincodeItemCopyWith<$Res> implements $PincodeItemCopyWith<$Res> {
  factory _$PincodeItemCopyWith(_PincodeItem value, $Res Function(_PincodeItem) _then) = __$PincodeItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: stringFromJson) String id,@JsonKey(fromJson: stringFromJson) String pincode
});




}
/// @nodoc
class __$PincodeItemCopyWithImpl<$Res>
    implements _$PincodeItemCopyWith<$Res> {
  __$PincodeItemCopyWithImpl(this._self, this._then);

  final _PincodeItem _self;
  final $Res Function(_PincodeItem) _then;

/// Create a copy of PincodeItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? pincode = null,}) {
  return _then(_PincodeItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,pincode: null == pincode ? _self.pincode : pincode // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PincodesListResponse {

 List<PincodeItem> get pincodes;
/// Create a copy of PincodesListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PincodesListResponseCopyWith<PincodesListResponse> get copyWith => _$PincodesListResponseCopyWithImpl<PincodesListResponse>(this as PincodesListResponse, _$identity);

  /// Serializes this PincodesListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PincodesListResponse&&const DeepCollectionEquality().equals(other.pincodes, pincodes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(pincodes));

@override
String toString() {
  return 'PincodesListResponse(pincodes: $pincodes)';
}


}

/// @nodoc
abstract mixin class $PincodesListResponseCopyWith<$Res>  {
  factory $PincodesListResponseCopyWith(PincodesListResponse value, $Res Function(PincodesListResponse) _then) = _$PincodesListResponseCopyWithImpl;
@useResult
$Res call({
 List<PincodeItem> pincodes
});




}
/// @nodoc
class _$PincodesListResponseCopyWithImpl<$Res>
    implements $PincodesListResponseCopyWith<$Res> {
  _$PincodesListResponseCopyWithImpl(this._self, this._then);

  final PincodesListResponse _self;
  final $Res Function(PincodesListResponse) _then;

/// Create a copy of PincodesListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pincodes = null,}) {
  return _then(_self.copyWith(
pincodes: null == pincodes ? _self.pincodes : pincodes // ignore: cast_nullable_to_non_nullable
as List<PincodeItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [PincodesListResponse].
extension PincodesListResponsePatterns on PincodesListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PincodesListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PincodesListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PincodesListResponse value)  $default,){
final _that = this;
switch (_that) {
case _PincodesListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PincodesListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _PincodesListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<PincodeItem> pincodes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PincodesListResponse() when $default != null:
return $default(_that.pincodes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<PincodeItem> pincodes)  $default,) {final _that = this;
switch (_that) {
case _PincodesListResponse():
return $default(_that.pincodes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<PincodeItem> pincodes)?  $default,) {final _that = this;
switch (_that) {
case _PincodesListResponse() when $default != null:
return $default(_that.pincodes);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _PincodesListResponse implements PincodesListResponse {
  const _PincodesListResponse({required final  List<PincodeItem> pincodes}): _pincodes = pincodes;
  factory _PincodesListResponse.fromJson(Map<String, dynamic> json) => _$PincodesListResponseFromJson(json);

 final  List<PincodeItem> _pincodes;
@override List<PincodeItem> get pincodes {
  if (_pincodes is EqualUnmodifiableListView) return _pincodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pincodes);
}


/// Create a copy of PincodesListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PincodesListResponseCopyWith<_PincodesListResponse> get copyWith => __$PincodesListResponseCopyWithImpl<_PincodesListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PincodesListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PincodesListResponse&&const DeepCollectionEquality().equals(other._pincodes, _pincodes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_pincodes));

@override
String toString() {
  return 'PincodesListResponse(pincodes: $pincodes)';
}


}

/// @nodoc
abstract mixin class _$PincodesListResponseCopyWith<$Res> implements $PincodesListResponseCopyWith<$Res> {
  factory _$PincodesListResponseCopyWith(_PincodesListResponse value, $Res Function(_PincodesListResponse) _then) = __$PincodesListResponseCopyWithImpl;
@override @useResult
$Res call({
 List<PincodeItem> pincodes
});




}
/// @nodoc
class __$PincodesListResponseCopyWithImpl<$Res>
    implements _$PincodesListResponseCopyWith<$Res> {
  __$PincodesListResponseCopyWithImpl(this._self, this._then);

  final _PincodesListResponse _self;
  final $Res Function(_PincodesListResponse) _then;

/// Create a copy of PincodesListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pincodes = null,}) {
  return _then(_PincodesListResponse(
pincodes: null == pincodes ? _self._pincodes : pincodes // ignore: cast_nullable_to_non_nullable
as List<PincodeItem>,
  ));
}


}

// dart format on
