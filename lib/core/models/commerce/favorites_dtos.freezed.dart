// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'favorites_dtos.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FavoriteProductDto {

@JsonKey(fromJson: stringFromJson) String get id;@JsonKey(name: 'name_ml') String get nameMl; String get name;@JsonKey(fromJson: doubleFromJson) double get price; String get imageUrl;/// Category name when the favourites API sends it (used by the chips).
 String get category;
/// Create a copy of FavoriteProductDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavoriteProductDtoCopyWith<FavoriteProductDto> get copyWith => _$FavoriteProductDtoCopyWithImpl<FavoriteProductDto>(this as FavoriteProductDto, _$identity);

  /// Serializes this FavoriteProductDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavoriteProductDto&&(identical(other.id, id) || other.id == id)&&(identical(other.nameMl, nameMl) || other.nameMl == nameMl)&&(identical(other.name, name) || other.name == name)&&(identical(other.price, price) || other.price == price)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.category, category) || other.category == category));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nameMl,name,price,imageUrl,category);

@override
String toString() {
  return 'FavoriteProductDto(id: $id, nameMl: $nameMl, name: $name, price: $price, imageUrl: $imageUrl, category: $category)';
}


}

/// @nodoc
abstract mixin class $FavoriteProductDtoCopyWith<$Res>  {
  factory $FavoriteProductDtoCopyWith(FavoriteProductDto value, $Res Function(FavoriteProductDto) _then) = _$FavoriteProductDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: stringFromJson) String id,@JsonKey(name: 'name_ml') String nameMl, String name,@JsonKey(fromJson: doubleFromJson) double price, String imageUrl, String category
});




}
/// @nodoc
class _$FavoriteProductDtoCopyWithImpl<$Res>
    implements $FavoriteProductDtoCopyWith<$Res> {
  _$FavoriteProductDtoCopyWithImpl(this._self, this._then);

  final FavoriteProductDto _self;
  final $Res Function(FavoriteProductDto) _then;

/// Create a copy of FavoriteProductDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nameMl = null,Object? name = null,Object? price = null,Object? imageUrl = null,Object? category = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameMl: null == nameMl ? _self.nameMl : nameMl // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [FavoriteProductDto].
extension FavoriteProductDtoPatterns on FavoriteProductDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FavoriteProductDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FavoriteProductDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FavoriteProductDto value)  $default,){
final _that = this;
switch (_that) {
case _FavoriteProductDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FavoriteProductDto value)?  $default,){
final _that = this;
switch (_that) {
case _FavoriteProductDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringFromJson)  String id, @JsonKey(name: 'name_ml')  String nameMl,  String name, @JsonKey(fromJson: doubleFromJson)  double price,  String imageUrl,  String category)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FavoriteProductDto() when $default != null:
return $default(_that.id,_that.nameMl,_that.name,_that.price,_that.imageUrl,_that.category);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringFromJson)  String id, @JsonKey(name: 'name_ml')  String nameMl,  String name, @JsonKey(fromJson: doubleFromJson)  double price,  String imageUrl,  String category)  $default,) {final _that = this;
switch (_that) {
case _FavoriteProductDto():
return $default(_that.id,_that.nameMl,_that.name,_that.price,_that.imageUrl,_that.category);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: stringFromJson)  String id, @JsonKey(name: 'name_ml')  String nameMl,  String name, @JsonKey(fromJson: doubleFromJson)  double price,  String imageUrl,  String category)?  $default,) {final _that = this;
switch (_that) {
case _FavoriteProductDto() when $default != null:
return $default(_that.id,_that.nameMl,_that.name,_that.price,_that.imageUrl,_that.category);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _FavoriteProductDto implements FavoriteProductDto {
  const _FavoriteProductDto({@JsonKey(fromJson: stringFromJson) required this.id, @JsonKey(name: 'name_ml') this.nameMl = '', required this.name, @JsonKey(fromJson: doubleFromJson) required this.price, required this.imageUrl, this.category = ''});
  factory _FavoriteProductDto.fromJson(Map<String, dynamic> json) => _$FavoriteProductDtoFromJson(json);

@override@JsonKey(fromJson: stringFromJson) final  String id;
@override@JsonKey(name: 'name_ml') final  String nameMl;
@override final  String name;
@override@JsonKey(fromJson: doubleFromJson) final  double price;
@override final  String imageUrl;
/// Category name when the favourites API sends it (used by the chips).
@override@JsonKey() final  String category;

/// Create a copy of FavoriteProductDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FavoriteProductDtoCopyWith<_FavoriteProductDto> get copyWith => __$FavoriteProductDtoCopyWithImpl<_FavoriteProductDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FavoriteProductDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FavoriteProductDto&&(identical(other.id, id) || other.id == id)&&(identical(other.nameMl, nameMl) || other.nameMl == nameMl)&&(identical(other.name, name) || other.name == name)&&(identical(other.price, price) || other.price == price)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.category, category) || other.category == category));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nameMl,name,price,imageUrl,category);

@override
String toString() {
  return 'FavoriteProductDto(id: $id, nameMl: $nameMl, name: $name, price: $price, imageUrl: $imageUrl, category: $category)';
}


}

/// @nodoc
abstract mixin class _$FavoriteProductDtoCopyWith<$Res> implements $FavoriteProductDtoCopyWith<$Res> {
  factory _$FavoriteProductDtoCopyWith(_FavoriteProductDto value, $Res Function(_FavoriteProductDto) _then) = __$FavoriteProductDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: stringFromJson) String id,@JsonKey(name: 'name_ml') String nameMl, String name,@JsonKey(fromJson: doubleFromJson) double price, String imageUrl, String category
});




}
/// @nodoc
class __$FavoriteProductDtoCopyWithImpl<$Res>
    implements _$FavoriteProductDtoCopyWith<$Res> {
  __$FavoriteProductDtoCopyWithImpl(this._self, this._then);

  final _FavoriteProductDto _self;
  final $Res Function(_FavoriteProductDto) _then;

/// Create a copy of FavoriteProductDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nameMl = null,Object? name = null,Object? price = null,Object? imageUrl = null,Object? category = null,}) {
  return _then(_FavoriteProductDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameMl: null == nameMl ? _self.nameMl : nameMl // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$FavoritesListResponse {

 List<FavoriteProductDto> get products;
/// Create a copy of FavoritesListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavoritesListResponseCopyWith<FavoritesListResponse> get copyWith => _$FavoritesListResponseCopyWithImpl<FavoritesListResponse>(this as FavoritesListResponse, _$identity);

  /// Serializes this FavoritesListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavoritesListResponse&&const DeepCollectionEquality().equals(other.products, products));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(products));

@override
String toString() {
  return 'FavoritesListResponse(products: $products)';
}


}

/// @nodoc
abstract mixin class $FavoritesListResponseCopyWith<$Res>  {
  factory $FavoritesListResponseCopyWith(FavoritesListResponse value, $Res Function(FavoritesListResponse) _then) = _$FavoritesListResponseCopyWithImpl;
@useResult
$Res call({
 List<FavoriteProductDto> products
});




}
/// @nodoc
class _$FavoritesListResponseCopyWithImpl<$Res>
    implements $FavoritesListResponseCopyWith<$Res> {
  _$FavoritesListResponseCopyWithImpl(this._self, this._then);

  final FavoritesListResponse _self;
  final $Res Function(FavoritesListResponse) _then;

/// Create a copy of FavoritesListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? products = null,}) {
  return _then(_self.copyWith(
products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as List<FavoriteProductDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [FavoritesListResponse].
extension FavoritesListResponsePatterns on FavoritesListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FavoritesListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FavoritesListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FavoritesListResponse value)  $default,){
final _that = this;
switch (_that) {
case _FavoritesListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FavoritesListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _FavoritesListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<FavoriteProductDto> products)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FavoritesListResponse() when $default != null:
return $default(_that.products);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<FavoriteProductDto> products)  $default,) {final _that = this;
switch (_that) {
case _FavoritesListResponse():
return $default(_that.products);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<FavoriteProductDto> products)?  $default,) {final _that = this;
switch (_that) {
case _FavoritesListResponse() when $default != null:
return $default(_that.products);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _FavoritesListResponse implements FavoritesListResponse {
  const _FavoritesListResponse({required final  List<FavoriteProductDto> products}): _products = products;
  factory _FavoritesListResponse.fromJson(Map<String, dynamic> json) => _$FavoritesListResponseFromJson(json);

 final  List<FavoriteProductDto> _products;
@override List<FavoriteProductDto> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}


/// Create a copy of FavoritesListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FavoritesListResponseCopyWith<_FavoritesListResponse> get copyWith => __$FavoritesListResponseCopyWithImpl<_FavoritesListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FavoritesListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FavoritesListResponse&&const DeepCollectionEquality().equals(other._products, _products));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_products));

@override
String toString() {
  return 'FavoritesListResponse(products: $products)';
}


}

/// @nodoc
abstract mixin class _$FavoritesListResponseCopyWith<$Res> implements $FavoritesListResponseCopyWith<$Res> {
  factory _$FavoritesListResponseCopyWith(_FavoritesListResponse value, $Res Function(_FavoritesListResponse) _then) = __$FavoritesListResponseCopyWithImpl;
@override @useResult
$Res call({
 List<FavoriteProductDto> products
});




}
/// @nodoc
class __$FavoritesListResponseCopyWithImpl<$Res>
    implements _$FavoritesListResponseCopyWith<$Res> {
  __$FavoritesListResponseCopyWithImpl(this._self, this._then);

  final _FavoritesListResponse _self;
  final $Res Function(_FavoritesListResponse) _then;

/// Create a copy of FavoritesListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? products = null,}) {
  return _then(_FavoritesListResponse(
products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<FavoriteProductDto>,
  ));
}


}

// dart format on
