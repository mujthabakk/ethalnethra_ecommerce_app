// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_detail_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductDetailDto {

@JsonKey(fromJson: stringFromJson) String get id;@JsonKey(name: 'name_ml') String get nameMl;@JsonKey(fromJson: stringFromJson) String get name;@JsonKey(fromJson: doubleFromJson) double get price;@JsonKey(fromJson: doubleFromJson) double get ourPrice;@JsonKey(fromJson: doubleFromJson) double get finalPrice;@JsonKey(fromJson: doubleFromJson) double get displayPrice;@JsonKey(fromJson: boolFromJson) bool get preorderAvailable;@JsonKey(fromJson: boolFromJson) bool get instantOrderAvailable;@JsonKey(name: 'is_custom_order', fromJson: boolFromJson) bool get isCustomOrder;@JsonKey(name: 'is_gram_wise', fromJson: boolFromJson) bool get isGramWise;@JsonKey(name: 'preorder_order_start_time') String get preorderOrderStartTime;@JsonKey(name: 'preorder_order_end_time') String get preorderOrderEndTime;@JsonKey(name: 'instant_order_start_time') String get instantOrderStartTime;@JsonKey(name: 'instant_order_end_time') String get instantOrderEndTime;@JsonKey(fromJson: doubleNullableFromJson) double? get preorderPrice;@JsonKey(fromJson: boolFromJson) bool get hasDiscount;@JsonKey(fromJson: doubleFromJson) double get discountPercentage;@JsonKey(fromJson: stringFromJson) String get imageUrl;@JsonKey(fromJson: stringFromJson) String get weight;@JsonKey(fromJson: stringFromJson) String get category;@JsonKey(fromJson: intNullableFromJson) int? get stock;@JsonKey(fromJson: stringFromJson) String get type; String? get description;@JsonKey(name: 'description_ml') String? get descriptionMl;@JsonKey(fromJson: stringListFromJson) List<String> get images;@JsonKey(name: 'nutritions', fromJson: dynamicListFromJson) List<dynamic> get nutritions;@JsonKey(fromJson: doubleNullableFromJson) double? get rating;@JsonKey(name: 'review_count', fromJson: intFromJson) int get reviewCount;@JsonKey(fromJson: dynamicListFromJson) List<dynamic> get reviews;
/// Create a copy of ProductDetailDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductDetailDtoCopyWith<ProductDetailDto> get copyWith => _$ProductDetailDtoCopyWithImpl<ProductDetailDto>(this as ProductDetailDto, _$identity);

  /// Serializes this ProductDetailDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductDetailDto&&(identical(other.id, id) || other.id == id)&&(identical(other.nameMl, nameMl) || other.nameMl == nameMl)&&(identical(other.name, name) || other.name == name)&&(identical(other.price, price) || other.price == price)&&(identical(other.ourPrice, ourPrice) || other.ourPrice == ourPrice)&&(identical(other.finalPrice, finalPrice) || other.finalPrice == finalPrice)&&(identical(other.displayPrice, displayPrice) || other.displayPrice == displayPrice)&&(identical(other.preorderAvailable, preorderAvailable) || other.preorderAvailable == preorderAvailable)&&(identical(other.instantOrderAvailable, instantOrderAvailable) || other.instantOrderAvailable == instantOrderAvailable)&&(identical(other.isCustomOrder, isCustomOrder) || other.isCustomOrder == isCustomOrder)&&(identical(other.isGramWise, isGramWise) || other.isGramWise == isGramWise)&&(identical(other.preorderOrderStartTime, preorderOrderStartTime) || other.preorderOrderStartTime == preorderOrderStartTime)&&(identical(other.preorderOrderEndTime, preorderOrderEndTime) || other.preorderOrderEndTime == preorderOrderEndTime)&&(identical(other.instantOrderStartTime, instantOrderStartTime) || other.instantOrderStartTime == instantOrderStartTime)&&(identical(other.instantOrderEndTime, instantOrderEndTime) || other.instantOrderEndTime == instantOrderEndTime)&&(identical(other.preorderPrice, preorderPrice) || other.preorderPrice == preorderPrice)&&(identical(other.hasDiscount, hasDiscount) || other.hasDiscount == hasDiscount)&&(identical(other.discountPercentage, discountPercentage) || other.discountPercentage == discountPercentage)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.category, category) || other.category == category)&&(identical(other.stock, stock) || other.stock == stock)&&(identical(other.type, type) || other.type == type)&&(identical(other.description, description) || other.description == description)&&(identical(other.descriptionMl, descriptionMl) || other.descriptionMl == descriptionMl)&&const DeepCollectionEquality().equals(other.images, images)&&const DeepCollectionEquality().equals(other.nutritions, nutritions)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.reviewCount, reviewCount) || other.reviewCount == reviewCount)&&const DeepCollectionEquality().equals(other.reviews, reviews));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,nameMl,name,price,ourPrice,finalPrice,displayPrice,preorderAvailable,instantOrderAvailable,isCustomOrder,isGramWise,preorderOrderStartTime,preorderOrderEndTime,instantOrderStartTime,instantOrderEndTime,preorderPrice,hasDiscount,discountPercentage,imageUrl,weight,category,stock,type,description,descriptionMl,const DeepCollectionEquality().hash(images),const DeepCollectionEquality().hash(nutritions),rating,reviewCount,const DeepCollectionEquality().hash(reviews)]);

