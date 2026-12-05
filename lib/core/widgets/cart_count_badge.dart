import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../providers/auth_providers.dart';
import '../providers/cart_providers.dart';

/// Number of items in the Mart cart (instant + pre-order lines).
/// 0 for guests or while the cart has not loaded.
final cartCountProvider = Provider.autoDispose<int>((ref) {
  final token = ref.watch(authStorageProvider).token ?? '';
  if (token.isEmpty) return 0;
  final cart = ref.watch(cartNotifierProvider).valueOrNull;
  if (cart == null) return 0;
  return cart.instant.length + cart.preorder.length;
});

/// Wraps a cart icon and shows the cart item count in a red bubble.
/// It updates when items are added or removed, and clears after an order is placed.
class CartCountBadge extends ConsumerWidget {
  const CartCountBadge({
    super.key,
    required this.child,
    this.right = -2,
    this.top = -2,
  });

  final Widget child;
  final double right;
  final double top;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(cartCountProvider);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        if (count > 0)
          Positioned(
            right: right,
            top: top,
            child: IgnorePointer(
              child: Container(
                constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
                padding: const EdgeInsets.symmetric(horizontal: 4),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFFE53935),
                  borderRadius: BorderRadius.circular(9),
                  border: Border.all(color: Colors.white, width: 1.5),
                ),
                child: Text(
                  count > 99 ? '99+' : '$count',
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    height: 1.2,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
