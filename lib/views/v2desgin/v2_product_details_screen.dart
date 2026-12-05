import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/models/catalog/catalog_product.dart';
import '../../core/models/catalog/product_detail_dto.dart';
import '../../core/providers/cart_providers.dart';
import '../../core/providers/catalog_providers.dart';
import '../../core/providers/favorites_providers.dart';
import '../../core/providers/location_user_providers.dart';
import '../../core/providers/marketplace_providers.dart';
import '../../core/routes/app_router.dart';
import '../../core/widgets/app_network_image.dart';

import '../../core/utils/auth_guard.dart';
import '../../core/widgets/app_toast.dart';

/// Figma Product Details — exact layout (#0E5A03 / #5AA000).
class V2ProductDetailsScreen extends ConsumerStatefulWidget {
  const V2ProductDetailsScreen({
    super.key,
    this.productId,
    this.title = '',
    this.image,
    this.price = 0,
    this.oldPrice = 0,
    this.weight = '',
  });

  final String? productId;
  final String title;
  final String? image;
  final int price;
  final int oldPrice;
  final String weight;

  @override
  ConsumerState<V2ProductDetailsScreen> createState() =>
      _V2ProductDetailsScreenState();
}

class _V2ProductDetailsScreenState
    extends ConsumerState<V2ProductDetailsScreen> {
  static const _darkGreen = Color(0xFF0E5A03);
  static const _lime = Color(0xFF5AA000);

  int _qty = 1;
  int _page = 0;
  bool _adding = false;
  bool _liking = false;

  /// Order type picked by the user; null = default for this product.
  bool? _preorder;

  /// Same product from the list API (`POST /api/products`): the detail API
  /// has no weight, category, stock, discount or instant/pre-order flags.
  CatalogProduct? _card(String? id) {
    if (id == null || id.isEmpty) return null;
    final list =
        ref.watch(homeProductsProvider).valueOrNull ?? const <CatalogProduct>[];
    for (final p in list) {
      if (p.id == id) return p;
    }
    return null;
  }

  bool _isLiked(String? id) {
    if (id == null || id.isEmpty) return false;
    final favs = ref.watch(favoritesNotifierProvider).valueOrNull;
    return favs != null && favoriteIdsContain(favs, id);
  }

  String _money(num value) {
    if (value == value.roundToDouble()) return value.toInt().toString();
    return value.toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    final id = widget.productId;
    final detailAsync = id == null || id.isEmpty
        ? const AsyncValue<ProductDetailDto>.data(
            ProductDetailDto(
              id: '',
              name: '',
              price: 0,
              ourPrice: 0,
              finalPrice: 0,
              displayPrice: 0,
              preorderAvailable: false,
              hasDiscount: false,
              discountPercentage: 0,
              imageUrl: '',
              weight: '',
              category: '',
              stock: 0,
            ),
          )
        : ref.watch(productDetailProvider(id));
    // Unsellable / removed products return 404 from the detail API.
    final detailError = detailAsync.error;
    if (detailError is DioException &&
        detailError.response?.statusCode == 404) {
      return _buildUnavailable();
    }
    final detail = detailAsync.valueOrNull;
    final card = _card(id);
    final title = (detail != null && detail.name.isNotEmpty)
        ? detail.name
        : (card?.name.isNotEmpty == true ? card!.name : widget.title);
    final weight = (detail != null && detail.weight.isNotEmpty)
        ? detail.weight
        : (card?.weight.isNotEmpty == true ? card!.weight : widget.weight);
    final price = (detail?.displayPrice ?? 0) > 0
        ? detail!.displayPrice
        : ((card?.displayPrice ?? 0) > 0
              ? card!.displayPrice
              : widget.price.toDouble());
    final mrp = (detail?.price ?? 0) > 0
        ? detail!.price
        : ((card?.price ?? 0) > 0 ? card!.price : widget.oldPrice.toDouble());
    final oldPrice = mrp > price ? mrp : price;
    final category = detail != null && detail.category.isNotEmpty
        ? detail.category
        : (card?.category ?? '');
    // Detail API has no stock: unknown counts as in stock.
    final stock = (detail?.stock ?? 0) > 0 ? detail!.stock : card?.stock;
    final canInstant = card?.instantOrderAvailable ?? true;
    final canPreorder =
        card?.preorderAvailable ?? (detail?.preorderAvailable ?? false);
    final preorder = _preorder ?? (!canInstant && canPreorder);
    final images = <String>[
      if (detail != null && detail.imageUrl.isNotEmpty) detail.imageUrl,
      if (detail != null) ...detail.images.where((e) => e.isNotEmpty),
      if ((widget.image ?? '').isNotEmpty) widget.image!,
    ];
    final similar = category.isEmpty
        ? const <CatalogProduct>[]
        : ref
                  .watch(catalogQueryProvider(CatalogQuery(category: category)))
                  .valueOrNull
                  ?.where((item) => item.id != id)
                  .take(8)
                  .toList() ??
              const <CatalogProduct>[];

    final bottomPad = MediaQuery.paddingOf(context).bottom;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            SafeArea(
              bottom: false,
              child: CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: _buildTopBar(title: title, price: price),
                  ),
                  if (detailAsync.isLoading)
                    const SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    ),
                  SliverToBoxAdapter(child: _buildHero(images)),
                  SliverToBoxAdapter(
                    child: _buildInfo(
                      title,
                      weight,
                      price,
                      oldPrice,
                      detail,
                      category: category,
                      stock: stock,
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: _buildOrderType(
                      canInstant: canInstant,
                      canPreorder: canPreorder,
                      preorder: preorder,
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: _buildFeatures(
                      preorder: preorder,
                      rating: detail?.rating,
                      reviewCount: detail?.reviewCount ?? 0,
                      card: card,
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: _buildDescription(detail?.description),
                  ),
                  SliverToBoxAdapter(
                    child: _buildNutritions(detail?.nutritions ?? const []),
                  ),
                  SliverToBoxAdapter(
                    child: _buildReview(
                      detail?.rating,
                      detail?.reviewCount ?? 0,
                    ),
                  ),
                  if (id != null && id.isNotEmpty)
                    SliverToBoxAdapter(child: _buildReviews(id)),
                  if (similar.isNotEmpty)
                    SliverToBoxAdapter(child: _buildSimilar(similar)),
                  SliverToBoxAdapter(child: SizedBox(height: 110 + bottomPad)),
                ],
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: _buildBottomBar(
                bottomPad,
                detail,
                preorder: preorder,
                outOfStock: stock != null && stock <= 0,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _share(String title, double price) async {
    Map<String, dynamic> about = const {};
    try {
      about = await ref.read(aboutProvider.future);
    } catch (_) {}
    final store = '${about['android_store_url'] ?? ''}'.trim();
    final text = StringBuffer('$title – ₹${_money(price)} on Ethalnethra');
    if (store.isNotEmpty) text.write('\n$store');
    try {
      await SharePlus.instance.share(
        ShareParams(text: text.toString(), subject: title),
      );
    } catch (e) {
      if (mounted) showAppToast(context, 'Could not open share options');
    }
  }

  Widget _buildTopBar({required String title, required double price}) {
    final liked = _isLiked(widget.productId);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 0),
      child: Row(
        children: [
          _circleIcon(
            onTap: () => context.pop(),
            child: const Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 16,
              color: Colors.black,
            ),
          ),
          const Spacer(),
          _circleIcon(
            bg: const Color(0xFFEAF6E0),
            onTap: () async {
              final productId = widget.productId;
              if (productId == null || productId.isEmpty || _liking) return;
              if (!await ensureLoggedIn(context, ref)) return;
              setState(() => _liking = true);
              try {
                await ref
                    .read(favoritesNotifierProvider.notifier)
                    .toggleFavorite(productId);
                if (mounted) {
                  showAppToast(
                    context,
                    liked ? 'Removed from wishlist' : 'Added to wishlist',
                  );
                }
              } catch (e) {
                if (mounted) await showCartOrAuthError(context, e);
              } finally {
                if (mounted) setState(() => _liking = false);
              }
            },
            // Filled heart = saved in GET /api/favorites.
            child: _liking
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Icon(
                    liked ? Icons.favorite : Icons.favorite_border,
                    size: 20,
                    color: liked ? Colors.red : _darkGreen,
                  ),
          ),
          const SizedBox(width: 10),
          _circleIcon(
            onTap: () => _share(title, price),
            child: const Icon(
              Icons.share_outlined,
              size: 19,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _circleIcon({
    required Widget child,
    required VoidCallback onTap,
    Color bg = const Color(0xFFF2F2F2),
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
        alignment: Alignment.center,
        child: child,
      ),
    );
  }

  Widget _buildHero(List<String> images) {
    final count = images.isEmpty ? 1 : images.length;
    return Column(
      children: [
        const SizedBox(height: 8),
        SizedBox(
          height: 220,
          child: PageView.builder(
            itemCount: count,
            onPageChanged: (i) => setState(() => _page = i),
            itemBuilder: (_, i) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: AppImage(
                path: images.isEmpty ? '' : images[i],
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(count, (i) {
            final active = _page == i;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: active ? 18 : 7,
              height: 7,
              decoration: BoxDecoration(
                color: active ? _lime : const Color(0xFFD0D0D0),
                borderRadius: BorderRadius.circular(10),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildInfo(
    String title,
    String weight,
    double price,
    double oldPrice,
    ProductDetailDto? detail, {
    String category = '',
    int? stock,
  }) {
    final off = oldPrice > price && oldPrice > 0
        ? ((oldPrice - price) / oldPrice * 100).round()
        : 0;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {
              if (context.canPop()) context.pop();
            },
            child: Text(
              category.isEmpty ? 'Product' : 'Explore $category  >',
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: _lime,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  title.isEmpty ? 'Product' : title,
                  style: GoogleFonts.poppins(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                    height: 1.2,
                  ),
                ),
              ),
              Text(
                stock != null && stock <= 0 ? 'Out of stock' : 'In Stock',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: _darkGreen,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            weight,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: const Color(0xFF9E9E9E),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Text(
                '₹ ${_money(price)}',
                style: GoogleFonts.poppins(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              if (off > 0) ...[
                const SizedBox(width: 10),
                Text(
                  '₹ ${_money(oldPrice)}',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: const Color(0xFFB0B0B0),
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAF6E0),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '$off% OFF',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: _darkGreen,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  /// Instant delivery vs Pre-order (from the product's availability flags).
  Widget _buildOrderType({
    required bool canInstant,
    required bool canPreorder,
    required bool preorder,
  }) {
    Widget chip(
      String label,
      String sub,
      bool selected,
      bool enabled,
      VoidCallback onTap,
    ) {
      return Expanded(
        child: GestureDetector(
          onTap: enabled
              ? onTap
              : () => showAppToast(
                  context,
                  '$label is not available for this product',
                ),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            decoration: BoxDecoration(
              color: selected ? _darkGreen : Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: enabled ? _darkGreen : const Color(0xFFDDDDDD),
              ),
            ),
            child: Column(
              children: [
                Text(
                  label,
                  style: GoogleFonts.poppins(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: selected
                        ? Colors.white
                        : (enabled ? _darkGreen : Colors.black38),
                  ),
                ),
                Text(
                  enabled ? sub : 'Not available',
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    color: selected ? Colors.white70 : Colors.black45,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(
        children: [
          chip(
            'Instant order',
            'Delivered today',
            !preorder,
            canInstant,
            () => setState(() => _preorder = false),
          ),
          const SizedBox(width: 12),
          chip(
            'Pre-order',
            'Scheduled delivery',
            preorder,
            canPreorder,
            () => setState(() => _preorder = true),
          ),
        ],
      ),
    );
  }

  void _showInfoSheet(String title, String body) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (sheet) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 20, 22, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                body,
                style: GoogleFonts.poppins(fontSize: 13.5, height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatures({
    required bool preorder,
    required double? rating,
    required int reviewCount,
    required CatalogProduct? card,
  }) {
    Widget item(IconData icon, String label, VoidCallback onTap) {
      return Expanded(
        child: InkWell(
          onTap: onTap,
          child: Column(
            children: [
              Icon(icon, size: 22, color: Colors.black87),
              const SizedBox(height: 6),
              Text(
                label,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      );
    }

    String window(String start, String end) =>
        start.isEmpty || end.isEmpty ? '' : ' Order between $start and $end.';
    final deliveryBody = preorder
        ? 'Pre-order: pick a delivery slot at checkout and we deliver on that day.'
              '${window(card?.preorderOrderStartTime ?? '', card?.preorderOrderEndTime ?? '')}'
        : 'Instant order: delivered to your address today, usually within the hour.'
              '${window(card?.instantOrderStartTime ?? '', card?.instantOrderEndTime ?? '')}';
    final ratingLabel = rating == null || rating <= 0
        ? 'No ratings yet'
        : '${rating.toStringAsFixed(1)} Rating';

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: Color(0xFFEEEEEE)),
            bottom: BorderSide(color: Color(0xFFEEEEEE)),
          ),
        ),
        child: Material(
          type: MaterialType.transparency,
          child: Row(
            children: [
              item(
                Icons.local_shipping_outlined,
                preorder ? 'Pre-order' : 'Fast Delivery',
                () => _showInfoSheet(
                  preorder ? 'Pre-order delivery' : 'Fast delivery',
                  deliveryBody,
                ),
              ),
              Container(width: 1, height: 36, color: const Color(0xFFE5E5E5)),
              item(Icons.star_border_rounded, ratingLabel, _openReviewSheet),
              Container(width: 1, height: 36, color: const Color(0xFFE5E5E5)),
              item(
                Icons.headset_mic_outlined,
                '24/7 Support',
                () => context.push(AppRouter.v2Help),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Rate the product: POST /api/products/{id}/reviews.
  Future<void> _openReviewSheet() async {
    final id = widget.productId;
    if (id == null || id.isEmpty) return;
    if (!await ensureLoggedIn(context, ref)) return;
    if (!mounted) return;
    var stars = 5;
    final comment = TextEditingController();
    final sent = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (sheet) => StatefulBuilder(
        builder: (sheet, setSheet) => Padding(
          padding: EdgeInsets.fromLTRB(
            22,
            20,
            22,
            20 + MediaQuery.viewInsetsOf(sheet).bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Rate this product',
                style: GoogleFonts.poppins(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (i) {
                  return IconButton(
                    onPressed: () => setSheet(() => stars = i + 1),
                    icon: Icon(
                      i < stars
                          ? Icons.star_rounded
                          : Icons.star_border_rounded,
                      size: 34,
                      color: const Color(0xFFFFC107),
                    ),
                  );
                }),
              ),
              TextField(
                controller: comment,
                maxLines: 3,
                decoration: const InputDecoration(
                  hintText: 'Write a short review (optional)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _darkGreen,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () => Navigator.of(sheet).pop(true),
                  child: const Text('Submit review'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    if (sent != true || !mounted) return;
    try {
      await ref
          .read(marketplaceRepositoryProvider)
          .submitReview(
            productId: id,
            rating: stars,
            comment: comment.text.trim(),
          );
      ref.invalidate(productReviewsProvider(id));
      ref.invalidate(productDetailProvider(id));
      if (mounted) showAppToast(context, 'Thanks! Your review was submitted');
    } catch (e) {
      if (mounted) await showCartOrAuthError(context, e);
    }
  }

  Widget _buildDescription(String? description) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Product Detail',
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            (description == null || description.trim().isEmpty)
                ? 'No description from the store yet.'
                : description,
            style: GoogleFonts.poppins(
              fontSize: 13,
              height: 1.45,
              color: const Color(0xFF7A7A7A),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUnavailable() {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          onPressed: () => context.canPop()
              ? context.pop()
              : context.go(AppRouter.v2Home),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.remove_shopping_cart_outlined,
                size: 56,
                color: Colors.grey.shade400,
              ),
              const SizedBox(height: 16),
              Text(
                'This product is no longer available',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'It may be out of stock or removed from the store.',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 13.5,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: 200,
                height: 46,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0E5A03),
                    foregroundColor: Colors.white,
                    minimumSize: const Size(200, 46),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(23),
                    ),
                  ),
                  onPressed: () => context.go(AppRouter.v2Home),
                  child: Text(
                    'Continue shopping',
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// `nutritions` from the detail API (e.g. {"Calories": "18 kcal"}).
  Widget _buildNutritions(List<dynamic> nutritions) {
    final entries = <(String, String)>[
      for (final n in nutritions)
        if (n is Map)
          for (final e in n.entries) ('${e.key}', '${e.value}'),
    ];
    if (entries.isEmpty) return const SizedBox.shrink();
    return _listRow(
      title: 'Nutritions',
      trailing: Flexible(
        child: Wrap(
          alignment: WrapAlignment.end,
          spacing: 6,
          runSpacing: 4,
          children: [
            for (final e in entries)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F0F0),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${e.$1}: ${e.$2}',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: const Color(0xFF6B6B6B),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildReview(double? rating, int count) {
    final r = (rating ?? 0).clamp(0, 5);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _openReviewSheet,
      child: _listRow(
        title: count > 0 ? 'Review ($count)' : 'Review',
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(
            5,
            (i) => Icon(
              i < r.round() ? Icons.star_rounded : Icons.star_border_rounded,
              size: 18,
              color: const Color(0xFFFFC107),
            ),
          ),
        ),
      ),
    );
  }

  Widget _listRow({required String title, required Widget trailing}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 12, 0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ),
          trailing,
          const Icon(Icons.chevron_right_rounded, color: Colors.black54),
        ],
      ),
    );
  }

  Widget _buildReviews(String productId) {
    final reviews = ref.watch(productReviewsProvider(productId));
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: reviews.when(
        loading: () => const SizedBox.shrink(),
        error: (_, __) => const SizedBox.shrink(),
        data: (data) {
          if (data.reviews.isEmpty) return const SizedBox.shrink();
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Reviews ${data.average} (${data.total})',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              for (final review in data.reviews.take(3))
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    '${review.userName}  ${review.rating}/5\n${review.comment}',
                    style: GoogleFonts.poppins(fontSize: 12.5, height: 1.35),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSimilar(List<CatalogProduct> similar) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 12),
          child: Text(
            'Similar Products',
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
        ),
        SizedBox(
          height: 210,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: similar.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, i) {
              final s = similar[i];
              return GestureDetector(
                onTap: () => context.push(
                  AppRouter.v2ProductDetails,
                  extra: {'id': s.id},
                ),
                child: _SimilarCard(
                  image: s.imageUrl,
                  name: s.name,
                  discount: s.hasDiscount ? s.discountPercentage.round() : 0,
                  bg: const Color(0xFFF4F7EF),
                  onTap: () {
                    context.push(
                      AppRouter.v2ProductDetails,
                      extra: {'id': s.id},
                    );
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildBottomBar(
    double bottomPad,
    ProductDetailDto? detail, {
    bool preorder = false,
    bool outOfStock = false,
  }) {
    return Container(
      padding: EdgeInsets.fromLTRB(16, 14, 16, 14 + bottomPad * 0.5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Qty: +  1  −  (Figma order)
          Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFEAF6E0),
              borderRadius: BorderRadius.circular(28),
            ),
            child: Row(
              children: [
                _qtyBtn(
                  icon: Icons.add,
                  filled: false,
                  onTap: () => setState(() => _qty++),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    '$_qty',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                _qtyBtn(
                  icon: Icons.remove,
                  filled: true,
                  onTap: () {
                    if (_qty > 1) setState(() => _qty--);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: SizedBox(
              height: 52,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(33),
                  gradient: const LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [_lime, _darkGreen],
                    stops: [0.0, 1.0],
                  ),
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(33),
                    onTap: _adding
                        ? null
                        : () async {
                            final id = detail?.id ?? widget.productId;
                            if (id == null || id.isEmpty) return;
                            if (outOfStock) {
                              showAppToast(
                                context,
                                'This product is out of stock',
                              );
                              return;
                            }
                            if (!await ensureLoggedIn(context, ref)) return;
                            setState(() => _adding = true);
                            try {
                              await ref
                                  .read(cartNotifierProvider.notifier)
                                  .addToCart(
                                    id,
                                    quantity: _qty,
                                    preorder: preorder,
                                  );
                              if (context.mounted) {
                                showAppToast(
                                  context,
                                  preorder
                                      ? 'Added to pre-order cart'
                                      : 'Added to cart',
                                );
                                // Open the cart on the matching tab.
                                context.push(AppRouter.v2Cart, extra: preorder);
                              }
                            } catch (e) {
                              if (context.mounted) {
                                await showCartOrAuthError(context, e);
                              }
                            } finally {
                              if (mounted) setState(() => _adding = false);
                            }
                          },
                    child: Center(
                      child: Text(
                        preorder ? 'Pre-order now' : 'Add to cart',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          height: 1,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _qtyBtn({
    required IconData icon,
    required bool filled,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: filled ? _darkGreen : Colors.white,
          border: filled ? null : Border.all(color: Colors.white),
          boxShadow: filled
              ? null
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 4,
                  ),
                ],
        ),
        child: Icon(
          icon,
          size: 18,
          color: filled ? Colors.white : Colors.black87,
        ),
      ),
    );
  }
}

class _SimilarCard extends StatelessWidget {
  const _SimilarCard({
    required this.image,
    required this.name,
    required this.bg,
    required this.onTap,
    this.discount = 0,
  });

  /// `discount_percentage` of the product (0 = no badge).
  final int discount;
  final String image;
  final String name;
  final Color bg;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 148,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(16),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 100,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  AppImage(path: image, fit: BoxFit.cover),
                  if (discount > 0)
                    Positioned(
                      left: 8,
                      top: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE57373),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '$discount % OFF',
                          style: GoogleFonts.poppins(
                            fontSize: 8,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  const Positioned(
                    right: 8,
                    top: 8,
                    child: Icon(Icons.favorite, size: 14, color: Colors.white),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Text(
                        '500 g',
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  '₹ 20',
                                  style: GoogleFonts.poppins(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '₹ 25',
                                  style: GoogleFonts.poppins(
                                    fontSize: 10,
                                    color: Colors.grey,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              '₹4/100 g',
                              style: GoogleFonts.poppins(
                                fontSize: 9,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 26,
                        height: 26,
                        decoration: const BoxDecoration(
                          color: Color(0xFF5AA000),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.add,
                          size: 16,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
