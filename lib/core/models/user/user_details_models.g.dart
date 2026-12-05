// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_details_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserDetails _$UserDetailsFromJson(Map<String, dynamic> json) => _UserDetails(
  id: stringFromJson(json['id']),
  name: json['name'] as String?,
  username: json['username'] as String?,
  email: json['email'] as String?,
  phone: json['phone'] as String?,
  gender: json['gender'] as String?,
  rewardCoins: json['reward_coins'] == null
      ? 0
      : intFromJson(json['reward_coins']),
);

Map<String, dynamic> _$UserDetailsToJson(_UserDetails instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'username': instance.username,
      'email': instance.email,
      'phone': instance.phone,
      'gender': instance.gender,
      'reward_coins': instance.rewardCoins,
    };

_UpdateUserDetailsResponse _$UpdateUserDetailsResponseFromJson(
  Map<String, dynamic> json,
) => _UpdateUserDetailsResponse(
  message: json['message'] as String,
  user: UserDetails.fromJson(json['user'] as Map<String, dynamic>),
);

Map<String, dynamic> _$UpdateUserDetailsResponseToJson(
  _UpdateUserDetailsResponse instance,
) => <String, dynamic>{'message': instance.message, 'user': instance.user};
