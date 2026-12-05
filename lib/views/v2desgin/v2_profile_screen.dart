import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/routes/app_router.dart';
import 'service/account/account_widgets.dart';
import 'service/account/profile_screens.dart';

/// Mart profile: same layout as the Services profile, in Mart green.
class V2ProfileScreen extends ConsumerWidget {
  const V2ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ProfileLayout(
      theme: ProfileTheme.mart,
      fallbackBack: AppRouter.v2Home,
      forYou: [
        ProfileMenuEntry(
          Icons.card_giftcard,
          'My Rewards',
          'see your earned rewards',
          () => context.push(AppRouter.serviceRewards),
        ),
        ProfileMenuEntry(
          Icons.shopping_bag_outlined,
          'My Orders',
          'Track and reorder your orders',
          () => context.push(AppRouter.v2Orders),
        ),
        ProfileMenuEntry(
          Icons.favorite_border,
          'My Wishlist',
          'Products you saved for later',
          () => context.push(AppRouter.v2Wishlist),
        ),
        ProfileMenuEntry(
          Icons.location_on_outlined,
          'Saved Addresses',
          'Manage your delivery locations',
          () => context.push(AppRouter.serviceAddresses),
        ),
      ],
      support: supportEntries(context, AppRouter.v2Notifications),
    );
  }
}
