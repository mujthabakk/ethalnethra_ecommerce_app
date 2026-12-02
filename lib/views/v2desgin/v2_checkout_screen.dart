import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/models/orders/orders_models.dart';
import '../../core/models/user/user_address_models.dart';
import '../../core/providers/cart_providers.dart';
import '../../core/providers/location_user_providers.dart';
import '../../core/routes/app_router.dart';
import '../cart/payment_webview_screen.dart';
import 'v2_assets.dart';

import '../../core/widgets/app_toast.dart';

import '../../core/utils/delivery_address.dart';

/// Figma Check Out — delivery address + payment methods.
class V2CheckoutScreen extends ConsumerStatefulWidget {
  const V2CheckoutScreen({super.key, this.total = 0, this.cartType = ''});

  final int total;

  /// Cart tab being checked out: `instant`, `preorder`, or empty for both.
  final String cartType;

  @override
  ConsumerState<V2CheckoutScreen> createState() => _V2CheckoutScreenState();
}

class _V2CheckoutScreenState extends ConsumerState<V2CheckoutScreen> {
  static const _green = Color(0xFF0E5A03);

  int _payment = 1;
  bool _placing = false;

  static const _methods = [
    (
      V2Assets.checkoutCard,
      'Card',
      'Pay securely using your credit or debit card.',
      Icons.credit_card_rounded,
    ),
    (
      V2Assets.checkoutCash,
      'Cash On Delivery',
      'Pay with cash or mobile payment upon physical delivery.',
      Icons.payments_outlined,
    ),
    (
      V2Assets.checkoutBank,
      'Bank Transfer',
      'Pay with cash or mobile payment upon physical delivery.',
      Icons.account_balance_outlined,
    ),
    (
      V2Assets.checkoutUpi,
      'UPI Payment',
      'Fast, direct checkout using your linked Google account.',
      Icons.account_balance_wallet_outlined,
    ),
  ];

  UserAddressDto? get _address {
    final list =
        ref.watch(userAddressesProvider).valueOrNull ??
        const <UserAddressDto>[];
    if (list.isEmpty) return null;
    for (final item in list) {
      if (item.isDefault) return item;
    }
    return list.first;
  }

