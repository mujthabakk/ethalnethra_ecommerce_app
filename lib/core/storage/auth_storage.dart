import 'dart:convert';

import 'package:get_storage/get_storage.dart';

import '../models/auth/auth_user.dart';

/// Keys used by [GetStorage] for persisted auth and user data.
abstract final class AuthStorageKeys {
  static const String token = 'auth_token';
  static const String userJson = 'auth_user_json';

  /// Full `GET /api/user/details` payload (avatar, gender, coins, ...).
  static const String profileJson = 'auth_profile_json';

  /// `phone_otp` | `email` | `signup` | `social`.
  static const String loginMethod = 'auth_login_method';
  static const String loggedInAt = 'auth_logged_in_at';

  // Kept after logout so the next login is quicker.
  static const String onboardingSeen = 'onboarding_seen';
  static const String rememberedEmail = 'remembered_email';
  static const String lastPhone = 'last_login_phone';
}

/// Persists the session (token + user) and small login conveniences.
class AuthStorage {
  AuthStorage([GetStorage? box]) : _box = box ?? GetStorage();

  final GetStorage _box;

  String? get token => _box.read<String>(AuthStorageKeys.token);

  bool get isLoggedIn {
    final t = token;
    return t != null && t.isNotEmpty;
  }

  AuthUser? get user {
    final raw = _box.read<String>(AuthStorageKeys.userJson);
    if (raw == null || raw.isEmpty) return null;
    try {
      return AuthUser.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  /// Last saved `GET /api/user/details` response, or `null`.
  Map<String, dynamic>? get profile {
    final raw = _box.read<String>(AuthStorageKeys.profileJson);
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      return decoded is Map ? Map<String, dynamic>.from(decoded) : null;
    } catch (_) {
      return null;
    }
  }

  String? get loginMethod => _box.read<String>(AuthStorageKeys.loginMethod);

  DateTime? get loggedInAt {
    final raw = _box.read<String>(AuthStorageKeys.loggedInAt);
    return raw == null ? null : DateTime.tryParse(raw);
  }

  bool get onboardingSeen =>
      _box.read<bool>(AuthStorageKeys.onboardingSeen) ?? false;

  String get rememberedEmail =>
      _box.read<String>(AuthStorageKeys.rememberedEmail) ?? '';

  String get lastPhone => _box.read<String>(AuthStorageKeys.lastPhone) ?? '';

  Future<void> saveSession({
    required String token,
    required AuthUser user,
    String? method,
  }) async {
    await _box.write(AuthStorageKeys.token, token);
    await _box.write(AuthStorageKeys.userJson, jsonEncode(user.toJson()));
    await _box.write(
      AuthStorageKeys.loggedInAt,
      DateTime.now().toIso8601String(),
    );
    if (method != null) await _box.write(AuthStorageKeys.loginMethod, method);
    if (user.phone.isNotEmpty) {
      await _box.write(AuthStorageKeys.lastPhone, user.phone);
    }
  }

  Future<void> saveProfile(Map<String, dynamic> profile) =>
      _box.write(AuthStorageKeys.profileJson, jsonEncode(profile));

  Future<void> markOnboardingSeen() =>
      _box.write(AuthStorageKeys.onboardingSeen, true);

  /// Saves [email] for the login form, or forgets it when empty.
  Future<void> setRememberedEmail(String email) => email.isEmpty
      ? _box.remove(AuthStorageKeys.rememberedEmail)
      : _box.write(AuthStorageKeys.rememberedEmail, email);

  Future<void> setLastPhone(String phone) =>
      _box.write(AuthStorageKeys.lastPhone, phone);

  /// Removes the session and cached profile. Onboarding flag, remembered
  /// email and last phone stay so the next login is quicker.
  Future<void> clear() async {
    await _box.remove(AuthStorageKeys.token);
    await _box.remove(AuthStorageKeys.userJson);
    await _box.remove(AuthStorageKeys.profileJson);
    await _box.remove(AuthStorageKeys.loginMethod);
    await _box.remove(AuthStorageKeys.loggedInAt);
  }
}