@override
String toString() {
  return 'ProductDetailDto(id: $id, nameMl: $nameMl, name: $name, price: $price, ourPrice: $ourPrice, finalPrice: $finalPrice, displayPrice: $displayPrice, preorderAvailable: $preorderAvailable, instantOrderAvailable: $instantOrderAvailable, isCustomOrder: $isCustomOrder, isGramWise: $isGramWise, preorderOrderStartTime: $preorderOrderStartTime, preorderOrderEndTime: $preorderOrderEndTime, instantOrderStartTime: $instantOrderStartTime, instantOrderEndTime: $instantOrderEndTime, preorderPrice: $preorderPrice, hasDiscount: $hasDiscount, discountPercentage: $discountPercentage, imageUrl: $imageUrl, weight: $weight, category: $category, stock: $stock, type: $type, description: $description, descriptionMl: $descriptionMl, images: $images, nutritions: $nutritions, rating: $rating, reviewCount: $reviewCount, reviews: $reviews)';
}


}

/// @nodoc
abstract mixin class $ProductDetailDtoCopyWith<$Res>  {
  factory $ProductDetailDtoCopyWith(ProductDetailDto value, $Res Function(ProductDetailDto) _then) = _$ProductDetailDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: stringFromJson) String id,@JsonKey(name: 'name_ml') String nameMl,@JsonKey(fromJson: stringFromJson) String name,@JsonKey(fromJson: doubleFromJson) double price,@JsonKey(fromJson: doubleFromJson) double ourPrice,@JsonKey(fromJson: doubleFromJson) double finalPrice,@JsonKey(fromJson: doubleFromJson) double displayPrice,@JsonKey(fromJson: boolFromJson) bool preorderAvailable,@JsonKey(fromJson: boolFromJson) bool instantOrderAvailable,@JsonKey(name: 'is_custom_order', fromJson: boolFromJson) bool isCustomOrder,@JsonKey(name: 'is_gram_wise', fromJson: boolFromJson) bool isGramWise,@JsonKey(name: 'preorder_order_start_time') String preorderOrderStartTime,@JsonKey(name: 'preorder_order_end_time') String preorderOrderEndTime,@JsonKey(name: 'instant_order_start_time') String instantOrderStartTime,@JsonKey(name: 'instant_order_end_time') String instantOrderEndTime,@JsonKey(fromJson: doubleNullableFromJson) double? preorderPrice,@JsonKey(fromJson: boolFromJson) bool hasDiscount,@JsonKey(fromJson: doubleFromJson) double discountPercentage,@JsonKey(fromJson: stringFromJson) String imageUrl,@JsonKey(fromJson: stringFromJson) String weight,@JsonKey(fromJson: stringFromJson) String category,@JsonKey(fromJson: intNullableFromJson) int? stock,@JsonKey(fromJson: stringFromJson) String type, String? description,@JsonKey(name: 'description_ml') String? descriptionMl,@JsonKey(fromJson: stringListFromJson) List<String> images,@JsonKey(name: 'nutritions', fromJson: dynamicListFromJson) List<dynamic> nutritions,@JsonKey(fromJson: doubleNullableFromJson) double? rating,@JsonKey(name: 'review_count', fromJson: intFromJson) int reviewCount,@JsonKey(fromJson: dynamicListFromJson) List<dynamic> reviews
});




}
/// @nodoc
class _$ProductDetailDtoCopyWithImpl<$Res>
    implements $ProductDetailDtoCopyWith<$Res> {
  _$ProductDetailDtoCopyWithImpl(this._self, this._then);

  final ProductDetailDto _self;
  final $Res Function(ProductDetailDto) _then;

/// Create a copy of ProductDetailDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nameMl = null,Object? name = null,Object? price = null,Object? ourPrice = null,Object? finalPrice = null,Object? displayPrice = null,Object? preorderAvailable = null,Object? instantOrderAvailable = null,Object? isCustomOrder = null,Object? isGramWise = null,Object? preorderOrderStartTime = null,Object? preorderOrderEndTime = null,Object? instantOrderStartTime = null,Object? instantOrderEndTime = null,Object? preorderPrice = freezed,Object? hasDiscount = null,Object? discountPercentage = null,Object? imageUrl = null,Object? weight = null,Object? category = null,Object? stock = freezed,Object? type = null,Object? description = freezed,Object? descriptionMl = freezed,Object? images = null,Object? nutritions = null,Object? rating = freezed,Object? reviewCount = null,Object? reviews = null,}) {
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
as String,stock: freezed == stock ? _self.stock : stock // ignore: cast_nullable_to_non_nullable
as int?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,descriptionMl: freezed == descriptionMl ? _self.descriptionMl : descriptionMl // ignore: cast_nullable_to_non_nullable
as String?,images: null == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as List<String>,nutritions: null == nutritions ? _self.nutritions : nutritions // ignore: cast_nullable_to_non_nullable
as List<dynamic>,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double?,reviewCount: null == reviewCount ? _self.reviewCount : reviewCount // ignore: cast_nullable_to_non_nullable
as int,reviews: null == reviews ? _self.reviews : reviews // ignore: cast_nullable_to_non_nullable
as List<dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductDetailDto].
extension ProductDetailDtoPatterns on ProductDetailDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductDetailDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductDetailDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductDetailDto value)  $default,){
final _that = this;
switch (_that) {
case _ProductDetailDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductDetailDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProductDetailDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringFromJson)  String id, @JsonKey(name: 'name_ml')  String nameMl, @JsonKey(fromJson: stringFromJson)  String name, @JsonKey(fromJson: doubleFromJson)  double price, @JsonKey(fromJson: doubleFromJson)  double ourPrice, @JsonKey(fromJson: doubleFromJson)  double finalPrice, @JsonKey(fromJson: doubleFromJson)  double displayPrice, @JsonKey(fromJson: boolFromJson)  bool preorderAvailable, @JsonKey(fromJson: boolFromJson)  bool instantOrderAvailable, @JsonKey(name: 'is_custom_order', fromJson: boolFromJson)  bool isCustomOrder, @JsonKey(name: 'is_gram_wise', fromJson: boolFromJson)  bool isGramWise, @JsonKey(name: 'preorder_order_start_time')  String preorderOrderStartTime, @JsonKey(name: 'preorder_order_end_time')  String preorderOrderEndTime, @JsonKey(name: 'instant_order_start_time')  String instantOrderStartTime, @JsonKey(name: 'instant_order_end_time')  String instantOrderEndTime, @JsonKey(fromJson: doubleNullableFromJson)  double? preorderPrice, @JsonKey(fromJson: boolFromJson)  bool hasDiscount, @JsonKey(fromJson: doubleFromJson)  double discountPercentage, @JsonKey(fromJson: stringFromJson)  String imageUrl, @JsonKey(fromJson: stringFromJson)  String weight, @JsonKey(fromJson: stringFromJson)  String category, @JsonKey(fromJson: intNullableFromJson)  int? stock, @JsonKey(fromJson: stringFromJson)  String type,  String? description, @JsonKey(name: 'description_ml')  String? descriptionMl, @JsonKey(fromJson: stringListFromJson)  List<String> images, @JsonKey(name: 'nutritions', fromJson: dynamicListFromJson)  List<dynamic> nutritions, @JsonKey(fromJson: doubleNullableFromJson)  double? rating, @JsonKey(name: 'review_count', fromJson: intFromJson)  int reviewCount, @JsonKey(fromJson: dynamicListFromJson)  List<dynamic> reviews)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductDetailDto() when $default != null:
return $default(_that.id,_that.nameMl,_that.name,_that.price,_that.ourPrice,_that.finalPrice,_that.displayPrice,_that.preorderAvailable,_that.instantOrderAvailable,_that.isCustomOrder,_that.isGramWise,_that.preorderOrderStartTime,_that.preorderOrderEndTime,_that.instantOrderStartTime,_that.instantOrderEndTime,_that.preorderPrice,_that.hasDiscount,_that.discountPercentage,_that.imageUrl,_that.weight,_that.category,_that.stock,_that.type,_that.description,_that.descriptionMl,_that.images,_that.nutritions,_that.rating,_that.reviewCount,_that.reviews);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringFromJson)  String id, @JsonKey(name: 'name_ml')  String nameMl, @JsonKey(fromJson: stringFromJson)  String name, @JsonKey(fromJson: doubleFromJson)  double price, @JsonKey(fromJson: doubleFromJson)  double ourPrice, @JsonKey(fromJson: doubleFromJson)  double finalPrice, @JsonKey(fromJson: doubleFromJson)  double displayPrice, @JsonKey(fromJson: boolFromJson)  bool preorderAvailable, @JsonKey(fromJson: boolFromJson)  bool instantOrderAvailable, @JsonKey(name: 'is_custom_order', fromJson: boolFromJson)  bool isCustomOrder, @JsonKey(name: 'is_gram_wise', fromJson: boolFromJson)  bool isGramWise, @JsonKey(name: 'preorder_order_start_time')  String preorderOrderStartTime, @JsonKey(name: 'preorder_order_end_time')  String preorderOrderEndTime, @JsonKey(name: 'instant_order_start_time')  String instantOrderStartTime, @JsonKey(name: 'instant_order_end_time')  String instantOrderEndTime, @JsonKey(fromJson: doubleNullableFromJson)  double? preorderPrice, @JsonKey(fromJson: boolFromJson)  bool hasDiscount, @JsonKey(fromJson: doubleFromJson)  double discountPercentage, @JsonKey(fromJson: stringFromJson)  String imageUrl, @JsonKey(fromJson: stringFromJson)  String weight, @JsonKey(fromJson: stringFromJson)  String category, @JsonKey(fromJson: intNullableFromJson)  int? stock, @JsonKey(fromJson: stringFromJson)  String type,  String? description, @JsonKey(name: 'description_ml')  String? descriptionMl, @JsonKey(fromJson: stringListFromJson)  List<String> images, @JsonKey(name: 'nutritions', fromJson: dynamicListFromJson)  List<dynamic> nutritions, @JsonKey(fromJson: doubleNullableFromJson)  double? rating, @JsonKey(name: 'review_count', fromJson: intFromJson)  int reviewCount, @JsonKey(fromJson: dynamicListFromJson)  List<dynamic> reviews)  $default,) {final _that = this;
switch (_that) {
case _ProductDetailDto():
return $default(_that.id,_that.nameMl,_that.name,_that.price,_that.ourPrice,_that.finalPrice,_that.displayPrice,_that.preorderAvailable,_that.instantOrderAvailable,_that.isCustomOrder,_that.isGramWise,_that.preorderOrderStartTime,_that.preorderOrderEndTime,_that.instantOrderStartTime,_that.instantOrderEndTime,_that.preorderPrice,_that.hasDiscount,_that.discountPercentage,_that.imageUrl,_that.weight,_that.category,_that.stock,_that.type,_that.description,_that.descriptionMl,_that.images,_that.nutritions,_that.rating,_that.reviewCount,_that.reviews);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: stringFromJson)  String id, @JsonKey(name: 'name_ml')  String nameMl, @JsonKey(fromJson: stringFromJson)  String name, @JsonKey(fromJson: doubleFromJson)  double price, @JsonKey(fromJson: doubleFromJson)  double ourPrice, @JsonKey(fromJson: doubleFromJson)  double finalPrice, @JsonKey(fromJson: doubleFromJson)  double displayPrice, @JsonKey(fromJson: boolFromJson)  bool preorderAvailable, @JsonKey(fromJson: boolFromJson)  bool instantOrderAvailable, @JsonKey(name: 'is_custom_order', fromJson: boolFromJson)  bool isCustomOrder, @JsonKey(name: 'is_gram_wise', fromJson: boolFromJson)  bool isGramWise, @JsonKey(name: 'preorder_order_start_time')  String preorderOrderStartTime, @JsonKey(name: 'preorder_order_end_time')  String preorderOrderEndTime, @JsonKey(name: 'instant_order_start_time')  String instantOrderStartTime, @JsonKey(name: 'instant_order_end_time')  String instantOrderEndTime, @JsonKey(fromJson: doubleNullableFromJson)  double? preorderPrice, @JsonKey(fromJson: boolFromJson)  bool hasDiscount, @JsonKey(fromJson: doubleFromJson)  double discountPercentage, @JsonKey(fromJson: stringFromJson)  String imageUrl, @JsonKey(fromJson: stringFromJson)  String weight, @JsonKey(fromJson: stringFromJson)  String category, @JsonKey(fromJson: intNullableFromJson)  int? stock, @JsonKey(fromJson: stringFromJson)  String type,  String? description, @JsonKey(name: 'description_ml')  String? descriptionMl, @JsonKey(fromJson: stringListFromJson)  List<String> images, @JsonKey(name: 'nutritions', fromJson: dynamicListFromJson)  List<dynamic> nutritions, @JsonKey(fromJson: doubleNullableFromJson)  double? rating, @JsonKey(name: 'review_count', fromJson: intFromJson)  int reviewCount, @JsonKey(fromJson: dynamicListFromJson)  List<dynamic> reviews)?  $default,) {final _that = this;
switch (_that) {
case _ProductDetailDto() when $default != null:
return $default(_that.id,_that.nameMl,_that.name,_that.price,_that.ourPrice,_that.finalPrice,_that.displayPrice,_that.preorderAvailable,_that.instantOrderAvailable,_that.isCustomOrder,_that.isGramWise,_that.preorderOrderStartTime,_that.preorderOrderEndTime,_that.instantOrderStartTime,_that.instantOrderEndTime,_that.preorderPrice,_that.hasDiscount,_that.discountPercentage,_that.imageUrl,_that.weight,_that.category,_that.stock,_that.type,_that.description,_that.descriptionMl,_that.images,_that.nutritions,_that.rating,_that.reviewCount,_that.reviews);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _ProductDetailDto implements ProductDetailDto {
  const _ProductDetailDto({@JsonKey(fromJson: stringFromJson) required this.id, @JsonKey(name: 'name_ml') this.nameMl = '', @JsonKey(fromJson: stringFromJson) required this.name, @JsonKey(fromJson: doubleFromJson) required this.price, @JsonKey(fromJson: doubleFromJson) required this.ourPrice, @JsonKey(fromJson: doubleFromJson) required this.finalPrice, @JsonKey(fromJson: doubleFromJson) required this.displayPrice, @JsonKey(fromJson: boolFromJson) required this.preorderAvailable, @JsonKey(fromJson: boolFromJson) this.instantOrderAvailable = false, @JsonKey(name: 'is_custom_order', fromJson: boolFromJson) this.isCustomOrder = false, @JsonKey(name: 'is_gram_wise', fromJson: boolFromJson) this.isGramWise = false, @JsonKey(name: 'preorder_order_start_time') this.preorderOrderStartTime = '', @JsonKey(name: 'preorder_order_end_time') this.preorderOrderEndTime = '', @JsonKey(name: 'instant_order_start_time') this.instantOrderStartTime = '', @JsonKey(name: 'instant_order_end_time') this.instantOrderEndTime = '', @JsonKey(fromJson: doubleNullableFromJson) this.preorderPrice, @JsonKey(fromJson: boolFromJson) required this.hasDiscount, @JsonKey(fromJson: doubleFromJson) required this.discountPercentage, @JsonKey(fromJson: stringFromJson) this.imageUrl = '', @JsonKey(fromJson: stringFromJson) this.weight = '', @JsonKey(fromJson: stringFromJson) this.category = '', @JsonKey(fromJson: intNullableFromJson) this.stock, @JsonKey(fromJson: stringFromJson) this.type = '', this.description, @JsonKey(name: 'description_ml') this.descriptionMl, @JsonKey(fromJson: stringListFromJson) final  List<String> images = const [], @JsonKey(name: 'nutritions', fromJson: dynamicListFromJson) final  List<dynamic> nutritions = const [], @JsonKey(fromJson: doubleNullableFromJson) this.rating, @JsonKey(name: 'review_count', fromJson: intFromJson) this.reviewCount = 0, @JsonKey(fromJson: dynamicListFromJson) final  List<dynamic> reviews = const []}): _images = images,_nutritions = nutritions,_reviews = reviews;
  factory _ProductDetailDto.fromJson(Map<String, dynamic> json) => _$ProductDetailDtoFromJson(json);

@override@JsonKey(fromJson: stringFromJson) final  String id;
@override@JsonKey(name: 'name_ml') final  String nameMl;
@override@JsonKey(fromJson: stringFromJson) final  String name;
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
@override@JsonKey(fromJson: stringFromJson) final  String imageUrl;
@override@JsonKey(fromJson: stringFromJson) final  String weight;
@override@JsonKey(fromJson: stringFromJson) final  String category;
@override@JsonKey(fromJson: intNullableFromJson) final  int? stock;
@override@JsonKey(fromJson: stringFromJson) final  String type;
@override final  String? description;
@override@JsonKey(name: 'description_ml') final  String? descriptionMl;
 final  List<String> _images;
@override@JsonKey(fromJson: stringListFromJson) List<String> get images {
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_images);
}

 final  List<dynamic> _nutritions;
@override@JsonKey(name: 'nutritions', fromJson: dynamicListFromJson) List<dynamic> get nutritions {
  if (_nutritions is EqualUnmodifiableListView) return _nutritions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_nutritions);
}

@override@JsonKey(fromJson: doubleNullableFromJson) final  double? rating;
@override@JsonKey(name: 'review_count', fromJson: intFromJson) final  int reviewCount;
 final  List<dynamic> _reviews;
@override@JsonKey(fromJson: dynamicListFromJson) List<dynamic> get reviews {
  if (_reviews is EqualUnmodifiableListView) return _reviews;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reviews);
}


