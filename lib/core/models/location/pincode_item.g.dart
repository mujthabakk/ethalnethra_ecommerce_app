// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pincode_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PincodeItem _$PincodeItemFromJson(Map<String, dynamic> json) => _PincodeItem(
  id: stringFromJson(json['id']),
  pincode: stringFromJson(json['pincode']),
);

Map<String, dynamic> _$PincodeItemToJson(_PincodeItem instance) =>
    <String, dynamic>{'id': instance.id, 'pincode': instance.pincode};

_PincodesListResponse _$PincodesListResponseFromJson(
  Map<String, dynamic> json,
) => _PincodesListResponse(
  pincodes: (json['pincodes'] as List<dynamic>)
      .map((e) => PincodeItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$PincodesListResponseToJson(
  _PincodesListResponse instance,
) => <String, dynamic>{'pincodes': instance.pincodes};
