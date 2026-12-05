import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/cart_providers.dart';
import '../providers/location_user_providers.dart';
import '../providers/marketplace_providers.dart';

/// Reloads account data that depends on the login state. Call it after
/// login and after logout, so no screen keeps the previous user's data.
void refreshSessionProviders(WidgetRef ref) {
  ref.invalidate(userDetailsProvider);
  ref.invalidate(userAddressesProvider);
  ref.invalidate(avatarUrlProvider);
  ref.invalidate(rewardWalletProvider);
  ref.invalidate(propertyFavoriteIdsProvider);
  ref.invalidate(listingFavoriteIdsProvider);
  // Cart badge: load the new user's cart (or clear it after logout).
  ref.invalidate(cartNotifierProvider);
}
