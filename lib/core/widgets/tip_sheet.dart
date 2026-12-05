import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../views/cart/payment_webview_screen.dart';
import '../models/orders/orders_models.dart';
import 'app_toast.dart';

/// "Add a tip for your driver" banner with a Pay button.
class DriverTipBanner extends StatelessWidget {
  const DriverTipBanner({
    super.key,
    required this.onPay,
    this.color = const Color(0xFFD1E0CF),
    this.accent = const Color(0xFF0E5A03),
  });

  final VoidCallback onPay;
  final Color color;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: accent,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.volunteer_activism_outlined,
              color: Colors.white,
              size: 22,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Add a tip for your driver',
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  'Show appreciation for great service',
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),
          OutlinedButton(
            onPressed: onPay,
            style: OutlinedButton.styleFrom(
              foregroundColor: accent,
              side: BorderSide(color: accent, width: 1.2),
              minimumSize: const Size(64, 34),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: Text(
              'Pay',
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Picks a tip amount, calls [send] (POST …/tip {amount}) and, when the
/// response has a Razorpay `payment_link`, opens the payment page.
Future<void> showDriverTipSheet(
  BuildContext context, {
  required Future<Map<String, dynamic>> Function(num amount) send,
  Color accent = const Color(0xFF0E5A03),
}) async {
  final custom = TextEditingController();
  var selected = 30;
  final amount = await showModalBottomSheet<num>(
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Tip your driver',
              style: GoogleFonts.poppins(
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'The full tip goes to your delivery partner.',
              style: GoogleFonts.poppins(fontSize: 12, color: Colors.black54),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 10,
              children: [
                for (final v in const [20, 30, 50, 100])
                  ChoiceChip(
                    label: Text('₹$v'),
                    selected: custom.text.isEmpty && selected == v,
                    selectedColor: accent.withValues(alpha: 0.18),
                    onSelected: (_) => setSheet(() {
                      selected = v;
                      custom.clear();
                    }),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: custom,
              keyboardType: TextInputType.number,
              onChanged: (_) => setSheet(() {}),
              decoration: const InputDecoration(
                hintText: 'Other amount (₹)',
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: accent,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  final other = int.tryParse(custom.text.trim());
                  final value = other ?? selected;
                  if (value <= 0) return;
                  Navigator.of(sheet).pop(value);
                },
                child: Text(
                  custom.text.trim().isNotEmpty
                      ? 'Pay ₹${custom.text.trim()}'
                      : 'Pay ₹$selected',
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
  if (amount == null || !context.mounted) return;

  Map<String, dynamic> body;
  try {
    body = await send(amount);
  } catch (e) {
    if (context.mounted) showAppToast(context, e);
    return;
  }
  if (!context.mounted) return;
  final inner = body['data'] is Map
      ? Map<String, dynamic>.from(body['data'] as Map)
      : body;
  final link = '${inner['payment_link'] ?? ''}'.trim();
  if (link.isEmpty) {
    showAppToast(
      context,
      '${body['message'] ?? 'Thanks! Your tip was added.'}',
    );
    return;
  }
  final paid = await Navigator.of(context).push<PlaceOrderResponse?>(
    MaterialPageRoute(
      builder: (_) => PaymentWebViewScreen(
        paymentLink: link,
        payment: CreatePaymentResponse.fromJson(inner),
      ),
    ),
  );
  if (!context.mounted) return;
  showAppToast(
    context,
    paid == null ? 'Tip payment not completed' : 'Thanks! Your tip was sent.',
  );
}
