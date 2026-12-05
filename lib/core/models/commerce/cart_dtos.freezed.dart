// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cart_dtos.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CartLineDto {

@JsonKey(fromJson: stringFromJson) String get id;@JsonKey(fromJson: stringFromJson) String get productId;@JsonKey(name: 'name_ml') String get nameMl;@JsonKey(fromJson: stringFromJson) String get name;@JsonKey(fromJson: doubleFromJson) double get price;@JsonKey(fromJson: doubleFromJson) double get quantity;@JsonKey(fromJson: stringFromJson) String get imageUrl;@JsonKey(fromJson: doubleFromJson) double get subtotal;@JsonKey(fromJson: boolFromJson) bool get isPreorder;@JsonKey(name: 'is_accept', fromJson: boolFromJson) bool get isAccept;@JsonKey(name: 'is_custom_order', fromJson: boolFromJson) bool get isCustomOrder;@JsonKey(name: 'is_gram_wise', fromJson: boolFromJson) bool get isGramWise;
/// Create a copy of CartLineDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CartLineDtoCopyWith<CartLineDto> get copyWith => _$CartLineDtoCopyWithImpl<CartLineDto>(this as CartLineDto, _$identity);

  /// Serializes this CartLineDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartLineDto&&(identical(other.id, id) || other.id == id)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.nameMl, nameMl) || other.nameMl == nameMl)&&(identical(other.name, name) || other.name == name)&&(identical(other.price, price) || other.price == price)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.subtotal, subtotal) || other.subtotal == subtotal)&&(identical(other.isPreorder, isPreorder) || other.isPreorder == isPreorder)&&(identical(other.isAccept, isAccept) || other.isAccept == isAccept)&&(identical(other.isCustomOrder, isCustomOrder) || other.isCustomOrder == isCustomOrder)&&(identical(other.isGramWise, isGramWise) || other.isGramWise == isGramWise));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,productId,nameMl,name,price,quantity,imageUrl,subtotal,isPreorder,isAccept,isCustomOrder,isGramWise);

@override
String toString() {
  return 'CartLineDto(id: $id, productId: $productId, nameMl: $nameMl, name: $name, price: $price, quantity: $quantity, imageUrl: $imageUrl, subtotal: $subtotal, isPreorder: $isPreorder, isAccept: $isAccept, isCustomOrder: $isCustomOrder, isGramWise: $isGramWise)';
}


}

