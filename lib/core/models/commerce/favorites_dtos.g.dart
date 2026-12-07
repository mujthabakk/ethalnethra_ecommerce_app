// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorites_dtos.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FavoriteProductDto _$FavoriteProductDtoFromJson(Map<String, dynamic> json) =>
    _FavoriteProductDto(
      id: stringFromJson(json['id']),
      nameMl: json['name_ml'] as String? ?? '',
      name: json['name'] as String,
      price: doubleFromJson(json['price']),
      imageUrl: json['image_url'] as String,
      category: json['category'] as String? ?? '',
    );

Map<String, dynamic> _$FavoriteProductDtoToJson(_FavoriteProductDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name_ml': instance.nameMl,
      'name': instance.name,
      'price': instance.price,
      'image_url': instance.imageUrl,
      'category': instance.category,
    };

_FavoritesListResponse _$FavoritesListResponseFromJson(
  Map<String, dynamic> json,
) => _FavoritesListResponse(
  products: (json['products'] as List<dynamic>)
      .map((e) => FavoriteProductDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$FavoritesListResponseToJson(
  _FavoritesListResponse instance,
) => <String, dynamic>{'products': instance.products};
