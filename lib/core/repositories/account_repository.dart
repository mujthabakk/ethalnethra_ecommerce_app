import 'package:dio/dio.dart';

import '../api/api_endpoints.dart';
import '../api/api_exception.dart';

/// Daily check-in state (GET/POST /api/rewards/check-in).
class CheckInState {
  const CheckInState({
    this.streak = 0,
    this.todayIndex = 0,
    this.checkedInToday = false,
    this.days = const [],
  });

  final int streak;
  final int todayIndex;
  final bool checkedInToday;
  final List<({int day, int coins, bool claimed})> days;
}

/// A bonus task (GET /api/rewards/tasks).
class RewardTask {
  const RewardTask({
    required this.key,
    required this.title,
    this.description = '',
    this.coins = 0,
    this.icon = '',
    this.status = 'available',
  });

  final String key;
  final String title;
  final String description;
  final int coins;
  final String icon;

  /// available | claimable | claimed
  final String status;
}

class AdsProgress {
  const AdsProgress({
    this.watched = 0,
    this.limit = 9,
    this.coinsPerAd = 10,
    this.adNetwork = '',
    this.androidAdUnitId = '',
    this.iosAdUnitId = '',
  });

  final int watched;
  final int limit;
  final int coinsPerAd;

  /// `admob` + rewarded unit ids from server config.
  final String adNetwork;
  final String androidAdUnitId;
  final String iosAdUnitId;
}

class Referral {
  const Referral({
    this.code = '',
    this.shareLink = '',
    this.rewardCoins = 0,
    this.referredCount = 0,
  });

  final String code;
  final String shareLink;
  final int rewardCoins;
  final int referredCount;
}

class HelpTopic {
  const HelpTopic({
    required this.key,
    required this.title,
    this.subtitle = '',
    this.icon = '',
  });

  final String key;
  final String title;
  final String subtitle;
  final String icon;
}

/// Result of a coin-awarding POST (check-in, task claim, ad watched).
class RewardResult {
  const RewardResult({
    this.coinsAwarded = 0,
    this.balance,
    this.alreadyClaimed = false,
    this.message = '',
  });

  final int coinsAwarded;
  final int? balance;
  final bool alreadyClaimed;
  final String message;
}

/// Rewards, referral, avatar, help topics (28 Nov backend release).
class AccountRepository {
  AccountRepository(this._dio);

  final Dio _dio;

  Future<CheckInState> fetchCheckIn() async =>
      _checkIn(await _get(ApiEndpoints.rewardsCheckIn));

  Future<RewardResult> checkIn() async =>
      _result(await _post(ApiEndpoints.rewardsCheckIn));

  Future<List<RewardTask>> fetchTasks() async {
    final data = await _get(ApiEndpoints.rewardsTasks);
    final raw = data is Map ? data['tasks'] ?? data['data'] : data;
    return _maps(raw)
        .map((t) {
          return RewardTask(
            key: _s(t['key']),
            title: _s(t['title']),
            description: _s(t['description'] ?? t['subtitle']),
            coins: _i(t['coins']),
            icon: _s(t['icon']),
            status: _s(t['status']).isEmpty ? 'available' : _s(t['status']),
          );
        })
        .where((t) => t.key.isNotEmpty)
        .toList();
  }

  Future<RewardResult> claimTask(String key) async =>
      _result(await _post(ApiEndpoints.rewardsTaskClaim(key)));

  Future<AdsProgress> fetchAds() async {
    final data = await _get(ApiEndpoints.rewardsAds);
    if (data is! Map) return const AdsProgress();
    return AdsProgress(
      watched: _i(data['watched']),
      limit: _i(data['limit']) == 0 ? 9 : _i(data['limit']),
      coinsPerAd: _i(data['coins_per_ad']) == 0 ? 10 : _i(data['coins_per_ad']),
      adNetwork: _s(data['ad_network']),
      androidAdUnitId: _s(data['android_ad_unit_id']),
      iosAdUnitId: _s(data['ios_ad_unit_id']),
    );
  }

  Future<RewardResult> watchAd(int slot) async =>
      _result(await _post(ApiEndpoints.rewardsAdWatched(slot)));

  Future<Referral> fetchReferral() async {
    final data = await _get(ApiEndpoints.userReferral);
    if (data is! Map) return const Referral();
    return Referral(
      code: _s(data['code']),
      shareLink: _s(data['share_link']),
      rewardCoins: _i(data['reward_coins']),
      referredCount: _i(data['referred_count']),
    );
  }

  /// POST /api/user/avatar (multipart `avatar`). Returns the new URL.
  Future<String> uploadAvatar(String filePath) async {
    final form = FormData.fromMap({
      'avatar': await MultipartFile.fromFile(filePath),
    });
    final data = await _post(ApiEndpoints.userAvatar, data: form);
    return data is Map ? _s(data['avatar_url']) : '';
  }

  /// avatar_url from GET /api/user/details (not in the freezed model).
  Future<String> fetchAvatarUrl() async {
    final data = await _get(ApiEndpoints.userDetails);
    if (data is! Map) return '';
    final user = data['user'] ?? data['data'] ?? data;
    return user is Map ? _s(user['avatar_url']) : '';
  }

  Future<List<HelpTopic>> fetchHelpTopics() async {
    final data = await _get(ApiEndpoints.helpTopics);
    final raw = data is Map ? data['topics'] ?? data['data'] : data;
    return _maps(raw)
        .map((t) {
          return HelpTopic(
            key: _s(t['key']),
            title: _s(t['title']),
            subtitle: _s(t['subtitle']),
            icon: _s(t['icon']),
          );
        })
        .where((t) => t.title.isNotEmpty)
        .toList();
  }

  // ── helpers ──

  CheckInState _checkIn(dynamic data) {
    if (data is! Map) return const CheckInState();
    final days = _maps(data['days'])
        .map(
          (d) => (
            day: _i(d['day']),
            coins: _i(d['coins']),
            claimed: d['claimed'] == true,
          ),
        )
        .toList();
    return CheckInState(
      streak: _i(data['streak']),
      todayIndex: _i(data['today_index']),
      checkedInToday: data['checked_in_today'] == true,
      days: days,
    );
  }

  RewardResult _result(dynamic data) {
    if (data is! Map) return const RewardResult();
    return RewardResult(
      coinsAwarded: _i(data['coins_awarded']),
      balance: data['reward_coins'] == null ? null : _i(data['reward_coins']),
      alreadyClaimed:
          data['already_claimed'] == true || data['already_checked_in'] == true,
      message: _s(data['message']),
    );
  }

  Future<dynamic> _get(String path) async {
    try {
      final response = await _dio.get<dynamic>(path);
      return response.data;
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return null;
      throw ApiException.fromDio(e);
    }
  }

  Future<dynamic> _post(String path, {Object? data}) async {
    try {
      final response = await _dio.post<dynamic>(path, data: data);
      return response.data;
    } on DioException catch (e) {
      final body = e.response?.data;
      if (body is Map && _s(body['message']).isNotEmpty) {
        throw ApiException(
          _s(body['message']),
          statusCode: e.response?.statusCode,
        );
      }
      throw ApiException.fromDio(e);
    }
  }

  List<Map<String, dynamic>> _maps(dynamic raw) {
    if (raw is! List) return const [];
    return raw
        .whereType<Map>()
        .map((e) => Map<String, dynamic>.from(e))
        .toList();
  }

  String _s(dynamic v) => v == null ? '' : v.toString();

  int _i(dynamic v) {
    if (v is int) return v;
    if (v is num) return v.round();
    return int.tryParse(v?.toString() ?? '') ?? 0;
  }
}