/// @nodoc
abstract mixin class $CartLineDtoCopyWith<$Res>  {
  factory $CartLineDtoCopyWith(CartLineDto value, $Res Function(CartLineDto) _then) = _$CartLineDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: stringFromJson) String id,@JsonKey(fromJson: stringFromJson) String productId,@JsonKey(name: 'name_ml') String nameMl,@JsonKey(fromJson: stringFromJson) String name,@JsonKey(fromJson: doubleFromJson) double price,@JsonKey(fromJson: doubleFromJson) double quantity,@JsonKey(fromJson: stringFromJson) String imageUrl,@JsonKey(fromJson: doubleFromJson) double subtotal,@JsonKey(fromJson: boolFromJson) bool isPreorder,@JsonKey(name: 'is_accept', fromJson: boolFromJson) bool isAccept,@JsonKey(name: 'is_custom_order', fromJson: boolFromJson) bool isCustomOrder,@JsonKey(name: 'is_gram_wise', fromJson: boolFromJson) bool isGramWise
});




}
/// @nodoc
class _$CartLineDtoCopyWithImpl<$Res>
    implements $CartLineDtoCopyWith<$Res> {
  _$CartLineDtoCopyWithImpl(this._self, this._then);

  final CartLineDto _self;
  final $Res Function(CartLineDto) _then;

/// Create a copy of CartLineDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? productId = null,Object? nameMl = null,Object? name = null,Object? price = null,Object? quantity = null,Object? imageUrl = null,Object? subtotal = null,Object? isPreorder = null,Object? isAccept = null,Object? isCustomOrder = null,Object? isGramWise = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,nameMl: null == nameMl ? _self.nameMl : nameMl // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as double,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as double,isPreorder: null == isPreorder ? _self.isPreorder : isPreorder // ignore: cast_nullable_to_non_nullable
as bool,isAccept: null == isAccept ? _self.isAccept : isAccept // ignore: cast_nullable_to_non_nullable
as bool,isCustomOrder: null == isCustomOrder ? _self.isCustomOrder : isCustomOrder // ignore: cast_nullable_to_non_nullable
as bool,isGramWise: null == isGramWise ? _self.isGramWise : isGramWise // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CartLineDto].
extension CartLineDtoPatterns on CartLineDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CartLineDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CartLineDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CartLineDto value)  $default,){
final _that = this;
switch (_that) {
case _CartLineDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CartLineDto value)?  $default,){
final _that = this;
switch (_that) {
case _CartLineDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringFromJson)  String id, @JsonKey(fromJson: stringFromJson)  String productId, @JsonKey(name: 'name_ml')  String nameMl, @JsonKey(fromJson: stringFromJson)  String name, @JsonKey(fromJson: doubleFromJson)  double price, @JsonKey(fromJson: doubleFromJson)  double quantity, @JsonKey(fromJson: stringFromJson)  String imageUrl, @JsonKey(fromJson: doubleFromJson)  double subtotal, @JsonKey(fromJson: boolFromJson)  bool isPreorder, @JsonKey(name: 'is_accept', fromJson: boolFromJson)  bool isAccept, @JsonKey(name: 'is_custom_order', fromJson: boolFromJson)  bool isCustomOrder, @JsonKey(name: 'is_gram_wise', fromJson: boolFromJson)  bool isGramWise)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CartLineDto() when $default != null:
return $default(_that.id,_that.productId,_that.nameMl,_that.name,_that.price,_that.quantity,_that.imageUrl,_that.subtotal,_that.isPreorder,_that.isAccept,_that.isCustomOrder,_that.isGramWise);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringFromJson)  String id, @JsonKey(fromJson: stringFromJson)  String productId, @JsonKey(name: 'name_ml')  String nameMl, @JsonKey(fromJson: stringFromJson)  String name, @JsonKey(fromJson: doubleFromJson)  double price, @JsonKey(fromJson: doubleFromJson)  double quantity, @JsonKey(fromJson: stringFromJson)  String imageUrl, @JsonKey(fromJson: doubleFromJson)  double subtotal, @JsonKey(fromJson: boolFromJson)  bool isPreorder, @JsonKey(name: 'is_accept', fromJson: boolFromJson)  bool isAccept, @JsonKey(name: 'is_custom_order', fromJson: boolFromJson)  bool isCustomOrder, @JsonKey(name: 'is_gram_wise', fromJson: boolFromJson)  bool isGramWise)  $default,) {final _that = this;
switch (_that) {
case _CartLineDto():
return $default(_that.id,_that.productId,_that.nameMl,_that.name,_that.price,_that.quantity,_that.imageUrl,_that.subtotal,_that.isPreorder,_that.isAccept,_that.isCustomOrder,_that.isGramWise);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: stringFromJson)  String id, @JsonKey(fromJson: stringFromJson)  String productId, @JsonKey(name: 'name_ml')  String nameMl, @JsonKey(fromJson: stringFromJson)  String name, @JsonKey(fromJson: doubleFromJson)  double price, @JsonKey(fromJson: doubleFromJson)  double quantity, @JsonKey(fromJson: stringFromJson)  String imageUrl, @JsonKey(fromJson: doubleFromJson)  double subtotal, @JsonKey(fromJson: boolFromJson)  bool isPreorder, @JsonKey(name: 'is_accept', fromJson: boolFromJson)  bool isAccept, @JsonKey(name: 'is_custom_order', fromJson: boolFromJson)  bool isCustomOrder, @JsonKey(name: 'is_gram_wise', fromJson: boolFromJson)  bool isGramWise)?  $default,) {final _that = this;
switch (_that) {
case _CartLineDto() when $default != null:
return $default(_that.id,_that.productId,_that.nameMl,_that.name,_that.price,_that.quantity,_that.imageUrl,_that.subtotal,_that.isPreorder,_that.isAccept,_that.isCustomOrder,_that.isGramWise);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _CartLineDto implements CartLineDto {
  const _CartLineDto({@JsonKey(fromJson: stringFromJson) required this.id, @JsonKey(fromJson: stringFromJson) required this.productId, @JsonKey(name: 'name_ml') this.nameMl = '', @JsonKey(fromJson: stringFromJson) required this.name, @JsonKey(fromJson: doubleFromJson) required this.price, @JsonKey(fromJson: doubleFromJson) required this.quantity, @JsonKey(fromJson: stringFromJson) this.imageUrl = '', @JsonKey(fromJson: doubleFromJson) required this.subtotal, @JsonKey(fromJson: boolFromJson) this.isPreorder = false, @JsonKey(name: 'is_accept', fromJson: boolFromJson) this.isAccept = true, @JsonKey(name: 'is_custom_order', fromJson: boolFromJson) this.isCustomOrder = false, @JsonKey(name: 'is_gram_wise', fromJson: boolFromJson) this.isGramWise = false});
  factory _CartLineDto.fromJson(Map<String, dynamic> json) => _$CartLineDtoFromJson(json);

@override@JsonKey(fromJson: stringFromJson) final  String id;
@override@JsonKey(fromJson: stringFromJson) final  String productId;
@override@JsonKey(name: 'name_ml') final  String nameMl;
@override@JsonKey(fromJson: stringFromJson) final  String name;
@override@JsonKey(fromJson: doubleFromJson) final  double price;
@override@JsonKey(fromJson: doubleFromJson) final  double quantity;
@override@JsonKey(fromJson: stringFromJson) final  String imageUrl;
@override@JsonKey(fromJson: doubleFromJson) final  double subtotal;
@override@JsonKey(fromJson: boolFromJson) final  bool isPreorder;
@override@JsonKey(name: 'is_accept', fromJson: boolFromJson) final  bool isAccept;
@override@JsonKey(name: 'is_custom_order', fromJson: boolFromJson) final  bool isCustomOrder;
@override@JsonKey(name: 'is_gram_wise', fromJson: boolFromJson) final  bool isGramWise;

/// Create a copy of CartLineDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CartLineDtoCopyWith<_CartLineDto> get copyWith => __$CartLineDtoCopyWithImpl<_CartLineDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CartLineDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CartLineDto&&(identical(other.id, id) || other.id == id)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.nameMl, nameMl) || other.nameMl == nameMl)&&(identical(other.name, name) || other.name == name)&&(identical(other.price, price) || other.price == price)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.subtotal, subtotal) || other.subtotal == subtotal)&&(identical(other.isPreorder, isPreorder) || other.isPreorder == isPreorder)&&(identical(other.isAccept, isAccept) || other.isAccept == isAccept)&&(identical(other.isCustomOrder, isCustomOrder) || other.isCustomOrder == isCustomOrder)&&(identical(other.isGramWise, isGramWise) || other.isGramWise == isGramWise));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,productId,nameMl,name,price,quantity,imageUrl,subtotal,isPreorder,isAccept,isCustomOrder,isGramWise);

@override
String toString() {
  return 'CartLineDto(id: $id, productId: $productId, nameMl: $nameMl, name: $name, price: $price, quantity: $quantity, imageUrl: $imageUrl, subtotal: $subtotal, isPreorder: $isPreorder, isAccept: $isAccept, isCustomOrder: $isCustomOrder, isGramWise: $isGramWise)';
}


}

/// @nodoc
abstract mixin class _$CartLineDtoCopyWith<$Res> implements $CartLineDtoCopyWith<$Res> {
  factory _$CartLineDtoCopyWith(_CartLineDto value, $Res Function(_CartLineDto) _then) = __$CartLineDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: stringFromJson) String id,@JsonKey(fromJson: stringFromJson) String productId,@JsonKey(name: 'name_ml') String nameMl,@JsonKey(fromJson: stringFromJson) String name,@JsonKey(fromJson: doubleFromJson) double price,@JsonKey(fromJson: doubleFromJson) double quantity,@JsonKey(fromJson: stringFromJson) String imageUrl,@JsonKey(fromJson: doubleFromJson) double subtotal,@JsonKey(fromJson: boolFromJson) bool isPreorder,@JsonKey(name: 'is_accept', fromJson: boolFromJson) bool isAccept,@JsonKey(name: 'is_custom_order', fromJson: boolFromJson) bool isCustomOrder,@JsonKey(name: 'is_gram_wise', fromJson: boolFromJson) bool isGramWise
});




}
/// @nodoc
class __$CartLineDtoCopyWithImpl<$Res>
    implements _$CartLineDtoCopyWith<$Res> {
  __$CartLineDtoCopyWithImpl(this._self, this._then);

  final _CartLineDto _self;
  final $Res Function(_CartLineDto) _then;

/// Create a copy of CartLineDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? productId = null,Object? nameMl = null,Object? name = null,Object? price = null,Object? quantity = null,Object? imageUrl = null,Object? subtotal = null,Object? isPreorder = null,Object? isAccept = null,Object? isCustomOrder = null,Object? isGramWise = null,}) {
  return _then(_CartLineDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,nameMl: null == nameMl ? _self.nameMl : nameMl // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as double,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as double,isPreorder: null == isPreorder ? _self.isPreorder : isPreorder // ignore: cast_nullable_to_non_nullable
as bool,isAccept: null == isAccept ? _self.isAccept : isAccept // ignore: cast_nullable_to_non_nullable
as bool,isCustomOrder: null == isCustomOrder ? _self.isCustomOrder : isCustomOrder // ignore: cast_nullable_to_non_nullable
as bool,isGramWise: null == isGramWise ? _self.isGramWise : isGramWise // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$CartResponse {

 List<CartLineDto> get instant; List<CartLineDto> get preorder;@JsonKey(fromJson: doubleFromJson) double get total;@JsonKey(name: 'item_count', fromJson: intFromJson) int get itemCount;/// Server delivery fee (admin rules). 0 = free or not sent.
 double get deliveryFee;/// Extra charges, e.g. [{"label": "Packing", "amount": 5}].
 List<CartCharge> get charges;/// Payable amount (items + delivery + charges - discounts).
/// 0 when the API does not send it.
 double get grandTotal;/// True when the API sent `delivery_fee` / `grand_total`.
 bool get hasServerBill;
/// Create a copy of CartResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CartResponseCopyWith<CartResponse> get copyWith => _$CartResponseCopyWithImpl<CartResponse>(this as CartResponse, _$identity);

  /// Serializes this CartResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartResponse&&const DeepCollectionEquality().equals(other.instant, instant)&&const DeepCollectionEquality().equals(other.preorder, preorder)&&(identical(other.total, total) || other.total == total)&&(identical(other.itemCount, itemCount) || other.itemCount == itemCount)&&(identical(other.deliveryFee, deliveryFee) || other.deliveryFee == deliveryFee)&&const DeepCollectionEquality().equals(other.charges, charges)&&(identical(other.grandTotal, grandTotal) || other.grandTotal == grandTotal)&&(identical(other.hasServerBill, hasServerBill) || other.hasServerBill == hasServerBill));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(instant),const DeepCollectionEquality().hash(preorder),total,itemCount,deliveryFee,const DeepCollectionEquality().hash(charges),grandTotal,hasServerBill);

@override
String toString() {
  return 'CartResponse(instant: $instant, preorder: $preorder, total: $total, itemCount: $itemCount, deliveryFee: $deliveryFee, charges: $charges, grandTotal: $grandTotal, hasServerBill: $hasServerBill)';
}


}

/// @nodoc
abstract mixin class $CartResponseCopyWith<$Res>  {
  factory $CartResponseCopyWith(CartResponse value, $Res Function(CartResponse) _then) = _$CartResponseCopyWithImpl;
@useResult
$Res call({
 List<CartLineDto> instant, List<CartLineDto> preorder,@JsonKey(fromJson: doubleFromJson) double total,@JsonKey(name: 'item_count', fromJson: intFromJson) int itemCount, double deliveryFee, List<CartCharge> charges, double grandTotal, bool hasServerBill
});




}
/// @nodoc
class _$CartResponseCopyWithImpl<$Res>
    implements $CartResponseCopyWith<$Res> {
  _$CartResponseCopyWithImpl(this._self, this._then);

  final CartResponse _self;
  final $Res Function(CartResponse) _then;

/// Create a copy of CartResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? instant = null,Object? preorder = null,Object? total = null,Object? itemCount = null,Object? deliveryFee = null,Object? charges = null,Object? grandTotal = null,Object? hasServerBill = null,}) {
  return _then(_self.copyWith(
instant: null == instant ? _self.instant : instant // ignore: cast_nullable_to_non_nullable
as List<CartLineDto>,preorder: null == preorder ? _self.preorder : preorder // ignore: cast_nullable_to_non_nullable
as List<CartLineDto>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,deliveryFee: null == deliveryFee ? _self.deliveryFee : deliveryFee // ignore: cast_nullable_to_non_nullable
as double,charges: null == charges ? _self.charges : charges // ignore: cast_nullable_to_non_nullable
as List<CartCharge>,grandTotal: null == grandTotal ? _self.grandTotal : grandTotal // ignore: cast_nullable_to_non_nullable
as double,hasServerBill: null == hasServerBill ? _self.hasServerBill : hasServerBill // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CartResponse].
extension CartResponsePatterns on CartResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CartResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CartResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CartResponse value)  $default,){
final _that = this;
switch (_that) {
case _CartResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CartResponse value)?  $default,){
final _that = this;
switch (_that) {
case _CartResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CartLineDto> instant,  List<CartLineDto> preorder, @JsonKey(fromJson: doubleFromJson)  double total, @JsonKey(name: 'item_count', fromJson: intFromJson)  int itemCount,  double deliveryFee,  List<CartCharge> charges,  double grandTotal,  bool hasServerBill)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CartResponse() when $default != null:
return $default(_that.instant,_that.preorder,_that.total,_that.itemCount,_that.deliveryFee,_that.charges,_that.grandTotal,_that.hasServerBill);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CartLineDto> instant,  List<CartLineDto> preorder, @JsonKey(fromJson: doubleFromJson)  double total, @JsonKey(name: 'item_count', fromJson: intFromJson)  int itemCount,  double deliveryFee,  List<CartCharge> charges,  double grandTotal,  bool hasServerBill)  $default,) {final _that = this;
switch (_that) {
case _CartResponse():
return $default(_that.instant,_that.preorder,_that.total,_that.itemCount,_that.deliveryFee,_that.charges,_that.grandTotal,_that.hasServerBill);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CartLineDto> instant,  List<CartLineDto> preorder, @JsonKey(fromJson: doubleFromJson)  double total, @JsonKey(name: 'item_count', fromJson: intFromJson)  int itemCount,  double deliveryFee,  List<CartCharge> charges,  double grandTotal,  bool hasServerBill)?  $default,) {final _that = this;
switch (_that) {
case _CartResponse() when $default != null:
return $default(_that.instant,_that.preorder,_that.total,_that.itemCount,_that.deliveryFee,_that.charges,_that.grandTotal,_that.hasServerBill);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _CartResponse implements CartResponse {
  const _CartResponse({final  List<CartLineDto> instant = const [], final  List<CartLineDto> preorder = const [], @JsonKey(fromJson: doubleFromJson) required this.total, @JsonKey(name: 'item_count', fromJson: intFromJson) required this.itemCount, this.deliveryFee = 0, final  List<CartCharge> charges = const [], this.grandTotal = 0, this.hasServerBill = false}): _instant = instant,_preorder = preorder,_charges = charges;
  factory _CartResponse.fromJson(Map<String, dynamic> json) => _$CartResponseFromJson(json);

 final  List<CartLineDto> _instant;
@override@JsonKey() List<CartLineDto> get instant {
  if (_instant is EqualUnmodifiableListView) return _instant;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_instant);
}

 final  List<CartLineDto> _preorder;
@override@JsonKey() List<CartLineDto> get preorder {
  if (_preorder is EqualUnmodifiableListView) return _preorder;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_preorder);
}

@override@JsonKey(fromJson: doubleFromJson) final  double total;
@override@JsonKey(name: 'item_count', fromJson: intFromJson) final  int itemCount;
/// Server delivery fee (admin rules). 0 = free or not sent.
@override@JsonKey() final  double deliveryFee;
/// Extra charges, e.g. [{"label": "Packing", "amount": 5}].
 final  List<CartCharge> _charges;
/// Extra charges, e.g. [{"label": "Packing", "amount": 5}].
@override@JsonKey() List<CartCharge> get charges {
  if (_charges is EqualUnmodifiableListView) return _charges;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_charges);
}

/// Payable amount (items + delivery + charges - discounts).
/// 0 when the API does not send it.
@override@JsonKey() final  double grandTotal;
/// True when the API sent `delivery_fee` / `grand_total`.
@override@JsonKey() final  bool hasServerBill;

/// Create a copy of CartResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CartResponseCopyWith<_CartResponse> get copyWith => __$CartResponseCopyWithImpl<_CartResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CartResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CartResponse&&const DeepCollectionEquality().equals(other._instant, _instant)&&const DeepCollectionEquality().equals(other._preorder, _preorder)&&(identical(other.total, total) || other.total == total)&&(identical(other.itemCount, itemCount) || other.itemCount == itemCount)&&(identical(other.deliveryFee, deliveryFee) || other.deliveryFee == deliveryFee)&&const DeepCollectionEquality().equals(other._charges, _charges)&&(identical(other.grandTotal, grandTotal) || other.grandTotal == grandTotal)&&(identical(other.hasServerBill, hasServerBill) || other.hasServerBill == hasServerBill));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_instant),const DeepCollectionEquality().hash(_preorder),total,itemCount,deliveryFee,const DeepCollectionEquality().hash(_charges),grandTotal,hasServerBill);

@override
String toString() {
  return 'CartResponse(instant: $instant, preorder: $preorder, total: $total, itemCount: $itemCount, deliveryFee: $deliveryFee, charges: $charges, grandTotal: $grandTotal, hasServerBill: $hasServerBill)';
}


}

