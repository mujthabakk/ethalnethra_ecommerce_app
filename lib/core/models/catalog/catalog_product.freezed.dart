// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalog_product.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CatalogProduct {

@JsonKey(fromJson: stringFromJson) String get id;@JsonKey(name: 'name_ml') String get nameMl; String get name;@JsonKey(fromJson: doubleFromJson) double get price;@JsonKey(fromJson: doubleFromJson) double get ourPrice;@JsonKey(fromJson: doubleFromJson) double get finalPrice;@JsonKey(fromJson: doubleFromJson) double get displayPrice;@JsonKey(fromJson: boolFromJson) bool get preorderAvailable;@JsonKey(fromJson: boolFromJson) bool get instantOrderAvailable;@JsonKey(name: 'is_custom_order', fromJson: boolFromJson) bool get isCustomOrder;@JsonKey(name: 'is_gram_wise', fromJson: boolFromJson) bool get isGramWise;@JsonKey(name: 'preorder_order_start_time') String get preorderOrderStartTime;@JsonKey(name: 'preorder_order_end_time') String get preorderOrderEndTime;@JsonKey(name: 'instant_order_start_time') String get instantOrderStartTime;@JsonKey(name: 'instant_order_end_time') String get instantOrderEndTime;@JsonKey(fromJson: doubleNullableFromJson) double? get preorderPrice;@JsonKey(fromJson: boolFromJson) bool get hasDiscount;@JsonKey(fromJson: doubleFromJson) double get discountPercentage; String get imageUrl; String get weight; String get category;@JsonKey(fromJson: intFromJson) int get stock;@JsonKey(fromJson: stringFromJson) String get type;
/// Create a copy of CatalogProduct
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogProductCopyWith<CatalogProduct> get copyWith => _$CatalogProductCopyWithImpl<CatalogProduct>(this as CatalogProduct, _$identity);

  /// Serializes this CatalogProduct to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogProduct&&(identical(other.id, id) || other.id == id)&&(identical(other.nameMl, nameMl) || other.nameMl == nameMl)&&(identical(other.name, name) || other.name == name)&&(identical(other.price, price) || other.price == price)&&(identical(other.ourPrice, ourPrice) || other.ourPrice == ourPrice)&&(identical(other.finalPrice, finalPrice) || other.finalPrice == finalPrice)&&(identical(other.displayPrice, displayPrice) || other.displayPrice == displayPrice)&&(identical(other.preorderAvailable, preorderAvailable) || other.preorderAvailable == preorderAvailable)&&(identical(other.instantOrderAvailable, instantOrderAvailable) || other.instantOrderAvailable == instantOrderAvailable)&&(identical(other.isCustomOrder, isCustomOrder) || other.isCustomOrder == isCustomOrder)&&(identical(other.isGramWise, isGramWise) || other.isGramWise == isGramWise)&&(identical(other.preorderOrderStartTime, preorderOrderStartTime) || other.preorderOrderStartTime == preorderOrderStartTime)&&(identical(other.preorderOrderEndTime, preorderOrderEndTime) || other.preorderOrderEndTime == preorderOrderEndTime)&&(identical(other.instantOrderStartTime, instantOrderStartTime) || other.instantOrderStartTime == instantOrderStartTime)&&(identical(other.instantOrderEndTime, instantOrderEndTime) || other.instantOrderEndTime == instantOrderEndTime)&&(identical(other.preorderPrice, preorderPrice) || other.preorderPrice == preorderPrice)&&(identical(other.hasDiscount, hasDiscount) || other.hasDiscount == hasDiscount)&&(identical(other.discountPercentage, discountPercentage) || other.discountPercentage == discountPercentage)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.category, category) || other.category == category)&&(identical(other.stock, stock) || other.stock == stock)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,nameMl,name,price,ourPrice,finalPrice,displayPrice,preorderAvailable,instantOrderAvailable,isCustomOrder,isGramWise,preorderOrderStartTime,preorderOrderEndTime,instantOrderStartTime,instantOrderEndTime,preorderPrice,hasDiscount,discountPercentage,imageUrl,weight,category,stock,type]);

