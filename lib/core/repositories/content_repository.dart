import 'package:dio/dio.dart';

import '../api/api_endpoints.dart';
import '../api/api_exception.dart';

class InboxNotification {
  const InboxNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.timestamp,
    this.type = '',
  });

  final String id;
  final String title;
  final String message;
  final String timestamp;

  /// provider_on_way | booking_confirmed | new_message | rescheduled |
  /// completed | rate_experience | offer
  final String type;
}

class GroupedNotifications {
  const GroupedNotifications({
    this.today = const [],
    this.yesterday = const [],
  });

  final List<InboxNotification> today;
  final List<InboxNotification> yesterday;
}

class SupportContacts {
  const SupportContacts({this.phone = '', this.email = '', this.whatsapp = ''});

  final String phone;
  final String email;
  final String whatsapp;
}

class HelpCenter {
  const HelpCenter({
    this.faqs = const [],
    this.support = const SupportContacts(),
  });

  final List<({String question, String answer})> faqs;
  final SupportContacts support;
}

class PrivacyPolicy {
  const PrivacyPolicy({
    this.title = 'Privacy Policy',
    this.lastUpdated = '',
    this.version = '',
    this.content = '',
    this.contactEmail = '',
    this.sections = const [],
  });

  final String title;
  final String lastUpdated;
  final String version;
  final String content;
  final String contactEmail;

  /// Optional `sections: [{title, content}]`; empty when the server only
  /// sends one `content` string.
  final List<({String title, String content})> sections;
}

class AiChatResult {
  const AiChatResult({required this.reply, this.products = const []});

  final String reply;
  final List<Map<String, dynamic>> products;
}

/// Notifications, AI assistant, services, and kitchen endpoints from the
/// mobile API spec. Missing routes return empty data so the UI never
/// falls back to sample products.
class ContentRepository {
  ContentRepository(this._dio);

  final Dio _dio;