/// Create a copy of ProductDetailDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductDetailDtoCopyWith<_ProductDetailDto> get copyWith => __$ProductDetailDtoCopyWithImpl<_ProductDetailDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductDetailDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductDetailDto&&(identical(other.id, id) || other.id == id)&&(identical(other.nameMl, nameMl) || other.nameMl == nameMl)&&(identical(other.name, name) || other.name == name)&&(identical(other.price, price) || other.price == price)&&(identical(other.ourPrice, ourPrice) || other.ourPrice == ourPrice)&&(identical(other.finalPrice, finalPrice) || other.finalPrice == finalPrice)&&(identical(other.displayPrice, displayPrice) || other.displayPrice == displayPrice)&&(identical(other.preorderAvailable, preorderAvailable) || other.preorderAvailable == preorderAvailable)&&(identical(other.instantOrderAvailable, instantOrderAvailable) || other.instantOrderAvailable == instantOrderAvailable)&&(identical(other.isCustomOrder, isCustomOrder) || other.isCustomOrder == isCustomOrder)&&(identical(other.isGramWise, isGramWise) || other.isGramWise == isGramWise)&&(identical(other.preorderOrderStartTime, preorderOrderStartTime) || other.preorderOrderStartTime == preorderOrderStartTime)&&(identical(other.preorderOrderEndTime, preorderOrderEndTime) || other.preorderOrderEndTime == preorderOrderEndTime)&&(identical(other.instantOrderStartTime, instantOrderStartTime) || other.instantOrderStartTime == instantOrderStartTime)&&(identical(other.instantOrderEndTime, instantOrderEndTime) || other.instantOrderEndTime == instantOrderEndTime)&&(identical(other.preorderPrice, preorderPrice) || other.preorderPrice == preorderPrice)&&(identical(other.hasDiscount, hasDiscount) || other.hasDiscount == hasDiscount)&&(identical(other.discountPercentage, discountPercentage) || other.discountPercentage == discountPercentage)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.category, category) || other.category == category)&&(identical(other.stock, stock) || other.stock == stock)&&(identical(other.type, type) || other.type == type)&&(identical(other.description, description) || other.description == description)&&(identical(other.descriptionMl, descriptionMl) || other.descriptionMl == descriptionMl)&&const DeepCollectionEquality().equals(other._images, _images)&&const DeepCollectionEquality().equals(other._nutritions, _nutritions)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.reviewCount, reviewCount) || other.reviewCount == reviewCount)&&const DeepCollectionEquality().equals(other._reviews, _reviews));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,nameMl,name,price,ourPrice,finalPrice,displayPrice,preorderAvailable,instantOrderAvailable,isCustomOrder,isGramWise,preorderOrderStartTime,preorderOrderEndTime,instantOrderStartTime,instantOrderEndTime,preorderPrice,hasDiscount,discountPercentage,imageUrl,weight,category,stock,type,description,descriptionMl,const DeepCollectionEquality().hash(_images),const DeepCollectionEquality().hash(_nutritions),rating,reviewCount,const DeepCollectionEquality().hash(_reviews)]);