@override
String toString() {
  return 'CatalogProduct(id: $id, nameMl: $nameMl, name: $name, price: $price, ourPrice: $ourPrice, finalPrice: $finalPrice, displayPrice: $displayPrice, preorderAvailable: $preorderAvailable, instantOrderAvailable: $instantOrderAvailable, isCustomOrder: $isCustomOrder, isGramWise: $isGramWise, preorderOrderStartTime: $preorderOrderStartTime, preorderOrderEndTime: $preorderOrderEndTime, instantOrderStartTime: $instantOrderStartTime, instantOrderEndTime: $instantOrderEndTime, preorderPrice: $preorderPrice, hasDiscount: $hasDiscount, discountPercentage: $discountPercentage, imageUrl: $imageUrl, weight: $weight, category: $category, stock: $stock, type: $type)';
}


}

/// @nodoc
abstract mixin class $CatalogProductCopyWith<$Res>  {
  factory $CatalogProductCopyWith(CatalogProduct value, $Res Function(CatalogProduct) _then) = _$CatalogProductCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: stringFromJson) String id,@JsonKey(name: 'name_ml') String nameMl, String name,@JsonKey(fromJson: doubleFromJson) double price,@JsonKey(fromJson: doubleFromJson) double ourPrice,@JsonKey(fromJson: doubleFromJson) double finalPrice,@JsonKey(fromJson: doubleFromJson) double displayPrice,@JsonKey(fromJson: boolFromJson) bool preorderAvailable,@JsonKey(fromJson: boolFromJson) bool instantOrderAvailable,@JsonKey(name: 'is_custom_order', fromJson: boolFromJson) bool isCustomOrder,@JsonKey(name: 'is_gram_wise', fromJson: boolFromJson) bool isGramWise,@JsonKey(name: 'preorder_order_start_time') String preorderOrderStartTime,@JsonKey(name: 'preorder_order_end_time') String preorderOrderEndTime,@JsonKey(name: 'instant_order_start_time') String instantOrderStartTime,@JsonKey(name: 'instant_order_end_time') String instantOrderEndTime,@JsonKey(fromJson: doubleNullableFromJson) double? preorderPrice,@JsonKey(fromJson: boolFromJson) bool hasDiscount,@JsonKey(fromJson: doubleFromJson) double discountPercentage, String imageUrl, String weight, String category,@JsonKey(fromJson: intFromJson) int stock,@JsonKey(fromJson: stringFromJson) String type
});




}
/// @nodoc
class _$CatalogProductCopyWithImpl<$Res>
    implements $CatalogProductCopyWith<$Res> {
  _$CatalogProductCopyWithImpl(this._self, this._then);

  final CatalogProduct _self;
  final $Res Function(CatalogProduct) _then;

/// Create a copy of CatalogProduct
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nameMl = null,Object? name = null,Object? price = null,Object? ourPrice = null,Object? finalPrice = null,Object? displayPrice = null,Object? preorderAvailable = null,Object? instantOrderAvailable = null,Object? isCustomOrder = null,Object? isGramWise = null,Object? preorderOrderStartTime = null,Object? preorderOrderEndTime = null,Object? instantOrderStartTime = null,Object? instantOrderEndTime = null,Object? preorderPrice = freezed,Object? hasDiscount = null,Object? discountPercentage = null,Object? imageUrl = null,Object? weight = null,Object? category = null,Object? stock = null,Object? type = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameMl: null == nameMl ? _self.nameMl : nameMl // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,ourPrice: null == ourPrice ? _self.ourPrice : ourPrice // ignore: cast_nullable_to_non_nullable
as double,finalPrice: null == finalPrice ? _self.finalPrice : finalPrice // ignore: cast_nullable_to_non_nullable
as double,displayPrice: null == displayPrice ? _self.displayPrice : displayPrice // ignore: cast_nullable_to_non_nullable
as double,preorderAvailable: null == preorderAvailable ? _self.preorderAvailable : preorderAvailable // ignore: cast_nullable_to_non_nullable
as bool,instantOrderAvailable: null == instantOrderAvailable ? _self.instantOrderAvailable : instantOrderAvailable // ignore: cast_nullable_to_non_nullable
as bool,isCustomOrder: null == isCustomOrder ? _self.isCustomOrder : isCustomOrder // ignore: cast_nullable_to_non_nullable
as bool,isGramWise: null == isGramWise ? _self.isGramWise : isGramWise // ignore: cast_nullable_to_non_nullable
as bool,preorderOrderStartTime: null == preorderOrderStartTime ? _self.preorderOrderStartTime : preorderOrderStartTime // ignore: cast_nullable_to_non_nullable
as String,preorderOrderEndTime: null == preorderOrderEndTime ? _self.preorderOrderEndTime : preorderOrderEndTime // ignore: cast_nullable_to_non_nullable
as String,instantOrderStartTime: null == instantOrderStartTime ? _self.instantOrderStartTime : instantOrderStartTime // ignore: cast_nullable_to_non_nullable
as String,instantOrderEndTime: null == instantOrderEndTime ? _self.instantOrderEndTime : instantOrderEndTime // ignore: cast_nullable_to_non_nullable
as String,preorderPrice: freezed == preorderPrice ? _self.preorderPrice : preorderPrice // ignore: cast_nullable_to_non_nullable
as double?,hasDiscount: null == hasDiscount ? _self.hasDiscount : hasDiscount // ignore: cast_nullable_to_non_nullable
as bool,discountPercentage: null == discountPercentage ? _self.discountPercentage : discountPercentage // ignore: cast_nullable_to_non_nullable
as double,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,stock: null == stock ? _self.stock : stock // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogProduct].
extension CatalogProductPatterns on CatalogProduct {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogProduct value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogProduct() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogProduct value)  $default,){
final _that = this;
switch (_that) {
case _CatalogProduct():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogProduct value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogProduct() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringFromJson)  String id, @JsonKey(name: 'name_ml')  String nameMl,  String name, @JsonKey(fromJson: doubleFromJson)  double price, @JsonKey(fromJson: doubleFromJson)  double ourPrice, @JsonKey(fromJson: doubleFromJson)  double finalPrice, @JsonKey(fromJson: doubleFromJson)  double displayPrice, @JsonKey(fromJson: boolFromJson)  bool preorderAvailable, @JsonKey(fromJson: boolFromJson)  bool instantOrderAvailable, @JsonKey(name: 'is_custom_order', fromJson: boolFromJson)  bool isCustomOrder, @JsonKey(name: 'is_gram_wise', fromJson: boolFromJson)  bool isGramWise, @JsonKey(name: 'preorder_order_start_time')  String preorderOrderStartTime, @JsonKey(name: 'preorder_order_end_time')  String preorderOrderEndTime, @JsonKey(name: 'instant_order_start_time')  String instantOrderStartTime, @JsonKey(name: 'instant_order_end_time')  String instantOrderEndTime, @JsonKey(fromJson: doubleNullableFromJson)  double? preorderPrice, @JsonKey(fromJson: boolFromJson)  bool hasDiscount, @JsonKey(fromJson: doubleFromJson)  double discountPercentage,  String imageUrl,  String weight,  String category, @JsonKey(fromJson: intFromJson)  int stock, @JsonKey(fromJson: stringFromJson)  String type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogProduct() when $default != null:
return $default(_that.id,_that.nameMl,_that.name,_that.price,_that.ourPrice,_that.finalPrice,_that.displayPrice,_that.preorderAvailable,_that.instantOrderAvailable,_that.isCustomOrder,_that.isGramWise,_that.preorderOrderStartTime,_that.preorderOrderEndTime,_that.instantOrderStartTime,_that.instantOrderEndTime,_that.preorderPrice,_that.hasDiscount,_that.discountPercentage,_that.imageUrl,_that.weight,_that.category,_that.stock,_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringFromJson)  String id, @JsonKey(name: 'name_ml')  String nameMl,  String name, @JsonKey(fromJson: doubleFromJson)  double price, @JsonKey(fromJson: doubleFromJson)  double ourPrice, @JsonKey(fromJson: doubleFromJson)  double finalPrice, @JsonKey(fromJson: doubleFromJson)  double displayPrice, @JsonKey(fromJson: boolFromJson)  bool preorderAvailable, @JsonKey(fromJson: boolFromJson)  bool instantOrderAvailable, @JsonKey(name: 'is_custom_order', fromJson: boolFromJson)  bool isCustomOrder, @JsonKey(name: 'is_gram_wise', fromJson: boolFromJson)  bool isGramWise, @JsonKey(name: 'preorder_order_start_time')  String preorderOrderStartTime, @JsonKey(name: 'preorder_order_end_time')  String preorderOrderEndTime, @JsonKey(name: 'instant_order_start_time')  String instantOrderStartTime, @JsonKey(name: 'instant_order_end_time')  String instantOrderEndTime, @JsonKey(fromJson: doubleNullableFromJson)  double? preorderPrice, @JsonKey(fromJson: boolFromJson)  bool hasDiscount, @JsonKey(fromJson: doubleFromJson)  double discountPercentage,  String imageUrl,  String weight,  String category, @JsonKey(fromJson: intFromJson)  int stock, @JsonKey(fromJson: stringFromJson)  String type)  $default,) {final _that = this;
switch (_that) {
case _CatalogProduct():
return $default(_that.id,_that.nameMl,_that.name,_that.price,_that.ourPrice,_that.finalPrice,_that.displayPrice,_that.preorderAvailable,_that.instantOrderAvailable,_that.isCustomOrder,_that.isGramWise,_that.preorderOrderStartTime,_that.preorderOrderEndTime,_that.instantOrderStartTime,_that.instantOrderEndTime,_that.preorderPrice,_that.hasDiscount,_that.discountPercentage,_that.imageUrl,_that.weight,_that.category,_that.stock,_that.type);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: stringFromJson)  String id, @JsonKey(name: 'name_ml')  String nameMl,  String name, @JsonKey(fromJson: doubleFromJson)  double price, @JsonKey(fromJson: doubleFromJson)  double ourPrice, @JsonKey(fromJson: doubleFromJson)  double finalPrice, @JsonKey(fromJson: doubleFromJson)  double displayPrice, @JsonKey(fromJson: boolFromJson)  bool preorderAvailable, @JsonKey(fromJson: boolFromJson)  bool instantOrderAvailable, @JsonKey(name: 'is_custom_order', fromJson: boolFromJson)  bool isCustomOrder, @JsonKey(name: 'is_gram_wise', fromJson: boolFromJson)  bool isGramWise, @JsonKey(name: 'preorder_order_start_time')  String preorderOrderStartTime, @JsonKey(name: 'preorder_order_end_time')  String preorderOrderEndTime, @JsonKey(name: 'instant_order_start_time')  String instantOrderStartTime, @JsonKey(name: 'instant_order_end_time')  String instantOrderEndTime, @JsonKey(fromJson: doubleNullableFromJson)  double? preorderPrice, @JsonKey(fromJson: boolFromJson)  bool hasDiscount, @JsonKey(fromJson: doubleFromJson)  double discountPercentage,  String imageUrl,  String weight,  String category, @JsonKey(fromJson: intFromJson)  int stock, @JsonKey(fromJson: stringFromJson)  String type)?  $default,) {final _that = this;
switch (_that) {
case _CatalogProduct() when $default != null:
return $default(_that.id,_that.nameMl,_that.name,_that.price,_that.ourPrice,_that.finalPrice,_that.displayPrice,_that.preorderAvailable,_that.instantOrderAvailable,_that.isCustomOrder,_that.isGramWise,_that.preorderOrderStartTime,_that.preorderOrderEndTime,_that.instantOrderStartTime,_that.instantOrderEndTime,_that.preorderPrice,_that.hasDiscount,_that.discountPercentage,_that.imageUrl,_that.weight,_that.category,_that.stock,_that.type);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _CatalogProduct implements CatalogProduct {
  const _CatalogProduct({@JsonKey(fromJson: stringFromJson) required this.id, @JsonKey(name: 'name_ml') this.nameMl = '', required this.name, @JsonKey(fromJson: doubleFromJson) required this.price, @JsonKey(fromJson: doubleFromJson) required this.ourPrice, @JsonKey(fromJson: doubleFromJson) required this.finalPrice, @JsonKey(fromJson: doubleFromJson) required this.displayPrice, @JsonKey(fromJson: boolFromJson) required this.preorderAvailable, @JsonKey(fromJson: boolFromJson) this.instantOrderAvailable = false, @JsonKey(name: 'is_custom_order', fromJson: boolFromJson) this.isCustomOrder = false, @JsonKey(name: 'is_gram_wise', fromJson: boolFromJson) this.isGramWise = false, @JsonKey(name: 'preorder_order_start_time') this.preorderOrderStartTime = '', @JsonKey(name: 'preorder_order_end_time') this.preorderOrderEndTime = '', @JsonKey(name: 'instant_order_start_time') this.instantOrderStartTime = '', @JsonKey(name: 'instant_order_end_time') this.instantOrderEndTime = '', @JsonKey(fromJson: doubleNullableFromJson) this.preorderPrice, @JsonKey(fromJson: boolFromJson) required this.hasDiscount, @JsonKey(fromJson: doubleFromJson) required this.discountPercentage, required this.imageUrl, required this.weight, required this.category, @JsonKey(fromJson: intFromJson) required this.stock, @JsonKey(fromJson: stringFromJson) this.type = ''});
  factory _CatalogProduct.fromJson(Map<String, dynamic> json) => _$CatalogProductFromJson(json);

@override@JsonKey(fromJson: stringFromJson) final  String id;
@override@JsonKey(name: 'name_ml') final  String nameMl;
@override final  String name;
@override@JsonKey(fromJson: doubleFromJson) final  double price;
@override@JsonKey(fromJson: doubleFromJson) final  double ourPrice;
@override@JsonKey(fromJson: doubleFromJson) final  double finalPrice;
@override@JsonKey(fromJson: doubleFromJson) final  double displayPrice;
@override@JsonKey(fromJson: boolFromJson) final  bool preorderAvailable;
@override@JsonKey(fromJson: boolFromJson) final  bool instantOrderAvailable;
@override@JsonKey(name: 'is_custom_order', fromJson: boolFromJson) final  bool isCustomOrder;
@override@JsonKey(name: 'is_gram_wise', fromJson: boolFromJson) final  bool isGramWise;
@override@JsonKey(name: 'preorder_order_start_time') final  String preorderOrderStartTime;
@override@JsonKey(name: 'preorder_order_end_time') final  String preorderOrderEndTime;
@override@JsonKey(name: 'instant_order_start_time') final  String instantOrderStartTime;
@override@JsonKey(name: 'instant_order_end_time') final  String instantOrderEndTime;
@override@JsonKey(fromJson: doubleNullableFromJson) final  double? preorderPrice;
@override@JsonKey(fromJson: boolFromJson) final  bool hasDiscount;
@override@JsonKey(fromJson: doubleFromJson) final  double discountPercentage;
@override final  String imageUrl;
@override final  String weight;
@override final  String category;
@override@JsonKey(fromJson: intFromJson) final  int stock;
@override@JsonKey(fromJson: stringFromJson) final  String type;

/// Create a copy of CatalogProduct
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogProductCopyWith<_CatalogProduct> get copyWith => __$CatalogProductCopyWithImpl<_CatalogProduct>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogProductToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogProduct&&(identical(other.id, id) || other.id == id)&&(identical(other.nameMl, nameMl) || other.nameMl == nameMl)&&(identical(other.name, name) || other.name == name)&&(identical(other.price, price) || other.price == price)&&(identical(other.ourPrice, ourPrice) || other.ourPrice == ourPrice)&&(identical(other.finalPrice, finalPrice) || other.finalPrice == finalPrice)&&(identical(other.displayPrice, displayPrice) || other.displayPrice == displayPrice)&&(identical(other.preorderAvailable, preorderAvailable) || other.preorderAvailable == preorderAvailable)&&(identical(other.instantOrderAvailable, instantOrderAvailable) || other.instantOrderAvailable == instantOrderAvailable)&&(identical(other.isCustomOrder, isCustomOrder) || other.isCustomOrder == isCustomOrder)&&(identical(other.isGramWise, isGramWise) || other.isGramWise == isGramWise)&&(identical(other.preorderOrderStartTime, preorderOrderStartTime) || other.preorderOrderStartTime == preorderOrderStartTime)&&(identical(other.preorderOrderEndTime, preorderOrderEndTime) || other.preorderOrderEndTime == preorderOrderEndTime)&&(identical(other.instantOrderStartTime, instantOrderStartTime) || other.instantOrderStartTime == instantOrderStartTime)&&(identical(other.instantOrderEndTime, instantOrderEndTime) || other.instantOrderEndTime == instantOrderEndTime)&&(identical(other.preorderPrice, preorderPrice) || other.preorderPrice == preorderPrice)&&(identical(other.hasDiscount, hasDiscount) || other.hasDiscount == hasDiscount)&&(identical(other.discountPercentage, discountPercentage) || other.discountPercentage == discountPercentage)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.category, category) || other.category == category)&&(identical(other.stock, stock) || other.stock == stock)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,nameMl,name,price,ourPrice,finalPrice,displayPrice,preorderAvailable,instantOrderAvailable,isCustomOrder,isGramWise,preorderOrderStartTime,preorderOrderEndTime,instantOrderStartTime,instantOrderEndTime,preorderPrice,hasDiscount,discountPercentage,imageUrl,weight,category,stock,type]);

