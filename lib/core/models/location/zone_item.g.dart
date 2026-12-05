// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'zone_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ZoneItem _$ZoneItemFromJson(Map<String, dynamic> json) =>
    _ZoneItem(id: stringFromJson(json['id']), name: json['name'] as String);

Map<String, dynamic> _$ZoneItemToJson(_ZoneItem instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
};

_ZonesListResponse _$ZonesListResponseFromJson(Map<String, dynamic> json) =>
    _ZonesListResponse(
      zones: (json['zones'] as List<dynamic>)
          .map((e) => ZoneItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ZonesListResponseToJson(_ZonesListResponse instance) =>
    <String, dynamic>{'zones': instance.zones};
