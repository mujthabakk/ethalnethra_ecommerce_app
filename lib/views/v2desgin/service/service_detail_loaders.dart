import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/marketplace_providers.dart';
import 'buy_sell/buy_sell_data.dart';
import 'buy_sell/buy_sell_details_screen.dart';
import 'real_estate/real_estate_data.dart';
import 'real_estate/real_estate_details_screen.dart';
import 'spare_parts/spare_parts_data.dart';
import 'spare_parts/spare_parts_details_screen.dart';

/// Detail pages open instantly with the card's data, then swap in the full
/// record from the `/{id}` endpoint (gallery, specs, details) when it loads.

class LivePropertyDetails extends ConsumerWidget {
  const LivePropertyDetails({super.key, required this.initial});

  final Property initial;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final full = initial.id.isEmpty
        ? null
        : ref.watch(propertyDetailProvider(initial.id)).valueOrNull;
    return RealEstateDetailsScreen(property: full ?? initial);
  }
}

class LiveSparePartDetails extends ConsumerWidget {
  const LiveSparePartDetails({super.key, required this.initial});

  final SparePart initial;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final full = initial.id.isEmpty
        ? null
        : ref.watch(sparePartDetailProvider(initial.id)).valueOrNull;
    final part = full ?? initial;
    // Keep the State (carousel page) when the full record arrives.
    return SparePartsDetailsScreen(key: ValueKey(initial.id), part: part);
  }
}

class LiveListingDetails extends ConsumerWidget {
  const LiveListingDetails({super.key, required this.initial});

  final BuySellListing initial;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final full = initial.id.isEmpty
        ? null
        : ref.watch(listingDetailProvider(initial.id)).valueOrNull;
    return BuySellDetailsScreen(
      key: ValueKey(initial.id),
      listing: full ?? initial,
    );
  }
}
