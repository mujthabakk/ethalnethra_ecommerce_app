import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/providers/auth_providers.dart';
import '../../../core/providers/kitchen_providers.dart';
import '../../../core/repositories/kitchen_repository.dart';
import '../../../core/routes/app_router.dart';
import '../../../core/widgets/app_network_image.dart';
import 'kistcher_assets.dart';

import '../../../core/widgets/app_toast.dart';

import '../../../core/utils/auth_guard.dart';

/// Figma Kitchen product details — dark hero, concave-top frosted sheet that
/// fades from the blurred hero into `#FAF8EA`, accent `#F2D262`.
class KistcherProductScreen extends ConsumerStatefulWidget {
  const KistcherProductScreen({
    super.key,
    this.title = '',
    this.price = 0,
    this.menuItemId = '',
    this.restaurantId = '',
    this.image = '',
  });

  final String title;
  final int price;
  final String menuItemId;
  final String restaurantId;
  final String image;

  @override
  ConsumerState<KistcherProductScreen> createState() =>
      _KistcherProductScreenState();
}

class _KistcherProductScreenState extends ConsumerState<KistcherProductScreen> {
  static const _bg = Color(0xFFFAF8EA);
  static const _heroDark = Color(0xFF14181D);
  static const _accent = Color(0xFFF2D262);
  static const _chipOff = Color(0xFFECEADF);
  static const _qtyFill = Color(0xFFFBF7CF);
  static const _qtyBtn = Color(0xFFF5E393);
  static const _muted = Color(0xFF5A5954);
  static const _body = Color(0xFF6F6E68);

  // Figma: hero 440×380, sheet shoulders at 80% of the hero height.
  static const _heroAspect = 380 / 440;
  static const _sheetRatio = 0.8;
  static const _hazeHeight = 150.0;
  static const _hPad = 24.0;

  int _page = 0;
  int _size = 0;
  int _qty = 1;
  bool _liked = false;
  bool _descExpanded = false;
  late String _title = widget.title;
  late int _price = widget.price;
  late String _image = widget.image;
  String _description = '';

  /// Sizes from the menu-item API; none shown when the dish has no sizes.
  List<String> _sizes = const [];
  Map<String, int> _sizePrices = const {};
  int _basePrice = 0;

  List<_OftenItem> _often = const [];

  /// Restaurant of this dish: from the route, else from the menu-item API
  /// (`restaurant_id`). Needed by POST /api/kitchen/cart/add.
  late String _restaurantId = widget.restaurantId;
  String _rating = '';
  String _etaMins = '';
  String _deliveryFee = '';
  bool _adding = false;

  @override
  void initState() {
    super.initState();
    _load();
    _loadLiked();
  }

  /// Opens a dish from "Often Order with" on its own product page.
  void _openOften(_OftenItem item) {
    if (item.id.isEmpty) return;
    context.push(
      AppRouter.kistcherProduct,
      extra: {
        'id': item.id,
        'restaurantId': item.restaurantId.isNotEmpty
            ? item.restaurantId
            : _restaurantId,
        'title': item.name,
        'price': item.price,
        'image': item.image,
      },
    );
  }

