import 'dart:ui';

import 'package:dio/dio.dart';

import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/widgets/app_toast.dart';
import '../../../core/providers/location_user_providers.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/providers/kitchen_providers.dart';
import '../../../core/repositories/kitchen_repository.dart';
import '../../../core/routes/app_router.dart';
import '../../../core/utils/auth_guard.dart';
import '../../../core/widgets/app_network_image.dart';
import 'kistcher_assets.dart';

/// Figma Kitchen restaurant menu — rounded yellow sheet over the hero,
/// sheet gradient `#FFFDB5 → #FFFFF7`, accent `#F2D262`, cart `#F8D749`.
class KistcherRestaurantScreen extends ConsumerStatefulWidget {
  const KistcherRestaurantScreen({
    super.key,
    this.restaurantId = '',
    this.name = '',
    this.subtitle = '',
    this.image = '',
    this.onBack,
    this.bottomInset = 0,
  });

  final String restaurantId;
  final String name;
  final String subtitle;
  final String image;

  /// Overrides the back button (used when shown as a shell tab).
  final VoidCallback? onBack;

  /// Extra scroll padding for an overlaid nav bar.
  final double bottomInset;

  @override
  ConsumerState<KistcherRestaurantScreen> createState() =>
      _KistcherRestaurantScreenState();
}

