// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'banner_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BannerItem _$BannerItemFromJson(Map<String, dynamic> json) => _BannerItem(
  id: stringFromJson(json['id']),
  title: json['title'] as String,
  imageUrl: json['image_url'] as String,
  description: json['description'] as String?,
);

Map<String, dynamic> _$BannerItemToJson(_BannerItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'image_url': instance.imageUrl,
      'description': instance.description,
    };

_BannerListResponse _$BannerListResponseFromJson(Map<String, dynamic> json) =>
    _BannerListResponse(
      banners: (json['banners'] as List<dynamic>)
          .map((e) => BannerItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BannerListResponseToJson(_BannerListResponse instance) =>
    <String, dynamic>{'banners': instance.banners};
