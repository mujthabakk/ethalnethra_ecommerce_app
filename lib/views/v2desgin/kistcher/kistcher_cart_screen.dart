import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/models/orders/orders_models.dart' show BillCharge;
import '../../../core/providers/kitchen_providers.dart';
import '../../../core/repositories/kitchen_repository.dart' show KitchenOffer;
import '../../../core/routes/app_router.dart';
import '../../../core/widgets/app_network_image.dart';
import 'kistcher_assets.dart';
import 'kistcher_page_header.dart';

import '../../../core/widgets/app_toast.dart';

/// Figma Kitchen "My Cart" — yellow → white page gradient, glass item cards,
/// pill promo field, dashed bill summary, `#F8D148` pay button.
class KistcherCartScreen extends ConsumerStatefulWidget {
  const KistcherCartScreen({super.key, this.onBack, this.bottomInset = 0});

  /// Overrides the back button (used when shown as a shell tab).
  final VoidCallback? onBack;

  /// Extra scroll padding for an overlaid nav bar.
  final double bottomInset;

  @override
  ConsumerState<KistcherCartScreen> createState() => _KistcherCartScreenState();
}

class _KistcherCartScreenState extends ConsumerState<KistcherCartScreen> {
  static const _accent = Color(0xFFF2D262);
  static const _payBtn = Color(0xFFF8D148);
  static const _hPad = 25.0;
  static const _innerPad = 33.0;
  int _delivery = 0;
  int _discount = 0;
  List<BillCharge> _extras = const [];

  final _promo = TextEditingController();
  List<_CartItem> _items = const [];

  /// Promo codes of the cart's restaurant (GET .../restaurants/{id}/offers).
  List<KitchenOffer> _offers = const [];
  String _offersFor = '';

  @override
  void initState() {
    super.initState();
    // Code picked from a restaurant offer card.
    _promo.text = GetStorage().read<String>('kitchen_promo_code') ?? '';
    _load();
  }

