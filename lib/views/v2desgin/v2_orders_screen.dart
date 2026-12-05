import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/models/orders/orders_models.dart';
import '../../core/providers/auth_providers.dart';
import '../../core/providers/cart_providers.dart';
import '../../core/providers/location_user_providers.dart';
import '../../core/routes/app_router.dart';
import '../../core/widgets/app_toast.dart';
import 'service/account/account_widgets.dart';

/// Mart "My Orders": every order from GET /api/orders (all pages), with
/// All / Active / Delivered / Cancelled tabs. Tap → tracking; delivered or
/// cancelled orders get "Order again" (adds the same items to the cart).
class V2OrdersScreen extends ConsumerStatefulWidget {
  const V2OrdersScreen({super.key});

  @override
  ConsumerState<V2OrdersScreen> createState() => _V2OrdersScreenState();
}

class _V2OrdersScreenState extends ConsumerState<V2OrdersScreen> {
  static const _green = Color(0xFF0E5A03);
  static const _tabs = ['All', 'Active', 'Delivered', 'Cancelled'];

  int _tab = 0;
  String _reordering = '';

  static bool _isCancelled(String s) {
    final v = s.toLowerCase();
    return v.contains('cancel') || v.contains('reject') || v.contains('fail');
  }

  static bool _isDelivered(String s) {
    final v = s.toLowerCase();
    return (v.contains('deliver') && !v.contains('out')) ||
        v.contains('complete');
  }

  bool _matches(OrderListItem o) => switch (_tab) {
    1 => !_isCancelled(o.status) && !_isDelivered(o.status),
    2 => _isDelivered(o.status),
    3 => _isCancelled(o.status),
    _ => true,
  };

  String _pretty(String s) {
    final t = s.replaceAll('_', ' ').trim();
    return t.isEmpty ? '' : t[0].toUpperCase() + t.substring(1);
  }

  String _date(String raw) {
    final d = DateTime.tryParse(raw);
    if (d == null) return raw;
    const m = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${d.day} ${m[d.month - 1]} ${d.year}';
  }

  Color _statusColor(String s) {
    if (_isCancelled(s)) return Colors.red.shade700;
    if (_isDelivered(s)) return _green;
    return const Color(0xFFB26A00);
  }

  /// Adds every item of the order back to the cart, then opens the cart.
  Future<void> _orderAgain(OrderListItem o) async {
    if (_reordering.isNotEmpty) return;
    setState(() => _reordering = o.id);
    try {
      final detail = await ref
          .read(ordersRepositoryProvider)
          .fetchOrderDetail(o.id);
      final items = detail.items.isNotEmpty
          ? detail.items
          : detail.historyItems;
      final cart = ref.read(cartNotifierProvider.notifier);
      var added = 0;
      for (final it in items) {
        if (it.productId.isEmpty) continue;
        try {
          await cart.addToCart(
            it.productId,
            quantity: it.quantity < 1 ? 1 : it.quantity.round(),
            preorder: it.isPreorder,
          );
          added++;
        } catch (_) {
          // Item no longer available — skip it.
        }
      }
      if (!mounted) return;
      if (added == 0) {
        showAppToast(context, 'These items are not available right now');
        return;
      }
      showAppToast(
        context,
        added == items.length
            ? 'Items added to your cart'
            : '$added of ${items.length} items added (others unavailable)',
      );
      context.push(AppRouter.v2Cart, extra: items.any((i) => i.isPreorder));
    } catch (e) {
      if (mounted) showAppToast(context, e);
    } finally {
      if (mounted) setState(() => _reordering = '');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!ref.watch(authStorageProvider).isLoggedIn) {
      return AccountScaffold(
        title: 'My Orders',
        body: AccountError(error: '401', onRetry: () {}),
      );
    }
    final async = ref.watch(ordersListProvider);
    return AccountScaffold(
      title: 'My Orders',
      body: Column(
        children: [
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _tabs.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) => ChoiceChip(
                label: Text(_tabs[i]),
                selected: _tab == i,
                showCheckmark: false,
                selectedColor: _green,
                labelStyle: GoogleFonts.poppins(
                  fontSize: 12.5,
                  color: _tab == i ? Colors.white : Colors.black87,
                ),
                onSelected: (_) => setState(() => _tab = i),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: async.when(
              loading: () => const AccountLoading(),
              error: (e, _) => AccountError(
                error: e,
                onRetry: () => ref.invalidate(ordersListProvider),
              ),
              data: (res) {
                final orders = res.orders.where(_matches).toList();
                return RefreshIndicator(
                  onRefresh: () async => ref.invalidate(ordersListProvider),
                  child: orders.isEmpty
                      ? ListView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          children: [
                            const SizedBox(height: 80),
                            AccountEmpty(
                              text: _tab == 0
                                  ? 'No orders yet. Your orders will appear here.'
                                  : 'No ${_tabs[_tab].toLowerCase()} orders.',
                              icon: Icons.receipt_long_outlined,
                            ),
                          ],
                        )
                      : ListView.separated(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                          itemCount: orders.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 10),
                          itemBuilder: (context, i) => _tile(orders[i]),
                        ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _tile(OrderListItem o) {
    final finished = _isDelivered(o.status) || _isCancelled(o.status);
    final type = o.orderType.toLowerCase().contains('pre')
        ? 'Pre-order'
        : (o.orderType.isEmpty ? '' : 'Instant');
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => context.push(AppRouter.v2OrderTracking, extra: o.id),
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
        decoration: BoxDecoration(
          color: const Color(0xFFF4F7EF),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.shopping_bag_outlined, color: _green),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        o.orderNumber,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        [
                          _date(o.date),
                          type,
                        ].where((e) => e.isNotEmpty).join('  ·  '),
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '₹ ${o.total.round()}',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      _pretty(o.status),
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: _statusColor(o.status),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () =>
                        context.push(AppRouter.v2OrderTracking, extra: o.id),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: _green,
                      side: const BorderSide(color: _green),
                      minimumSize: const Size(0, 36),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      finished ? 'View details' : 'Track order',
                      style: GoogleFonts.poppins(fontSize: 12.5),
                    ),
                  ),
                ),
                if (finished) ...[
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _reordering.isEmpty
                          ? () => _orderAgain(o)
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _green,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        minimumSize: const Size(0, 36),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      icon: _reordering == o.id
                          ? const SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(Icons.replay_rounded, size: 16),
                      label: Text(
                        'Order again',
                        style: GoogleFonts.poppins(fontSize: 12.5),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
