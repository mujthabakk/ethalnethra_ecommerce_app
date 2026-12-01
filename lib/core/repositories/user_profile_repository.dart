import 'package:dio/dio.dart';

import '../api/api_endpoints.dart';
import '../api/api_exception.dart';
import '../models/safe_json_parse.dart';
import '../models/user/user_address_models.dart';
import '../models/user/user_details_models.dart';

class UserProfileRepository {
  UserProfileRepository(this._dio);

  final Dio _dio;

  Future<List<UserAddressDto>> fetchAddresses() async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.userAddresses,
    );
    return userAddressesFromApi(response.data);
  }

  Future<UserDetails> fetchUserDetails() async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.userDetails,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty user details response');
    return userDetailsFromApi(data);
  }

  Future<UpdateUserDetailsResponse> updateUserDetails({
    required String name,
    required String email,
    required String phone,
    String? gender,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiEndpoints.userDetails,
      data: {
        'name': name,
        'email': email,
        'phone': phone,
        if (gender != null && gender.isNotEmpty) 'gender': gender,
      },
    );
    final data = response.data;
    if (data == null) throw Exception('Empty update profile response');
    return UpdateUserDetailsResponse.fromJson(data);
  }

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    await _dio.post<void>(
      ApiEndpoints.userChangePassword,
      data: {'current_password': currentPassword, 'new_password': newPassword},
    );
  }

  Future<Map<String, dynamic>> fetchRewardWallet() async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.userRewardWallet,
    );
    return response.data ?? const {};
  }

  Future<void> saveFcmToken(String token) async {
    await _dio.post<void>(
      ApiEndpoints.userFcmToken,
      data: {'fcm_token': token},
    );
  }

  Future<void> saveLocationPreference({
    required int zoneId,
    required int areaId,
  }) async {
    await _dio.post<void>(
      ApiEndpoints.userLocation,
      data: {'zone_id': zoneId, 'area_id': areaId},
    );
  }

  /// Coordinate-only location (Buy & Sell map picker); zone/area optional.
  Future<void> saveMapLocation({
    required double latitude,
    required double longitude,
    String locationName = '',
  }) async {
    await _dio.post<void>(
      ApiEndpoints.userLocation,
      data: {
        'latitude': latitude,
        'longitude': longitude,
        if (locationName.isNotEmpty) 'location_name': locationName,
      },
    );
  }

  Future<void> saveAddressWithLocation({
    required String name,
    required String phone,
    required String addressLine1,
    required String city,
    required String state,
    required String pincode,
    required double latitude,
    required double longitude,
    String addressLine2 = '',
    String type = 'home',
    bool isDefault = true,
  }) async {
    await _dio.post<void>(
      ApiEndpoints.userAddressWithLocation,
      data: {
        'name': name,
        'phone': phone,
        'address_line1': addressLine1,
        'address_line2': addressLine2,
        'city': city,
        'state': state,
        'pincode': pincode,
        'latitude': latitude,
        'longitude': longitude,
        'type': type,
        'is_default': isDefault,
      },
    );
  }

  Map<String, dynamic> _addressPayload({
    required String label,
    required int zoneId,
    required int areaId,
    required String addressLine,
    required String pincodeId,
    bool isDefault = false,
  }) {
    final parsedPincode = int.tryParse(pincodeId);
    if (parsedPincode == null) {
      throw ApiException('Invalid pincode selection');
    }
    return {
      'label': label,
      'zone_id': zoneId,
      'area_id': areaId,
      'address_line': addressLine,
      'pincode': parsedPincode,
      if (isDefault) 'is_default': true,
    };
  }

  Future<String> createAddress({
    required String label,
    required int zoneId,
    required int areaId,
    required String addressLine,
    required String pincodeId,
    bool isDefault = false,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        ApiEndpoints.userAddresses,
        data: _addressPayload(
          label: label,
          zoneId: zoneId,
          areaId: areaId,
          addressLine: addressLine,
          pincodeId: pincodeId,
          isDefault: isDefault,
        ),
      );
      final data = response.data;
      if (data == null) throw ApiException('Empty address response');
      return CreateAddressResponse.fromJson(data).id;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<void> updateAddress({
    required int addressId,
    required String label,
    required int zoneId,
    required int areaId,
    required String addressLine,
    required String pincodeId,
  }) async {
    try {
      await _dio.put<Map<String, dynamic>>(
        ApiEndpoints.userAddressById(addressId),
        data: _addressPayload(
          label: label,
          zoneId: zoneId,
          areaId: areaId,
          addressLine: addressLine,
          pincodeId: pincodeId,
        ),
      );
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<void> deleteAddress(int addressId) async {
    try {
      await _dio.delete<Map<String, dynamic>>(
        ApiEndpoints.userAddressById(addressId),
      );
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<void> setDefaultAddress(int addressId) async {
    try {
      await _dio.post<Map<String, dynamic>>(
        ApiEndpoints.userAddressDefault(addressId),
      );
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}