/// @nodoc
abstract mixin class _$CartResponseCopyWith<$Res> implements $CartResponseCopyWith<$Res> {
  factory _$CartResponseCopyWith(_CartResponse value, $Res Function(_CartResponse) _then) = __$CartResponseCopyWithImpl;
@override @useResult
$Res call({
 List<CartLineDto> instant, List<CartLineDto> preorder,@JsonKey(fromJson: doubleFromJson) double total,@JsonKey(name: 'item_count', fromJson: intFromJson) int itemCount, double deliveryFee, List<CartCharge> charges, double grandTotal, bool hasServerBill
});




}
/// @nodoc
class __$CartResponseCopyWithImpl<$Res>
    implements _$CartResponseCopyWith<$Res> {
  __$CartResponseCopyWithImpl(this._self, this._then);

  final _CartResponse _self;
  final $Res Function(_CartResponse) _then;

/// Create a copy of CartResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? instant = null,Object? preorder = null,Object? total = null,Object? itemCount = null,Object? deliveryFee = null,Object? charges = null,Object? grandTotal = null,Object? hasServerBill = null,}) {
  return _then(_CartResponse(
instant: null == instant ? _self._instant : instant // ignore: cast_nullable_to_non_nullable
as List<CartLineDto>,preorder: null == preorder ? _self._preorder : preorder // ignore: cast_nullable_to_non_nullable
as List<CartLineDto>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,deliveryFee: null == deliveryFee ? _self.deliveryFee : deliveryFee // ignore: cast_nullable_to_non_nullable
as double,charges: null == charges ? _self._charges : charges // ignore: cast_nullable_to_non_nullable
as List<CartCharge>,grandTotal: null == grandTotal ? _self.grandTotal : grandTotal // ignore: cast_nullable_to_non_nullable
as double,hasServerBill: null == hasServerBill ? _self.hasServerBill : hasServerBill // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$CartAddResponse {

 String get message;@JsonKey(name: 'cart_total', fromJson: doubleFromJson) double get cartTotal;
/// Create a copy of CartAddResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CartAddResponseCopyWith<CartAddResponse> get copyWith => _$CartAddResponseCopyWithImpl<CartAddResponse>(this as CartAddResponse, _$identity);

  /// Serializes this CartAddResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartAddResponse&&(identical(other.message, message) || other.message == message)&&(identical(other.cartTotal, cartTotal) || other.cartTotal == cartTotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,cartTotal);

@override
String toString() {
  return 'CartAddResponse(message: $message, cartTotal: $cartTotal)';
}


}

/// @nodoc
abstract mixin class $CartAddResponseCopyWith<$Res>  {
  factory $CartAddResponseCopyWith(CartAddResponse value, $Res Function(CartAddResponse) _then) = _$CartAddResponseCopyWithImpl;
@useResult
$Res call({
 String message,@JsonKey(name: 'cart_total', fromJson: doubleFromJson) double cartTotal
});




}
/// @nodoc
class _$CartAddResponseCopyWithImpl<$Res>
    implements $CartAddResponseCopyWith<$Res> {
  _$CartAddResponseCopyWithImpl(this._self, this._then);

  final CartAddResponse _self;
  final $Res Function(CartAddResponse) _then;

/// Create a copy of CartAddResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,Object? cartTotal = null,}) {
  return _then(_self.copyWith(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,cartTotal: null == cartTotal ? _self.cartTotal : cartTotal // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [CartAddResponse].
extension CartAddResponsePatterns on CartAddResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CartAddResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CartAddResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CartAddResponse value)  $default,){
final _that = this;
switch (_that) {
case _CartAddResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CartAddResponse value)?  $default,){
final _that = this;
switch (_that) {
case _CartAddResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message, @JsonKey(name: 'cart_total', fromJson: doubleFromJson)  double cartTotal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CartAddResponse() when $default != null:
return $default(_that.message,_that.cartTotal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message, @JsonKey(name: 'cart_total', fromJson: doubleFromJson)  double cartTotal)  $default,) {final _that = this;
switch (_that) {
case _CartAddResponse():
return $default(_that.message,_that.cartTotal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message, @JsonKey(name: 'cart_total', fromJson: doubleFromJson)  double cartTotal)?  $default,) {final _that = this;
switch (_that) {
case _CartAddResponse() when $default != null:
return $default(_that.message,_that.cartTotal);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _CartAddResponse implements CartAddResponse {
  const _CartAddResponse({required this.message, @JsonKey(name: 'cart_total', fromJson: doubleFromJson) required this.cartTotal});
  factory _CartAddResponse.fromJson(Map<String, dynamic> json) => _$CartAddResponseFromJson(json);

@override final  String message;
@override@JsonKey(name: 'cart_total', fromJson: doubleFromJson) final  double cartTotal;

/// Create a copy of CartAddResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CartAddResponseCopyWith<_CartAddResponse> get copyWith => __$CartAddResponseCopyWithImpl<_CartAddResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CartAddResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CartAddResponse&&(identical(other.message, message) || other.message == message)&&(identical(other.cartTotal, cartTotal) || other.cartTotal == cartTotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,cartTotal);

@override
String toString() {
  return 'CartAddResponse(message: $message, cartTotal: $cartTotal)';
}


}

/// @nodoc
abstract mixin class _$CartAddResponseCopyWith<$Res> implements $CartAddResponseCopyWith<$Res> {
  factory _$CartAddResponseCopyWith(_CartAddResponse value, $Res Function(_CartAddResponse) _then) = __$CartAddResponseCopyWithImpl;
@override @useResult
$Res call({
 String message,@JsonKey(name: 'cart_total', fromJson: doubleFromJson) double cartTotal
});




}
/// @nodoc
class __$CartAddResponseCopyWithImpl<$Res>
    implements _$CartAddResponseCopyWith<$Res> {
  __$CartAddResponseCopyWithImpl(this._self, this._then);

  final _CartAddResponse _self;
  final $Res Function(_CartAddResponse) _then;

/// Create a copy of CartAddResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? cartTotal = null,}) {
  return _then(_CartAddResponse(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,cartTotal: null == cartTotal ? _self.cartTotal : cartTotal // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
