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

final serviceCatalogProvider = FutureProvider.autoDispose<ServiceCatalog>((
  ref,
) async {
  return ref.watch(marketplaceRepositoryProvider).fetchServiceCatalog();
});

/// Providers for a service tile. Sends `service_id` (tile id) when known,
/// otherwise `category`; "Services" (see all) lists everyone.
final serviceProvidersProvider = FutureProvider.autoDispose
    .family<List<ServiceProvider>, ({String category, String serviceId})>((
      ref,
      key,
    ) async {
      final all = key.category == 'Services' && key.serviceId.isEmpty;
      return ref
          .watch(marketplaceRepositoryProvider)
          .fetchProviders(
            category: all || key.serviceId.isNotEmpty ? '' : key.category,
            serviceId: key.serviceId,
          );
    });

final serviceBookingsProvider =
    FutureProvider.autoDispose<List<ServiceBooking>>((ref) async {
      return ref.watch(marketplaceRepositoryProvider).fetchBookings();
    });

final realEstateFiltersProvider =
    FutureProvider.autoDispose<({List<String> types, List<String> listings})>((
      ref,
    ) async {
      return ref.watch(marketplaceRepositoryProvider).fetchRealEstateFilters();
    });

final propertiesProvider = FutureProvider.autoDispose<List<Property>>((
  ref,
) async {
  return ref.watch(marketplaceRepositoryProvider).fetchProperties();
});

final sparePartsProvider = FutureProvider.autoDispose<List<SparePart>>((
  ref,
) async {
  return ref.watch(marketplaceRepositoryProvider).fetchSpareParts();
});

final spareCategoriesProvider = FutureProvider.autoDispose<List<PartCategory>>((
  ref,
) async {
  return ref.watch(marketplaceRepositoryProvider).fetchSpareCategories();
});

final spareChipsProvider = FutureProvider.autoDispose<List<String>>((
  ref,
) async {
  final chips = await ref
      .watch(marketplaceRepositoryProvider)
      .fetchSpareChips();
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

/// V1 listings the enquiry form can target (service_listing_id).
final v1ServiceListingsProvider = FutureProvider<List<V1ServiceListing>>((
  ref,
) async {
  return ref.watch(marketplaceRepositoryProvider).fetchV1ServiceListings();
});

final serviceBookingDetailProvider = FutureProvider.autoDispose.family((
  ref,
  String id,
) {
  return ref.watch(marketplaceRepositoryProvider).fetchBookingDetail(id);
});

final propertyDetailProvider = FutureProvider.autoDispose
    .family<Property?, String>((ref, id) {
      return ref.watch(marketplaceRepositoryProvider).fetchProperty(id);
    });

final sparePartDetailProvider = FutureProvider.autoDispose
    .family<SparePart?, String>((ref, id) {
      return ref.watch(marketplaceRepositoryProvider).fetchSparePart(id);
    });

final listingDetailProvider = FutureProvider.autoDispose
    .family<BuySellListing?, String>((ref, id) {
      return ref.watch(marketplaceRepositoryProvider).fetchListing(id);
    });

bool _hasToken(Ref ref) {
  final token = ref.read(authStorageProvider).token;
  return token != null && token.isNotEmpty;
}

/// Saved hearts from the server; empty when logged out.
final propertyFavoriteIdsProvider = FutureProvider<Set<String>>((ref) async {
  if (!_hasToken(ref)) return <String>{};
  return ref.watch(marketplaceRepositoryProvider).fetchPropertyFavoriteIds();
});

final listingFavoriteIdsProvider = FutureProvider<Set<String>>((ref) async {
  if (!_hasToken(ref)) return <String>{};
  return ref.watch(marketplaceRepositoryProvider).fetchListingFavoriteIds();
});

/// Chips from GET /api/favorites/categories or /api/kitchen/wishlist/categories.
final wishlistChipsProvider = FutureProvider.family<List<String>, String>((
  ref,
  path,
) async {
  try {
    final response = await ref.watch(dioProvider).get<dynamic>(path);
    final data = response.data;
    if (data is Map) {
      final chips = data['chips'];
      if (chips is List && chips.isNotEmpty) {
        return chips
            .map((e) => e.toString())
            .where((e) => e.isNotEmpty)
            .toList();
      }
      final cats = data['categories'];
      if (cats is List) {
        return cats
            .whereType<Map>()
            .map((e) => (e['name'] ?? '').toString())
            .where((e) => e.isNotEmpty)
            .toList();
      }
    }
  } catch (_) {}
  return const ['All items'];
});

final myEnquiriesProvider =
    FutureProvider.autoDispose<List<ServiceEnquiryRecord>>((ref) {
      return ref.watch(marketplaceRepositoryProvider).fetchMyEnquiries();
    });

final serviceDetailProvider = FutureProvider.autoDispose
    .family<ServiceCategory?, String>((ref, id) {
      return ref.watch(marketplaceRepositoryProvider).fetchService(id);
    });
