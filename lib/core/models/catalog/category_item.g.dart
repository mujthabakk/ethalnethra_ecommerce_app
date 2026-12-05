// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CategoryItem _$CategoryItemFromJson(Map<String, dynamic> json) =>
    _CategoryItem(
      id: stringFromJson(json['id']),
      nameMl: json['name_ml'] as String? ?? '',
      name: json['name'] as String,
      imageUrl: json['image_url'] as String?,
    );

Map<String, dynamic> _$CategoryItemToJson(_CategoryItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name_ml': instance.nameMl,
      'name': instance.name,
      'image_url': instance.imageUrl,
    };

_CategoryListResponse _$CategoryListResponseFromJson(
  Map<String, dynamic> json,
) => _CategoryListResponse(
  categories: (json['categories'] as List<dynamic>)
      .map((e) => CategoryItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$CategoryListResponseToJson(
  _CategoryListResponse instance,
) => <String, dynamic>{'categories': instance.categories};