@override
String toString() {
  return 'ProductDetailDto(id: $id, nameMl: $nameMl, name: $name, price: $price, ourPrice: $ourPrice, finalPrice: $finalPrice, displayPrice: $displayPrice, preorderAvailable: $preorderAvailable, instantOrderAvailable: $instantOrderAvailable, isCustomOrder: $isCustomOrder, isGramWise: $isGramWise, preorderOrderStartTime: $preorderOrderStartTime, preorderOrderEndTime: $preorderOrderEndTime, instantOrderStartTime: $instantOrderStartTime, instantOrderEndTime: $instantOrderEndTime, preorderPrice: $preorderPrice, hasDiscount: $hasDiscount, discountPercentage: $discountPercentage, imageUrl: $imageUrl, weight: $weight, category: $category, stock: $stock, type: $type, description: $description, descriptionMl: $descriptionMl, images: $images, nutritions: $nutritions, rating: $rating, reviewCount: $reviewCount, reviews: $reviews)';
}


}

/// @nodoc
abstract mixin class _$ProductDetailDtoCopyWith<$Res> implements $ProductDetailDtoCopyWith<$Res> {
  factory _$ProductDetailDtoCopyWith(_ProductDetailDto value, $Res Function(_ProductDetailDto) _then) = __$ProductDetailDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: stringFromJson) String id,@JsonKey(name: 'name_ml') String nameMl,@JsonKey(fromJson: stringFromJson) String name,@JsonKey(fromJson: doubleFromJson) double price,@JsonKey(fromJson: doubleFromJson) double ourPrice,@JsonKey(fromJson: doubleFromJson) double finalPrice,@JsonKey(fromJson: doubleFromJson) double displayPrice,@JsonKey(fromJson: boolFromJson) bool preorderAvailable,@JsonKey(fromJson: boolFromJson) bool instantOrderAvailable,@JsonKey(name: 'is_custom_order', fromJson: boolFromJson) bool isCustomOrder,@JsonKey(name: 'is_gram_wise', fromJson: boolFromJson) bool isGramWise,@JsonKey(name: 'preorder_order_start_time') String preorderOrderStartTime,@JsonKey(name: 'preorder_order_end_time') String preorderOrderEndTime,@JsonKey(name: 'instant_order_start_time') String instantOrderStartTime,@JsonKey(name: 'instant_order_end_time') String instantOrderEndTime,@JsonKey(fromJson: doubleNullableFromJson) double? preorderPrice,@JsonKey(fromJson: boolFromJson) bool hasDiscount,@JsonKey(fromJson: doubleFromJson) double discountPercentage,@JsonKey(fromJson: stringFromJson) String imageUrl,@JsonKey(fromJson: stringFromJson) String weight,@JsonKey(fromJson: stringFromJson) String category,@JsonKey(fromJson: intNullableFromJson) int? stock,@JsonKey(fromJson: stringFromJson) String type, String? description,@JsonKey(name: 'description_ml') String? descriptionMl,@JsonKey(fromJson: stringListFromJson) List<String> images,@JsonKey(name: 'nutritions', fromJson: dynamicListFromJson) List<dynamic> nutritions,@JsonKey(fromJson: doubleNullableFromJson) double? rating,@JsonKey(name: 'review_count', fromJson: intFromJson) int reviewCount,@JsonKey(fromJson: dynamicListFromJson) List<dynamic> reviews
});




}
/// @nodoc
class __$ProductDetailDtoCopyWithImpl<$Res>
    implements _$ProductDetailDtoCopyWith<$Res> {
  __$ProductDetailDtoCopyWithImpl(this._self, this._then);

  final _ProductDetailDto _self;
  final $Res Function(_ProductDetailDto) _then;

/// Create a copy of ProductDetailDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nameMl = null,Object? name = null,Object? price = null,Object? ourPrice = null,Object? finalPrice = null,Object? displayPrice = null,Object? preorderAvailable = null,Object? instantOrderAvailable = null,Object? isCustomOrder = null,Object? isGramWise = null,Object? preorderOrderStartTime = null,Object? preorderOrderEndTime = null,Object? instantOrderStartTime = null,Object? instantOrderEndTime = null,Object? preorderPrice = freezed,Object? hasDiscount = null,Object? discountPercentage = null,Object? imageUrl = null,Object? weight = null,Object? category = null,Object? stock = freezed,Object? type = null,Object? description = freezed,Object? descriptionMl = freezed,Object? images = null,Object? nutritions = null,Object? rating = freezed,Object? reviewCount = null,Object? reviews = null,}) {
  return _then(_ProductDetailDto(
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
as String,stock: freezed == stock ? _self.stock : stock // ignore: cast_nullable_to_non_nullable
as int?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,descriptionMl: freezed == descriptionMl ? _self.descriptionMl : descriptionMl // ignore: cast_nullable_to_non_nullable
as String?,images: null == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<String>,nutritions: null == nutritions ? _self._nutritions : nutritions // ignore: cast_nullable_to_non_nullable
as List<dynamic>,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double?,reviewCount: null == reviewCount ? _self.reviewCount : reviewCount // ignore: cast_nullable_to_non_nullable
as int,reviews: null == reviews ? _self._reviews : reviews // ignore: cast_nullable_to_non_nullable
as List<dynamic>,
  ));
}


}

// dart format on
