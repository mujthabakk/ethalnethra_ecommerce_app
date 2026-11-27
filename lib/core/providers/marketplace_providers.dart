import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../repositories/marketplace_repository.dart';
import '../../views/v2desgin/service/buy_sell/buy_sell_data.dart';
import '../../views/v2desgin/service/real_estate/real_estate_data.dart';
import '../../views/v2desgin/service/service_data.dart';
import '../../views/v2desgin/service/spare_parts/spare_parts_data.dart';
import 'auth_providers.dart';

final marketplaceRepositoryProvider = Provider<MarketplaceRepository>((ref) {
  return MarketplaceRepository(ref.watch(dioProvider));
});

final serviceCatalogProvider =
    FutureProvider.autoDispose<ServiceCatalog>((ref) async {
  return ref.watch(marketplaceRepositoryProvider).fetchServiceCatalog();
});

final serviceProvidersProvider = FutureProvider.autoDispose
    .family<List<ServiceProvider>, String>((ref, category) async {
  return ref.watch(marketplaceRepositoryProvider).fetchProviders(
        category: category == 'Services' ? '' : category,
      );
});

final serviceBookingsProvider =
    FutureProvider.autoDispose<List<ServiceBooking>>((ref) async {
  return ref.watch(marketplaceRepositoryProvider).fetchBookings();
});

final realEstateFiltersProvider = FutureProvider.autoDispose<
    ({List<String> types, List<String> listings})>((ref) async {
  return ref.watch(marketplaceRepositoryProvider).fetchRealEstateFilters();
});

final propertiesProvider =
    FutureProvider.autoDispose<List<Property>>((ref) async {
  return ref.watch(marketplaceRepositoryProvider).fetchProperties();
});

final sparePartsProvider =
    FutureProvider.autoDispose<List<SparePart>>((ref) async {
  return ref.watch(marketplaceRepositoryProvider).fetchSpareParts();
});

final spareCategoriesProvider =
    FutureProvider.autoDispose<List<PartCategory>>((ref) async {
  return ref.watch(marketplaceRepositoryProvider).fetchSpareCategories();
});

final spareChipsProvider = FutureProvider.autoDispose<List<String>>((ref) async {
  final chips = await ref.watch(marketplaceRepositoryProvider).fetchSpareChips();
  if (chips.isEmpty) return const ['All'];
  return chips.first == 'All' ? chips : ['All', ...chips];
});

final buySellCategoriesProvider =
    FutureProvider.autoDispose<List<BuySellCategory>>((ref) async {
  return ref.watch(marketplaceRepositoryProvider).fetchBuySellCategories();
});

final buySellListingsProvider =
    FutureProvider.autoDispose<List<BuySellListing>>((ref) async {
  return ref.watch(marketplaceRepositoryProvider).fetchListings();
});

final productReviewsProvider = FutureProvider.autoDispose
    .family<({List<ProductReview> reviews, String average, int total}), String>(
  (ref, id) async {
    return ref.watch(marketplaceRepositoryProvider).fetchReviews(id);
  },
);