class _KistcherRestaurantScreenState
    extends ConsumerState<KistcherRestaurantScreen> {
  static const _sheetTop = Color(0xFFFFFDB5);
  static const _sheetMid = Color(0xFFFFFDCC);
  static const _sheetLow = Color(0xFFFFFEE0);
  static const _sheetEnd = Color(0xFFFFFFF7);
  static const _accent = Color(0xFFF2D262);
  static const _chipFill = Color(0xFFFFFDC2);
  static const _chipBorder = Color(0xFFF8E996);
  static const _chipText = Color(0xFF5B5B48);
  static const _tagText = Color(0xFF4C4C37);

  // Figma: sheet starts at 83% of hero height, logo pokes 32 above it.
  static const _heroAspect = 251 / 440;
  static const _sheetRatio = 0.83;
  static const _sheetRadius = 36.0;
  static const _logoSize = 114.0;
  static const _logoLift = 32.0;
  static const _hPad = 24.0;

  int _catIndex = 0;
  bool _liked = false;
  String _heroImage = '';
  String _name = '';
  String _subtitle = '';
  List<String> _categories = const [];
  List<KitchenOffer> _offers = const [];
  List<KitchenMenuSection> _sections = const [];

  List<_MenuItem> get _menu {
    if (_sections.isEmpty) return const [];
    final index = _catIndex.clamp(0, _sections.length - 1);
    // Kitchen "Veg" switch on: list only veg dishes.
    final diet = kitchenDiet(ref);
    return _sections[index].items
        .where((item) => kitchenDietAllows(diet, item.isVeg))
        .map(
          (item) => _MenuItem(
            id: item.id,
            name: item.name,
            price: item.price,
            image: item.imageUrl,
            restaurantId: _restaurantId,
          ),
        )
        .toList();
  }

  @override
  void initState() {
    super.initState();
    _heroImage = widget.image;
    _name = widget.name;
    _subtitle = widget.subtitle;
    _load();
  }

  /// Restaurant shown: the one opened, or (Kitchen tab, no id) the first
  /// restaurant from the API that matches the Veg switch.
  String _restaurantId = '';
  bool _loading = true;

  // From GET /api/kitchen/restaurants/{id}.
  String _logoUrl = '';
  List<String> _cuisines = const [];
  String _rating = '';
  String _etaMins = '';
  String _deliveryFee = '';
  String? _error;

  bool _savingFav = false;

  /// Heart: save / unsave this restaurant
  /// (POST / DELETE /api/kitchen/favorites/restaurants/{id}).
  Future<void> _toggleFavorite() async {
    if (_savingFav || _restaurantId.isEmpty) return;
    if (!await ensureLoggedIn(context, ref)) return;
    final next = !_liked;
    setState(() {
      _liked = next;
      _savingFav = true;
    });
    try {
      final repo = ref.read(kitchenRepositoryProvider);
      if (next) {
        await repo.addFavoriteRestaurant(_restaurantId);
      } else {
        await repo.removeFavoriteRestaurant(_restaurantId);
      }
      ref.invalidate(kitchenFavoriteRestaurantsProvider);
      if (mounted) {
        showAppToast(
          context,
          next ? 'Restaurant saved to wishlist' : 'Removed from wishlist',
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _liked = !next);
        showAppToast(context, e);
      }
    } finally {
      if (mounted) setState(() => _savingFav = false);
    }
  }

  Future<void> _share() async {
    var store = '';
    try {
      final about = await ref.read(aboutProvider.future);
      store = '${about['android_store_url'] ?? ''}'.trim();
    } catch (_) {}
    final text = StringBuffer('Order from $_name on Ethalnethra Kitchen');
    if (_cuisines.isNotEmpty) text.write(' (${_cuisines.join(', ')})');
    if (store.isNotEmpty) text.write('\n$store');
    try {
      await SharePlus.instance.share(
        ShareParams(text: text.toString(), subject: _name),
      );
    } catch (_) {
      if (mounted) showAppToast(context, 'Could not open share options');
    }
  }

  Future<String> _resolveId() async {
    if (widget.restaurantId.isNotEmpty) return widget.restaurantId;
    final home = await ref.read(kitchenHomeProvider.future);
    final diet = kitchenDiet(ref);
    final list = home.restaurants;
    final pick =
        list.where((r) => kitchenDietAllows(diet, r.isVeg)).firstOrNull ??
        list.firstOrNull;
    return pick?.id ?? '';
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    final repo = ref.read(kitchenRepositoryProvider);
    String id;
    try {
      id = await _resolveId();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = 'Could not load restaurants. Check your connection.';
      });
      return;
    }
    if (!mounted) return;
    if (id.isEmpty) {
      setState(() {
        _loading = false;
        _error = 'No restaurants available right now.';
      });
      return;
    }
    _restaurantId = id;

    // Each request on its own: a failed offers call must not hide the menu.
    KitchenRestaurant? restaurant;
    var offers = const <KitchenOffer>[];
    var menu = const <KitchenMenuSection>[];
    Object? menuError;
    await Future.wait([
      repo.fetchRestaurant(id).then((v) => restaurant = v).catchError((_) {
        return null;
      }),
      repo.fetchOffers(id).then((v) => offers = v).catchError((_) {
        return const <KitchenOffer>[];
      }),
      repo.fetchMenu(id).then((v) => menu = v).catchError((Object e) {
        menuError = e;
        return const <KitchenMenuSection>[];
      }),
    ]);
    if (!mounted) return;
    final r = restaurant;
    setState(() {
      if (r != null) {
        final hero = r.heroImageUrl.isNotEmpty ? r.heroImageUrl : r.imageUrl;
        if (hero.isNotEmpty) _heroImage = hero;
        if (r.name.isNotEmpty) _name = r.name;
        if (r.subtitle.isNotEmpty) _subtitle = r.subtitle;
        _logoUrl = r.logoUrl;
        _cuisines = r.cuisines;
        _rating = r.rating;
        _etaMins = r.etaMins;
        _deliveryFee = r.deliveryFee;
        _liked = r.isFavorite;
      }
      _offers = offers;
      _sections = menu;
      _categories = menu
          .map((item) => item.name)
          .where((name) => name.isNotEmpty)
          .toList();
      _catIndex = 0;
      _loading = false;
      final gone =
          menuError is DioException &&
          (menuError as DioException).response?.statusCode == 404;
      _error = menuError != null && menu.isEmpty
          ? (gone
                ? 'This restaurant is no longer available.'
                : 'Could not load the menu.')
          : null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final width = media.size.width;
    final heroH = width * _heroAspect;
    final sheetY = heroH * _sheetRatio;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: _sheetEnd,
        body: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          child: Stack(
            children: [
              // Hero (painted first so the sheet sits over it)
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: heroH,
                child: _heroImage.isEmpty
                    ? const ColoredBox(color: Color(0xFF881A11))
                    : AppImage(
                        path: _heroImage,
                        fit: BoxFit.cover,
                        width: width,
                        height: heroH,
                      ),
              ),

              // Rounded yellow sheet
              Padding(
                padding: EdgeInsets.only(top: sheetY),
                child: Container(
                  width: double.infinity,
                  constraints: BoxConstraints(
                    minHeight: media.size.height - sheetY,
                  ),
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(_sheetRadius),
                    ),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [_sheetTop, _sheetMid, _sheetLow, _sheetEnd],
                      stops: [0.0, 0.3, 0.6, 1.0],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildIdentity(),
                      const SizedBox(height: 28),
                      _buildDeliveryBar(),
                      const SizedBox(height: 22),
                      _buildPromoRow(),
                      const SizedBox(height: 20),
                      _buildCategories(),
                      const SizedBox(height: 31),
                      _buildMenuGrid(),
                      SizedBox(
                        height: 24 + media.padding.bottom + widget.bottomInset,
                      ),
                    ],
                  ),
                ),
              ),

              // Logo overlapping hero + sheet
              Positioned(
                top: sheetY - _logoLift,
                left: 20,
                child: _buildLogo(),
              ),

              // Top actions
              Positioned(
                top: media.padding.top + 4,
                left: 20,
                right: 20,
                child: Row(
                  children: [
                    _FrostedCircleBtn(
                      onTap: widget.onBack ?? () => context.pop(),
                      child: const Icon(
                        Icons.arrow_back,
                        size: 20,
                        color: Colors.white,
                      ),
                    ),
                    const Spacer(),
                    _FrostedCircleBtn(
                      onTap: _toggleFavorite,
                      child: Icon(
                        _liked ? Icons.favorite : Icons.favorite_border,
                        size: 18,
                        color: _liked ? const Color(0xFFE53935) : Colors.white,
                      ),
                    ),
                    const SizedBox(width: 12),
                    _FrostedCircleBtn(
                      onTap: _share,
                      child: const Icon(
                        Icons.share_outlined,
                        size: 18,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Container(
      width: _logoSize,
      height: _logoSize,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        border: Border.all(color: Colors.black, width: 1.2),
      ),
      padding: const EdgeInsets.all(14),
      child: _logoUrl.isNotEmpty
          ? ClipOval(
              child: AppImage(path: _logoUrl, fit: BoxFit.contain),
            )
          : Image.asset(
              KistcherAssets.restLogo,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => Center(
                child: Text(
                  _name,
                  style: GoogleFonts.poppins(
                    color: const Color(0xFFE4002B),
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
    );
  }

  Widget _buildIdentity() {
    return Padding(
      // Text column starts right of the logo (20 + 114 + 9).
      padding: const EdgeInsets.fromLTRB(143, 14, 20, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        _name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.poppins(
                          fontSize: 22,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                          height: 1.3,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Image.asset(
                      KistcherAssets.restVerified,
                      width: 16,
                      height: 16,
                      errorBuilder: (_, __, ___) => const Icon(
                        Icons.verified,
                        size: 16,
                        color: Color(0xFF4A90D9),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  _subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _cuisines.join(' • '),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                    color: _tagText,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          Container(
            margin: const EdgeInsets.only(top: 4),
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: const LinearGradient(
                colors: [Color(0xFFEDE6A8), Color(0xFFF7F1B4)],
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  KistcherAssets.restStar,
                  width: 14,
                  height: 14,
                  errorBuilder: (_, __, ___) => const Icon(
                    Icons.star_rounded,
                    size: 14,
                    color: Color(0xFFF8D749),
                  ),
                ),
                const SizedBox(width: 5),
                Text(
                  _rating.isEmpty ? 'New' : _rating,
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeliveryBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: _hPad),
      child: Container(
        height: 69,
        padding: const EdgeInsets.symmetric(horizontal: 21),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(35),
        ),
        child: Row(
          children: [
            Container(
              width: 47,
              height: 47,
              decoration: const BoxDecoration(
                color: _accent,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Image.asset(
                KistcherAssets.restDelivery,
                width: 24,
                height: 24,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.delivery_dining, size: 24),
              ),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _etaMins.isEmpty
                        ? 'Delivery time: —'
                        : 'Delivery time: $_etaMins min',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    _deliveryFee.isEmpty
                        ? ''
                        : (_deliveryFee == '0'
                              ? 'Free delivery'
                              : 'Delivery fee ₹$_deliveryFee'),
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Tap an offer: copy its code and pre-fill it in the kitchen cart.
  Future<void> _useOffer(KitchenOffer offer) async {
    final code = offer.code.trim();
    if (code.isEmpty) {
      showAppToast(context, offer.detail.isEmpty ? offer.title : offer.detail);
      return;
    }
    await Clipboard.setData(ClipboardData(text: code));
    await GetStorage().write('kitchen_promo_code', code);
    if (!mounted) return;
    showAppToast(
      context,
      'Code $code copied. It will be applied in your cart.',
    );
  }

  Widget _buildPromoRow() {
    return SizedBox(
      height: 76,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: _hPad),
        itemCount: _offers.length,
        separatorBuilder: (_, __) => const SizedBox(width: 18),
        itemBuilder: (_, i) => _PromoCard(
          title: _offers[i].title,
          body: _offers[i].detail,
          onTap: () => _useOffer(_offers[i]),
        ),
      ),
    );
  }

  Widget _buildCategories() {
    return SizedBox(
      height: 33,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: _hPad),
        itemCount: _categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 15),
        itemBuilder: (context, i) {
          final active = _catIndex == i;
          return GestureDetector(
            onTap: () => setState(() => _catIndex = i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 17),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: active ? _accent : _chipFill,
                borderRadius: BorderRadius.circular(17),
                border: Border.all(
                  color: active ? _accent : _chipBorder,
                  width: 1,
                ),
              ),
              child: Text(
                _categories[i],
                style: GoogleFonts.poppins(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w400,
                  color: active ? Colors.black : _chipText,
                  height: 1.2,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMenuGrid() {
    if (_loading) {
      return const Padding(
        padding: EdgeInsets.all(32),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (_error != null || (_sections.isEmpty)) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(_hPad, 8, _hPad, 8),
        child: Column(
          children: [
            Text(
              _error ?? 'No dishes on the menu yet.',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(fontSize: 13, color: Colors.black54),
            ),
            TextButton(onPressed: _load, child: const Text('Retry')),
          ],
        ),
      );
    }
    final menu = _menu;
    if (menu.isEmpty && _sections.isNotEmpty) {
      final diet = kitchenDiet(ref);
      final filtered = diet != KitchenDiet.all;
      return Padding(
        padding: const EdgeInsets.fromLTRB(_hPad, 12, _hPad, 12),
        child: Column(
          children: [
            Text(
              filtered
                  ? 'No ${diet == KitchenDiet.veg ? 'veg' : 'non-veg'} dishes here.'
                  : 'No dishes in this category yet.',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(fontSize: 13, color: Colors.black54),
            ),
            if (filtered)
              TextButton(
                onPressed: () => ref.read(kitchenDietProvider.notifier).state =
                    KitchenDiet.all,
                child: const Text('Show all dishes'),
              ),
          ],
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: _hPad),
      child: GridView.builder(
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: menu.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 22,
          crossAxisSpacing: 14,
          mainAxisExtent: 191,
        ),
        itemBuilder: (context, i) => _MenuCard(item: menu[i]),
      ),
    );
  }
}

/// Frosted white circle over the red hero (back / like / share).
class _FrostedCircleBtn extends StatelessWidget {
  const _FrostedCircleBtn({required this.child, required this.onTap});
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
              color: Colors.white.withValues(alpha: 0.3),
              border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
            ),
            alignment: Alignment.center,
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Ticket-shaped offer card; the notched outline + watermark come from the
/// Figma export `Frame 7757`.
class _PromoCard extends StatelessWidget {
  const _PromoCard({
    required this.title,
    required this.body,
    required this.onTap,
  });
  final String title;
  final String body;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: _card(),
    );
  }

  Widget _card() {
    return SizedBox(
      width: 206,
      height: 76,
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              KistcherAssets.restPromoTicket,
              fit: BoxFit.fill,
              errorBuilder: (_, __, ___) => DecoratedBox(
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFECB),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFF8E996)),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 10, 14, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Image.asset(
                      KistcherAssets.restPercentBadge,
                      width: 20,
                      height: 20,
                      errorBuilder: (_, __, ___) =>
                          const Icon(Icons.discount, size: 20),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      title,
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 7),
                Padding(
                  padding: const EdgeInsets.only(right: 22),
                  child: Text(
                    body,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                      fontSize: 9.5,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF666551),
                      height: 1.45,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuItem {
  const _MenuItem({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    this.restaurantId = '',
  });
  final String id;
  final String name;
  final int price;
  final String image;
  final String restaurantId;
}

/// White card, inset image (name tab flush left), cream price row.
class _MenuCard extends StatelessWidget {
  const _MenuCard({required this.item});
  final _MenuItem item;

  static const _priceRow = Color(0xFFFEF9E0);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push(
        AppRouter.kistcherProduct,
        extra: {
          'id': item.id,
          'title': item.name,
          'price': item.price,
          'image': item.image,
          'restaurantId': item.restaurantId,
        },
      ),
      child: Container(
        padding: const EdgeInsets.all(5.5),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    AppImage(path: item.image, fit: BoxFit.cover),
                    Positioned(
                      left: 0,
                      bottom: 15,
                      child: Container(
                        height: 25,
                        constraints: const BoxConstraints(maxWidth: 130),
                        padding: const EdgeInsets.only(left: 7, right: 10),
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.horizontal(
                            right: Radius.circular(10),
                          ),
                        ),
                        child: Text(
                          item.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            fontWeight: FontWeight.w400,
                            color: Colors.black,
                            height: 1.2,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 6),
            Container(
              height: 31,
              padding: const EdgeInsets.only(left: 6, right: 4),
              decoration: BoxDecoration(
                color: _priceRow,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Text(
                    '₹ ${item.price}',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                      height: 1,
                    ),
                  ),
                  const Spacer(),
                  Image.asset(
                    KistcherAssets.restCartBtn,
                    width: 27,
                    height: 27,
                    errorBuilder: (_, __, ___) => Container(
                      width: 27,
                      height: 27,
                      decoration: const BoxDecoration(
                        color: Color(0xFFF8D749),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.shopping_cart_outlined, size: 14),
                    ),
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
