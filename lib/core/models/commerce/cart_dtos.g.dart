// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_dtos.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CartLineDto _$CartLineDtoFromJson(Map<String, dynamic> json) => _CartLineDto(
  id: stringFromJson(json['id']),
  productId: stringFromJson(json['product_id']),
  nameMl: json['name_ml'] as String? ?? '',
  name: stringFromJson(json['name']),
  price: doubleFromJson(json['price']),
  quantity: doubleFromJson(json['quantity']),
  imageUrl: json['image_url'] == null ? '' : stringFromJson(json['image_url']),
  subtotal: doubleFromJson(json['subtotal']),
  isPreorder: json['is_preorder'] == null
      ? false
      : boolFromJson(json['is_preorder']),
  isAccept: json['is_accept'] == null ? true : boolFromJson(json['is_accept']),
  isCustomOrder: json['is_custom_order'] == null
      ? false
      : boolFromJson(json['is_custom_order']),
  isGramWise: json['is_gram_wise'] == null
      ? false
      : boolFromJson(json['is_gram_wise']),
);

Map<String, dynamic> _$CartLineDtoToJson(_CartLineDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'product_id': instance.productId,
      'name_ml': instance.nameMl,
      'name': instance.name,
      'price': instance.price,
      'quantity': instance.quantity,
      'image_url': instance.imageUrl,
      'subtotal': instance.subtotal,
      'is_preorder': instance.isPreorder,
      'is_accept': instance.isAccept,
      'is_custom_order': instance.isCustomOrder,
      'is_gram_wise': instance.isGramWise,
    };

_CartResponse _$CartResponseFromJson(Map<String, dynamic> json) =>
    _CartResponse(
      instant:
          (json['instant'] as List<dynamic>?)
              ?.map((e) => CartLineDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      preorder:
          (json['preorder'] as List<dynamic>?)
              ?.map((e) => CartLineDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      total: doubleFromJson(json['total']),
      itemCount: intFromJson(json['item_count']),
      deliveryFee: (json['delivery_fee'] as num?)?.toDouble() ?? 0,
      charges:
          (json['charges'] as List<dynamic>?)
              ?.map((e) => CartCharge.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      grandTotal: (json['grand_total'] as num?)?.toDouble() ?? 0,
      hasServerBill: json['has_server_bill'] as bool? ?? false,
    );

Map<String, dynamic> _$CartResponseToJson(_CartResponse instance) =>
    <String, dynamic>{
      'instant': instance.instant,
      'preorder': instance.preorder,
      'total': instance.total,
      'item_count': instance.itemCount,
      'delivery_fee': instance.deliveryFee,
      'charges': instance.charges,
      'grand_total': instance.grandTotal,
      'has_server_bill': instance.hasServerBill,
    };

_CartAddResponse _$CartAddResponseFromJson(Map<String, dynamic> json) =>
    _CartAddResponse(
      message: json['message'] as String,
      cartTotal: doubleFromJson(json['cart_total']),
    );

Map<String, dynamic> _$CartAddResponseToJson(_CartAddResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'cart_total': instance.cartTotal,
    };
