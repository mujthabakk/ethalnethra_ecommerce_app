import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/cart_providers.dart';
import '../widgets/app_toast.dart';
import 'auth_guard.dart';

/// "Instant Order" / "Pre-order" buttons on product cards:
/// POST /api/cart/add with `is_preorder`. Asks to log in first and shows a
/// toast with the result.
Future<bool> addProductToCart(
  BuildContext context,
  WidgetRef ref,
  String productId, {
  required bool preorder,
  int quantity = 1,
}) async {
  if (productId.isEmpty) return false;
  if (!await ensureLoggedIn(context, ref)) return false;
  try {
    await ref
        .read(cartNotifierProvider.notifier)
        .addToCart(productId, quantity: quantity, preorder: preorder);
    if (context.mounted) {
      showAppToast(
        context,
        preorder ? 'Added to pre-order cart' : 'Added to cart',
      );
    }
    return true;
  } catch (e) {
    if (context.mounted) await showCartOrAuthError(context, e);
    return false;
  }
}
