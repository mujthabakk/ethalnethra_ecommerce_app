// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'area_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AreaItem _$AreaItemFromJson(Map<String, dynamic> json) =>
    _AreaItem(id: stringFromJson(json['id']), name: json['name'] as String);

Map<String, dynamic> _$AreaItemToJson(_AreaItem instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
};

_AreasListResponse _$AreasListResponseFromJson(Map<String, dynamic> json) =>
    _AreasListResponse(
      areas: (json['areas'] as List<dynamic>)
          .map((e) => AreaItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AreasListResponseToJson(_AreasListResponse instance) =>
    <String, dynamic>{'areas': instance.areas};
