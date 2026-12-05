// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'filters_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FiltersResponse _$FiltersResponseFromJson(Map<String, dynamic> json) =>
    _FiltersResponse(
      categories: stringListFlexibleFromJson(json['categories']),
      brands: stringListFlexibleFromJson(json['brands']),
    );

Map<String, dynamic> _$FiltersResponseToJson(_FiltersResponse instance) =>
    <String, dynamic>{
      'categories': instance.categories,
      'brands': instance.brands,
    };