  @override
  void dispose() {
    _promo.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final repo = ref.read(kitchenRepositoryProvider);
      final cart = await repo.fetchCart();
      if (!mounted) return;
      final rid = cart.restaurantId;
      if (rid.isNotEmpty && rid != _offersFor) {
        _offersFor = rid;
        repo
            .fetchOffers(rid)
            .then((v) {
              if (mounted) {
                setState(
                  () => _offers = v.where((o) => o.code.isNotEmpty).toList(),
                );
              }
            })
            .catchError((_) {});
      }
      setState(() {
        _delivery = cart.deliveryCharge;
        _discount = cart.discount;
        _extras = cart.extraCharges;
        _items = cart.items
            .map(
              (line) => _CartItem(
                line.id,
                line.name,
                line.restaurantName,
                line.price,
                line.imageUrl,
                line.qty,
                menuItemId: line.menuItemId,
              ),
            )
            .toList();
      });
    } catch (_) {}
  }

  Future<void> _changeQty(_CartItem item, int next) async {
    if (item.id.isEmpty || next < 1) return;
    try {
      await ref
          .read(kitchenRepositoryProvider)
          .updateCartItem(item.id, quantity: next);
      await _load();
    } catch (e) {
      if (!mounted) return;
      showAppToast(context, e);
    }
  }

  Future<void> _remove(_CartItem item) async {
    if (item.id.isEmpty) return;
    try {
      await ref.read(kitchenRepositoryProvider).removeCartItem(item.id);
      await _load();
    } catch (e) {
      if (!mounted) return;
      showAppToast(context, e);
    }
  }

  Future<void> _applyPromo() async {
    final code = _promo.text.trim();
    if (code.isEmpty) return;
    try {
      await ref.read(kitchenRepositoryProvider).applyPromo(code);
      await GetStorage().remove('kitchen_promo_code');
      await _load();
      if (mounted) showAppToast(context, 'Promo code $code applied');
    } catch (e) {
      if (!mounted) return;
      showAppToast(context, e);
    }
  }

  int get _subtotal =>
      _items.fold(0, (sum, item) => sum + item.price * item.qty);

  int get _extrasTotal => _extras.fold(0, (sum, c) => sum + c.amount.round());

  int get _total =>
      _items.isEmpty ? 0 : _subtotal + _delivery + _extrasTotal - _discount;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: DecoratedBox(
          decoration: const BoxDecoration(gradient: kistcherPageGradient),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.fromLTRB(
              0,
              media.padding.top + 23,
              0,
              30 + media.padding.bottom + widget.bottomInset,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 37),
                  child: KistcherPageHeader(
                    title: 'My Cart',
                    onBack: widget.onBack,
                  ),
                ),
                const SizedBox(height: 34),
                for (var i = 0; i < _items.length; i++) ...[
                  if (i > 0) const SizedBox(height: 18),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: _hPad),
                    child: _CartCard(
                      item: _items[i],
                      onOpen: () {
                        final it = _items[i];
                        if (it.menuItemId.isEmpty) return;
                        context.push(
                          AppRouter.kistcherProduct,
                          extra: {
                            'id': it.menuItemId,
                            'title': it.name,
                            'price': it.price,
                            'image': it.image,
                          },
                        );
                      },
                      onAdd: () => _changeQty(_items[i], _items[i].qty + 1),
                      onRemove: () => _changeQty(_items[i], _items[i].qty - 1),
                      onDelete: () => _remove(_items[i]),
                    ),
                  ),
                ],
                const SizedBox(height: 35),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: _innerPad),
                  child: _buildPromo(),
                ),
                if (_items.isNotEmpty && _offers.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  _buildOfferCodes(),
                ],
                const SizedBox(height: 37),
                Padding(
                  padding: const EdgeInsets.only(left: _innerPad, right: 40),
                  child: _buildSummary(),
                ),
                const SizedBox(height: 40),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: _innerPad),
                  child: GestureDetector(
                    onTap: () async {
                      if (_items.isEmpty) {
                        showAppToast(context, 'Your kitchen cart is empty');
                        return;
                      }
                      await context.push(AppRouter.kistcherReview);
                      // Back from review (order placed or cancelled): refresh.
                      if (mounted) _load();
                    },
                    child: Container(
                      height: 38,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: _payBtn,
                        borderRadius: BorderRadius.circular(19),
                      ),
                      child: Text(
                        'Make Payment',
                        style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Available codes for this restaurant: tap one to fill and apply it.
  Widget _buildOfferCodes() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: _innerPad),
          child: Text(
            'Available offers',
            style: GoogleFonts.poppins(
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 64,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: _innerPad),
            itemCount: _offers.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (context, i) {
              final o = _offers[i];
              final applied =
                  _promo.text.trim().toUpperCase() == o.code.toUpperCase() &&
                  _discount > 0;
              return GestureDetector(
                onTap: () {
                  _promo.text = o.code;
                  _applyPromo();
                },
                child: Container(
                  width: 210,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: applied ? _accent : const Color(0xFFFFFEE9),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.black26),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          Text(
                            o.code,
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            applied ? 'Applied' : 'Tap to apply',
                            style: GoogleFonts.poppins(
                              fontSize: 10.5,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        o.detail.isNotEmpty ? o.detail : o.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPromo() {
    return Container(
      height: 50,
      padding: const EdgeInsets.only(left: 10, right: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFEE9),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.black, width: 1.2),
      ),
      child: Row(
        children: [
          Image.asset(
            KistcherAssets.cartPromo,
            width: 25,
            height: 25,
            errorBuilder: (_, __, ___) => const Icon(Icons.discount_outlined),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: TextField(
              controller: _promo,
              style: GoogleFonts.poppins(fontSize: 14, color: Colors.black),
              cursorColor: Colors.black,
              decoration: InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                focusedErrorBorder: InputBorder.none,
                hintText: 'Promo Code',
                hintStyle: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Colors.black,
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: _applyPromo,
            child: Container(
              width: 94,
              height: 29,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: _accent,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(
                'Apply',
                style: GoogleFonts.poppins(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w400,
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummary() {
    Widget row(String label, int value, {bool bold = false}) {
      final style = GoogleFonts.poppins(
        fontSize: bold ? 14.5 : 13.5,
        fontWeight: bold ? FontWeight.w500 : FontWeight.w400,
        color: bold ? Colors.black : const Color(0xFF545451),
      );
      return SizedBox(
        height: 38,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Row(
            children: [
              Text(label, style: style),
              const Spacer(),
              Text('₹ $value', style: style),
            ],
          ),
        ),
      );
    }

    const dash = Padding(
      padding: EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      child: KistcherDashedLine(color: Color(0xFF81817D)),
    );

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF9F9F9),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          row('Subtotal', _subtotal),
          dash,
          row('Delivery', _items.isEmpty ? 0 : _delivery),
          dash,
          // Packaging fee, taxes… (API pricing breakdown).
          if (_items.isNotEmpty)
            for (final c in _extras) ...[row(c.label, c.amount.round()), dash],
          row('Discount', _items.isEmpty ? 0 : _discount),
          dash,
          const SizedBox(height: 6),
          row('Total', _total, bold: true),
        ],
      ),
    );
  }
}

/// Page background shared by the Kitchen sub-pages (sampled from Figma).
const kistcherPageGradient = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [
    Color(0xFFF7F59E),
    Color(0xFFFBF7AE),
    Color(0xFFFDFBC9),
    Color(0xFFFEFDE2),
    Color(0xFFFFFEF4),
    Colors.white,
  ],
  stops: [0.0, 0.08, 0.2, 0.33, 0.42, 0.55],
);

class KistcherDashedLine extends StatelessWidget {
  const KistcherDashedLine({
    super.key,
    required this.color,
    this.dash = 7,
    this.gap = 5,
  });

  final Color color;
  final double dash;
  final double gap;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(double.infinity, 1),
      painter: _DashPainter(color: color, dash: dash, gap: gap),
    );
  }
}

class _DashPainter extends CustomPainter {
  const _DashPainter({
    required this.color,
    required this.dash,
    required this.gap,
  });

  final Color color;
  final double dash;
  final double gap;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;
    for (var x = 0.0; x < size.width; x += dash + gap) {
      canvas.drawLine(
        Offset(x, 0.5),
        Offset((x + dash).clamp(0, size.width), 0.5),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _DashPainter old) =>
      old.color != color || old.dash != dash || old.gap != gap;
}

class _CartItem {
  _CartItem(
    this.id,
    this.name,
    this.shop,
    this.price,
    this.image,
    this.qty, {
    this.menuItemId = '',
  });
  final String id;
  final String menuItemId;
  final String name;
  final String shop;
  final int price;
  final String image;
  int qty;
}

/// Frosted yellow glass card with inset photo and qty pill.
class _CartCard extends StatelessWidget {
  const _CartCard({
    required this.item,
    required this.onOpen,
    required this.onAdd,
    required this.onRemove,
    required this.onDelete,
  });

  final _CartItem item;
  final VoidCallback onOpen;
  final VoidCallback onAdd;
  final VoidCallback onRemove;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    // Tap the card → dish page (the +/−/delete buttons keep their own taps).
    return GestureDetector(
      onTap: onOpen,
      behavior: HitTestBehavior.opaque,
      child: _card(context),
    );
  }

  Widget _card(BuildContext context) {
    return Container(
      height: 112,
      padding: const EdgeInsets.fromLTRB(11, 11, 13, 11),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: const LinearGradient(
          colors: [Color(0xFFF3F1B8), Color(0xFFFDFBC5), Color(0xFFFFFDC3)],
          stops: [0.0, 0.35, 1.0],
        ),
        border: Border.all(color: const Color(0xFFFEFDE0), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFEDE5AE).withValues(alpha: 0.5),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: AppImage(
              path: item.image,
              width: 90,
              height: 90,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 3),
                        child: Text(
                          item.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Colors.black,
                            height: 1.3,
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: onDelete,
                      child: Container(
                        width: 26,
                        height: 26,
                        decoration: const BoxDecoration(
                          color: Color(0xFFFEFDE0),
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: Image.asset(
                          KistcherAssets.cartTrash,
                          width: 11,
                          height: 13,
                          errorBuilder: (_, __, ___) =>
                              const Icon(Icons.delete_outline, size: 14),
                        ),
                      ),
                    ),
                  ],
                ),
                Text(
                  item.shop,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF5B5A45),
                    height: 1.3,
                  ),
                ),
                const Spacer(),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '₹ ${item.price}',
                        style: GoogleFonts.poppins(
                          fontSize: 17,
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                          height: 1.2,
                        ),
                      ),
                    ),
                    _QtyPill(qty: item.qty, onAdd: onAdd, onRemove: onRemove),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QtyPill extends StatelessWidget {
  const _QtyPill({
    required this.qty,
    required this.onAdd,
    required this.onRemove,
  });

  final int qty;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    Widget btn(IconData icon, Color color, VoidCallback onTap) {
      return GestureDetector(
        onTap: onTap,
        child: Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          child: Icon(icon, size: 17, color: Colors.black),
        ),
      );
    }

    return Container(
      height: 30,
      padding: const EdgeInsets.symmetric(horizontal: 1),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFC8),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          btn(Icons.add, const Color(0xFFFFF8B1), onAdd),
          SizedBox(
            width: 32,
            child: Text(
              '$qty',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 15,
                fontWeight: FontWeight.w400,
                color: Colors.black,
              ),
            ),
          ),
          btn(Icons.remove, const Color(0xFFFBE38F), onRemove),
        ],
      ),
    );
  }
}
