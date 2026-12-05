import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../core/models/user/user_details_models.dart';
import '../../../../core/providers/auth_providers.dart';
import '../../../../core/providers/location_user_providers.dart';
import '../../../../core/providers/marketplace_providers.dart';
import '../../../../core/repositories/account_repository.dart';
import '../../../../core/repositories/content_repository.dart';
import '../../../../core/repositories/marketplace_repository.dart';
import '../../../../core/routes/app_router.dart';
import '../service_assets.dart';
import '../../../../core/utils/notification_icons.dart';
import '../../../../core/widgets/filter_sheet.dart';
import '../service_widgets.dart';
import 'account_widgets.dart';
import '../../../../core/ads/rewarded_ads.dart';

bool _loggedIn(WidgetRef ref) {
  final token = ref.read(authStorageProvider).token;
  return token != null && token.isNotEmpty;
}

// ─────────────────────────── My Bookings ───────────────────────────

enum _Status { upcoming, inProgress, cancelled, completed, payment }

_Status _statusOf(String raw) {
  final s = raw.toLowerCase();
  if (s.contains('cancel') || s.contains('reject') || s.contains('fail')) {
    return _Status.cancelled;
  }
  if (s.contains('complete') || s.contains('done') || s.contains('closed')) {
    return _Status.completed;
  }
  if (s.contains('payment')) return _Status.payment;
  if (s.contains('progress') ||
      s.contains('ongoing') ||
      s.contains('way') ||
      s.contains('started')) {
    return _Status.inProgress;
  }
  return _Status.upcoming;
}

({String label, Color fg, Color bg}) _statusStyle(_Status s) => switch (s) {
  _Status.upcoming => (
    label: 'Upcoming',
    fg: AccountColors.blue,
    bg: AccountColors.chip,
  ),
  _Status.inProgress => (
    label: 'In Progress',
    fg: const Color(0xFFF57C00),
    bg: const Color(0xFFF6DCC5),
  ),
  _Status.cancelled => (
    label: 'Cancelled',
    fg: const Color(0xFFD32F2F),
    bg: const Color(0xFFF2C9C9),
  ),
  _Status.completed => (
    label: 'Completed',
    fg: const Color(0xFF2E7D32),
    bg: const Color(0xFFD3EDD0),
  ),
  _Status.payment => (
    label: 'Payment pending',
    fg: const Color(0xFFF57C00),
    bg: const Color(0xFFF6DCC5),
  ),
};

/// Local photo for a booking when the API sends no image.
String? _bookingImage(String text) {
  final t = text.toLowerCase();
  if (t.contains('paint')) return ServiceAssets.paintingTile;
  if (t.contains('laundry') || t.contains('wash')) return ServiceAssets.laundry;
  if (t.contains('taxi') || t.contains('auto') || t.contains('drive')) {
    return ServiceAssets.autoTaxi;
  }
  if (t.contains('clean') || t.contains('keep') || t.contains('plumb')) {
    return ServiceAssets.houseKeeping;
  }
  if (t.contains('pharm')) return ServiceAssets.pharmacy;
  if (t.contains('gold')) return ServiceAssets.goldLoan;
  if (t.contains('finance')) return ServiceAssets.finance;
  if (t.contains('estate') || t.contains('property')) {
    return ServiceAssets.realEstate;
  }
  return null;
}

