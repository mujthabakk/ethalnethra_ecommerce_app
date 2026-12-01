import 'dart:async';
import 'dart:io' show Platform;

import 'package:google_mobile_ads/google_mobile_ads.dart';

bool _initialized = false;

/// Loads and shows one AdMob rewarded ad. Completes `true` only when the
/// user earned the reward (watched to the end); `false` if it failed to
/// load, was closed early, or the platform has no unit id.
Future<bool> showRewardedAd({
  required String androidUnitId,
  required String iosUnitId,
}) async {
  final unitId = Platform.isIOS ? iosUnitId : androidUnitId;
  if (unitId.isEmpty) return false;
  if (!_initialized) {
    await MobileAds.instance.initialize();
    _initialized = true;
  }

  final loaded = Completer<RewardedAd?>();
  await RewardedAd.load(
    adUnitId: unitId,
    request: const AdRequest(),
    rewardedAdLoadCallback: RewardedAdLoadCallback(
      onAdLoaded: loaded.complete,
      onAdFailedToLoad: (_) => loaded.complete(null),
    ),
  );
  final ad = await loaded.future;
  if (ad == null) return false;

  final done = Completer<bool>();
  var earned = false;
  ad.fullScreenContentCallback = FullScreenContentCallback(
    onAdDismissedFullScreenContent: (a) {
      a.dispose();
      if (!done.isCompleted) done.complete(earned);
    },
    onAdFailedToShowFullScreenContent: (a, _) {
      a.dispose();
      if (!done.isCompleted) done.complete(false);
    },
  );
  await ad.show(onUserEarnedReward: (_, __) => earned = true);
  return done.future;
}
