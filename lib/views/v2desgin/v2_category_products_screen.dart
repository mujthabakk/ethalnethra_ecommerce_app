import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/widgets/cart_count_badge.dart';
import '../../core/models/catalog/catalog_product.dart';
import '../../core/providers/catalog_providers.dart';
import '../../core/providers/favorites_providers.dart';
import '../../core/routes/app_router.dart';
import '../../core/widgets/app_network_image.dart';

import '../../core/utils/auth_guard.dart';
import '../../core/utils/cart_actions.dart';

/// Figma category product listing (sidebar + 2-col product cards).
class V2CategoryProductsScreen extends ConsumerStatefulWidget {
  const V2CategoryProductsScreen({
    super.key,
    this.initialCategory = '',
    this.search = '',
    this.openFilters = false,
  });

  final String initialCategory;
  final String search;

  /// Opened from the Mart home filter button: show the Filters sheet.
  final bool openFilters;

  @override
  ConsumerState<V2CategoryProductsScreen> createState() =>
      _V2CategoryProductsScreenState();
}

class _V2CategoryProductsScreenState
    extends ConsumerState<V2CategoryProductsScreen> {
  static const _filters = ['Sort by', 'Price', 'Offers', 'Type'];

  late String _selected;
  late String _search;
  String? _sort;
  final _searchController = TextEditingController();

  // Filter popup state (applied to the API results).
  int? _maxPrice;
  bool _offersOnly = false;
  String _type = ''; // '', 'instant', 'preorder'

  static const _sortLabels = {
    'popular': 'Popular',
    'price_asc': 'Price: low to high',
    'price_desc': 'Price: high to low',
  };

  Future<void> _openFilters() async {
    var sort = _sort ?? 'popular';
    var maxPrice = _maxPrice;
    var offers = _offersOnly;
    var type = _type;
    final apply = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (sheet) => StatefulBuilder(
        builder: (sheet, set) {
          Widget title(String t) => Padding(
            padding: const EdgeInsets.only(top: 14, bottom: 8),
            child: Text(
              t,
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          );
          Widget choice(String label, bool on, VoidCallback tap) => ChoiceChip(
            label: Text(label),
            selected: on,
            selectedColor: const Color(0xFFD1E0CF),
            onSelected: (_) => set(tap),
          );
          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Filters',
                          style: GoogleFonts.poppins(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () => set(() {
                          sort = 'popular';
                          maxPrice = null;
                          offers = false;
                          type = '';
                        }),
                        child: const Text('Clear all'),
                      ),
                    ],
                  ),
                  title('Sort by'),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final e in _sortLabels.entries)
                        choice(e.value, sort == e.key, () => sort = e.key),
                    ],
                  ),
                  title('Price'),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      choice('Any', maxPrice == null, () => maxPrice = null),
                      for (final v in const [50, 100, 200, 500])
                        choice('Under ₹$v', maxPrice == v, () => maxPrice = v),
                    ],
                  ),
                  title('Offers'),
                  choice(
                    'Only products on offer',
                    offers,
                    () => offers = !offers,
                  ),
                  title('Order type'),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      choice('All', type.isEmpty, () => type = ''),
                      choice(
                        'Instant',
                        type == 'instant',
                        () => type = 'instant',
                      ),
                      choice(
                        'Pre-order',
                        type == 'preorder',
                        () => type = 'preorder',
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0E5A03),
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () => Navigator.of(sheet).pop(true),
                      child: const Text('Apply'),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
    if (apply != true || !mounted) return;
    setState(() {
      _sort = sort == 'popular' ? null : sort;
      _maxPrice = maxPrice;
      _offersOnly = offers;
      _type = type;
    });
  }

  List<CatalogProduct> _applyFilters(List<CatalogProduct> list) {
    var out = list.where((p) {
      if (_maxPrice != null && p.displayPrice > _maxPrice!) return false;
      if (_offersOnly && !p.hasDiscount) return false;
      if (_type == 'instant' && !p.instantOrderAvailable) return false;
      if (_type == 'preorder' && !p.preorderAvailable) return false;
      return true;
    }).toList();
    if (_sort == 'price_asc') {
      out.sort((a, b) => a.displayPrice.compareTo(b.displayPrice));
    } else if (_sort == 'price_desc') {
      out.sort((a, b) => b.displayPrice.compareTo(a.displayPrice));
    }
    return out;
  }

  bool _chipActive(String f) => switch (f) {
    'Sort by' => _sort != null,
    'Price' => _maxPrice != null,
    'Offers' => _offersOnly,
    'Type' => _type.isNotEmpty,
    _ => false,
  };

  @override
  void initState() {
    super.initState();
    _selected = widget.initialCategory;
    _search = widget.search;
    _searchController.text = widget.search;
    if (widget.openFilters) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _openFilters();
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final categories = ref.watch(homeCategoriesProvider);
    ref.watch(filtersProvider);
    final categoryItems = categories.valueOrNull ?? const [];
    final names = categoryItems
        .map((item) => item.name)
        .where((name) => name.isNotEmpty)
        .toList();
    // Searching without a picked category searches every category (the
    // API filters by category too, so defaulting to the first one hid
    // most results).
    final searchAll = _search.isNotEmpty && _selected.isEmpty;
    final selected = _selected.isNotEmpty
        ? _selected
        : (searchAll ? '' : (names.isNotEmpty ? names.first : ''));
    final selectedId = categoryItems
        .where((item) => item.name == selected)
        .map((item) => item.id)
        .firstOrNull;
    final products = ref.watch(
      catalogQueryProvider(
        CatalogQuery(
          category: selected.isEmpty ? null : selected,
          categoryId: selectedId,
          sort: _sort,
          search: _search.isEmpty ? null : _search,
        ),
      ),
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              _buildFilters(),
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildSidebar(
                      names.isEmpty && selected.isNotEmpty ? [selected] : names,
                      selected,
                    ),
                    Expanded(child: _buildProductGrid(products)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 16, 10),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => context.pop(),
            child: Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                color: Color(0xFFF2F2F2),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 15,
                color: Colors.black,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Container(
              height: 44,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: const Color(0xFFF2F2F2),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                children: [
                  Icon(Icons.search, size: 20, color: Colors.grey.shade600),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      textInputAction: TextInputAction.search,
                      onSubmitted: (value) => setState(() {
                        _search = value.trim();
                        // A new search looks in every category.
                        if (_search.isNotEmpty) _selected = '';
                      }),
                      decoration: InputDecoration(
                        hintText: 'Search products',
                        hintStyle: GoogleFonts.poppins(
                          fontSize: 13.5,
                          color: Colors.grey.shade600,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                      ),
                      style: GoogleFonts.poppins(fontSize: 13.5),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () => context.push(AppRouter.v2Cart),
            child: CartCountBadge(
              child: Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  color: Color(0xFFF2F2F2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.shopping_cart_outlined,
                  size: 19,
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        children: [
          _chip(
            child: Icon(
              Icons.tune_rounded,
              size: 18,
              color: Colors.grey.shade800,
            ),
            pad: 10,
            onTap: _openFilters,
          ),
          const SizedBox(width: 8),
          ..._filters.map((f) {
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: _chip(
                onTap: _openFilters,
                active: _chipActive(f),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      f,
                      style: GoogleFonts.poppins(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    if (f == 'Sort by') ...[
                      const SizedBox(width: 4),
                      Icon(
                        Icons.swap_vert_rounded,
                        size: 16,
                        color: Colors.grey.shade700,
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _chip({
    required Widget child,
    double pad = 12,
    VoidCallback? onTap,
    bool active = false,
  }) {
    final box = Container(
      height: 36,
      foregroundDecoration: active
          ? BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFF0E5A03), width: 1.4),
            )
          : null,
      padding: EdgeInsets.symmetric(horizontal: pad),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const Color(0xFFF2F2F2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: child,
    );
    if (onTap == null) return box;
    return GestureDetector(onTap: onTap, child: box);
  }

  Widget _buildSidebar(List<String> labels, String selected) {
    return SizedBox(
      width: 52,
      child: ListView.builder(
        padding: const EdgeInsets.only(top: 8, bottom: 24),
        itemCount: labels.length,
        itemBuilder: (context, i) {
          final label = labels[i];
          final active = label == selected;
          return GestureDetector(
            onTap: () => setState(() => _selected = label),
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
              padding: const EdgeInsets.symmetric(vertical: 18),
              decoration: BoxDecoration(
                color: active ? const Color(0xFFEAFDDD) : Colors.transparent,
                borderRadius: BorderRadius.circular(18),
              ),
              child: RotatedBox(
                quarterTurns: 3,
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  softWrap: false,
                  style: GoogleFonts.poppins(
                    fontSize: 11.5,
                    fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProductGrid(AsyncValue<List<CatalogProduct>> products) {
    if (products.isLoading) {
      return const Center(child: CircularProgressIndicator(strokeWidth: 2));
    }
    if (products.hasError) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            products.error.toString(),
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(fontSize: 13),
          ),
        ),
      );
    }
    final source = _applyFilters(
      products.valueOrNull ?? const <CatalogProduct>[],
    );
    final items = source
        .map(
          (p) => _Product(
            id: p.id,
            image: p.imageUrl,
            name: p.name,
            weight: p.weight,
            price: (p.displayPrice > 0 ? p.displayPrice : p.finalPrice).round(),
            oldPrice: p.price.round(),
            unit: p.category,
            bg: const Color(0xFFF4F7EF),
            badgeInImage: !p.hasDiscount,
            badge: p.hasDiscount ? '${p.discountPercentage.round()} % OFF' : '',
            canInstant: p.instantOrderAvailable,
            canPreorder: p.preorderAvailable,
          ),
        )
        .toList();

    if (items.isEmpty) {
      return Center(
        child: Text(
          'No products in this category',
          style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey.shade500),
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(6, 8, 12, 20),
      physics: const BouncingScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 0.52,
      ),
      itemCount: items.length,
      itemBuilder: (context, i) {
        final p = items[i];
        return GestureDetector(
          onTap: () =>
              context.push(AppRouter.v2ProductDetails, extra: {'id': p.id}),
          child: _ProductCard(
            product: p,
            liked: favoriteIdsContain(
              ref.watch(favoritesNotifierProvider).valueOrNull ?? const [],
              p.id,
            ),
            onInstant: () =>
                addProductToCart(context, ref, p.id, preorder: false),
            onPreorder: () =>
                addProductToCart(context, ref, p.id, preorder: true),
            onLike: () async {
              if (!await ensureLoggedIn(context, ref)) return;
              try {
                await ref
                    .read(favoritesNotifierProvider.notifier)
                    .toggleFavorite(p.id);
              } catch (e) {
                if (!context.mounted) return;
                await showCartOrAuthError(context, e);
              }
            },
          ),
        );
      },
    );
  }
}

class _Product {
  const _Product({
    required this.id,
    required this.image,
    required this.name,
    required this.weight,
    required this.price,
    required this.oldPrice,
    required this.unit,
    required this.bg,
    required this.badgeInImage,
    this.badge = '',
    this.canInstant = true,
    this.canPreorder = false,
  });

  /// From `instant_order_available` / `preorder_available`.
  final bool canInstant;
  final bool canPreorder;
  final String id;
  final String image;
  final String name;
  final String weight;
  final int price;
  final int oldPrice;
  final String unit;
  final Color bg;
  final bool badgeInImage;
  final String badge;
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({
    required this.product,
    required this.onLike,
    required this.onInstant,
    required this.onPreorder,
    this.liked = false,
  });

  /// Saved in GET /api/favorites.
  final bool liked;
  final _Product product;
  final VoidCallback onLike;
  final VoidCallback onInstant;
  final VoidCallback onPreorder;

  static const _green = Color(0xFF0E5A03);
  static const _yellow = Color(0xFFFFD600);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: product.bg,
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(
            aspectRatio: 1.15,
            child: Stack(
              fit: StackFit.expand,
              children: [
                AppImage(path: product.image, fit: BoxFit.cover),
                if (!product.badgeInImage) ...[
                  Positioned(
                    left: 8,
                    top: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE57373),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        product.badge.isEmpty ? product.weight : product.badge,
                        style: GoogleFonts.poppins(
                          fontSize: 9,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 8,
                    top: 8,
                    child: GestureDetector(
                      onTap: onLike,
                      child: Icon(
                        liked ? Icons.favorite : Icons.favorite_border,
                        size: 18,
                        color: const Color(0xFFE53935),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Flexible(
                        child: Text(
                          product.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                            height: 1.15,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        product.weight,
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  '₹ ${product.price}',
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.black,
                                  ),
                                ),
                                // MRP only when it is really higher.
                                if (product.oldPrice > product.price) ...[
                                  const SizedBox(width: 4),
                                  Text(
                                    '₹ ${product.oldPrice}',
                                    style: GoogleFonts.poppins(
                                      fontSize: 11,
                                      color: Colors.grey.shade500,
                                      decoration: TextDecoration.lineThrough,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                            Text(
                              product.unit,
                              style: GoogleFonts.poppins(
                                fontSize: 10,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 26,
                        height: 26,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: _green, width: 1.4),
                          color: Colors.white,
                        ),
                        child: const Icon(Icons.add, size: 16, color: _green),
                      ),
                    ],
                  ),
                  const Spacer(),
                  // Only the order types this product allows.
                  if (product.canInstant)
                    SizedBox(
                      width: double.infinity,
                      height: 29,
                      child: ElevatedButton(
                        onPressed: onInstant,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _green,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Text(
                          'Instant Order',
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            height: 1,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  if (product.canInstant && product.canPreorder)
                    const SizedBox(height: 6),
                  if (product.canPreorder)
                    SizedBox(
                      width: double.infinity,
                      height: 29,
                      child: ElevatedButton(
                        onPressed: onPreorder,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _yellow,
                          foregroundColor: Colors.black,
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Text(
                          'Pre - order',
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            height: 1,
                            color: Colors.black,
                          ),
                        ),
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
