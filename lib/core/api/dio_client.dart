import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../storage/auth_storage.dart';
import 'api_config.dart';

/// Called once the saved token is rejected (401) and the session was
/// cleared. Set in main.dart to show the "Session expired" popup.
VoidCallback? onSessionExpired;

/// Builds a shared [Dio] instance: base URL, JSON, auth header, terminal logging.
Dio createDio(AuthStorage authStorage) {
  final dio = Dio(
    BaseOptions(
      baseUrl: kApiBaseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
    ),
  );

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        final t = authStorage.token;
        if (t != null && t.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $t';
        }
        handler.next(options);
      },
      onError: (error, handler) async {
        // A 401 on a request that carried our token means the token was
        // revoked or expired: drop the session so the app shows logged out.
        final sentToken = error.requestOptions.headers['Authorization'] != null;
        if (error.response?.statusCode == 401 &&
            sentToken &&
            !error.requestOptions.path.startsWith('/api/auth/')) {
          await authStorage.clear();
          onSessionExpired?.call();
        }
        handler.next(error);
      },
    ),
  );

  if (kDebugMode) {
    dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        compact: false,
        maxWidth: 90,
      ),
    );
  }

  return dio;
}
