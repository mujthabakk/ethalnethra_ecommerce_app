import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/models/orders/orders_models.dart';
import '../../../core/models/user/user_address_models.dart';
import '../../cart/payment_webview_screen.dart';
import '../../../core/providers/kitchen_providers.dart';
import '../../../core/providers/location_user_providers.dart';
import '../../../core/routes/app_router.dart';
import 'kistcher_orders_screen.dart';
import 'kistcher_assets.dart';
import 'kistcher_page_header.dart';

import '../../../core/widgets/app_toast.dart';

import '../../../core/utils/delivery_address.dart';

/// Figma Kitchen "Review" (payment) — address card, payment method chips,
/// pill input fields, Confirm / Cancel order buttons.
class KistcherReviewScreen extends ConsumerStatefulWidget {
  const KistcherReviewScreen({super.key, this.savedAmount = 0});

  final int savedAmount;

  @override
  ConsumerState<KistcherReviewScreen> createState() =>
      _KistcherReviewScreenState();
}

class _KistcherReviewScreenState extends ConsumerState<KistcherReviewScreen> {
  static const _accent = Color(0xFFF2D262);
  static const _surface = Color(0xFFFFFFFA);
  static const _chipBorder = Color(0xFFBFBFBC);

  static const _pageGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFFFCF9AB),
      Color(0xFFFDFBBF),
      Color(0xFFFEFDD5),
      Color(0xFFFFFEEB),
      Colors.white,
    ],
    stops: [0.0, 0.18, 0.36, 0.55, 0.73],
  );

  /// POST /api/kitchen/orders/checkout response for [_checkoutAddressId]:
  /// address, payment_methods, subtotal, delivery_charge, discount,
  /// saved_amount, total.
  Map<String, dynamic>? _checkout;
  int? _checkoutAddressId;
  bool _loadingCheckout = false;
  String? _checkoutError;

  /// Selected method, one of the API's `payment_methods` (card|cash|upi).
  String _method = '';
  bool _placing = false;

  UserAddressDto? get _address {
    final list = ref.watch(userAddressesProvider).valueOrNull ?? const [];
    if (list.isEmpty) return null;
    for (final item in list) {
      if (item.isDefault) return item;
    }
    return list.first;
  }

  List<String> get _methods {
    final raw = _checkout?['payment_methods'];
    final list = raw is List
        ? raw.map((e) => e.toString().toLowerCase()).toList()
        : const <String>[];
    return list.isEmpty ? const ['cash'] : list;
  }

  num _num(String key) {
    final v = _checkout?[key];
    if (v is num) return v;
    return num.tryParse('${v ?? ''}') ?? 0;
  }

  String _money(num v) =>
      '₹${v == v.roundToDouble() ? v.toInt() : v.toStringAsFixed(2)}';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadCheckout());
  }

  /// Loads totals and payment options for the default address.
  Future<void> _loadCheckout({UserAddressDto? address}) async {
    UserAddressDto? target = address;
    if (target == null) {
      try {
        final list = await ref.read(userAddressesProvider.future);
        target = list.where((a) => a.isDefault).firstOrNull ?? list.firstOrNull;
      } catch (_) {}
    }
    if (target == null || !mounted) return;
    setState(() {
      _loadingCheckout = true;
      _checkoutError = null;
    });
    try {
      final data = await ref
          .read(kitchenRepositoryProvider)
          .checkout(addressId: target.id);
      if (!mounted) return;
      setState(() {
        _checkout = data;
        _checkoutAddressId = target!.id;
        _loadingCheckout = false;
        if (!_methods.contains(_method)) _method = _methods.first;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loadingCheckout = false;
        _checkoutError = '$e';
      });
    }
  }

  Future<void> _confirm() async {
    if (_placing) return;
    final address = await resolveDeliveryAddress(context, ref);
    if (address == null || !mounted) return;
    setState(() => _placing = true);
    try {
      // Fresh totals for the chosen address (cart may have changed).
      if (_checkout == null || _checkoutAddressId != address.id) {
        await _loadCheckout(address: address);
        if (!mounted) return;
        if (_checkout == null) {
          showAppToast(context, _checkoutError ?? 'Could not load your bill');
          return;
        }
      }
      final total = _num('total');
      final method = _method.isEmpty ? _methods.first : _method;

      var razorpay = const <String, String>{};
      if (method != 'cash' && total > 0) {
        // Card / UPI: pay on the Razorpay page first, then place the order
        // with the Razorpay ids so the backend can verify the payment.
        final paid = await _payOnline(address.id, method);
        if (!mounted || paid == null) return;
        razorpay = paid;
      }

      final repo = ref.read(kitchenRepositoryProvider);
      final Map<String, dynamic> result;
      try {
        result = await repo.placeOrder(
          addressId: address.id,
          paymentMethod: method,
          razorpay: razorpay,
        );
      } catch (e) {
        if (!mounted) return;
        showAppToast(
          context,
          method == 'cash'
              ? e
              : 'Payment received but the order could not be placed. '
                    'You will not be charged again. Please contact support'
                    '${razorpay['razorpay_payment_id'] != null ? ' with payment ID ${razorpay['razorpay_payment_id']}' : ''}.',
          type: ToastType.error,
        );
        return;
      }
      if (!mounted) return;
      final saved = _num('saved_amount') > 0
          ? _num('saved_amount')
          : _num('discount');
      final placedId = '${result['order_id'] ?? ''}';
      if (placedId.isNotEmpty) {
        // Kitchen has no orders list API: remember it for Profile → My Orders.
        await rememberKitchenOrder(placedId);
      }
      if (!mounted) return;
      await showKistcherOrderConfirmed(
        context,
        savedAmount: saved.round(),
        orderId: '${result['order_id'] ?? ''}',
        orderNumber: '${result['order_number'] ?? ''}',
      );
    } catch (e) {
      if (!mounted) return;
      showAppToast(context, e);
    } finally {
      if (mounted) setState(() => _placing = false);
    }
  }

  /// Kitchen Razorpay payment (POST /api/kitchen/orders/create-payment),
  /// then the in-app payment page. Returns the Razorpay ids when paid, or
  /// null when it failed or was cancelled.
  Future<Map<String, String>?> _payOnline(int addressId, String method) async {
    Map<String, dynamic> body;
    try {
      body = await ref
          .read(kitchenRepositoryProvider)
          .createPayment(addressId: addressId, paymentMethod: method);
    } catch (e) {
      if (mounted) showAppToast(context, e);
      return null;
    }
    final inner = body['data'] is Map
        ? Map<String, dynamic>.from(body['data'] as Map)
        : body;
    final link = '${inner['payment_link'] ?? ''}'.trim();
    if (link.isEmpty) {
      if (mounted) {
        showAppToast(
          context,
          'Online payment is not available right now. Please choose Cash.',
          type: ToastType.error,
        );
      }
      return null;
    }
    if (!mounted) return null;
    var ids = <String, String>{};
    final orderId = '${inner['razorpay_order_id'] ?? ''}';
    if (orderId.isNotEmpty) ids['razorpay_order_id'] = orderId;
    // Same contract as Shop (6 Dec handover): send the intent back.
    final intentId = '${inner['payment_intent_id'] ?? ''}';
    if (intentId.isNotEmpty) ids['payment_intent_id'] = intentId;
    final result = await Navigator.of(context).push<PlaceOrderResponse?>(
      MaterialPageRoute(
        builder: (_) => PaymentWebViewScreen(
          paymentLink: link,
          payment: CreatePaymentResponse.fromJson(inner),
          onPaid: (params) => ids = {...ids, ...params},
        ),
      ),
    );
    if (result == null) {
      if (mounted) {
        showAppToast(
          context,
          'Payment not completed. Your order was not placed.',
        );
      }
      return null;
    }
    return ids;
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: DecoratedBox(
          decoration: const BoxDecoration(gradient: _pageGradient),
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      33,
                      media.padding.top + 13,
                      29,
                      40 + media.padding.bottom,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 2, right: 8),
                          child: const KistcherPageHeader(title: 'Review'),
                        ),
                        const SizedBox(height: 50),
                        _buildAddress(),
                        const SizedBox(height: 30),
                        Padding(
                          padding: const EdgeInsets.only(left: 2),
                          child: Text(
                            'Payment method',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        _buildMethods(),
                        const SizedBox(height: 10),
                        _buildMethodNote(),
                        const SizedBox(height: 28),
                        _buildBill(),
                        const SizedBox(height: 14),
                        _buildProtected(),
                        const Spacer(),
                        const SizedBox(height: 40),
                        Padding(
                          padding: const EdgeInsets.only(left: 6, right: 7),
                          child: _buildButtons(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAddress() {
    final apiAddress = _checkout?['address'];
    final line =
        apiAddress is Map && '${apiAddress['address_line'] ?? ''}'.isNotEmpty
        ? '${apiAddress['address_line']}'
        : (_address?.addressLine ?? '');
    return Container(
      height: 73,
      padding: const EdgeInsets.only(left: 15, right: 13),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Delivery address',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  line.isNotEmpty ? line : 'Add a delivery address',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF5E5E5C),
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          Container(width: 1, height: 43, color: const Color(0xFF838381)),
          GestureDetector(
            onTap: () async {
              await context.push(AppRouter.selectLocation, extra: 'kitchen');
              if (!mounted) return;
              ref.invalidate(userAddressesProvider);
              _checkout = null;
              _loadCheckout();
            },
            child: SizedBox(
              width: 75,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    KistcherAssets.reviewRefresh,
                    width: 21,
                    height: 16,
                    errorBuilder: (_, __, ___) =>
                        const Icon(Icons.sync, size: 18, color: _accent),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Change',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFFF8D749),
                      height: 1.2,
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

  /// Chips for the API's `payment_methods` (card / cash / upi).
  Widget _buildMethods() {
    Widget iconFor(String m) => switch (m) {
      'card' => Image.asset(
        KistcherAssets.reviewCardChip,
        width: 15,
        height: 12,
        errorBuilder: (_, __, ___) => const Icon(Icons.credit_card, size: 15),
      ),
      'cash' => Image.asset(
        KistcherAssets.reviewCash,
        width: 21,
        height: 17,
        errorBuilder: (_, __, ___) => const Icon(Icons.payments, size: 15),
      ),
      'upi' => Image.asset(
        KistcherAssets.reviewUpi,
        width: 26,
        height: 9,
        errorBuilder: (_, __, ___) => const Icon(Icons.qr_code, size: 15),
      ),
      _ => const Icon(Icons.account_balance_wallet_outlined, size: 15),
    };
    String labelFor(String m) => switch (m) {
      'card' => 'Card',
      'cash' => 'Cash',
      'upi' => 'UPI',
      _ => m.isEmpty ? m : m[0].toUpperCase() + m.substring(1),
    };

    if (_loadingCheckout && _checkout == null) {
      return const SizedBox(
        height: 41,
        child: Center(child: LinearProgressIndicator(color: _accent)),
      );
    }

    // Full-size tap targets (the old 28px chips were hard to hit).
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFB),
        borderRadius: BorderRadius.circular(24),
      ),
      child: SizedBox(
        width: double.infinity,
        child: Row(
          children: [
            for (final m in _methods) ...[
              if (m != _methods.first) const SizedBox(width: 8),
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => setState(() => _method = m),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 160),
                    height: 40,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      color: _method == m ? _accent : Colors.transparent,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: _method == m ? _accent : _chipBorder,
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          labelFor(m),
                          style: GoogleFonts.poppins(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w400,
                            color: Colors.black,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(width: 8),
                        iconFor(m),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildMethodNote() {
    final text = _method == 'cash'
        ? 'Pay in cash when your food arrives.'
        : 'You will pay securely on the Razorpay page after you confirm.';
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: 12,
          color: const Color(0xFF5E5E5C),
        ),
      ),
    );
  }

  /// Bill from the checkout API.
  Widget _buildBill() {
    if (_checkoutError != null && _checkout == null) {
      return Column(
        children: [
          Text(
            _checkoutError!,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(fontSize: 12.5, color: Colors.black54),
          ),
          TextButton(onPressed: _loadCheckout, child: const Text('Retry')),
        ],
      );
    }
    if (_checkout == null) {
      return _loadingCheckout
          ? const Center(child: CircularProgressIndicator(color: _accent))
          : const SizedBox.shrink();
    }
    Widget row(
      String label,
      num value, {
      bool bold = false,
      bool minus = false,
    }) {
      final style = GoogleFonts.poppins(
        fontSize: bold ? 15 : 13,
        fontWeight: bold ? FontWeight.w600 : FontWeight.w400,
        color: Colors.black,
      );
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Expanded(child: Text(label, style: style)),
            Text('${minus ? '- ' : ''}${_money(value)}', style: style),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          row('Subtotal', _num('subtotal')),
          row('Delivery', _num('delivery_charge')),
          if (_num('discount') > 0)
            row('Discount', _num('discount'), minus: true),
          const Divider(height: 16),
          row('Total', _num('total'), bold: true),
        ],
      ),
    );
  }

  Widget _buildProtected() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Image.asset(KistcherAssets.reviewShield, width: 19, height: 19),
        const SizedBox(width: 8),
        Text(
          'All Payments are protected',
          style: GoogleFonts.poppins(
            fontSize: 12.5,
            fontWeight: FontWeight.w400,
            color: const Color(0xFF444442),
          ),
        ),
      ],
    );
  }

  Widget _buildButtons() {
    final label = GoogleFonts.poppins(
      fontSize: 16.5,
      fontWeight: FontWeight.w400,
      color: Colors.black,
    );
    final payLabel = _placing
        ? 'Please wait...'
        : (_method == 'cash' || _method.isEmpty)
        ? 'Confirm Order'
        : 'Pay ${_checkout == null ? '' : _money(_num('total'))}'.trim();
    return Column(
      children: [
        GestureDetector(
          onTap: _placing ? null : _confirm,
          child: Container(
            height: 45,
            decoration: BoxDecoration(
              color: _accent,
              borderRadius: BorderRadius.circular(23),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(payLabel, style: label),
                const SizedBox(width: 12),
                const Icon(Icons.arrow_forward, size: 22, color: Colors.black),
              ],
            ),
          ),
        ),
        const SizedBox(height: 27),
        GestureDetector(
          onTap: () => context.pop(),
          child: Container(
            height: 45,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(23),
              border: Border.all(color: Colors.black, width: 1),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Cancel Order', style: label),
                const SizedBox(width: 22),
                const Icon(Icons.close, size: 24, color: Colors.black),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Figma "Order Confirmed !" sheet — rounded card, `#F2D264 → white`
/// gradient, concentric badge, Track Order / Back to home.
Future<void> showKistcherOrderConfirmed(
  BuildContext context, {
  int savedAmount = 0,
  String orderId = '',
  String orderNumber = '',
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useRootNavigator: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black.withValues(alpha: 0.45),
    builder: (_) => _OrderConfirmedSheet(
      savedAmount: savedAmount,
      orderId: orderId,
      orderNumber: orderNumber,
    ),
  );
}

class _OrderConfirmedSheet extends StatelessWidget {
  const _OrderConfirmedSheet({
    required this.savedAmount,
    this.orderId = '',
    this.orderNumber = '',
  });

  final int savedAmount;
  final String orderId;
  final String orderNumber;

  @override
  Widget build(BuildContext context) {
    final bottomPad = MediaQuery.paddingOf(context).bottom;
    final title = GoogleFonts.poppins(
      fontSize: 26,
      fontWeight: FontWeight.w500,
      color: Colors.black,
      height: 1.2,
    );

    return Container(
      margin: EdgeInsets.only(bottom: bottomPad > 0 ? 6 : 0),
      padding: EdgeInsets.fromLTRB(23, 70, 23, 40 + bottomPad * 0.5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFF2D264),
            Color(0xFFF9EBB6),
            Color(0xFFFCF5DB),
            Color(0xFFFFFFFD),
          ],
          stops: [0.0, 0.47, 0.66, 0.85],
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            KistcherAssets.reviewConfirmedBadge,
            width: 180,
            height: 180,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 10),
          Text.rich(
            TextSpan(
              style: title,
              children: [
                const TextSpan(text: 'Order '),
                TextSpan(
                  text: 'Confirmed !',
                  style: title.copyWith(color: const Color(0xFFE0C342)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 26),
          Text.rich(
            TextSpan(
              style: GoogleFonts.poppins(
                fontSize: 13.5,
                fontWeight: FontWeight.w300,
                color: const Color(0xFF434136),
              ),
              children: savedAmount <= 0
                  ? [
                      TextSpan(
                        text: orderNumber.isEmpty
                            ? 'Your order has been placed'
                            : 'Order $orderNumber',
                        style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                    ]
                  : [
                      if (orderNumber.isNotEmpty)
                        TextSpan(text: 'Order $orderNumber · '),
                      const TextSpan(text: 'you saved '),
                      TextSpan(
                        text: '₹$savedAmount',
                        style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      const TextSpan(text: ' with this order'),
                    ],
            ),
          ),
          const SizedBox(height: 62),
          _SheetButton(
            label: 'Track Order',
            filled: true,
            onTap: () {
              Navigator.of(context).pop();
              context.push(AppRouter.kistcherOrderTracking, extra: orderId);
            },
          ),
          const SizedBox(height: 18),
          _SheetButton(
            label: 'Back to home',
            filled: false,
            onTap: () {
              Navigator.of(context).pop();
              context.go(AppRouter.kistcherHome);
            },
          ),
        ],
      ),
    );
  }
}

class _SheetButton extends StatelessWidget {
  const _SheetButton({
    required this.label,
    required this.filled,
    required this.onTap,
  });

  final String label;
  final bool filled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 43,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: filled ? const Color(0xFFF2D262) : Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: filled ? null : Border.all(color: Colors.black, width: 1),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 15,
            fontWeight: FontWeight.w400,
            color: Colors.black,
          ),
        ),
      ),
    );
  }
}
