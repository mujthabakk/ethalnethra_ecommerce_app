import 'package:dio/dio.dart';

import '../api/api_endpoints.dart';
import '../models/auth/auth_user.dart';
import '../models/auth/send_otp_response.dart';
import '../models/auth/verify_otp_response.dart';
import '../services/push_notification_service.dart';
import '../storage/auth_storage.dart';

class AuthApiException implements Exception {
  AuthApiException(this.message, {this.statusCode});
  final String message;
  final int? statusCode;

  @override
  String toString() => message;
}

class AuthRepository {
  AuthRepository(this._dio, this._storage);

  final Dio _dio;
  final AuthStorage _storage;

  Future<SendOtpResponse> sendOtp(String phone) async {
    return _postOtpMessage(ApiEndpoints.sendOtp, phone);
  }

  Future<SendOtpResponse> resendOtp(String phone) async {
    return _postOtpMessage(ApiEndpoints.resendOtp, phone);
  }

  Future<SendOtpResponse> _postOtpMessage(String path, String phone) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        path,
        data: {'phone': phone},
      );
      final data = response.data;
      if (data == null) {
        throw AuthApiException('Empty response');
      }
      final parsed = SendOtpResponse.fromJson(data);
      if (!parsed.status) {
        throw AuthApiException(parsed.message);
      }
      return parsed;
    } on DioException catch (e) {
      throw _mapDio(e);
    }
  }

  Future<VerifyOtpResponse> verifyOtp({
    required String phone,
    required String otp,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        ApiEndpoints.verifyOtp,
        data: {'phone': phone, 'otp': otp},
      );
      final data = response.data;
      if (data == null) {
        throw AuthApiException('Empty response');
      }
      final parsed = VerifyOtpResponse.fromJson(_unwrap(data));
      final token = parsed.token;
      final user = parsed.user;
      // Success is a token + user; some responses omit `status`.
      if (token == null || token.isEmpty || user == null) {
        throw AuthApiException(
          parsed.message.isNotEmpty ? parsed.message : 'Invalid login response',
        );
      }
      await _storage.saveSession(token: token, user: user, method: 'phone_otp');
      await refreshProfile();
      return parsed;
    } on DioException catch (e) {
      throw _mapDio(e);
    }
  }

  Future<void> login({required String email, required String password}) async {
    await _saveTokenResponse(
      'email',
      () => _dio.post<Map<String, dynamic>>(
        ApiEndpoints.login,
        data: {'email': email, 'password': password},
      ),
    );
  }

  /// Saves `GET /api/user/details` locally. Best effort: a failure here
  /// never fails the login itself.
  Future<void> refreshProfile() async {
    if (!_storage.isLoggedIn) return;
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        ApiEndpoints.userDetails,
      );
      final data = response.data;
      if (data == null) return;
      final inner = data['data'] ?? data['user'];
      final profile = inner is Map ? Map<String, dynamic>.from(inner) : data;
      await _storage.saveProfile(profile);
    } catch (_) {
      // Keep whatever profile was saved before.
    }
  }

  /// Login responses come as `{token, user}` or `{data: {token, user}}`.
  static Map<String, dynamic> _unwrap(Map<String, dynamic> data) {
    final inner = data['data'];
    if (data['token'] == null && inner is Map && inner['token'] != null) {
      return {
        ...Map<String, dynamic>.from(inner),
        if (data['message'] != null) 'message': data['message'],
      };
    }
    return data;
  }

  Future<void> signup({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    await _saveTokenResponse(
      'signup',
      () => _dio.post<Map<String, dynamic>>(
        ApiEndpoints.signup,
        data: {
          'name': name,
          'email': email,
          'phone': phone,
          'password': password,
        },
      ),
    );
  }

  Future<String> forgotPassword(String email) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        ApiEndpoints.forgotPassword,
        data: {'email': email},
      );
      return response.data?['message']?.toString() ?? 'Reset instructions sent';
    } on DioException catch (e) {
      throw _mapDio(e);
    }
  }

  Future<void> socialLogin({
    required String provider,
    required String providerId,
    required String email,
    required String name,
    String idToken = '',
  }) async {
    await _saveTokenResponse(
      'social',
      () => _dio.post<Map<String, dynamic>>(
        ApiEndpoints.socialLogin,
        data: {
          'provider': provider,
          'provider_id': providerId,
          'email': email,
          'name': name,
          // Google ID token for the server to verify (audience = web client).
          if (idToken.isNotEmpty) 'id_token': idToken,
        },
      ),
    );
  }

  Future<void> logout() async {
    try {
      await _dio.post<void>(ApiEndpoints.logout);
    } on DioException catch (_) {
      // Clear the local session even if the server token is already gone.
    }
    await PushNotificationService.instance.clearToken();
    await _storage.clear();
  }

  Future<void> _saveTokenResponse(
    String method,
    Future<Response<Map<String, dynamic>>> Function() call,
  ) async {
    try {
      final response = await call();
      final raw = response.data;
      if (raw == null) throw AuthApiException('Empty response');
      final data = _unwrap(raw);
      final token = data['token']?.toString() ?? '';
      final userRaw = data['user'];
      if (token.isEmpty || userRaw is! Map) {
        throw AuthApiException(data['message']?.toString() ?? 'Login failed');
      }
      final user = AuthUser.fromJson(Map<String, dynamic>.from(userRaw));
      await _storage.saveSession(token: token, user: user, method: method);
      await refreshProfile();
      // Register this phone for push notifications for the new account.
      PushNotificationService.instance.syncToken();
    } on DioException catch (e) {
      throw _mapDio(e);
    }
  }

  AuthApiException _mapDio(DioException e) {
    final status = e.response?.statusCode;
    final data = e.response?.data;
    if (data is Map<String, dynamic>) {
      final msg = data['message'];
      if (msg is String && msg.isNotEmpty) {
        return AuthApiException(msg, statusCode: status);
      }
    }
    return AuthApiException(e.message ?? 'Network error', statusCode: status);
  }
}
