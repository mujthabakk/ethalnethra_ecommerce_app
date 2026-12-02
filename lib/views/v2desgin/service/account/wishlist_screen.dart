import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/providers/auth_providers.dart';
import '../../../../core/providers/marketplace_providers.dart';
import '../../../../core/routes/app_router.dart';
import '../buy_sell/buy_sell_data.dart';
import '../buy_sell/buy_sell_widgets.dart';
import '../real_estate/real_estate_data.dart';
import '../real_estate/real_estate_widgets.dart';
import '../service_widgets.dart';
import 'account_widgets.dart';

/// Our Services → My Wishlist: saved properties (GET /api/real-estate/
/// favorites) and saved Buy & Sell listings (GET /api/buy-sell/favorites).
class ServiceWishlistScreen extends ConsumerStatefulWidget {
  const ServiceWishlistScreen({super.key});

  @override
  ConsumerState<ServiceWishlistScreen> createState() =>
      _ServiceWishlistScreenState();
}

class _ServiceWishlistScreenState extends ConsumerState<ServiceWishlistScreen> {
  int _tab = 0; // 0 Properties, 1 Buy & Sell

  @override
  Widget build(BuildContext context) {
    if (!ref.watch(authStorageProvider).isLoggedIn) {
      return AccountScaffold(
        title: 'My Wishlist',
        body: AccountError(error: '401', onRetry: () {}),
      );
    }
    return AccountScaffold(
      title: 'My Wishlist',
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 6, 22, 12),
            child: Row(
              children: [
                _tabChip('Properties', 0),
                const SizedBox(width: 10),
                _tabChip('Buy & Sell', 1),
              ],
            ),
          ),
          Expanded(child: _tab == 0 ? _properties() : _listings()),
        ],
      ),
    );
  }

  Widget _tabChip(String label, int index) {
    final on = _tab == index;
    return GestureDetector(
      onTap: () => setState(() => _tab = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
        decoration: BoxDecoration(
          color: on ? AccountColors.blue : Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: AccountColors.blue),
        ),
        child: Text(
          label,
          style: servicePoppins(
            size: 13,
            weight: FontWeight.w500,
            color: on ? Colors.white : AccountColors.blue,
          ),
        ),
      ),
    );
  }

  Widget _properties() {
    final ids = ref.watch(propertyFavoriteIdsProvider);
    final all = ref.watch(propertiesProvider);
    if (ids.isLoading || all.isLoading) return const AccountLoading();
    if (ids.hasError) {
      return AccountError(
        error: ids.error!,
        onRetry: () => ref.invalidate(propertyFavoriteIdsProvider),
      );
    }
    final saved = ids.valueOrNull ?? const <String>{};
    final items = (all.valueOrNull ?? const <Property>[])
        .where((p) => saved.contains(p.id))
        .toList();
    if (items.isEmpty) {
      return const AccountEmpty(
        text:
            'No saved properties yet. Tap the heart on a property to save it.',
        icon: Icons.home_work_outlined,
      );
    }
    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(propertyFavoriteIdsProvider);
        ref.invalidate(propertiesProvider);
      },
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(22, 4, 22, 24),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, i) => NearbyPropertyTile(
          property: items[i],
          onTap: () =>
              context.push(AppRouter.realEstateDetails, extra: items[i]),
        ),
      ),
    );
  }

  Widget _listings() {
    final ids = ref.watch(listingFavoriteIdsProvider);
    final all = ref.watch(buySellListingsProvider);
    if (ids.isLoading || all.isLoading) return const AccountLoading();
    if (ids.hasError) {
      return AccountError(
        error: ids.error!,
        onRetry: () => ref.invalidate(listingFavoriteIdsProvider),
      );
    }
    final saved = ids.valueOrNull ?? const <String>{};
    final items = (all.valueOrNull ?? const <BuySellListing>[])
        .where((l) => saved.contains(l.id))
        .toList();
    if (items.isEmpty) {
      return const AccountEmpty(
        text: 'No saved listings yet. Tap the heart on a listing to save it.',
        icon: Icons.sell_outlined,
      );
    }
    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(listingFavoriteIdsProvider);
        ref.invalidate(buySellListingsProvider);
      },
      child: GridView.builder(
        padding: const EdgeInsets.fromLTRB(22, 4, 22, 24),
        itemCount: items.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.72,
        ),
        itemBuilder: (context, i) => BuySellCard(
          listing: items[i],
          onTap: () => context.push(AppRouter.buySellDetails, extra: items[i]),
        ),
      ),
    );
  }
}