@override
String toString() {
  return 'CatalogProduct(id: $id, nameMl: $nameMl, name: $name, price: $price, ourPrice: $ourPrice, finalPrice: $finalPrice, displayPrice: $displayPrice, preorderAvailable: $preorderAvailable, instantOrderAvailable: $instantOrderAvailable, isCustomOrder: $isCustomOrder, isGramWise: $isGramWise, preorderOrderStartTime: $preorderOrderStartTime, preorderOrderEndTime: $preorderOrderEndTime, instantOrderStartTime: $instantOrderStartTime, instantOrderEndTime: $instantOrderEndTime, preorderPrice: $preorderPrice, hasDiscount: $hasDiscount, discountPercentage: $discountPercentage, imageUrl: $imageUrl, weight: $weight, category: $category, stock: $stock, type: $type)';
}


}

/// @nodoc
abstract mixin class _$CatalogProductCopyWith<$Res> implements $CatalogProductCopyWith<$Res> {
  factory _$CatalogProductCopyWith(_CatalogProduct value, $Res Function(_CatalogProduct) _then) = __$CatalogProductCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: stringFromJson) String id,@JsonKey(name: 'name_ml') String nameMl, String name,@JsonKey(fromJson: doubleFromJson) double price,@JsonKey(fromJson: doubleFromJson) double ourPrice,@JsonKey(fromJson: doubleFromJson) double finalPrice,@JsonKey(fromJson: doubleFromJson) double displayPrice,@JsonKey(fromJson: boolFromJson) bool preorderAvailable,@JsonKey(fromJson: boolFromJson) bool instantOrderAvailable,@JsonKey(name: 'is_custom_order', fromJson: boolFromJson) bool isCustomOrder,@JsonKey(name: 'is_gram_wise', fromJson: boolFromJson) bool isGramWise,@JsonKey(name: 'preorder_order_start_time') String preorderOrderStartTime,@JsonKey(name: 'preorder_order_end_time') String preorderOrderEndTime,@JsonKey(name: 'instant_order_start_time') String instantOrderStartTime,@JsonKey(name: 'instant_order_end_time') String instantOrderEndTime,@JsonKey(fromJson: doubleNullableFromJson) double? preorderPrice,@JsonKey(fromJson: boolFromJson) bool hasDiscount,@JsonKey(fromJson: doubleFromJson) double discountPercentage, String imageUrl, String weight, String category,@JsonKey(fromJson: intFromJson) int stock,@JsonKey(fromJson: stringFromJson) String type
});




}
/// @nodoc
class __$CatalogProductCopyWithImpl<$Res>
    implements _$CatalogProductCopyWith<$Res> {
  __$CatalogProductCopyWithImpl(this._self, this._then);

  final _CatalogProduct _self;
  final $Res Function(_CatalogProduct) _then;

/// Create a copy of CatalogProduct
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nameMl = null,Object? name = null,Object? price = null,Object? ourPrice = null,Object? finalPrice = null,Object? displayPrice = null,Object? preorderAvailable = null,Object? instantOrderAvailable = null,Object? isCustomOrder = null,Object? isGramWise = null,Object? preorderOrderStartTime = null,Object? preorderOrderEndTime = null,Object? instantOrderStartTime = null,Object? instantOrderEndTime = null,Object? preorderPrice = freezed,Object? hasDiscount = null,Object? discountPercentage = null,Object? imageUrl = null,Object? weight = null,Object? category = null,Object? stock = null,Object? type = null,}) {
  return _then(_CatalogProduct(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameMl: null == nameMl ? _self.nameMl : nameMl // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,ourPrice: null == ourPrice ? _self.ourPrice : ourPrice // ignore: cast_nullable_to_non_nullable
as double,finalPrice: null == finalPrice ? _self.finalPrice : finalPrice // ignore: cast_nullable_to_non_nullable
as double,displayPrice: null == displayPrice ? _self.displayPrice : displayPrice // ignore: cast_nullable_to_non_nullable
as double,preorderAvailable: null == preorderAvailable ? _self.preorderAvailable : preorderAvailable // ignore: cast_nullable_to_non_nullable
as bool,instantOrderAvailable: null == instantOrderAvailable ? _self.instantOrderAvailable : instantOrderAvailable // ignore: cast_nullable_to_non_nullable
as bool,isCustomOrder: null == isCustomOrder ? _self.isCustomOrder : isCustomOrder // ignore: cast_nullable_to_non_nullable
as bool,isGramWise: null == isGramWise ? _self.isGramWise : isGramWise // ignore: cast_nullable_to_non_nullable
as bool,preorderOrderStartTime: null == preorderOrderStartTime ? _self.preorderOrderStartTime : preorderOrderStartTime // ignore: cast_nullable_to_non_nullable
as String,preorderOrderEndTime: null == preorderOrderEndTime ? _self.preorderOrderEndTime : preorderOrderEndTime // ignore: cast_nullable_to_non_nullable
as String,instantOrderStartTime: null == instantOrderStartTime ? _self.instantOrderStartTime : instantOrderStartTime // ignore: cast_nullable_to_non_nullable
as String,instantOrderEndTime: null == instantOrderEndTime ? _self.instantOrderEndTime : instantOrderEndTime // ignore: cast_nullable_to_non_nullable
as String,preorderPrice: freezed == preorderPrice ? _self.preorderPrice : preorderPrice // ignore: cast_nullable_to_non_nullable
as double?,hasDiscount: null == hasDiscount ? _self.hasDiscount : hasDiscount // ignore: cast_nullable_to_non_nullable
as bool,discountPercentage: null == discountPercentage ? _self.discountPercentage : discountPercentage // ignore: cast_nullable_to_non_nullable
as double,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,stock: null == stock ? _self.stock : stock // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ProductsListResponse {

 List<CatalogProduct> get products;@JsonKey(fromJson: intFromJson) int get total;@JsonKey(fromJson: intFromJson) int get pages;@JsonKey(name: 'current_page', fromJson: intFromJson) int get currentPage;
/// Create a copy of ProductsListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductsListResponseCopyWith<ProductsListResponse> get copyWith => _$ProductsListResponseCopyWithImpl<ProductsListResponse>(this as ProductsListResponse, _$identity);

  /// Serializes this ProductsListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductsListResponse&&const DeepCollectionEquality().equals(other.products, products)&&(identical(other.total, total) || other.total == total)&&(identical(other.pages, pages) || other.pages == pages)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(products),total,pages,currentPage);

@override
String toString() {
  return 'ProductsListResponse(products: $products, total: $total, pages: $pages, currentPage: $currentPage)';
}


}

/// @nodoc
abstract mixin class $ProductsListResponseCopyWith<$Res>  {
  factory $ProductsListResponseCopyWith(ProductsListResponse value, $Res Function(ProductsListResponse) _then) = _$ProductsListResponseCopyWithImpl;
@useResult
$Res call({
 List<CatalogProduct> products,@JsonKey(fromJson: intFromJson) int total,@JsonKey(fromJson: intFromJson) int pages,@JsonKey(name: 'current_page', fromJson: intFromJson) int currentPage
});




}
/// @nodoc
class _$ProductsListResponseCopyWithImpl<$Res>
    implements $ProductsListResponseCopyWith<$Res> {
  _$ProductsListResponseCopyWithImpl(this._self, this._then);

  final ProductsListResponse _self;
  final $Res Function(ProductsListResponse) _then;

/// Create a copy of ProductsListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? products = null,Object? total = null,Object? pages = null,Object? currentPage = null,}) {
  return _then(_self.copyWith(
products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as List<CatalogProduct>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,pages: null == pages ? _self.pages : pages // ignore: cast_nullable_to_non_nullable
as int,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductsListResponse].
extension ProductsListResponsePatterns on ProductsListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductsListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductsListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductsListResponse value)  $default,){
final _that = this;
switch (_that) {
case _ProductsListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductsListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ProductsListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CatalogProduct> products, @JsonKey(fromJson: intFromJson)  int total, @JsonKey(fromJson: intFromJson)  int pages, @JsonKey(name: 'current_page', fromJson: intFromJson)  int currentPage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductsListResponse() when $default != null:
return $default(_that.products,_that.total,_that.pages,_that.currentPage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CatalogProduct> products, @JsonKey(fromJson: intFromJson)  int total, @JsonKey(fromJson: intFromJson)  int pages, @JsonKey(name: 'current_page', fromJson: intFromJson)  int currentPage)  $default,) {final _that = this;
switch (_that) {
case _ProductsListResponse():
return $default(_that.products,_that.total,_that.pages,_that.currentPage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CatalogProduct> products, @JsonKey(fromJson: intFromJson)  int total, @JsonKey(fromJson: intFromJson)  int pages, @JsonKey(name: 'current_page', fromJson: intFromJson)  int currentPage)?  $default,) {final _that = this;
switch (_that) {
case _ProductsListResponse() when $default != null:
return $default(_that.products,_that.total,_that.pages,_that.currentPage);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _ProductsListResponse implements ProductsListResponse {
  const _ProductsListResponse({required final  List<CatalogProduct> products, @JsonKey(fromJson: intFromJson) required this.total, @JsonKey(fromJson: intFromJson) required this.pages, @JsonKey(name: 'current_page', fromJson: intFromJson) required this.currentPage}): _products = products;
  factory _ProductsListResponse.fromJson(Map<String, dynamic> json) => _$ProductsListResponseFromJson(json);

 final  List<CatalogProduct> _products;
@override List<CatalogProduct> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}

@override@JsonKey(fromJson: intFromJson) final  int total;
@override@JsonKey(fromJson: intFromJson) final  int pages;
@override@JsonKey(name: 'current_page', fromJson: intFromJson) final  int currentPage;

/// Create a copy of ProductsListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductsListResponseCopyWith<_ProductsListResponse> get copyWith => __$ProductsListResponseCopyWithImpl<_ProductsListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductsListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductsListResponse&&const DeepCollectionEquality().equals(other._products, _products)&&(identical(other.total, total) || other.total == total)&&(identical(other.pages, pages) || other.pages == pages)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_products),total,pages,currentPage);

@override
String toString() {
  return 'ProductsListResponse(products: $products, total: $total, pages: $pages, currentPage: $currentPage)';
}


}

/// @nodoc
abstract mixin class _$ProductsListResponseCopyWith<$Res> implements $ProductsListResponseCopyWith<$Res> {
  factory _$ProductsListResponseCopyWith(_ProductsListResponse value, $Res Function(_ProductsListResponse) _then) = __$ProductsListResponseCopyWithImpl;
@override @useResult
$Res call({
 List<CatalogProduct> products,@JsonKey(fromJson: intFromJson) int total,@JsonKey(fromJson: intFromJson) int pages,@JsonKey(name: 'current_page', fromJson: intFromJson) int currentPage
});




}
/// @nodoc
class __$ProductsListResponseCopyWithImpl<$Res>
    implements _$ProductsListResponseCopyWith<$Res> {
  __$ProductsListResponseCopyWithImpl(this._self, this._then);

  final _ProductsListResponse _self;
  final $Res Function(_ProductsListResponse) _then;

/// Create a copy of ProductsListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? products = null,Object? total = null,Object? pages = null,Object? currentPage = null,}) {
  return _then(_ProductsListResponse(
products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<CatalogProduct>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,pages: null == pages ? _self.pages : pages // ignore: cast_nullable_to_non_nullable
as int,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
