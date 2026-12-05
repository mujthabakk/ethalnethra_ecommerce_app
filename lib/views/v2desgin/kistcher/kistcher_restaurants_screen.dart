import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/providers/kitchen_providers.dart';
import '../../../core/repositories/kitchen_repository.dart';
import '../../../core/routes/app_router.dart';
import '../../../core/widgets/app_network_image.dart';
import 'kistcher_page_header.dart';

/// Kitchen tab: every approved restaurant from GET /api/kitchen/restaurants
/// (respects the Veg switch). Tap opens the restaurant's menu.
final _allRestaurantsProvider =
    FutureProvider.autoDispose<List<KitchenRestaurant>>((ref) {
      return ref.watch(kitchenRepositoryProvider).fetchRestaurants();
    });

class KistcherRestaurantsScreen extends ConsumerWidget {
  const KistcherRestaurantsScreen({
    super.key,
    this.onBack,
    this.bottomInset = 0,
  });

  final VoidCallback? onBack;
  final double bottomInset;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final media = MediaQuery.of(context);
    final diet = kitchenDiet(ref);
    final async = ref.watch(_allRestaurantsProvider);
    final list = (async.valueOrNull ?? const <KitchenRestaurant>[])
        .where((r) => kitchenDietAllows(diet, r.isVeg))
        .toList();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: const Color(0xFFFFFEF1),
        body: RefreshIndicator(
          onRefresh: () async => ref.invalidate(_allRestaurantsProvider),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.fromLTRB(
              20,
              media.padding.top + 20,
              20,
              24 + media.padding.bottom + bottomInset,
            ),
            children: [
              KistcherPageHeader(
                title: 'Restaurants',
                onBack: onBack,
                showMenu: false,
              ),
              const SizedBox(height: 18),
              if (async.isLoading)
                const Padding(
                  padding: EdgeInsets.all(32),
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (async.hasError)
                Column(
                  children: [
                    const SizedBox(height: 40),
                    Text(
                      'Could not load restaurants.',
                      style: GoogleFonts.poppins(color: Colors.black54),
                    ),
                    TextButton(
                      onPressed: () => ref.invalidate(_allRestaurantsProvider),
                      child: const Text('Retry'),
                    ),
                  ],
                )
              else if (list.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 40),
                  child: Text(
                    diet == KitchenDiet.all
                        ? 'No restaurants are open right now.'
                        : 'No ${diet == KitchenDiet.veg ? 'pure veg' : 'non-veg'} '
                              'restaurants are open right now.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(color: Colors.black54),
                  ),
                )
              else
                for (final r in list) ...[
                  _RestaurantTile(restaurant: r),
                  const SizedBox(height: 14),
                ],
            ],
          ),
        ),
      ),
    );
  }
}

class _RestaurantTile extends StatelessWidget {
  const _RestaurantTile({required this.restaurant});

  final KitchenRestaurant restaurant;

  @override
  Widget build(BuildContext context) {
    final r = restaurant;
    final meta = [
      if (r.rating.isNotEmpty) '★ ${r.rating}',
      if (r.etaMins.isNotEmpty) '${r.etaMins} mins',
      if (r.priceRange.isNotEmpty) '₹${r.priceRange}',
    ].join('  ·  ');
    return GestureDetector(
      onTap: () => context.push(
        AppRouter.kistcherRestaurant,
        extra: {
          'id': r.id,
          'name': r.name,
          'subtitle': r.subtitle,
          'image': r.imageUrl,
        },
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Row(
          children: [
            SizedBox(
              width: 104,
              height: 104,
              child: r.imageUrl.isEmpty
                  ? const ColoredBox(
                      color: Color(0xFFF3F0E5),
                      child: Icon(Icons.restaurant, color: Colors.black38),
                    )
                  : AppImage(path: r.imageUrl, fit: BoxFit.cover),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 10, 10, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            r.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        if (r.isVeg)
                          const Icon(
                            Icons.eco,
                            size: 16,
                            color: Color(0xFF2E7D32),
                          ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      r.cuisines.isNotEmpty
                          ? r.cuisines.join(', ')
                          : r.subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                    if (meta.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(
                        meta,
                        style: GoogleFonts.poppins(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.black38),
            const SizedBox(width: 6),
          ],
        ),
      ),
    );
  }
}
