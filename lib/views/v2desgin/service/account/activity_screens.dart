import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../core/models/user/user_details_models.dart';
import '../../../../core/providers/auth_providers.dart';
import '../../../../core/providers/location_user_providers.dart';
import '../../../../core/providers/marketplace_providers.dart';
import '../../../../core/repositories/content_repository.dart';
import '../../../../core/repositories/marketplace_repository.dart';
import '../../../../core/routes/app_router.dart';
import '../service_assets.dart';
import '../service_widgets.dart';
import 'account_widgets.dart';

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
          bg: const Color(0xFFC9DDF0),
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
                  itemBuilder: (_, i) => _BookingCard(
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
    );
  }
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
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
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
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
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
    return const ColoredBox(
      color: AccountColors.chip,
      child: Icon(Icons.home_repair_service_outlined, color: AccountColors.blue),
    );
  }
}

// ───────────────────────────── Rewards ─────────────────────────────

class ServiceRewardsScreen extends ConsumerWidget {
  const ServiceRewardsScreen({super.key});

  static const _days = [20, 20, 20, 20, 20, 40, 50];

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
    final todayIndex = (DateTime.now().weekday - 1) % 7;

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
            onRefresh: () async => ref.invalidate(rewardWalletProvider),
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
                            'Day ${todayIndex + 1} of 7',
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
                    itemCount: _days.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 9),
                    itemBuilder: (_, i) => _DayTile(
                      label: i == todayIndex ? 'Today' : 'Day ${i + 1}',
                      coins: _days[i],
                      state: i < todayIndex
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
                    onPressed: () => showAccountSnack(
                      context,
                      'Daily check-in is coming soon',
                    ),
                    child: Text(
                      'Check In',
                      style: servicePoppins(size: 13.5, color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(height: 26),
                Text('Earn Rewards', style: servicePoppins(size: 14.5)),
                const SizedBox(height: 6),
                _EarnRow(
                  icon: Icons.notifications,
                  title: 'Enable push notifications',
                  subtitle: 'Get real time updates',
                  coins: 20,
                  action: 'Go',
                  onTap: () => openAppSettings(),
                ),
                _EarnRow(
                  icon: Icons.star,
                  title: 'Rate your Order',
                  subtitle: 'Share your experience',
                  coins: 15,
                  action: 'Claim',
                  onTap: () => context.push(AppRouter.v2OrderTracking),
                ),
                _EarnRow(
                  icon: Icons.person_add_alt_1,
                  title: 'Refer a friend',
                  subtitle: 'Invite friends to ethalnethra',
                  coins: 100,
                  action: 'Claim',
                  onTap: () => copyInvite(context, code: user?.id ?? ''),
                ),
                _EarnRow(
                  icon: Icons.manage_accounts,
                  title: 'Complete Profile',
                  subtitle: 'Give all your details',
                  coins: 30,
                  action: 'Go',
                  onTap: () => context.push(AppRouter.serviceEditProfile),
                ),
                _EarnRow(
                  icon: Icons.play_arrow_rounded,
                  title: 'Watch Ads (0/9)',
                  subtitle: 'watch more, get more rewards',
                  action: 'Watch',
                  onTap: () =>
                      showAccountSnack(context, 'Watch ads is coming soon'),
                  divider: false,
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 56,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: 9,
                    separatorBuilder: (_, __) => const SizedBox(width: 13),
                    itemBuilder: (_, i) => _DayTile(
                      label: 'Ad ${(i + 1).toString().padLeft(2, '0')}',
                      coins: 10,
                      state: _DayState.future,
                      width: 44,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                ClipRRect(
                  borderRadius: BorderRadius.circular(3),
                  child: const LinearProgressIndicator(
                    value: 0,
                    minHeight: 5,
                    backgroundColor: Color(0xFFB7DBF7),
                    valueColor: AlwaysStoppedAnimation(AccountColors.blue),
                  ),
                ),
                const SizedBox(height: 28),
                _RedeemBanner(onTap: () => context.go(AppRouter.serviceHome)),
                if (tx.isNotEmpty) ...[
                  const SizedBox(height: 26),
                  Text('Recent activity', style: servicePoppins(size: 14.5)),
                  const SizedBox(height: 6),
                  for (final t in tx)
                    ListTile(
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
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = const Color(0xFFBFE0FA),
    );
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.75)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.2;
    for (var row = -1; row < 9; row++) {
      final path = Path();
      final y0 = row * 13.0;
      path.moveTo(0, y0);
      for (double x = 0; x <= size.width; x += 6) {
        final y = y0 +
            math.sin(x / 22 + row) * 5 +
            math.cos(x / 41 + row * 0.7) * 4;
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
                ? const Color(0xFF7FC7E8)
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
                      ? const Icon(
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
                decoration: const BoxDecoration(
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
                    color: const Color(0xFFA9D6F7),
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
    return Container(
      height: 86,
      padding: const EdgeInsets.fromLTRB(0, 0, 12, 0),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius:
                const BorderRadius.horizontal(left: Radius.circular(8)),
            child: Image.asset(
              ServiceAssets.houseKeeping,
              width: 70,
              height: 86,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Redeem your points',
                  style: servicePoppins(
                    size: 12.5,
                    weight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Use your points to get discounts on\nService Booking',
                  style: servicePoppins(size: 8, color: Colors.white70),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                'Book Now',
                style: servicePoppins(size: 9.5, weight: FontWeight.w500),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ────────────────────────── Notifications ──────────────────────────

IconData _notificationIcon(String title) {
  final t = title.toLowerCase();
  if (t.contains('way') || t.contains('arriv') || t.contains('dispatch')) {
    return Icons.local_shipping_outlined;
  }
  if (t.contains('confirm')) return Icons.check_circle_outline;
  if (t.contains('message') || t.contains('chat')) {
    return Icons.chat_bubble_outline;
  }
  if (t.contains('reschedul') || t.contains('delay')) {
    return Icons.schedule;
  }
  if (t.contains('complet') || t.contains('deliver')) {
    return Icons.inventory_2_outlined;
  }
  if (t.contains('rate') || t.contains('review')) return Icons.star;
  if (t.contains('cancel')) return Icons.cancel_outlined;
  if (t.contains('offer') || t.contains('reward')) return Icons.card_giftcard;
  return Icons.notifications_none;
}

class ServiceNotificationsScreen extends ConsumerWidget {
  const ServiceNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!_loggedIn(ref)) {
      return AccountScaffold(
        title: 'Notifications',
        body: AccountError(error: '401', onRetry: () {}),
      );
    }
    final async = ref.watch(notificationsProvider);
    return AccountScaffold(
      title: 'Notifications',
      body: async.when(
        loading: () => const AccountLoading(),
        error: (e, _) => AccountError(
          error: e,
          onRetry: () => ref.invalidate(notificationsProvider),
        ),
        data: (grouped) {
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
                icon: _notificationIcon(item.title),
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
