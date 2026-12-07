import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/widgets/cart_count_badge.dart';
import '../../core/providers/cart_providers.dart';
import '../../core/providers/catalog_providers.dart';
import '../../core/providers/favorites_providers.dart';
import '../../core/routes/app_router.dart';
import '../../core/widgets/app_network_image.dart';
import '../../core/widgets/filter_sheet.dart';
import 'v2_assets.dart';
import '../../core/api/api_endpoints.dart';
import '../../core/providers/marketplace_providers.dart';

import '../../core/widgets/app_toast.dart';

/// Figma My wishlist — search, chips, 2-col product cards.
class V2WishlistScreen extends ConsumerStatefulWidget {
  const V2WishlistScreen({super.key});

  @override
  ConsumerState<V2WishlistScreen> createState() => _V2WishlistScreenState();
}

class _V2WishlistScreenState extends ConsumerState<V2WishlistScreen> {
  static const _green = Color(0xFF0E5A03);
  static const _grey = Color(0xFFDADADA);
  static const _chipBg = Color(0xFFF2F2F2);

  /// Chips from GET /api/favorites/categories.
  List<String> get _chips {
    final chips = ref
        .watch(wishlistChipsProvider(ApiEndpoints.favoritesCategories))
        .valueOrNull;
    return chips == null || chips.isEmpty ? const ['All items'] : chips;
  }

  int _chip = 0;
  String _query = '';
  bool _addingAll = false;

  /// Category of a saved product: from the favourites row, else from the
  /// product detail API (cached per product).
  String _categoryOf(String id, String fromRow) {
    if (fromRow.isNotEmpty) return fromRow;
    return ref.watch(productDetailProvider(id)).valueOrNull?.category ?? '';
  }

  /// Chip "Fruits" matches "Fruits" / "Fresh Fruits"; "Dairy" also matches
  /// milk categories; "Vegetables" also matches fresh produce.
  bool _matchesChip(String category, String chip) {
    final c = category.toLowerCase();
    final k = chip.toLowerCase().trim();
    if (k.isEmpty || k.startsWith('all')) return true;
    if (c.isEmpty) return false;
    final stem = k.endsWith('s') ? k.substring(0, k.length - 1) : k;
    if (c.contains(stem)) return true;
    if (stem == 'dairy' && c.contains('milk')) return true;
    if (stem == 'vegetable' && c.contains('produce')) return true;
    return false;
  }

  /// Adds products to the cart and KEEPS them in the wishlist
  /// (POST /api/cart/add). Pre-order-only products go to the pre-order cart.
  Future<int> _addToCart(List<_WishItem> list) async {
    final cart = ref.read(cartNotifierProvider.notifier);
    var added = 0;
    Object? lastError;
    for (final item in list) {
      try {
        final detail = ref.read(productDetailProvider(item.id)).valueOrNull;
        final preorderOnly =
            detail != null &&
            !detail.instantOrderAvailable &&
            detail.preorderAvailable;
        await cart.addToCart(item.id, preorder: preorderOnly);
        added++;
      } catch (e) {
        lastError = e;
      }
    }
    if (added == 0 && lastError != null) throw lastError;
    return added;
  }

