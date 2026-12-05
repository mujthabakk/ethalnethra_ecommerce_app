import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../repositories/kitchen_repository.dart';
import 'auth_providers.dart';

final kitchenRepositoryProvider = Provider<KitchenRepository>((ref) {
  return KitchenRepository(ref.watch(dioProvider));
});

final servicesProvider = FutureProvider.autoDispose<List<ServiceTile>>((
  ref,
) async {
  return ref.watch(kitchenRepositoryProvider).fetchServices();
});

/// Loads kitchen home, then the dedicated category, deal, and restaurant
/// routes when the combined home payload is empty.
final kitchenHomeProvider = FutureProvider.autoDispose<KitchenHomeData>((
  ref,
) async {
  final repo = ref.watch(kitchenRepositoryProvider);
  try {
    await repo.fetchFilters();
  } catch (_) {}
  final home = await repo.fetchHome();
  if (home.categories.isNotEmpty ||
      home.restaurants.isNotEmpty ||
      home.deals.isNotEmpty) {
    return home;
  }
  final categories = await repo.fetchCategories();
  final deals = await repo.fetchHotDeals();
  final restaurants = await repo.fetchRestaurants();
  return KitchenHomeData(
    categories: categories,
    deals: deals,
    restaurants: restaurants,
    banners: home.banners,
    vegOnlyDefault: home.vegOnlyDefault,
  );
});

/// Kitchen food filter (shared by home and restaurant pages): everything, veg only, or non-veg only.
enum KitchenDiet { all, veg, nonVeg }

/// User's choice; null = the API default (`veg_only_default`, else All).
final kitchenDietProvider = StateProvider<KitchenDiet?>((ref) => null);

/// Current filter (user choice, else the API default).
KitchenDiet kitchenDiet(WidgetRef ref) {
  final chosen = ref.watch(kitchenDietProvider);
  if (chosen != null) return chosen;
  final vegDefault =
      ref.watch(kitchenHomeProvider).valueOrNull?.vegOnlyDefault ?? false;
  return vegDefault ? KitchenDiet.veg : KitchenDiet.all;
}

/// Whether a dish / restaurant passes the filter. [isVeg] null means the
/// API did not say (e.g. some hot deals): kept under every filter.
bool kitchenDietAllows(KitchenDiet diet, bool? isVeg) => switch (diet) {
  KitchenDiet.all => true,
  KitchenDiet.veg => isVeg != false,
  KitchenDiet.nonVeg => isVeg != true,
};

/// True when only veg is shown.
bool kitchenVegOnly(WidgetRef ref) => kitchenDiet(ref) == KitchenDiet.veg;

final kitchenSearchProvider = FutureProvider.autoDispose
    .family<List<KitchenRestaurant>, String>((ref, query) async {
      return ref.watch(kitchenRepositoryProvider).search(query);
    });

final kitchenWishlistProvider =
    FutureProvider.autoDispose<List<KitchenMenuItem>>((ref) async {
      return ref.watch(kitchenRepositoryProvider).fetchWishlist();
    });

final kitchenCartProvider = FutureProvider.autoDispose<KitchenCart>((
  ref,
) async {
  return ref.watch(kitchenRepositoryProvider).fetchCart();
});

/// Saved restaurants (GET /api/kitchen/favorites/restaurants).
final kitchenFavoriteRestaurantsProvider =
    FutureProvider.autoDispose<List<KitchenRestaurant>>(
      (ref) => ref.watch(kitchenRepositoryProvider).fetchFavoriteRestaurants(),
    );

final kitchenOrdersProvider =
    FutureProvider.autoDispose<List<KitchenOrderSummary>>(
      (ref) => ref.watch(kitchenRepositoryProvider).fetchOrders(),
    );

final kitchenTrackProvider = FutureProvider.autoDispose
    .family<KitchenTrack, String>((ref, orderId) async {
      if (orderId.isEmpty) return const KitchenTrack();
      return ref.watch(kitchenRepositoryProvider).trackOrder(orderId);
    });

/// Restaurants for one kitchen category (`?category=` on the API).
final kitchenRestaurantsByCategoryProvider = FutureProvider.autoDispose
    .family<List<KitchenRestaurant>, String>((ref, category) {
      return ref
          .watch(kitchenRepositoryProvider)
          .fetchRestaurants(category: category);
    });

/// Search filter chips from the API.
final kitchenFilterChipsProvider = FutureProvider.autoDispose<List<String>>((
  ref,
) {
  return ref.watch(kitchenRepositoryProvider).fetchFilterChips();
});