  /// "See all": every often-ordered dish in a sheet; tap one to open it.
  void _showAllOften() {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: const Color(0xFFFAF8EA),
      builder: (sheet) => SafeArea(
        child: ListView.separated(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          itemCount: _often.length + 1,
          separatorBuilder: (_, i) =>
              i == 0 ? const SizedBox(height: 8) : const Divider(height: 1),
          itemBuilder: (_, i) {
            if (i == 0) {
              return Text(
                'Often ordered with',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              );
            }
            final item = _often[i - 1];
            return ListTile(
              contentPadding: EdgeInsets.zero,
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(
                  width: 52,
                  height: 52,
                  child: AppImage(path: item.image, fit: BoxFit.cover),
                ),
              ),
              title: Text(
                item.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(fontSize: 14),
              ),
              subtitle: Text(
                '₹ ${item.price}',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () {
                Navigator.pop(sheet);
                _openOften(item);
              },
            );
          },
        ),
      ),
    );
  }

  Future<void> _load() async {
    final id = widget.menuItemId;
    if (id.isEmpty) return;
    final repo = ref.read(kitchenRepositoryProvider);
    try {
      final item = await repo.fetchMenuItem(id);
      List<KitchenMenuItem> often;
      try {
        often = await repo.fetchOftenOrdered(id);
      } catch (_) {
        often = const [];
      }
      if (!mounted) return;
      setState(() {
        if (item != null) {
          if (item.restaurantId.isNotEmpty) _restaurantId = item.restaurantId;
          _rating = item.rating;
          _etaMins = item.etaMins;
          _deliveryFee = item.deliveryFee;
          if (item.name.isNotEmpty) _title = item.name;
          if (item.price > 0) _price = item.price;
          if (item.imageUrl.isNotEmpty) _image = item.imageUrl;
          _description = item.description;
          _sizes = item.sizes;
          _sizePrices = item.sizePrices;
          _basePrice = _price;
          // Default to "Regular" when present (API base price).
          final regular = _sizes.indexWhere(
            (s) => s.toLowerCase() == 'regular',
          );
          _size = regular >= 0 ? regular : 0;
          _price = _priceFor(_size);
        }
        _often = often
            .map(
              (row) => _OftenItem(
                row.name,
                row.price,
                row.imageUrl,
                id: row.id,
                restaurantId: row.restaurantId,
              ),
            )
            .toList();
      });
    } catch (_) {}
  }

  /// Heart state from GET /api/kitchen/wishlist (logged-in users).
  Future<void> _loadLiked() async {
    final id = widget.menuItemId;
    if (id.isEmpty || !ref.read(authStorageProvider).isLoggedIn) return;
    try {
      final rows = await ref.read(kitchenRepositoryProvider).fetchWishlist();
      if (mounted) setState(() => _liked = rows.any((r) => r.id == id));
    } catch (_) {}
  }

  Future<void> _toggleLike() async {
    final id = widget.menuItemId;
    if (id.isEmpty) return;
    if (!await ensureLoggedIn(context, ref)) return;
    if (!mounted) return;
    final next = !_liked;
    setState(() => _liked = next);
    final repo = ref.read(kitchenRepositoryProvider);
    try {
      if (next) {
        await repo.addWishlist(id);
      } else {
        await repo.removeWishlist(id);
      }
      if (mounted) {
        showAppToast(
          context,
          next ? 'Added to wishlist' : 'Removed from wishlist',
        );
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _liked = !next);
      await showCartOrAuthError(context, e);
    }
  }

  Future<void> _addToCart() async {
    if (_adding) return;
    final itemId = widget.menuItemId;
    if (itemId.isEmpty) {
      showAppToast(context, 'This dish cannot be ordered right now');
      return;
    }
    if (!await ensureLoggedIn(context, ref)) return;
    if (!mounted) return;
    setState(() => _adding = true);
    final repo = ref.read(kitchenRepositoryProvider);
    try {
      if (_restaurantId.isEmpty) {
        // Opened without a restaurant: read it from the dish itself.
        final item = await repo.fetchMenuItem(itemId);
        _restaurantId = item?.restaurantId ?? '';
      }
      if (_restaurantId.isEmpty) {
        if (!mounted) return;
        showAppToast(context, 'Could not find the restaurant for this dish');
        return;
      }
      await repo.addToCart(
        restaurantId: _restaurantId,
        menuItemId: itemId,
        quantity: _qty,
        size: _sizes.isEmpty ? '' : _sizes[_size],
      );
    } catch (e) {
      if (!mounted) return;
      await showCartOrAuthError(context, e);
      return;
    } finally {
      if (mounted) setState(() => _adding = false);
    }
    if (!mounted) return;
    showAppToast(context, 'Added to cart');
    context.push(AppRouter.kistcherCart);
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final width = media.size.width;
    final topPad = media.padding.top;
    final bottomPad = media.padding.bottom;
    final imageH = width * _heroAspect;
    final sheetY = imageH * _sheetRatio;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: _bg,
        body: Stack(
          children: [
            // Hero — dark plate runs past the image so the sheet's blur
            // picks up the same smoky haze as Figma.
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: sheetY + _hazeHeight,
              child: ColoredBox(
                color: _heroDark,
                child: PageView.builder(
                  itemCount: 3,
                  onPageChanged: (i) => setState(() => _page = i),
                  itemBuilder: (_, __) => Align(
                    alignment: Alignment.topCenter,
                    child: _image.isEmpty
                        ? const SizedBox.shrink()
                        : AppImage(
                            path: _image,
                            width: width,
                            height: imageH,
                            fit: BoxFit.cover,
                          ),
                  ),
                ),
              ),
            ),

            // Page dots sit on the sheet's shoulder line
            Positioned(
              top: sheetY - 4,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (i) {
                  final on = _page == i;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 2.5),
                    width: on ? 27 : 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: on
                          ? Colors.white
                          : Colors.white.withValues(alpha: 0.35),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  );
                }),
              ),
            ),

            // Frosted concave sheet
            Positioned.fill(
              top: sheetY,
              child: ClipPath(
                clipper: const _ConcaveTopClipper(),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                        child: const SizedBox.expand(),
                      ),
                    ),
                    // Alpha ramp sampled from Figma: haze → solid cream.
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              _bg.withValues(alpha: 0.50),
                              _bg.withValues(alpha: 0.54),
                              _bg.withValues(alpha: 0.60),
                              _bg.withValues(alpha: 0.72),
                              _bg.withValues(alpha: 0.865),
                              _bg.withValues(alpha: 0.965),
                              _bg,
                              _bg,
                            ],
                            stops: _hazeStops(media.size.height - sheetY),
                          ),
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        padding: EdgeInsets.fromLTRB(
                          _hPad,
                          42,
                          _hPad,
                          96 + bottomPad,
                        ),
                        child: _buildContent(),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Top actions
            Positioned(
              top: topPad + 27,
              left: 28,
              right: 28,
              child: Row(
                children: [
                  _GlassCircleBtn(
                    onTap: () => context.pop(),
                    child: const Icon(
                      Icons.arrow_back,
                      size: 20,
                      color: Colors.white,
                    ),
                  ),
                  const Spacer(),
                  _GlassCircleBtn(
                    onTap: _toggleLike,
                    // Outline = not in wishlist, filled red = saved.
                    child: Icon(
                      _liked ? Icons.favorite : Icons.favorite_border,
                      size: 18,
                      color: _liked ? const Color(0xFFE53935) : Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            // Bottom bar
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                color: _bg,
                padding: EdgeInsets.fromLTRB(
                  _hPad - 4,
                  12,
                  _hPad,
                  16 + bottomPad,
                ),
                child: _buildBottomBar(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Maps the 150px Figma haze ramp onto the sheet's actual height.
  List<double> _hazeStops(double sheetH) {
    final h = sheetH <= 0 ? _hazeHeight : sheetH;
    double s(double px) => (px / h).clamp(0.0, 1.0);
    return [0, s(22), s(46), s(70), s(94), s(118), s(_hazeHeight), 1];
  }

  Widget _buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                _title,
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                  color: Colors.black,
                  height: 1.3,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Image.asset(
              KistcherAssets.prodStar,
              width: 20,
              height: 19,
              errorBuilder: (_, __, ___) =>
                  const Icon(Icons.star_rounded, size: 20, color: _accent),
            ),
            const SizedBox(width: 6),
            Text(
              _rating.isEmpty ? '—' : _rating,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w400,
                color: Colors.black,
                height: 1.3,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          '₹ $_price',
          style: GoogleFonts.poppins(
            fontSize: 21,
            fontWeight: FontWeight.w500,
            color: Colors.black,
            height: 1.3,
          ),
        ),
        const SizedBox(height: 26),
        _buildMetaRow(),
        const SizedBox(height: 26),
        if (_sizes.isNotEmpty) ...[
          _sectionTitle('Try these quick choices'),
          const SizedBox(height: 16),
          _buildSizes(),
          const SizedBox(height: 29),
        ],
        // Delivery partner is shown on order tracking (API data), not here.
        _sectionTitle('Description'),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () => setState(() => _descExpanded = !_descExpanded),
          child: Text.rich(
            TextSpan(
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: _body,
                height: 1.45,
              ),
              children: [
                TextSpan(
                  text: _description.isEmpty
                      ? ''
                      : (_descExpanded || _description.length <= 90
                            ? _description
                            : '${_description.substring(0, 90)}... '),
                ),
                TextSpan(
                  text: _descExpanded ? 'Less' : 'More...',
                  style: const TextStyle(color: Colors.black),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 19),
        Row(
          children: [
            _sectionTitle('Often Order with'),
            const Spacer(),
            if (_often.isNotEmpty)
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _showAllOften,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Text(
                    'See all',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: _muted,
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 18),
        SizedBox(
          height: 128,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            itemCount: _often.length,
            separatorBuilder: (_, __) => const SizedBox(width: 13),
            itemBuilder: (_, i) => GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => _openOften(_often[i]),
              child: _OftenCard(item: _often[i]),
            ),
          ),
        ),
      ],
    );
  }

  Widget _sectionTitle(String text) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        fontSize: 13.5,
        fontWeight: FontWeight.w500,
        color: Colors.black,
        height: 1.3,
      ),
    );
  }

  Widget _buildMetaRow() {
    Widget item(String asset, double size, String label, IconData fallback) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            asset,
            width: size,
            height: size,
            errorBuilder: (_, __, ___) =>
                Icon(fallback, size: size, color: Colors.black),
          ),
          const SizedBox(width: 10),
          Text(
            label,
            maxLines: 1,
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: Colors.black,
              height: 1.2,
            ),
          ),
        ],
      );
    }

    Widget divider() => Container(width: 1, height: 26, color: Colors.black);

    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: SizedBox(
          width: MediaQuery.sizeOf(context).width - _hPad * 2 - 4,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              item(
                KistcherAssets.prodDelivery,
                22,
                _deliveryFee.isEmpty
                    ? 'Delivery'
                    : (_deliveryFee == '0'
                          ? 'Free Delivery'
                          : 'Delivery ₹$_deliveryFee'),
                Icons.delivery_dining,
              ),
              divider(),
              item(
                KistcherAssets.prodClock,
                19,
                _etaMins.isEmpty ? '—' : '$_etaMins min',
                Icons.schedule,
              ),
            ],
          ),
        ),
      ),
    );
  }

  int _priceFor(int i) {
    if (i < 0 || i >= _sizes.length)
      return _basePrice > 0 ? _basePrice : _price;
    final p = _sizePrices[_sizes[i]] ?? 0;
    return p > 0 ? p : (_basePrice > 0 ? _basePrice : _price);
  }

  Widget _buildSizes() {
    if (_sizes.isEmpty) return const SizedBox.shrink();
    return SizedBox(
      height: 27,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _sizes.length,
        separatorBuilder: (_, __) => const SizedBox(width: 13),
        itemBuilder: (context, i) {
          final on = _size == i;
          return GestureDetector(
            onTap: () => setState(() {
              _size = i;
              _price = _priceFor(i);
            }),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              width: 68,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: on ? _accent : _chipOff,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                _sizes[i],
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Colors.black,
                  height: 1.2,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBottomBar() {
    return Row(
      children: [
        Container(
          width: 132,
          height: 46,
          padding: const EdgeInsets.symmetric(horizontal: 6),
          decoration: BoxDecoration(
            color: _qtyFill,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _QtyBtn(icon: Icons.add, onTap: () => setState(() => _qty++)),
              Text(
                '$_qty',
                style: GoogleFonts.poppins(
                  fontSize: 19,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                  height: 1,
                ),
              ),
              _QtyBtn(
                icon: Icons.remove,
                onTap: () {
                  if (_qty > 1) setState(() => _qty--);
                },
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: GestureDetector(
            onTap: _addToCart,
            child: Container(
              height: 46,
              decoration: BoxDecoration(
                color: _accent,
                borderRadius: BorderRadius.circular(11),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 35,
                    height: 35,
                    decoration: const BoxDecoration(
                      color: Colors.black,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.shopping_bag,
                      size: 16,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 23),
                  Text(
                    'Add to cart',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Figma sheet top: rounded shoulders with a shallow concave dip between.
class _ConcaveTopClipper extends CustomClipper<Path> {
  const _ConcaveTopClipper();

  static const _corner = 30.0;
  static const _edgeDrop = 24.0;
  static const _dip = 13.0;

  @override
  Path getClip(Size size) {
    final w = size.width;
    final h = size.height;
    return Path()
      ..moveTo(0, _edgeDrop)
      ..cubicTo(0, 8, 10, 0, _corner, 0)
      // Quadratic control at 2×dip puts the midpoint exactly `_dip` lower.
      ..quadraticBezierTo(w / 2, _dip * 2, w - _corner, 0)
      ..cubicTo(w - 10, 0, w, 8, w, _edgeDrop)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

/// Dark smoked-glass circle on the hero (back / like).
class _GlassCircleBtn extends StatelessWidget {
  const _GlassCircleBtn({required this.child, required this.onTap});
  final Widget child;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipOval(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.18),
              border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
            ),
            alignment: Alignment.center,
            child: child,
          ),
        ),
      ),
    );
  }
}

class _QtyBtn extends StatelessWidget {
  const _QtyBtn({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 34,
        height: 34,
        decoration: const BoxDecoration(
          color: _KistcherProductScreenState._qtyBtn,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 20, color: Colors.black),
      ),
    );
  }
}

class _OftenItem {
  const _OftenItem(
    this.name,
    this.price,
    this.image, {
    this.id = '',
    this.restaurantId = '',
  });
  final String name;
  final int price;
  final String image;
  final String id;
  final String restaurantId;
}

class _OftenCard extends StatelessWidget {
  const _OftenCard({required this.item});
  final _OftenItem item;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 104,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: AppImage(
              path: item.image,
              width: 104,
              height: 88,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            item.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              fontSize: 10,
              fontWeight: FontWeight.w400,
              color: Colors.black,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            '₹ ${item.price}',
            style: GoogleFonts.poppins(
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
              color: Colors.black,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }
}