  Future<GroupedNotifications> fetchNotifications() async {
    try {
      final response = await _dio.get<dynamic>(ApiEndpoints.notifications);
      return _parseNotifications(response.data);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<List<({String question, String answer})>> fetchHelp() async {
    try {
      final response = await _dio.get<dynamic>(ApiEndpoints.help);
      final data = response.data;
      final raw = data is Map ? data['faqs'] ?? data['data'] : data;
      if (raw is! List) return const [];
      return raw
          .whereType<Map>()
          .map((item) {
            final map = Map<String, dynamic>.from(item);
            return (
              question: (map['question'] ?? '').toString(),
              answer: (map['answer'] ?? '').toString(),
            );
          })
          .where((item) => item.question.isNotEmpty)
          .toList();
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return const [];
      throw ApiException.fromDio(e);
    }
  }

  Future<HelpCenter> fetchHelpCenter() async {
    try {
      final response = await _dio.get<dynamic>(ApiEndpoints.help);
      final data = response.data;
      final raw = data is Map ? data['faqs'] ?? data['data'] : data;
      final faqs = raw is List
          ? raw
                .whereType<Map>()
                .map((item) {
                  return (
                    question: (item['question'] ?? '').toString(),
                    answer: (item['answer'] ?? '').toString(),
                  );
                })
                .where((item) => item.question.isNotEmpty)
                .toList()
          : <({String question, String answer})>[];
      final support = data is Map && data['support'] is Map
          ? data['support'] as Map
          : const {};
      return HelpCenter(
        faqs: faqs,
        support: SupportContacts(
          phone: (support['phone'] ?? '').toString(),
          email: (support['email'] ?? '').toString(),
          whatsapp: (support['whatsapp'] ?? '').toString(),
        ),
      );
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return const HelpCenter();
      throw ApiException.fromDio(e);
    }
  }

  Future<PrivacyPolicy> fetchPrivacy() async {
    try {
      final response = await _dio.get<dynamic>(ApiEndpoints.privacy);
      final data = response.data;
      if (data is! Map) return const PrivacyPolicy();
      final rawSections = data['sections'];
      final sections = rawSections is List
          ? rawSections
                .whereType<Map>()
                .map((item) {
                  return (
                    title: (item['title'] ?? '').toString(),
                    content: (item['content'] ?? item['body'] ?? '').toString(),
                  );
                })
                .where((item) => item.title.isNotEmpty)
                .toList()
          : <({String title, String content})>[];
      return PrivacyPolicy(
        title: (data['title'] ?? 'Privacy Policy').toString(),
        lastUpdated: (data['last_updated'] ?? '').toString(),
        version: (data['version'] ?? '').toString(),
        content: (data['content'] ?? '').toString(),
        contactEmail: (data['contact_email'] ?? '').toString(),
        sections: sections,
      );
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return const PrivacyPolicy();
      throw ApiException.fromDio(e);
    }
  }

  Future<Map<String, dynamic>> fetchAbout() async {
    try {
      final response = await _dio.get<dynamic>(ApiEndpoints.about);
      final data = response.data;
      if (data is Map<String, dynamic>) return data;
      if (data is Map) return Map<String, dynamic>.from(data);
      return const {};
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return const {};
      throw ApiException.fromDio(e);
    }
  }

  Future<int> fetchUnreadCount() async {
    try {
      final response = await _dio.get<dynamic>(
        ApiEndpoints.notificationsUnreadCount,
      );
      final data = response.data;
      if (data is Map) {
        final count = data['count'] ?? data['unread_count'] ?? data['unread'];
        if (count is int) return count;
        return int.tryParse(count?.toString() ?? '') ?? 0;
      }
      return 0;
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return 0;
      throw ApiException.fromDio(e);
    }
  }

  Future<void> markNotificationRead(String id) async {
    await _dio.post<void>(ApiEndpoints.notificationRead(id));
  }

  Future<void> markAllNotificationsRead() async {
    await _dio.post<void>(ApiEndpoints.notificationsReadAll);
  }

  Future<List<String>> fetchAiSuggestions() async {
    try {
      final response = await _dio.get<dynamic>(ApiEndpoints.aiSuggestions);
      final data = response.data;
      final raw = data is Map
          ? data['data'] ?? data['suggestions'] ?? data
          : data;
      if (raw is! List) return const [];
      return raw
          .map((item) {
            if (item is String) return item;
            if (item is Map) {
              return (item['text'] ?? item['title'] ?? '').toString();
            }
            return '';
          })
          .where((text) => text.trim().isNotEmpty)
          .toList();
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return const [];
      throw ApiException.fromDio(e);
    }
  }

  Future<AiChatResult> sendAiMessage(String message) async {
    try {
      final response = await _dio.post<dynamic>(
        ApiEndpoints.aiChat,
        data: {'message': message},
      );
      final data = response.data;
      if (data is! Map) {
        return const AiChatResult(reply: '');
      }
      final map = Map<String, dynamic>.from(data);
      final products = <Map<String, dynamic>>[];
      final rawProducts = map['products'];
      if (rawProducts is List) {
        for (final item in rawProducts) {
          if (item is Map) products.add(Map<String, dynamic>.from(item));
        }
      }
      return AiChatResult(
        reply: (map['reply'] ?? map['message'] ?? '').toString(),
        products: products,
      );
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        return const AiChatResult(reply: '');
      }
      throw ApiException.fromDio(e);
    }
  }

  GroupedNotifications _parseNotifications(dynamic data) {
    if (data is! Map) return const GroupedNotifications();
    final map = Map<String, dynamic>.from(data);
    return GroupedNotifications(
      today: _list(map['today']),
      yesterday: _list(map['yesterday']),
    );
  }

  List<InboxNotification> _list(dynamic raw) {
    if (raw is! List) return const [];
    final items = <InboxNotification>[];
    for (final item in raw) {
      if (item is! Map) continue;
      final map = Map<String, dynamic>.from(item);
      final title = (map['title'] ?? '').toString();
      if (title.isEmpty) continue;
      items.add(
        InboxNotification(
          id: (map['id'] ?? title).toString(),
          title: title,
          message: (map['message'] ?? map['body'] ?? '').toString(),
          timestamp: (map['time_ago'] ?? map['timestamp'] ?? map['time'] ?? '')
              .toString(),
          type: (map['type'] ?? '').toString(),
        ),
      );
    }
    return items;
  }
}
