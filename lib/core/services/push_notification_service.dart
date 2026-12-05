import 'dart:async';
import 'dart:convert';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart' show Color;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../api/dio_client.dart';
import '../repositories/user_profile_repository.dart';
import '../routes/app_router.dart';
import '../storage/auth_storage.dart';

/// Background / terminated-app messages. Must be a top-level function.
/// A message with a `notification` block is shown by the OS itself; nothing
/// else to do here.
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  try {
    await Firebase.initializeApp();
  } catch (_) {}
}

/// Push notifications through Firebase Cloud Messaging (FCM).
///
/// * Asks for notification permission (Android 13+, iOS).
/// * Sends the device token to `POST /api/user/fcm-token` whenever the user
///   is logged in, after login, and when Firebase rotates the token.
/// * Shows a heads-up notification while the app is open (FCM only shows
///   them automatically when the app is in the background).
/// * Tapping a notification opens `data.route` (e.g. `/v2-notifications`)
///   or, by default, the Notifications screen.
///
/// Needs `android/app/google-services.json` and
/// `ios/Runner/GoogleService-Info.plist` from the Firebase console. Without
/// them [init] logs a message and push stays off; the app still runs.
class PushNotificationService {
  PushNotificationService._();
  static final instance = PushNotificationService._();

  static const _channel = AndroidNotificationChannel(
    'ethalnethra_default',
    'General notifications',
    description: 'Order updates, offers and account alerts',
    importance: Importance.high,
  );

  final _local = FlutterLocalNotificationsPlugin();

  bool _ready = false;
  String? _lastSentToken;

  bool get isReady => _ready;

  Future<void> init() async {
    if (kIsWeb || _ready) return;
    try {
      await Firebase.initializeApp();
    } catch (e) {
      debugPrint(
        'Push disabled: Firebase is not configured (add google-services.json '
        '/ GoogleService-Info.plist). $e',
      );
      return;
    }
    _ready = true;

    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
    final messaging = FirebaseMessaging.instance;

    await _initLocalNotifications();

    // iOS: let the OS show banners even while the app is open.
    await messaging.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    await messaging.requestPermission(alert: true, badge: true, sound: true);

    FirebaseMessaging.onMessage.listen(_showForeground);
    FirebaseMessaging.onMessageOpenedApp.listen((m) => _openData(m.data));
    messaging.onTokenRefresh.listen((t) => _sendToken(t, force: true));

    // App launched by tapping a notification while it was closed.
    final initial = await messaging.getInitialMessage();
    if (initial != null) {
      // Wait for the first frame so the router is mounted.
      Future.delayed(
        const Duration(milliseconds: 800),
        () => _openData(initial.data),
      );
    }

    unawaited(syncToken());
  }

  Future<void> _initLocalNotifications() async {
    await _local.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@drawable/ic_notification'),
        iOS: DarwinInitializationSettings(
          // Permission is requested through FirebaseMessaging instead.
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
      onDidReceiveNotificationResponse: (response) {
        final payload = response.payload;
        if (payload == null || payload.isEmpty) return _openData(const {});
        try {
          _openData(jsonDecode(payload) as Map<String, dynamic>);
        } catch (_) {
          _openData(const {});
        }
      },
    );
    final android = _local
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    await android?.createNotificationChannel(_channel);
    await android?.requestNotificationsPermission();
  }

  /// Foreground message → local heads-up notification (Android). iOS shows
  /// it itself thanks to the presentation options above.
  void _showForeground(RemoteMessage message) {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    final n = message.notification;
    final title = n?.title ?? message.data['title']?.toString();
    final body = n?.body ?? message.data['body']?.toString();
    if (title == null && body == null) return;
    _local.show(
      id: message.hashCode & 0x7fffffff,
      title: title,
      body: body,
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          _channel.id,
          _channel.name,
          channelDescription: _channel.description,
          importance: Importance.high,
          priority: Priority.high,
          icon: '@drawable/ic_notification',
          color: const Color(0xFF0E5A03),
        ),
      ),
      payload: jsonEncode(message.data),
    );
  }

  /// Opens the screen a tapped notification points to:
  /// * `route` / `screen` (an app path such as `/v2-orders`), else
  /// * `route: offers` → Notifications (offers list), else
  /// * `order_id` (route `order_tracking` / `order_detail`) → order
  ///   tracking: Kitchen when `order_type` (or section/module/type) says
  ///   kitchen/food, else Mart, else
  /// * the Notifications screen for the section (services types go to the
  ///   Services notifications page).
  void _openData(Map<String, dynamic> data) {
    String v(String k) => (data[k] ?? '').toString().trim();
    final route = v('route').isNotEmpty ? v('route') : v('screen');
    final orderId = v('order_id').isNotEmpty ? v('order_id') : v('orderId');
    // Server payload (v3 docs): route = order_tracking | order_detail |
    // offers, order_type = mart | kitchen, plus order_id / promo_code.
    final kind =
        '${v('order_type')} ${v('section')} ${v('module')} ${v('type')}'
            .toLowerCase();
    final isKitchen = kind.contains('kitchen') || kind.contains('food');
    const serviceTypes = [
      'provider_on_way',
      'booking_confirmed',
      'rescheduled',
      'completed',
      'rate_experience',
    ];
    try {
      if (route.startsWith('/')) {
        AppRouter.router.push(route);
      } else if (route == 'offers' || kind.contains('offer')) {
        // No separate offers page: offers are listed in Notifications.
        AppRouter.router.push(AppRouter.v2Notifications);
      } else if (orderId.isNotEmpty) {
        // order_tracking and order_detail: the tracking screen is also the
        // order detail page (items, bill, status).
        AppRouter.router.push(
          isKitchen
              ? AppRouter.kistcherOrderTracking
              : AppRouter.v2OrderTracking,
          extra: orderId,
        );
      } else if (isKitchen) {
        AppRouter.router.push(AppRouter.kistcherNotifications);
      } else if (kind.contains('service') || serviceTypes.any(kind.contains)) {
        AppRouter.router.push(AppRouter.serviceNotifications);
      } else {
        AppRouter.router.push(AppRouter.v2Notifications);
      }
    } catch (e) {
      debugPrint('Push: cannot open notification target: $e');
    }
  }

  /// Sends the current FCM token to the backend if the user is logged in.
  /// Call after login and on app start.
  Future<void> syncToken() async {
    if (!_ready) return;
    try {
      final token = await FirebaseMessaging.instance.getToken();
      // Debug builds: copy this into Firebase console → Messaging →
      // "Send test message" to test pushes on this phone.
      if (kDebugMode) debugPrint('Push: FCM token = $token');
      if (token != null) await _sendToken(token);
    } catch (e) {
      debugPrint('Push: could not get FCM token: $e');
    }
  }

  Future<void> _sendToken(String token, {bool force = false}) async {
    final storage = AuthStorage();
    if (!storage.isLoggedIn) return;
    if (!force && token == _lastSentToken) return;
    try {
      await UserProfileRepository(createDio(storage)).saveFcmToken(token);
      _lastSentToken = token;
      debugPrint('Push: FCM token saved on server');
    } catch (e) {
      debugPrint('Push: saving FCM token failed: $e');
    }
  }

  /// On logout: drop the token so the next account on this phone gets a
  /// fresh one and the old account stops receiving its pushes here.
  Future<void> clearToken() async {
    _lastSentToken = null;
    if (!_ready) return;
    try {
      await FirebaseMessaging.instance.deleteToken();
    } catch (_) {}
  }
}
