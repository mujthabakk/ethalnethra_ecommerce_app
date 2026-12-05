import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routes/app_router.dart';
import '../service/account/account_widgets.dart';
import '../service/account/profile_screens.dart';

/// Kitchen profile: same layout as the Services profile, in Kitchen yellow.
class KistcherProfileScreen extends ConsumerWidget {
  const KistcherProfileScreen({super.key, this.onBack, this.bottomInset = 0});

  /// Overrides the back button (used when shown as a shell tab).
  final VoidCallback? onBack;

  /// Extra scroll padding for an overlaid nav bar.
  final double bottomInset;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ProfileLayout(
      theme: ProfileTheme.kitchen,
      fallbackBack: AppRouter.kistcherHome,
      onBack: onBack,
      bottomInset: bottomInset,
      forYou: [
        ProfileMenuEntry(
          Icons.card_giftcard,
          'My Rewards',
          'see your earned rewards',
          () => context.push(AppRouter.serviceRewards),
        ),
        ProfileMenuEntry(
          Icons.receipt_long_outlined,
          'My Orders',
          'Track your food orders',
          () => context.push(AppRouter.kistcherOrders),
        ),
        ProfileMenuEntry(
          Icons.favorite_border,
          'My Wishlist',
          'Dishes you saved for later',
          () => context.push(AppRouter.kistcherWishlist),
        ),
        ProfileMenuEntry(
          Icons.location_on_outlined,
          'Saved Addresses',
          'Manage your delivery locations',
          () => context.push(AppRouter.serviceAddresses),
        ),
      ],
      support: supportEntries(context, AppRouter.kistcherNotifications),
    );
  }
}