  Future<void> _addAll(List<_WishItem> list) async {
    if (_addingAll || list.isEmpty) return;
    setState(() => _addingAll = true);
    try {
      final added = await _addToCart(list);
      if (!mounted) return;
      showAppToast(
        context,
        added == list.length
            ? '$added item${added == 1 ? '' : 's'} added to cart'
            : '$added of ${list.length} items added to cart',
      );
      context.push(AppRouter.v2Cart);
    } catch (e) {
      if (mounted) showAppToast(context, e, type: ToastType.error);
    } finally {
      if (mounted) setState(() => _addingAll = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final favAsync = ref.watch(favoritesNotifierProvider);
    final favorites = favAsync.valueOrNull ?? const [];
    final chips = _chips;
    final chip = chips[_chip.clamp(0, chips.length - 1)];
    final q = _query.trim().toLowerCase();
    final allItems = favorites.map((item) {
      // GET /api/favorites sends a wrong image for some products (e.g.
      // tomato.jpg for Kyma rice); the product detail API has the real one.
      final detail = ref.watch(productDetailProvider(item.id)).valueOrNull;
      final image = (detail?.imageUrl ?? '').isNotEmpty
          ? detail!.imageUrl
          : item.imageUrl;
      return _WishItem(
        image,
        item.name,
        item.price.round(),
        item.id,
        _categoryOf(item.id, item.category),
      );
    }).toList();
    final items = allItems
        .where((i) => _matchesChip(i.category, chip))
        .where((i) => q.isEmpty || i.name.toLowerCase().contains(q))
        .toList();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              _buildSearchRow(),
              _buildChips(),
              if (items.isNotEmpty)
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: _addingAll ? null : () => _addAll(items),
                    child: Text(
                      _addingAll ? 'Adding…' : 'Add all to cart',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        color: _green,
                      ),
                    ),
                  ),
                ),
              Expanded(
                child: favAsync.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : favAsync.hasError
                    ? Center(child: Text(favAsync.error.toString()))
                    : items.isEmpty
                    ? Center(
                        child: Text(
                          allItems.isEmpty
                              ? 'No saved products'
                              : 'No saved products match this filter',
                          style: GoogleFonts.poppins(),
                        ),
                      )
                    : GridView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                        physics: const BouncingScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 14,
                              crossAxisSpacing: 14,
                              childAspectRatio: 0.58,
                            ),
                        itemCount: favAsync.isLoading ? 0 : items.length,
                        itemBuilder: (context, i) => _WishCard(
                          item: items[i],
                          onOpen: () => context.push(
                            AppRouter.v2ProductDetails,
                            extra: {'id': items[i].id},
                          ),
                          onRemove: () => ref
                              .read(favoritesNotifierProvider.notifier)
                              .toggleFavorite(items[i].id),
                          onAddCart: () async {
                            try {
                              await _addToCart([items[i]]);
                              if (!context.mounted) return;
                              showAppToast(
                                context,
                                '${items[i].name} added to cart',
                              );
                            } catch (e) {
                              if (!context.mounted) return;
                              showAppToast(context, e, type: ToastType.error);
                            }
                          },
                        ),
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
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
      child: Row(
        children: [
          _circleBtn(
            onTap: () {
              if (context.canPop()) {
                context.pop();
              } else {
                context.go(AppRouter.v2Home);
              }
            },
            child: const Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 16,
              color: Colors.black,
            ),
          ),
          Expanded(
            child: Text(
              'My wishlist',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
          ),
          CartCountBadge(
            child: _circleBtn(
              onTap: () => context.push(AppRouter.v2Cart),
              child: const Icon(
                Icons.shopping_cart_outlined,
                size: 20,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _circleBtn({required VoidCallback onTap, required Widget child}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 42,
        height: 42,
        decoration: const BoxDecoration(
          color: Color(0xFFF2F2F2),
          shape: BoxShape.circle,
        ),
        alignment: Alignment.center,
        child: child,
      ),
    );
  }

  Widget _buildSearchRow() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: _chipBg,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: _grey),
              ),
              child: Row(
                children: [
                  Icon(Icons.search, size: 22, color: Colors.grey.shade600),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      onChanged: (v) => setState(() => _query = v),
                      textInputAction: TextInputAction.search,
                      style: GoogleFonts.poppins(fontSize: 13.5),
                      decoration: InputDecoration(
                        hintText: 'Search your wishlist',
                        hintStyle: GoogleFonts.poppins(
                          fontSize: 13.5,
                          color: Colors.grey.shade600,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () async {
              final picked = await showChipFilterSheet(
                context,
                title: 'Filter wishlist',
                options: _chips,
                selected: {_chip},
              );
              if (picked != null && picked.isNotEmpty && mounted) {
                setState(() => _chip = picked.first);
              }
            },
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: _chipBg,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: _grey),
              ),
              alignment: Alignment.center,
              child: Image.asset(
                V2Assets.wishFilter,
                width: 20,
                height: 18,
                errorBuilder: (_, __, ___) => Icon(
                  Icons.tune_rounded,
                  color: Colors.grey.shade800,
                  size: 22,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChips() {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _chips.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final active = _chip.clamp(0, _chips.length - 1) == i;
          return GestureDetector(
            onTap: () => setState(() => _chip = i),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: active ? _green : Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: active ? _green : _grey),
              ),
              child: Text(
                _chips[i],
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: active ? Colors.white : Colors.black87,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _WishItem {
  _WishItem(this.image, this.name, this.price, this.id, this.category);
  final String image;
  final String name;
  final int price;
  final String id;
  final String category;
}

class _WishCard extends StatelessWidget {
  const _WishCard({
    required this.item,
    required this.onOpen,
    required this.onRemove,
    required this.onAddCart,
  });

  final _WishItem item;
  final VoidCallback onOpen;
  final VoidCallback onRemove;
  final VoidCallback onAddCart;

  static const _green = Color(0xFF0E5A03);
  static const _grey = Color(0xFFDADADA);
  static const _cardBg = Color(0xFFEBEBEB);

  PopupMenuItem<String> _menuItem(String value, IconData icon, String label) =>
      PopupMenuItem<String>(
        value: value,
        height: 42,
        child: Row(
          children: [
            Icon(
              icon,
              size: 19,
              color: value == 'remove' ? Colors.red.shade700 : Colors.black87,
            ),
            const SizedBox(width: 10),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: value == 'remove' ? Colors.red.shade700 : Colors.black87,
              ),
            ),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _grey.withValues(alpha: 0.6)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 5,
            child: Stack(
              fit: StackFit.expand,
              children: [
                GestureDetector(
                  onTap: onOpen,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: AppImage(path: item.image, fit: BoxFit.cover),
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: PopupMenuButton<String>(
                    tooltip: 'More options',
                    padding: EdgeInsets.zero,
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    onSelected: (v) {
                      switch (v) {
                        case 'open':
                          onOpen();
                        case 'cart':
                          onAddCart();
                        case 'remove':
                          onRemove();
                      }
                    },
                    itemBuilder: (_) => [
                      _menuItem(
                        'open',
                        Icons.visibility_outlined,
                        'View product',
                      ),
                      _menuItem(
                        'cart',
                        Icons.shopping_cart_outlined,
                        'Add to cart',
                      ),
                      _menuItem(
                        'remove',
                        Icons.delete_outline,
                        'Remove from wishlist',
                      ),
                    ],
                    child: Container(
                      width: 36,
                      height: 36,
                      alignment: Alignment.center,
                      child: Container(
                        width: 28,
                        height: 28,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.more_vert_rounded,
                          size: 16,
                          color: Colors.black54,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 6,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: onOpen,
                    child: Text(
                      item.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '₹ ${item.price}',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.check_circle, size: 14, color: _green),
                      const SizedBox(width: 4),
                      Text(
                        'In stock',
                        style: GoogleFonts.poppins(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w500,
                          color: _green,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    height: 34,
                    child: ElevatedButton(
                      onPressed: onAddCart,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _green,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: EdgeInsets.zero,
                        minimumSize: const Size(0, 34),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: Text(
                        'Add to cart',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          height: 1,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: onRemove,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.favorite_border_rounded,
                          size: 16,
                          color: Colors.grey.shade600,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Remove',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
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
