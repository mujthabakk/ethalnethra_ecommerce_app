// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_address_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateAddressResponse {

@JsonKey(fromJson: stringFromJson) String get id;
/// Create a copy of CreateAddressResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateAddressResponseCopyWith<CreateAddressResponse> get copyWith => _$CreateAddressResponseCopyWithImpl<CreateAddressResponse>(this as CreateAddressResponse, _$identity);

  /// Serializes this CreateAddressResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateAddressResponse&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'CreateAddressResponse(id: $id)';
}


}

/// @nodoc
abstract mixin class $CreateAddressResponseCopyWith<$Res>  {
  factory $CreateAddressResponseCopyWith(CreateAddressResponse value, $Res Function(CreateAddressResponse) _then) = _$CreateAddressResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: stringFromJson) String id
});




}
/// @nodoc
class _$CreateAddressResponseCopyWithImpl<$Res>
    implements $CreateAddressResponseCopyWith<$Res> {
  _$CreateAddressResponseCopyWithImpl(this._self, this._then);

  final CreateAddressResponse _self;
  final $Res Function(CreateAddressResponse) _then;

/// Create a copy of CreateAddressResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateAddressResponse].
extension CreateAddressResponsePatterns on CreateAddressResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateAddressResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateAddressResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateAddressResponse value)  $default,){
final _that = this;
switch (_that) {
case _CreateAddressResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateAddressResponse value)?  $default,){
final _that = this;
switch (_that) {
case _CreateAddressResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringFromJson)  String id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateAddressResponse() when $default != null:
return $default(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringFromJson)  String id)  $default,) {final _that = this;
switch (_that) {
case _CreateAddressResponse():
return $default(_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: stringFromJson)  String id)?  $default,) {final _that = this;
switch (_that) {
case _CreateAddressResponse() when $default != null:
return $default(_that.id);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _CreateAddressResponse implements CreateAddressResponse {
  const _CreateAddressResponse({@JsonKey(fromJson: stringFromJson) required this.id});
  factory _CreateAddressResponse.fromJson(Map<String, dynamic> json) => _$CreateAddressResponseFromJson(json);

@override@JsonKey(fromJson: stringFromJson) final  String id;

/// Create a copy of CreateAddressResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateAddressResponseCopyWith<_CreateAddressResponse> get copyWith => __$CreateAddressResponseCopyWithImpl<_CreateAddressResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateAddressResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateAddressResponse&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'CreateAddressResponse(id: $id)';
}


}

/// @nodoc
abstract mixin class _$CreateAddressResponseCopyWith<$Res> implements $CreateAddressResponseCopyWith<$Res> {
  factory _$CreateAddressResponseCopyWith(_CreateAddressResponse value, $Res Function(_CreateAddressResponse) _then) = __$CreateAddressResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: stringFromJson) String id
});




}
/// @nodoc
class __$CreateAddressResponseCopyWithImpl<$Res>
    implements _$CreateAddressResponseCopyWith<$Res> {
  __$CreateAddressResponseCopyWithImpl(this._self, this._then);

  final _CreateAddressResponse _self;
  final $Res Function(_CreateAddressResponse) _then;

/// Create a copy of CreateAddressResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_CreateAddressResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$UserAddressDto {

@JsonKey(fromJson: intFromJson) int get id;@JsonKey(name: 'user_id', fromJson: intFromJson) int get userId;@JsonKey(fromJson: stringFromJson) String get label;@JsonKey(fromJson: stringFromJson) String get zoneId;@JsonKey(fromJson: stringFromJson) String get areaId;@JsonKey(fromJson: stringFromJson) String get addressLine;/// Pincode record id sent on create/update (`pincode` in API body).
@JsonKey(fromJson: stringFromJson) String get pincode;@JsonKey(fromJson: boolFromJson) bool get isDefault;@JsonKey(name: 'zone_name') String get zoneName;@JsonKey(name: 'area_name') String get areaName;@JsonKey(name: 'pincode_value') String get pincodeValue;@JsonKey(name: 'pincode_id', fromJson: intNullableFromJson) int? get pincodeId; String? get createdAt; String? get updatedAt;
/// Create a copy of UserAddressDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserAddressDtoCopyWith<UserAddressDto> get copyWith => _$UserAddressDtoCopyWithImpl<UserAddressDto>(this as UserAddressDto, _$identity);

  /// Serializes this UserAddressDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserAddressDto&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.label, label) || other.label == label)&&(identical(other.zoneId, zoneId) || other.zoneId == zoneId)&&(identical(other.areaId, areaId) || other.areaId == areaId)&&(identical(other.addressLine, addressLine) || other.addressLine == addressLine)&&(identical(other.pincode, pincode) || other.pincode == pincode)&&(identical(other.isDefault, isDefault) || other.isDefault == isDefault)&&(identical(other.zoneName, zoneName) || other.zoneName == zoneName)&&(identical(other.areaName, areaName) || other.areaName == areaName)&&(identical(other.pincodeValue, pincodeValue) || other.pincodeValue == pincodeValue)&&(identical(other.pincodeId, pincodeId) || other.pincodeId == pincodeId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,label,zoneId,areaId,addressLine,pincode,isDefault,zoneName,areaName,pincodeValue,pincodeId,createdAt,updatedAt);

@override
String toString() {
  return 'UserAddressDto(id: $id, userId: $userId, label: $label, zoneId: $zoneId, areaId: $areaId, addressLine: $addressLine, pincode: $pincode, isDefault: $isDefault, zoneName: $zoneName, areaName: $areaName, pincodeValue: $pincodeValue, pincodeId: $pincodeId, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $UserAddressDtoCopyWith<$Res>  {
  factory $UserAddressDtoCopyWith(UserAddressDto value, $Res Function(UserAddressDto) _then) = _$UserAddressDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: intFromJson) int id,@JsonKey(name: 'user_id', fromJson: intFromJson) int userId,@JsonKey(fromJson: stringFromJson) String label,@JsonKey(fromJson: stringFromJson) String zoneId,@JsonKey(fromJson: stringFromJson) String areaId,@JsonKey(fromJson: stringFromJson) String addressLine,@JsonKey(fromJson: stringFromJson) String pincode,@JsonKey(fromJson: boolFromJson) bool isDefault,@JsonKey(name: 'zone_name') String zoneName,@JsonKey(name: 'area_name') String areaName,@JsonKey(name: 'pincode_value') String pincodeValue,@JsonKey(name: 'pincode_id', fromJson: intNullableFromJson) int? pincodeId, String? createdAt, String? updatedAt
});




}
/// @nodoc
class _$UserAddressDtoCopyWithImpl<$Res>
    implements $UserAddressDtoCopyWith<$Res> {
  _$UserAddressDtoCopyWithImpl(this._self, this._then);

  final UserAddressDto _self;
  final $Res Function(UserAddressDto) _then;

/// Create a copy of UserAddressDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? label = null,Object? zoneId = null,Object? areaId = null,Object? addressLine = null,Object? pincode = null,Object? isDefault = null,Object? zoneName = null,Object? areaName = null,Object? pincodeValue = null,Object? pincodeId = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,zoneId: null == zoneId ? _self.zoneId : zoneId // ignore: cast_nullable_to_non_nullable
as String,areaId: null == areaId ? _self.areaId : areaId // ignore: cast_nullable_to_non_nullable
as String,addressLine: null == addressLine ? _self.addressLine : addressLine // ignore: cast_nullable_to_non_nullable
as String,pincode: null == pincode ? _self.pincode : pincode // ignore: cast_nullable_to_non_nullable
as String,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,zoneName: null == zoneName ? _self.zoneName : zoneName // ignore: cast_nullable_to_non_nullable
as String,areaName: null == areaName ? _self.areaName : areaName // ignore: cast_nullable_to_non_nullable
as String,pincodeValue: null == pincodeValue ? _self.pincodeValue : pincodeValue // ignore: cast_nullable_to_non_nullable
as String,pincodeId: freezed == pincodeId ? _self.pincodeId : pincodeId // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserAddressDto].
extension UserAddressDtoPatterns on UserAddressDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserAddressDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserAddressDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserAddressDto value)  $default,){
final _that = this;
switch (_that) {
case _UserAddressDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserAddressDto value)?  $default,){
final _that = this;
switch (_that) {
case _UserAddressDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: intFromJson)  int id, @JsonKey(name: 'user_id', fromJson: intFromJson)  int userId, @JsonKey(fromJson: stringFromJson)  String label, @JsonKey(fromJson: stringFromJson)  String zoneId, @JsonKey(fromJson: stringFromJson)  String areaId, @JsonKey(fromJson: stringFromJson)  String addressLine, @JsonKey(fromJson: stringFromJson)  String pincode, @JsonKey(fromJson: boolFromJson)  bool isDefault, @JsonKey(name: 'zone_name')  String zoneName, @JsonKey(name: 'area_name')  String areaName, @JsonKey(name: 'pincode_value')  String pincodeValue, @JsonKey(name: 'pincode_id', fromJson: intNullableFromJson)  int? pincodeId,  String? createdAt,  String? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserAddressDto() when $default != null:
return $default(_that.id,_that.userId,_that.label,_that.zoneId,_that.areaId,_that.addressLine,_that.pincode,_that.isDefault,_that.zoneName,_that.areaName,_that.pincodeValue,_that.pincodeId,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: intFromJson)  int id, @JsonKey(name: 'user_id', fromJson: intFromJson)  int userId, @JsonKey(fromJson: stringFromJson)  String label, @JsonKey(fromJson: stringFromJson)  String zoneId, @JsonKey(fromJson: stringFromJson)  String areaId, @JsonKey(fromJson: stringFromJson)  String addressLine, @JsonKey(fromJson: stringFromJson)  String pincode, @JsonKey(fromJson: boolFromJson)  bool isDefault, @JsonKey(name: 'zone_name')  String zoneName, @JsonKey(name: 'area_name')  String areaName, @JsonKey(name: 'pincode_value')  String pincodeValue, @JsonKey(name: 'pincode_id', fromJson: intNullableFromJson)  int? pincodeId,  String? createdAt,  String? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _UserAddressDto():
return $default(_that.id,_that.userId,_that.label,_that.zoneId,_that.areaId,_that.addressLine,_that.pincode,_that.isDefault,_that.zoneName,_that.areaName,_that.pincodeValue,_that.pincodeId,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: intFromJson)  int id, @JsonKey(name: 'user_id', fromJson: intFromJson)  int userId, @JsonKey(fromJson: stringFromJson)  String label, @JsonKey(fromJson: stringFromJson)  String zoneId, @JsonKey(fromJson: stringFromJson)  String areaId, @JsonKey(fromJson: stringFromJson)  String addressLine, @JsonKey(fromJson: stringFromJson)  String pincode, @JsonKey(fromJson: boolFromJson)  bool isDefault, @JsonKey(name: 'zone_name')  String zoneName, @JsonKey(name: 'area_name')  String areaName, @JsonKey(name: 'pincode_value')  String pincodeValue, @JsonKey(name: 'pincode_id', fromJson: intNullableFromJson)  int? pincodeId,  String? createdAt,  String? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _UserAddressDto() when $default != null:
return $default(_that.id,_that.userId,_that.label,_that.zoneId,_that.areaId,_that.addressLine,_that.pincode,_that.isDefault,_that.zoneName,_that.areaName,_that.pincodeValue,_that.pincodeId,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _UserAddressDto implements UserAddressDto {
  const _UserAddressDto({@JsonKey(fromJson: intFromJson) required this.id, @JsonKey(name: 'user_id', fromJson: intFromJson) required this.userId, @JsonKey(fromJson: stringFromJson) required this.label, @JsonKey(fromJson: stringFromJson) required this.zoneId, @JsonKey(fromJson: stringFromJson) required this.areaId, @JsonKey(fromJson: stringFromJson) required this.addressLine, @JsonKey(fromJson: stringFromJson) required this.pincode, @JsonKey(fromJson: boolFromJson) this.isDefault = false, @JsonKey(name: 'zone_name') this.zoneName = '', @JsonKey(name: 'area_name') this.areaName = '', @JsonKey(name: 'pincode_value') this.pincodeValue = '', @JsonKey(name: 'pincode_id', fromJson: intNullableFromJson) this.pincodeId, this.createdAt, this.updatedAt});
  factory _UserAddressDto.fromJson(Map<String, dynamic> json) => _$UserAddressDtoFromJson(json);

@override@JsonKey(fromJson: intFromJson) final  int id;
@override@JsonKey(name: 'user_id', fromJson: intFromJson) final  int userId;
@override@JsonKey(fromJson: stringFromJson) final  String label;
@override@JsonKey(fromJson: stringFromJson) final  String zoneId;
@override@JsonKey(fromJson: stringFromJson) final  String areaId;
@override@JsonKey(fromJson: stringFromJson) final  String addressLine;
/// Pincode record id sent on create/update (`pincode` in API body).
@override@JsonKey(fromJson: stringFromJson) final  String pincode;
@override@JsonKey(fromJson: boolFromJson) final  bool isDefault;
@override@JsonKey(name: 'zone_name') final  String zoneName;
@override@JsonKey(name: 'area_name') final  String areaName;
@override@JsonKey(name: 'pincode_value') final  String pincodeValue;
@override@JsonKey(name: 'pincode_id', fromJson: intNullableFromJson) final  int? pincodeId;
@override final  String? createdAt;
@override final  String? updatedAt;

/// Create a copy of UserAddressDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserAddressDtoCopyWith<_UserAddressDto> get copyWith => __$UserAddressDtoCopyWithImpl<_UserAddressDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserAddressDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserAddressDto&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.label, label) || other.label == label)&&(identical(other.zoneId, zoneId) || other.zoneId == zoneId)&&(identical(other.areaId, areaId) || other.areaId == areaId)&&(identical(other.addressLine, addressLine) || other.addressLine == addressLine)&&(identical(other.pincode, pincode) || other.pincode == pincode)&&(identical(other.isDefault, isDefault) || other.isDefault == isDefault)&&(identical(other.zoneName, zoneName) || other.zoneName == zoneName)&&(identical(other.areaName, areaName) || other.areaName == areaName)&&(identical(other.pincodeValue, pincodeValue) || other.pincodeValue == pincodeValue)&&(identical(other.pincodeId, pincodeId) || other.pincodeId == pincodeId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,label,zoneId,areaId,addressLine,pincode,isDefault,zoneName,areaName,pincodeValue,pincodeId,createdAt,updatedAt);

@override
String toString() {
  return 'UserAddressDto(id: $id, userId: $userId, label: $label, zoneId: $zoneId, areaId: $areaId, addressLine: $addressLine, pincode: $pincode, isDefault: $isDefault, zoneName: $zoneName, areaName: $areaName, pincodeValue: $pincodeValue, pincodeId: $pincodeId, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$UserAddressDtoCopyWith<$Res> implements $UserAddressDtoCopyWith<$Res> {
  factory _$UserAddressDtoCopyWith(_UserAddressDto value, $Res Function(_UserAddressDto) _then) = __$UserAddressDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: intFromJson) int id,@JsonKey(name: 'user_id', fromJson: intFromJson) int userId,@JsonKey(fromJson: stringFromJson) String label,@JsonKey(fromJson: stringFromJson) String zoneId,@JsonKey(fromJson: stringFromJson) String areaId,@JsonKey(fromJson: stringFromJson) String addressLine,@JsonKey(fromJson: stringFromJson) String pincode,@JsonKey(fromJson: boolFromJson) bool isDefault,@JsonKey(name: 'zone_name') String zoneName,@JsonKey(name: 'area_name') String areaName,@JsonKey(name: 'pincode_value') String pincodeValue,@JsonKey(name: 'pincode_id', fromJson: intNullableFromJson) int? pincodeId, String? createdAt, String? updatedAt
});




}
/// @nodoc
class __$UserAddressDtoCopyWithImpl<$Res>
    implements _$UserAddressDtoCopyWith<$Res> {
  __$UserAddressDtoCopyWithImpl(this._self, this._then);

  final _UserAddressDto _self;
  final $Res Function(_UserAddressDto) _then;

/// Create a copy of UserAddressDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? label = null,Object? zoneId = null,Object? areaId = null,Object? addressLine = null,Object? pincode = null,Object? isDefault = null,Object? zoneName = null,Object? areaName = null,Object? pincodeValue = null,Object? pincodeId = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_UserAddressDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,zoneId: null == zoneId ? _self.zoneId : zoneId // ignore: cast_nullable_to_non_nullable
as String,areaId: null == areaId ? _self.areaId : areaId // ignore: cast_nullable_to_non_nullable
as String,addressLine: null == addressLine ? _self.addressLine : addressLine // ignore: cast_nullable_to_non_nullable
as String,pincode: null == pincode ? _self.pincode : pincode // ignore: cast_nullable_to_non_nullable
as String,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,zoneName: null == zoneName ? _self.zoneName : zoneName // ignore: cast_nullable_to_non_nullable
as String,areaName: null == areaName ? _self.areaName : areaName // ignore: cast_nullable_to_non_nullable
as String,pincodeValue: null == pincodeValue ? _self.pincodeValue : pincodeValue // ignore: cast_nullable_to_non_nullable
as String,pincodeId: freezed == pincodeId ? _self.pincodeId : pincodeId // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