  Future<void> _placeOrder() async {
    final address = await resolveDeliveryAddress(context, ref);
    if (address == null || !mounted) return;
    setState(() => _placing = true);
    try {
      final method = _payment == 1 ? PaymentMethod.cod : PaymentMethod.online;
      final orders = ref.read(ordersRepositoryProvider);
      final cart = ref.read(cartNotifierProvider).valueOrNull;
      // Only the cart tab the user checked out (its total is what they saw).
      final type = widget.cartType;
      final hasPreorder =
          type != 'instant' && (cart?.preorder.isNotEmpty ?? false);
      final hasInstant =
          type != 'preorder' &&
          (cart == null || cart.instant.isNotEmpty || !hasPreorder);
      if (method == PaymentMethod.online && widget.total > 0) {
        // Card / Bank transfer / UPI: pay on the Razorpay page first; never
        // place an "online" order without a completed payment.
        CreatePaymentResponse? payment;
        try {
          payment = await orders.createPaymentOrder(amount: widget.total);
        } on DioException catch (e) {
          if (e.response?.statusCode != 404) rethrow;
        }
        final link = payment?.paymentLink.trim() ?? '';
        if (!mounted) return;
        if (link.isEmpty) {
          showAppToast(
            context,
            'Online payment is not available right now. Please choose Cash On Delivery.',
            type: ToastType.error,
          );
          setState(() => _placing = false);
          return;
        }
        final paid = await Navigator.of(context).push<PlaceOrderResponse?>(
          MaterialPageRoute(
            builder: (_) =>
                PaymentWebViewScreen(paymentLink: link, payment: payment),
          ),
        );
        if (!mounted) return;
        if (paid == null) {
          showAppToast(
            context,
            'Payment not completed. Your order was not placed.',
          );
          setState(() => _placing = false);
          return;
        }
      }
      PlaceOrderResponse? result;
      if (hasInstant) {
        await orders.checkout(addressId: address.id, type: 'instant');
        result = await orders.placeInstant(
          addressId: address.id,
          paymentMethod: method.apiValue,
        );
      }
      if (hasPreorder) {
        await orders.checkout(addressId: address.id, type: 'preorder');
        result = await orders.placeOrder(
          addressId: address.id,
          paymentMethod: method,
          isInstantCart: false,
        );
      }
      if (result == null) {
        throw Exception('Cart is empty');
      }
      if (!mounted) return;
      context.go(AppRouter.v2PaymentSuccess, extra: result.orderNumber);
    } catch (e) {
      if (!mounted) return;
      showAppToast(context, e);
    } finally {
      if (mounted) setState(() => _placing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomPad = MediaQuery.paddingOf(context).bottom;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  physics: const BouncingScrollPhysics(),
                  children: [
                    _buildDeliverySection(),
                    const SizedBox(height: 22),
                    Text(
                      'Payment method',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...List.generate(_methods.length, (i) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _paymentTile(i),
                      );
                    }),
                    const SizedBox(height: 80),
                  ],
                ),
              ),
              _buildBottomBar(bottomPad),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => context.pop(),
            child: Container(
              width: 42,
              height: 42,
              decoration: const BoxDecoration(
                color: Color(0xFFF2F2F2),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 16,
                color: Colors.black,
              ),
            ),
          ),
          Expanded(
            child: Text(
              'Check Out',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
          ),
          const SizedBox(width: 42),
        ],
      ),
    );
  }

  Widget _buildDeliverySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Delivery To',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
            const Spacer(),
            GestureDetector(
              onTap: () => context.push(AppRouter.selectLocation),
              child: Row(
                children: [
                  Image.asset(
                    V2Assets.checkoutEdit,
                    width: 14,
                    height: 14,
                    color: Colors.black87,
                    colorBlendMode: BlendMode.srcIn,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.edit_outlined,
                      size: 16,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Edit',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFF2F2F2),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _address?.label.isNotEmpty == true
                          ? _address!.label
                          : 'Delivery address',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _address == null
                          ? 'Add a delivery address to place an order'
                          : _address!.addressLine,
                      style: GoogleFonts.poppins(
                        fontSize: 12.5,
                        height: 1.35,
                        color: const Color(0xFF4A4A4A),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  V2Assets.checkoutMap,
                  width: 72,
                  height: 72,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 72,
                    height: 72,
                    color: const Color(0xFFE0E0E0),
                    child: const Icon(Icons.map_outlined, color: _green),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _paymentTile(int index) {
    final m = _methods[index];
    final selected = _payment == index;
    final fg = selected ? Colors.white : Colors.black;

    return GestureDetector(
      onTap: () => setState(() => _payment = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
        decoration: BoxDecoration(
          color: selected ? _green : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? _green : Colors.black,
            width: 1.2,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              child: index == 3 && !selected
                  ? _gPayBadge()
                  : Image.asset(
                      m.$1,
                      width: 28,
                      height: 28,
                      color: fg,
                      colorBlendMode: BlendMode.srcIn,
                      errorBuilder: (_, __, ___) =>
                          Icon(m.$4, size: 26, color: fg),
                    ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    m.$2,
                    style: GoogleFonts.poppins(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                      color: fg,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    m.$3,
                    style: GoogleFonts.poppins(
                      fontSize: 11.5,
                      height: 1.35,
                      color: selected
                          ? Colors.white.withValues(alpha: 0.85)
                          : const Color(0xFF6B6B6B),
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

  Widget _gPayBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      child: Text(
        'G Pay',
        style: GoogleFonts.poppins(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildBottomBar(double bottomPad) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20, 18, 16, 16 + bottomPad * 0.6),
      decoration: const BoxDecoration(
        color: Color(0xFFEEEEEE),
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Total',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: const Color(0xFF6B6B6B),
                ),
              ),
              Text(
                '₹ ${widget.total}',
                style: GoogleFonts.poppins(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                  height: 1.15,
                ),
              ),
            ],
          ),
          const Spacer(),
          ElevatedButton(
            onPressed: _placing ? null : _placeOrder,
            style: ElevatedButton.styleFrom(
              backgroundColor: _green,
              foregroundColor: Colors.white,
              elevation: 0,
              minimumSize: const Size(140, 52),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              padding: const EdgeInsets.symmetric(horizontal: 28),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28),
              ),
            ),
            child: Text(
              'Place Order',
              style: GoogleFonts.poppins(
                fontSize: 15.5,
                fontWeight: FontWeight.w600,
                height: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
