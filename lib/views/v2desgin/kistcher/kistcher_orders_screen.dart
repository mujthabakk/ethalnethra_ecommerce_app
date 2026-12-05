import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/providers/kitchen_providers.dart';
import '../../../core/repositories/kitchen_repository.dart';
import '../../../core/routes/app_router.dart';
import '../service/account/account_widgets.dart';

const _kKitchenOrdersKey = 'kitchen_order_ids';

/// Remembers a placed kitchen order (newest first). Used as the "My Orders"
/// fallback when `GET /api/kitchen/orders` fails.
Future<void> rememberKitchenOrder(String id) async {
  if (id.isEmpty) return;
  final box = GetStorage();
  final ids = kitchenOrderIds()..remove(id);
  ids.insert(0, id);
  await box.write(_kKitchenOrdersKey, ids.take(50).toList());
  await box.write('last_kitchen_order_id', id);
}

/// Kitchen order ids placed on this device, newest first.
List<String> kitchenOrderIds() {
  final box = GetStorage();
  final raw = box.read<List<dynamic>>(_kKitchenOrdersKey) ?? const [];
  final ids = [for (final e in raw) '$e'].where((e) => e.isNotEmpty).toList();
  final last = box.read<String>('last_kitchen_order_id') ?? '';
  if (last.isNotEmpty && !ids.contains(last)) ids.insert(0, last);
  return ids;
}

/// Kitchen "My Orders": `GET /api/kitchen/orders`, falling back to the
/// order ids stored on this device if that call fails.
class KistcherOrdersScreen extends ConsumerWidget {
  const KistcherOrdersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(kitchenOrdersProvider);
    final localIds = kitchenOrderIds();
    final api = async.valueOrNull;
    final useLocal = async.hasError;
    Future<void> refresh() async {
      ref.invalidate(kitchenOrdersProvider);
      for (final id in localIds) {
        ref.invalidate(kitchenTrackProvider(id));
      }
    }

    Widget body;
    if (async.isLoading && api == null) {
      body = Center(
        child: CircularProgressIndicator(color: AccountColors.blue),
      );
    } else if (useLocal) {
      body = localIds.isEmpty
          ? const AccountEmpty(
              text: 'No food orders yet. Your kitchen orders will appear here.',
              icon: Icons.receipt_long_outlined,
            )
          : _list(
              refresh,
              localIds.length,
              (i) => _KitchenOrderTile(id: localIds[i]),
            );
    } else if ((api ?? const []).isEmpty) {
      body = const AccountEmpty(
        text: 'No food orders yet. Your kitchen orders will appear here.',
        icon: Icons.receipt_long_outlined,
      );
    } else {
      body = _list(
        refresh,
        api!.length,
        (i) => _KitchenOrderTile(id: api[i].id, summary: api[i]),
      );
    }
    return AccountScaffold(title: 'My Orders', body: body);
  }

  Widget _list(
    Future<void> Function() onRefresh,
    int count,
    Widget Function(int) item,
  ) {
    return RefreshIndicator(
      color: AccountColors.blue,
      onRefresh: onRefresh,
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        itemCount: count,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (_, i) => item(i),
      ),
    );
  }
}

class _KitchenOrderTile extends ConsumerWidget {
  const _KitchenOrderTile({required this.id, this.summary});

  final String id;
  final KitchenOrderSummary? summary;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final o = summary;
    final t = o == null
        ? ref.watch(kitchenTrackProvider(id)).valueOrNull
        : null;
    final loaded = o != null || t != null;
    final number = o?.orderNumber ?? t?.orderNumber ?? '';
    final total = o?.total ?? t?.total ?? 0;
    final restaurant = o?.restaurantName ?? '';
    final status = (o?.status ?? t?.status ?? '').replaceAll('_', ' ').trim();
    final s = status.toLowerCase();
    final color = s.contains('cancel')
        ? Colors.red.shade700
        : (s.contains('deliver') && !s.contains('out'))
        ? const Color(0xFF2E7D32)
        : const Color(0xFFB26A00);
    final dishes =
        (o?.dishes ?? (t?.items ?? const []).map((e) => e.name).toList())
            .where((n) => n.isNotEmpty)
            .join(', ');
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => context.push(AppRouter.kistcherOrderTracking, extra: id),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AccountColors.chip.withValues(alpha: 0.55),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(Icons.restaurant, color: AccountColors.blue),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    restaurant.isNotEmpty
                        ? restaurant
                        : (number.isNotEmpty ? number : 'Order #$id'),
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (restaurant.isNotEmpty && number.isNotEmpty)
                    Text(
                      number,
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        color: Colors.black45,
                      ),
                    ),
                  if (dishes.isNotEmpty)
                    Text(
                      dishes,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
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
                if (total > 0)
                  Text(
                    '₹ $total',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                Text(
                  !loaded
                      ? 'Loading…'
                      : (status.isEmpty
                            ? 'Placed'
                            : status[0].toUpperCase() + status.substring(1)),
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: color,
                  ),
                ),
              ],
            ),
            const Icon(Icons.chevron_right, color: Colors.black38),
          ],
        ),
      ),
    );
  }
}