class ServiceMyBookingsScreen extends ConsumerWidget {
  const ServiceMyBookingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!_loggedIn(ref)) {
      return AccountScaffold(
        title: 'My Bookings',
        body: AccountError(error: '401', onRetry: () {}),
      );
    }
    final bookings = ref.watch(serviceBookingsProvider);
    final support = ref.watch(helpCenterProvider).valueOrNull?.support;

    return AccountScaffold(
      title: 'My Bookings',
      body: bookings.when(
        loading: () => const AccountLoading(),
        error: (e, _) => AccountError(
          error: e,
          onRetry: () => ref.invalidate(serviceBookingsProvider),
        ),
        data: (items) => RefreshIndicator(
          color: AccountColors.blue,
          onRefresh: () async => ref.invalidate(serviceBookingsProvider),
          child: items.isEmpty
              ? ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: [
                    const SizedBox(height: 120),
                    const AccountEmpty(
                      text: 'No bookings yet.\nBook a service to see it here.',
                      icon: Icons.event_busy_outlined,
                    ),
                    Center(
                      child: TextButton(
                        onPressed: () => context.go(AppRouter.serviceHome),
                        child: Text(
                          'Browse services',
                          style: servicePoppins(color: AccountColors.blue),
                        ),
                      ),
                    ),
                  ],
                )
              : ListView.separated(
                  physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics(),
                  ),
                  padding: EdgeInsets.fromLTRB(
                    22,
                    6,
                    22,
                    24 + MediaQuery.paddingOf(context).bottom,
                  ),
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 16),
                  itemBuilder: (_, i) => GestureDetector(
                    onTap: () => _showBookingDetail(context, items[i]),
                    child: _BookingCard(
                      booking: items[i],
                      onContact: () => callNumber(
                        context,
                        items[i].phone.isNotEmpty
                            ? items[i].phone
                            : support?.phone ?? '',
                      ),
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}

/// Booking detail sheet — GET /api/services/bookings/{id}.
void _showBookingDetail(BuildContext context, ServiceBooking summary) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.white,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
    ),
    builder: (_) => Consumer(
      builder: (context, ref, _) {
        final async = ref.watch(serviceBookingDetailProvider(summary.id));
        final detail = async.valueOrNull;
        final b = detail?.booking ?? summary;
        final style = _statusStyle(_statusOf(b.status));
        Widget row(String label, String value) => value.isEmpty
            ? const SizedBox.shrink()
            : Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 110,
                      child: Text(
                        label,
                        style: servicePoppins(
                          size: 12.5,
                          color: AccountColors.grey,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(value, style: servicePoppins(size: 13)),
                    ),
                  ],
                ),
              );
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 18, 22, 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Booking #${b.id}',
                        style: servicePoppins(
                          size: 17,
                          weight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Text(
                      style.label,
                      style: servicePoppins(size: 12.5, color: style.fg),
                    ),
                  ],
                ),
                if (async.isLoading)
                  const Padding(
                    padding: EdgeInsets.only(top: 10),
                    child: LinearProgressIndicator(minHeight: 2),
                  ),
                const SizedBox(height: 12),
                row('Provider', b.providerName),
                row('Date', formatDay(b.date)),
                row('Time', b.timeSlot),
                row('Address', b.addressLine),
                row('Payment', detail?.paymentStatus ?? ''),
                row('Amount', b.amount > 0 ? '₹ ${b.amount}' : ''),
                if ((detail?.issues ?? const []).isNotEmpty) ...[
                  const Divider(height: 22),
                  for (final issue in detail!.issues)
                    row(issue.title, issue.price > 0 ? '₹ ${issue.price}' : ''),
                ],
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 44,
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: AccountColors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(22),
                      ),
                    ),
                    onPressed: () => callNumber(
                      context,
                      b.phone.isNotEmpty
                          ? b.phone
                          : ref
                                    .read(helpCenterProvider)
                                    .valueOrNull
                                    ?.support
                                    .phone ??
                                '',
                    ),
                    icon: const Icon(Icons.call, size: 18),
                    label: Text(
                      'Contact Us',
                      style: servicePoppins(size: 14, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}

class _BookingCard extends StatelessWidget {
  const _BookingCard({required this.booking, required this.onContact});

  final ServiceBooking booking;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final b = booking;
    final title = b.serviceName.isNotEmpty ? b.serviceName : b.providerName;
    final subtitle = b.subtitle.isNotEmpty
        ? b.subtitle
        : (b.serviceName.isNotEmpty ? b.providerName : '');
    final style = _statusStyle(_statusOf(b.status));
    final time = b.timeSlot.split('-').first.trim();
    final when = [formatDay(b.date), if (time.isNotEmpty) time].join(' · ');
    final local = _bookingImage('$title $subtitle');
    final small = servicePoppins(size: 10);

    Widget image;
    if (b.imageUrl.startsWith('http')) {
      image = Image.network(
        b.imageUrl,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _placeholder(local),
      );
    } else {
      image = _placeholder(local);
    }

    return Container(
      padding: const EdgeInsets.fromLTRB(10, 10, 12, 10),
      decoration: BoxDecoration(
        color: AccountColors.cardGrey,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: SizedBox(width: 84, height: 82, child: image),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            title.isEmpty ? 'Service booking' : title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: servicePoppins(
                              size: 12.5,
                              weight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Text(
                          '#${b.id}',
                          style: servicePoppins(
                            size: 11,
                            weight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    if (subtitle.isNotEmpty) ...[
                      const SizedBox(height: 3),
                      Text(
                        subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: servicePoppins(
                          size: 10.5,
                          color: AccountColors.grey,
                        ),
                      ),
                    ],
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.calendar_month_outlined, size: 13),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            when,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: small,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined, size: 13),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            b.addressLine.isEmpty
                                ? 'Your Residence'
                                : b.addressLine,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: small,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: style.bg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: style.fg,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      style.label,
                      style: servicePoppins(size: 11.5, color: style.fg),
                    ),
                  ],
                ),
              ),
              if (b.amount > 0) ...[
                const SizedBox(width: 10),
                Text(
                  '₹ ${b.amount}',
                  style: servicePoppins(size: 12, weight: FontWeight.w500),
                ),
              ],
              const Spacer(),
              GestureDetector(
                onTap: onContact,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AccountColors.blue,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.call, size: 14, color: Colors.white),
                      const SizedBox(width: 4),
                      Text(
                        'Contact Us',
                        style: servicePoppins(size: 12, color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _placeholder(String? asset) {
    if (asset != null) {
      return Image.asset(asset, fit: BoxFit.cover);
    }
    return ColoredBox(
      color: AccountColors.chip,
      child: Icon(
        Icons.home_repair_service_outlined,
        color: AccountColors.blue,
      ),
    );
  }
}

// ───────────────────────────── Rewards ─────────────────────────────

class ServiceRewardsScreen extends ConsumerWidget {
  const ServiceRewardsScreen({super.key});

  static const _fallbackDays = [10, 15, 20, 25, 30, 40, 50];

  Future<void> _watchAd(
    BuildContext context,
    WidgetRef ref,
    AdsProgress ads,
  ) async {
    if (ads.watched >= ads.limit) {
      showAccountSnack(context, 'Daily ad limit reached');
      return;
    }
    showAccountSnack(context, 'Loading ad…');
    final earned = await showRewardedAd(
      androidUnitId: ads.androidAdUnitId,
      iosUnitId: ads.iosAdUnitId,
    );
    if (!context.mounted) return;
    if (!earned) {
      showAccountSnack(context, 'Ad not completed. No coins added.');
      return;
    }
    await _award(
      context,
      ref,
      () => ref.read(accountRepositoryProvider).watchAd(ads.watched + 1),
    );
  }

  /// Runs a coin-awarding call, shows the server message, refreshes.
  Future<void> _award(
    BuildContext context,
    WidgetRef ref,
    Future<RewardResult> Function() call,
  ) async {
    try {
      final r = await call();
      if (!context.mounted) return;
      showAccountSnack(
        context,
        r.message.isNotEmpty
            ? r.message
            : r.alreadyClaimed
            ? 'Already claimed'
            : '+${r.coinsAwarded} coins added',
      );
    } catch (e) {
      if (context.mounted) showAccountSnack(context, e.toString());
    }
    ref
      ..invalidate(rewardWalletProvider)
      ..invalidate(checkInProvider)
      ..invalidate(rewardTasksProvider)
      ..invalidate(adsProgressProvider);
  }

  IconData _taskIcon(String key) => switch (key) {
    'enable_push' => Icons.notifications,
    'rate_order' => Icons.star,
    'refer_friend' => Icons.person_add_alt_1,
    'complete_profile' => Icons.manage_accounts,
    _ => Icons.card_giftcard,
  };

  /// "Go" action for a task that is not claimable yet.
  void _goTask(
    BuildContext context,
    WidgetRef ref,
    String key,
    Referral? ref_,
  ) {
    switch (key) {
      case 'enable_push':
        openAppSettings();
      case 'rate_order':
        context.push(AppRouter.v2OrderTracking);
      case 'refer_friend':
        shareReferral(context, ref_);
      case 'complete_profile':
        context.push(AppRouter.serviceEditProfile);
    }
  }

  String _comma(int v) {
    final s = v.toString();
    final b = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) b.write(',');
      b.write(s[i]);
    }
    return b.toString();
  }

  int _coins(Map<String, dynamic> wallet, UserDetails? user) {
    final raw = wallet['reward_coins'] ?? wallet['balance'] ?? wallet['coins'];
    final v = raw is num ? raw.toInt() : int.tryParse('${raw ?? ''}');
    return v ?? user?.rewardCoins ?? 0;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!_loggedIn(ref)) {
      return AccountScaffold(
        title: 'Rewards',
        body: AccountError(error: '401', onRetry: () {}),
      );
    }
    final wallet = ref.watch(rewardWalletProvider);
    final user = ref.watch(userDetailsProvider).valueOrNull;
    final checkIn = ref.watch(checkInProvider).valueOrNull;
    final tasks = ref.watch(rewardTasksProvider).valueOrNull;
    final ads =
        ref.watch(adsProgressProvider).valueOrNull ?? const AdsProgress();
    final referral = ref.watch(referralProvider).valueOrNull;
    final todayIndex = checkIn?.todayIndex ?? (DateTime.now().weekday - 1) % 7;
    final days = (checkIn?.days.isNotEmpty ?? false)
        ? checkIn!.days
        : [
            for (var i = 0; i < 7; i++)
              (day: i + 1, coins: _fallbackDays[i], claimed: i < todayIndex),
          ];

    return AccountScaffold(
      title: 'Rewards',
      body: wallet.when(
        loading: () => const AccountLoading(),
        error: (e, _) => AccountError(
          error: e,
          onRetry: () => ref.invalidate(rewardWalletProvider),
        ),
        data: (map) {
          final coins = _coins(map, user);
          final tx = map['transactions'] is List
              ? (map['transactions'] as List).whereType<Map>().toList()
              : const <Map>[];

          return RefreshIndicator(
            color: AccountColors.blue,
            onRefresh: () async => ref
              ..invalidate(rewardWalletProvider)
              ..invalidate(checkInProvider)
              ..invalidate(rewardTasksProvider)
              ..invalidate(adsProgressProvider),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              padding: EdgeInsets.fromLTRB(
                20,
                8,
                20,
                28 + MediaQuery.paddingOf(context).bottom,
              ),
              children: [
                _BalanceCard(
                  balance: _comma(coins),
                  onRedeem: () => context.go(AppRouter.serviceHome),
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Daily Check - In',
                        style: servicePoppins(size: 14.5),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AccountColors.blue,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.local_fire_department,
                            size: 14,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${checkIn?.streak ?? 0} day streak',
                            style: servicePoppins(
                              size: 11.5,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 58,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: days.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 9),
                    itemBuilder: (_, i) => _DayTile(
                      label: i == todayIndex ? 'Today' : 'Day ${days[i].day}',
                      coins: days[i].coins,
                      state: days[i].claimed
                          ? _DayState.past
                          : i == todayIndex
                          ? _DayState.today
                          : _DayState.future,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  height: 32,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    onPressed: checkIn?.checkedInToday == true
                        ? null
                        : () => _award(
                            context,
                            ref,
                            ref.read(accountRepositoryProvider).checkIn,
                          ),
                    child: Text(
                      checkIn?.checkedInToday == true
                          ? 'Checked in today'
                          : 'Check In',
                      style: servicePoppins(size: 13.5, color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(height: 26),
                Text('Earn Rewards', style: servicePoppins(size: 14.5)),
                const SizedBox(height: 6),
                if (tasks == null)
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                for (final t in tasks ?? const <RewardTask>[])
                  _EarnRow(
                    icon: _taskIcon(t.key),
                    title: t.title,
                    subtitle: t.description,
                    coins: t.coins,
                    action: switch (t.status) {
                      'claimed' => 'Done',
                      'claimable' => 'Claim',
                      _ => 'Go',
                    },
                    onTap: switch (t.status) {
                      'claimed' => () => showAccountSnack(
                        context,
                        'Already claimed',
                      ),
                      'claimable' => () => _award(
                        context,
                        ref,
                        () => ref
                            .read(accountRepositoryProvider)
                            .claimTask(t.key),
                      ),
                      _ => () => _goTask(context, ref, t.key, referral),
                    },
                  ),
                _EarnRow(
                  icon: Icons.play_arrow_rounded,
                  title: 'Watch Ads (${ads.watched}/${ads.limit})',
                  subtitle: 'watch more, get more rewards',
                  action: 'Watch',
                  // Show an AdMob rewarded ad; POST /ads/{n}/watched only
                  // after the user earned the reward.
                  onTap: () => _watchAd(context, ref, ads),
                  divider: false,
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 56,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: ads.limit,
                    separatorBuilder: (_, __) => const SizedBox(width: 13),
                    itemBuilder: (_, i) => _DayTile(
                      label: 'Ad ${(i + 1).toString().padLeft(2, '0')}',
                      coins: ads.coinsPerAd,
                      state: i < ads.watched
                          ? _DayState.past
                          : _DayState.future,
                      width: 44,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                ClipRRect(
                  borderRadius: BorderRadius.circular(3),
                  child: LinearProgressIndicator(
                    value: ads.limit == 0 ? 0 : ads.watched / ads.limit,
                    minHeight: 5,
                    backgroundColor: AccountColors.chip,
                    valueColor: AlwaysStoppedAnimation(AccountColors.blue),
                  ),
                ),
                const SizedBox(height: 28),
                _RedeemBanner(
                  // Back to the section the user came from.
                  onTap: () => context.go(switch (AccountColors.section) {
                    'mart' => AppRouter.v2Home,
                    'kitchen' => AppRouter.kistcherHome,
                    _ => AppRouter.serviceHome,
                  }),
                ),
                if (tx.isNotEmpty) ...[
                  const SizedBox(height: 26),
                  Text('Recent activity', style: servicePoppins(size: 14.5)),
                  const SizedBox(height: 6),
                  for (final t in tx)
                    Material(
                      type: MaterialType.transparency,
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        dense: true,
                        title: Text(
                          '${t['remarks'] ?? t['title'] ?? 'Reward'}',
                          style: servicePoppins(size: 13),
                        ),
                        subtitle: Text(
                          formatDay('${t['date'] ?? t['created_at'] ?? ''}'),
                          style: servicePoppins(
                            size: 11,
                            color: AccountColors.grey,
                          ),
                        ),
                        trailing: Text(
                          '${t['coins'] ?? t['amount'] ?? ''}',
                          style: servicePoppins(
                            size: 13,
                            weight: FontWeight.w500,
                            color: AccountColors.blue,
                          ),
                        ),
                      ),
                    ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}

class _BalanceCard extends StatelessWidget {
  const _BalanceCard({required this.balance, required this.onRedeem});

  final String balance;
  final VoidCallback onRedeem;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 92,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AccountColors.blue),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(5),
        child: CustomPaint(
          painter: _WavePainter(),
          child: Stack(
            children: [
              const Positioned(
                right: 14,
                top: 6,
                bottom: 6,
                child: Center(
                  child: Text('💰', style: TextStyle(fontSize: 56)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 0, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('My Balance', style: servicePoppins(size: 12)),
                    Text(
                      balance,
                      style: servicePoppins(
                        size: 28,
                        weight: FontWeight.w600,
                        height: 1.1,
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: onRedeem,
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(8, 2, 2, 2),
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Redeem Now',
                              style: servicePoppins(
                                size: 8,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Container(
                              width: 14,
                              height: 14,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.arrow_forward, size: 10),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Light-blue marbled background for the balance card.
class _WavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = AccountColors.chip);
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.75)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.2;
    for (var row = -1; row < 9; row++) {
      final path = Path();
      final y0 = row * 13.0;
      path.moveTo(0, y0);
      for (double x = 0; x <= size.width; x += 6) {
        final y =
            y0 + math.sin(x / 22 + row) * 5 + math.cos(x / 41 + row * 0.7) * 4;
        path.lineTo(x, y);
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

enum _DayState { past, today, future }

class _DayTile extends StatelessWidget {
  const _DayTile({
    required this.label,
    required this.coins,
    required this.state,
    this.width = 42,
  });

  final String label;
  final int coins;
  final _DayState state;
  final double width;

  @override
  Widget build(BuildContext context) {
    final today = state == _DayState.today;
    final past = state == _DayState.past;
    return Container(
      width: width,
      decoration: BoxDecoration(
        color: today
            ? AccountColors.blue
            : past
            ? AccountColors.light
            : const Color(0xFFEDEDED),
        borderRadius: BorderRadius.circular(4),
      ),
      padding: const EdgeInsets.all(2),
      child: Column(
        children: [
          const SizedBox(height: 3),
          Text(
            label,
            style: servicePoppins(
              size: 7,
              color: today
                  ? Colors.white
                  : past
                  ? Colors.white
                  : AccountColors.grey,
            ),
          ),
          const SizedBox(height: 3),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: today ? Colors.white : Colors.transparent,
                borderRadius: BorderRadius.circular(3),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  past
                      ? Icon(
                          Icons.check_circle,
                          size: 14,
                          color: AccountColors.blue,
                        )
                      : const Icon(
                          Icons.monetization_on,
                          size: 15,
                          color: Color(0xFFF4B400),
                        ),
                  Text(
                    '$coins',
                    style: servicePoppins(
                      size: 10.5,
                      color: past ? Colors.white : AccountColors.blue,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EarnRow extends StatelessWidget {
  const _EarnRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.action,
    required this.onTap,
    this.coins,
    this.divider = true,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String action;
  final VoidCallback onTap;
  final int? coins;
  final bool divider;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 11),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AccountColors.blue,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 18, color: Colors.white),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: servicePoppins(size: 11, weight: FontWeight.w500),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: servicePoppins(size: 9, color: AccountColors.grey),
                    ),
                  ],
                ),
              ),
              if (coins != null) ...[
                Text('+$coins', style: servicePoppins(size: 11)),
                const SizedBox(width: 3),
                const Icon(
                  Icons.monetization_on,
                  size: 14,
                  color: Color(0xFFF4B400),
                ),
                const SizedBox(width: 6),
              ],
              GestureDetector(
                onTap: onTap,
                child: Container(
                  width: 60,
                  height: 24,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AccountColors.chip,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(action, style: servicePoppins(size: 11)),
                ),
              ),
            ],
          ),
        ),
        if (divider) const Divider(height: 1, color: AccountColors.divider),
      ],
    );
  }
}

class _RedeemBanner extends StatelessWidget {
  const _RedeemBanner({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // Copy, image and colour follow the section (Shop / Kitchen / Services).
    final (body, action, icon) = switch (AccountColors.section) {
      'mart' => (
        'Use your coins to get discounts on\nyour grocery orders',
        'Shop Now',
        Icons.shopping_basket_outlined,
      ),
      'kitchen' => (
        'Use your coins to get discounts on\nyour food orders',
        'Order Now',
        Icons.restaurant_menu,
      ),
      _ => (
        'Use your coins to get discounts on\nservice bookings',
        'Book Now',
        Icons.home_repair_service_outlined,
      ),
    };
    return Container(
      height: 86,
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 0),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AccountColors.blue, AccountColors.light],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 28, color: AccountColors.blue),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Redeem your coins',
                  style: servicePoppins(
                    size: 13,
                    weight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  body,
                  style: servicePoppins(size: 10, color: Colors.white),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                action,
                style: servicePoppins(
                  size: 11,
                  weight: FontWeight.w600,
                  color: AccountColors.blue,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ────────────────────────── Notifications ──────────────────────────

IconData _notificationIcon(String title, [String type = '']) =>
    notificationIcon(title, type);

class ServiceNotificationsScreen extends ConsumerStatefulWidget {
  const ServiceNotificationsScreen({super.key});

  @override
  ConsumerState<ServiceNotificationsScreen> createState() =>
      _ServiceNotificationsScreenState();
}

class _ServiceNotificationsScreenState
    extends ConsumerState<ServiceNotificationsScreen> {
  static const _filters = ['All', 'Bookings', 'Messages', 'Offers'];
  int _filter = 0;

  /// Filter by the API notification `type`.
  bool _matches(InboxNotification n) {
    final t = n.type;
    return switch (_filter) {
      1 => const {
        'provider_on_way',
        'booking_confirmed',
        'rescheduled',
        'completed',
        'rate_experience',
      }.contains(t),
      2 => t == 'new_message',
      3 => t == 'offer',
      _ => true,
    };
  }

  @override
  Widget build(BuildContext context) {
    if (!_loggedIn(ref)) {
      return AccountScaffold(
        title: 'Notifications',
        body: AccountError(error: '401', onRetry: () {}),
      );
    }
    final async = ref.watch(notificationsProvider);
    return AccountScaffold(
      title: 'Notifications',
      action: GestureDetector(
        onTap: () async {
          final picked = await showChipFilterSheet(
            context,
            title: 'Show notifications',
            options: _filters,
            selected: {_filter},
            accent: AccountColors.blue,
          );
          if (picked != null && picked.isNotEmpty && mounted) {
            setState(() => _filter = picked.first);
          }
        },
        child: Container(
          width: 40,
          height: 40,
          decoration: const BoxDecoration(
            color: AccountColors.backCircle,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.tune_rounded,
            size: 20,
            color: _filter == 0 ? Colors.black : AccountColors.blue,
          ),
        ),
      ),
      body: async.when(
        loading: () => const AccountLoading(),
        error: (e, _) => AccountError(
          error: e,
          onRetry: () => ref.invalidate(notificationsProvider),
        ),
        data: (all) {
          final grouped = GroupedNotifications(
            today: all.today.where(_matches).toList(),
            yesterday: all.yesterday.where(_matches).toList(),
          );
          final empty = grouped.today.isEmpty && grouped.yesterday.isEmpty;
          return RefreshIndicator(
            color: AccountColors.blue,
            onRefresh: () async => ref.invalidate(notificationsProvider),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              padding: EdgeInsets.fromLTRB(
                22,
                8,
                22,
                24 + MediaQuery.paddingOf(context).bottom,
              ),
              children: [
                if (empty)
                  const Padding(
                    padding: EdgeInsets.only(top: 120),
                    child: AccountEmpty(
                      text: 'No notifications yet',
                      icon: Icons.notifications_off_outlined,
                    ),
                  ),
                if (grouped.today.isNotEmpty) ...[
                  _heading('Today'),
                  for (final n in grouped.today)
                    _NotificationCard(item: n, highlight: true, ref: ref),
                ],
                if (grouped.yesterday.isNotEmpty) ...[
                  _heading('Yesterday'),
                  for (final n in grouped.yesterday)
                    _NotificationCard(item: n, highlight: false, ref: ref),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _heading(String text) => Padding(
    padding: const EdgeInsets.only(top: 12, bottom: 14),
    child: Text(text, style: servicePoppins(size: 15)),
  );
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({
    required this.item,
    required this.highlight,
    required this.ref,
  });

  final InboxNotification item;
  final bool highlight;
  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    final time = item.timestamp.contains('T') || item.timestamp.contains('-')
        ? formatDay(item.timestamp, weekday: false)
        : item.timestamp;
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: GestureDetector(
        onTap: () {
          if (item.id.isNotEmpty) {
            ref
                .read(contentRepositoryProvider)
                .markNotificationRead(item.id)
                .catchError((_) {});
          }
        },
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
          decoration: BoxDecoration(
            color: highlight ? AccountColors.chip : const Color(0xFFEFEFEF),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AccountIconTile(
                icon: _notificationIcon(item.title, item.type),
                size: 48,
                filled: highlight,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: servicePoppins(
                              size: 13,
                              weight: FontWeight.w500,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          time,
                          style: servicePoppins(
                            size: 11.5,
                            color: AccountColors.grey,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.message,
                      style: servicePoppins(size: 9.5, height: 1.45),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────── My Enquiries ───────────────────────────

/// GET /api/services/enquiries — enquiries sent from the enquiry form.
class ServiceMyEnquiriesScreen extends ConsumerWidget {
  const ServiceMyEnquiriesScreen({super.key});

  ({String label, Color fg, Color bg}) _style(String raw) {
    final s = raw.toLowerCase();
    if (s.contains('close') ||
        s.contains('complete') ||
        s.contains('resolved')) {
      return (
        label: 'Closed',
        fg: const Color(0xFF2E7D32),
        bg: const Color(0xFFD3EDD0),
      );
    }
    if (s.contains('contact') ||
        s.contains('progress') ||
        s.contains('assign')) {
      return (
        label: 'Contacted',
        fg: const Color(0xFFF57C00),
        bg: const Color(0xFFF6DCC5),
      );
    }
    if (s.contains('cancel') || s.contains('reject')) {
      return (
        label: 'Cancelled',
        fg: const Color(0xFFD32F2F),
        bg: const Color(0xFFF2C9C9),
      );
    }
    return (label: 'New', fg: AccountColors.blue, bg: AccountColors.chip);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!_loggedIn(ref)) {
      return AccountScaffold(
        title: 'My Enquiries',
        body: AccountError(error: '401', onRetry: () {}),
      );
    }
    final async = ref.watch(myEnquiriesProvider);
    return AccountScaffold(
      title: 'My Enquiries',
      body: async.when(
        loading: () => const AccountLoading(),
        error: (e, _) => AccountError(
          error: e,
          onRetry: () => ref.invalidate(myEnquiriesProvider),
        ),
        data: (items) => RefreshIndicator(
          color: AccountColors.blue,
          onRefresh: () async => ref.invalidate(myEnquiriesProvider),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.fromLTRB(
              22,
              6,
              22,
              24 + MediaQuery.paddingOf(context).bottom,
            ),
            children: [
              if (items.isEmpty) ...[
                const SizedBox(height: 110),
                const AccountEmpty(
                  text: 'No enquiries yet.\nSend one from any service.',
                  icon: Icons.mark_email_unread_outlined,
                ),
                Center(
                  child: TextButton(
                    onPressed: () => context.go(AppRouter.serviceHome),
                    child: Text(
                      'Browse services',
                      style: servicePoppins(color: AccountColors.blue),
                    ),
                  ),
                ),
              ],
              for (final e in items) ...[
                Builder(
                  builder: (_) {
                    final st = _style(e.status);
                    return Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AccountColors.cardGrey,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  e.service.isEmpty
                                      ? 'Service enquiry'
                                      : e.service,
                                  style: servicePoppins(
                                    size: 13.5,
                                    weight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              Text(
                                '#${e.number.isEmpty ? e.id : e.number}',
                                style: servicePoppins(
                                  size: 11,
                                  weight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          if (e.message.isNotEmpty) ...[
                            const SizedBox(height: 6),
                            Text(
                              e.message,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: servicePoppins(
                                size: 11.5,
                                color: AccountColors.grey,
                              ),
                            ),
                          ],
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: st.bg,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  st.label,
                                  style: servicePoppins(
                                    size: 11.5,
                                    color: st.fg,
                                  ),
                                ),
                              ),
                              const Spacer(),
                              if (e.createdAt.isNotEmpty)
                                Text(
                                  formatDay(e.createdAt.split('T').first),
                                  style: servicePoppins(
                                    size: 10.5,
                                    color: AccountColors.grey,
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 14),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
