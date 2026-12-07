import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/models/orders/orders_models.dart';
import '../../core/models/user/user_address_models.dart';
import '../../core/providers/cart_providers.dart';
import '../../core/providers/app_refresh_providers.dart';
import '../../core/providers/location_user_providers.dart';
import '../../core/providers/orders_action_providers.dart';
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

  /// Promo code accepted by POST /api/orders/checkout (promo_code).
  final _promoCtrl = TextEditingController();
  String _promo = '';
  CheckoutResponse? _promoBill;
  bool _applying = false;

  /// Bill from POST /api/orders/checkout (delivery charge + total).
  CheckoutResponse? _liveBill;
  bool _billLoading = false;
  CheckoutResponse? get _bill =>
      _promoBill != null && _promoBill!.total > 0 ? _promoBill : _liveBill;

  /// Amount to pay: the API bill total (delivery + promo included), else
  /// the cart's item total.
  num get _payable {
    final b = _bill;
    return b != null && b.total > 0 ? b.total : widget.total;
  }

  Widget _buildBill() {
    final b = _bill;
    final loading = b == null && _billLoading;
    final items = b != null && b.subtotal > 0
        ? b.subtotal.round()
        : widget.total;
    final delivery = b == null ? 0 : billDelivery(b).round();
    Widget row(String l, String v, {bool bold = false, Color? color}) =>
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [
              Text(
                l,
                style: GoogleFonts.poppins(
                  fontSize: 13.5,
                  fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
              const Spacer(),
              Text(
                v,
                style: GoogleFonts.poppins(
                  fontSize: 13.5,
                  fontWeight: bold ? FontWeight.w700 : FontWeight.w600,
                  color: color ?? Colors.black,
                ),
              ),
            ],
          ),
        );
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          row('Item total', '₹ $items'),
          row(
            'Delivery fee',
            b == null
                ? (loading ? '…' : 'Add address to see')
                : (delivery == 0 ? 'FREE' : '₹ $delivery'),
            color: b != null && delivery == 0
                ? _green
                : (b == null ? Colors.black54 : null),
          ),
          // Packaging / handling / platform fee / taxes / tip (API charges[]).
          if (b != null)
            for (final c in b.extraCharges)
              row(c.label, '₹ ${c.amount.round()}'),
          if (b != null && b.discount > 0)
            row('Discount', '- ₹ ${b.discount.round()}', color: _green),
          const Divider(height: 18, color: Color(0xFFE0E0E0)),
          row('To pay', '₹ ${_payable.round()}', bold: true),
        ],
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    // Code entered on the cart's DISCOUNT row: apply it straight away.
    final saved = GetStorage().read<String>('mart_promo_code') ?? '';
    if (saved.isNotEmpty) {
      _promoCtrl.text = saved;
      GetStorage().remove('mart_promo_code');
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _applyPromo();
      });
    }
  }

  @override
  void dispose() {
    _promoCtrl.dispose();
    super.dispose();
  }

  String get _cartType => widget.cartType.isEmpty ? 'instant' : widget.cartType;

  Future<void> _applyPromo() async {
    final code = _promoCtrl.text.trim().toUpperCase();
    if (code.isEmpty) return;
    final address = await resolveDeliveryAddress(context, ref);
    if (address == null || !mounted) return;
    setState(() => _applying = true);
    try {
      final bill = await ref
          .read(ordersRepositoryProvider)
          .checkout(addressId: address.id, type: _cartType, promoCode: code);
      if (!mounted) return;
      if (bill.discount <= 0) {
        showAppToast(
          context,
          'This code does not apply to your order',
          type: ToastType.error,
        );
        setState(() {
          _promo = '';
          _promoBill = null;
        });
      } else {
        setState(() {
          _promo = code;
          _promoBill = bill;
        });
        showAppToast(
          context,
          'Code applied: you save ₹${bill.discount.round()}',
        );
      }
    } catch (e) {
      if (mounted) showAppToast(context, e);
    } finally {
      if (mounted) setState(() => _applying = false);
    }
  }

  /// Available codes (GET /api/promo-codes); tap one to apply it.
  Widget _buildPromoList() {
    if (_promo.isNotEmpty) return const SizedBox.shrink();
    final codes = ref.watch(promoCodesProvider).valueOrNull ?? const [];
    if (codes.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Available offers',
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 6),
          for (final p in codes)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: _applying
                    ? null
                    : () {
                        _promoCtrl.text = p.code;
                        _applyPromo();
                      },
                child: Container(
                  padding: const EdgeInsets.fromLTRB(12, 9, 12, 9),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F7EE),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFCFE3C8)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: _green),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          p.code,
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: _green,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          p.title.isNotEmpty ? '${p.title}\n${p.summary}' : p.summary,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                            fontSize: 11.5,
                            color: Colors.black87,
                            height: 1.3,
                          ),
                        ),
                      ),
                      Text(
                        'Apply',
                        style: GoogleFonts.poppins(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: _green,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPromo() {
    final applied = _promo.isNotEmpty;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 6, 6, 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black26),
      ),
      child: Row(
        children: [
          const Icon(Icons.local_offer_outlined, size: 20, color: _green),
          const SizedBox(width: 10),
          Expanded(
            child: applied
                ? Text(
                    '$_promo applied · -₹${_promoBill!.discount.round()}',
                    style: GoogleFonts.poppins(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: _green,
                    ),
                  )
                : TextField(
                    controller: _promoCtrl,
                    textCapitalization: TextCapitalization.characters,
                    decoration: const InputDecoration(
                      hintText: 'Promo code',
                      border: InputBorder.none,
                      isDense: true,
                    ),
                  ),
          ),
          TextButton(
            onPressed: _applying
                ? null
                : applied
                ? () => setState(() {
                    _promo = '';
                    _promoBill = null;
                    _promoCtrl.clear();
                  })
                : _applyPromo,
            child: Text(
              _applying ? '...' : (applied ? 'Remove' : 'Apply'),
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                color: _green,
              ),
            ),
          ),
        ],
      ),
    );
  }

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
      'Pay securely through net banking from your bank account.',
      Icons.account_balance_outlined,
    ),
    (
      V2Assets.checkoutUpi,
      'UPI Payment',
      'Pay instantly with any UPI app (GPay, PhonePe, Paytm).',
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

  /// Payment went through but the order could not be placed. Saves the
  /// references for support and offers to retry placing with the SAME
  /// payment (no new charge). Returns true to retry.
  Future<bool> _paymentNeedsHelp(
    String intentId,
    String paymentId,
    Object? error,
  ) async {
    final refs = [
      if (intentId.isNotEmpty) 'Payment ref: $intentId',
      if (paymentId.isNotEmpty) 'Razorpay ID: $paymentId',
    ].join('\n');
    try {
      final box = GetStorage();
      final list = List<dynamic>.from(
        box.read<List<dynamic>>('pending_payments') ?? const [],
      );
      list.add({
        'payment_intent_id': intentId,
        'razorpay_payment_id': paymentId,
        'type': _cartType,
        'at': DateTime.now().toIso8601String(),
      });
      await box.write('pending_payments', list);
    } catch (_) {}
    if (!mounted) return false;
    setState(() => _placing = false);
    final canRetry = paymentId.isNotEmpty;
    final retry = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (d) => AlertDialog(
        title: const Text('Payment received'),
        content: Text(
          'We could not confirm your order yet. You will not be charged '
          'again.${error != null ? '\n\n${friendlyErrorText(error)}' : ''}'
          '${refs.isNotEmpty ? '\n\n$refs' : ''}\n\n'
          'If the order does not appear in My orders, contact support with '
          'these references.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(d, false),
            child: const Text('Close'),
          ),
          if (canRetry)
            TextButton(
              onPressed: () => Navigator.pop(d, true),
              child: const Text('Try again'),
            ),
        ],
      ),
    );
    return retry ?? false;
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
      // Online (6 Dec handover): the server works out the amount from the
      // same address / type / promo; we pay on the Razorpay page, then place
      // the order with payment_intent_id + razorpay_payment_id.
      var intentId = '';
      var rzpPaymentId = '';
      if (method == PaymentMethod.online && _payable > 0) {
        CreatePaymentResponse? payment;
        try {
          payment = await orders.createPayment(
            addressId: address.id,
            type: _cartType,
            promoCode: _promo,
          );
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
        final params = <String, String>{};
        final paid = await Navigator.of(context).push<PlaceOrderResponse?>(
          MaterialPageRoute(
            builder: (_) => PaymentWebViewScreen(
              paymentLink: link,
              payment: payment,
              onPaid: params.addAll,
            ),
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
        intentId = payment?.paymentIntentId ?? '';
        rzpPaymentId = params['razorpay_payment_id'] ?? '';
        if (rzpPaymentId.isEmpty) {
          // Paid page closed without a payment id: never charge again.
          await _paymentNeedsHelp(intentId, '', null);
          return;
        }
      }
      final online = rzpPaymentId.isNotEmpty;
      PlaceOrderResponse? result;
      while (true) {
        try {
          result = null;
          if (hasInstant) {
            if (!online) {
              await orders.checkout(
                addressId: address.id,
                type: 'instant',
                promoCode: _promo,
              );
            }
            result = await orders.placeInstant(
              addressId: address.id,
              paymentMethod: method.apiValue,
              promoCode: _promo,
              paymentIntentId: intentId,
              razorpayPaymentId: rzpPaymentId,
            );
          }
          if (hasPreorder) {
            if (!online) {
              await orders.checkout(
                addressId: address.id,
                type: 'preorder',
                promoCode: _promo,
              );
            }
            result = await orders.placeOrder(
              addressId: address.id,
              paymentMethod: method,
              isInstantCart: false,
              promoCode: _promo,
              paymentIntentId: intentId,
              razorpayPaymentId: rzpPaymentId,
            );
          }
          break;
        } catch (e) {
          if (!online) rethrow;
          // Payment captured but placing failed / timed out: keep the same
          // intent + payment id; retrying placement never charges again.
          final retry = await _paymentNeedsHelp(intentId, rzpPaymentId, e);
          if (!retry) return;
          if (mounted) setState(() => _placing = true);
        }
      }
      if (result == null) {
        throw Exception('Cart is empty');
      }
      // Cart is now empty: refresh it so the cart badge count clears.
      refreshAfterCheckout(ref);
      if (!mounted) return;
      context.go(
        AppRouter.v2PaymentSuccess,
        extra: {
          'orderId': result.orderNumber,
          'cod': method == PaymentMethod.cod,
        },
      );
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
    final billAsync = ref.watch(martBillProvider(_cartType));
    _liveBill = billAsync.valueOrNull;
    _billLoading = billAsync.isLoading;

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
                    const SizedBox(height: 18),
                    _buildPromo(),
                    _buildPromoList(),
                    const SizedBox(height: 14),
                    _buildBill(),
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
              // Clear standard icons per method (card / cash / bank / UPI).
              child: Icon(m.$4, size: 26, color: fg),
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
                '₹ ${_payable.round()}',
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
