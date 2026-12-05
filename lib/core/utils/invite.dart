import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../providers/location_user_providers.dart';
import '../widgets/app_toast.dart';
import 'auth_guard.dart';

/// "Invite Now": shares the user's referral code and link from
/// GET /api/user/referral (falls back to the store link from /api/about).
Future<void> shareInvite(BuildContext context, WidgetRef ref) async {
  if (!await ensureLoggedIn(context, ref)) return;
  var code = '';
  var link = '';
  var coins = 0;
  try {
    final r = await ref.read(referralProvider.future);
    code = r.code;
    link = r.shareLink;
    coins = r.rewardCoins;
  } catch (_) {}
  if (link.isEmpty) {
    try {
      final about = await ref.read(aboutProvider.future);
      link = '${about['android_store_url'] ?? ''}'.trim();
    } catch (_) {}
  }
  final text = StringBuffer(
    'Shop groceries, food and services on Ethalnethra!',
  );
  if (code.isNotEmpty) {
    text.write(' Use my code $code when you sign up');
    if (coins > 0) text.write(' and we both get $coins coins');
    text.write('.');
  }
  if (link.isNotEmpty) text.write('\n$link');
  try {
    await SharePlus.instance.share(
      ShareParams(text: text.toString(), subject: 'Join me on Ethalnethra'),
    );
  } catch (_) {
    if (context.mounted) showAppToast(context, 'Could not open share options');
  }
}
