import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/models/orders/orders_models.dart';
import '../../core/providers/location_user_providers.dart';
import '../../core/routes/app_router.dart';
import 'v2_assets.dart';
import '../../core/models/orders/track_coords.dart';

import '../../core/widgets/app_network_image.dart';
import '../../core/widgets/app_toast.dart';

/// Figma Tracking Order — map + bottom sheet status / products / tip.
class V2OrderTrackingScreen extends ConsumerStatefulWidget {
  const V2OrderTrackingScreen({super.key, this.orderId = ''});

  /// Order to track; empty = the latest order from GET /api/orders.
  final String orderId;

  @override
  ConsumerState<V2OrderTrackingScreen> createState() =>
      _V2OrderTrackingScreenState();
}

class _V2OrderTrackingScreenState extends ConsumerState<V2OrderTrackingScreen> {
  static const _green = Color(0xFF0E5A03);
  static const _mint = Color(0xFFD1E0CF);
  static const _grey = Color(0xFFDADADA);

  static const _mapStyle = '''
[
  {"elementType":"geometry","stylers":[{"color":"#E8EEF2"}]},
  {"elementType":"labels.text.fill","stylers":[{"color":"#8A9AA8"}]},
  {"featureType":"poi","elementType":"geometry","stylers":[{"color":"#DDE5EA"}]},
  {"featureType":"poi.park","elementType":"geometry","stylers":[{"color":"#D4E5D8"}]},
  {"featureType":"road","elementType":"geometry","stylers":[{"color":"#FFFFFF"}]},
  {"featureType":"road","elementType":"geometry.stroke","stylers":[{"color":"#D5DEE5"}]},
  {"featureType":"water","elementType":"geometry","stylers":[{"color":"#C9D9E8"}]}
]
''';

  static const _origin = LatLng(10.5300, 76.2100);
  static const _dest = LatLng(10.5276, 76.2144);
  static const _mid = LatLng(10.5288, 76.2122);

  List<OrderListItem> get _orders =>
      ref.watch(ordersListProvider).valueOrNull?.orders ?? const [];

  String get _orderId => widget.orderId.isNotEmpty
      ? widget.orderId
      : (_orders.isEmpty ? '' : _orders.first.id);

  OrderListItem? get _listItem {
    for (final o in _orders) {
      if (o.id == _orderId) return o;
    }
    return null;
  }

  OrderDetailResponse? get _detail => _orderId.isEmpty
      ? null
      : ref.watch(orderDetailProvider(_orderId)).valueOrNull;

  /// Raw GET /api/orders/{id}/track (status, steps, eta, rider, driver).
  Map<String, dynamic> get _trackRaw => _orderId.isEmpty
      ? const {}
      : (ref.watch(orderTrackRawProvider(_orderId)).valueOrNull ?? const {});

  String get _status {
    final t = '${_trackRaw['status'] ?? ''}'.trim();
    if (t.isNotEmpty) return t;
    if ((_detail?.status ?? '').isNotEmpty) return _detail!.status;
    return _listItem?.status ?? '';
  }

  bool get _cancelled => _status.toLowerCase().contains('cancel');

  /// 0 Accepted, 1 Packed, 2 Pickup / on the way, 3 Delivered.
  int get _step {
    final s = _status.toLowerCase().replaceAll('_', ' ');
    if (s.contains('deliver') && !s.contains('out for')) return 3;
    if (s.contains('out for') ||
        s.contains('pick') ||
        s.contains('dispatch') ||
        s.contains('on the way') ||
        s.contains('shipped') ||
        s.contains('transit')) {
      return 2;
    }
    if (s.contains('pack') || s.contains('process') || s.contains('ready')) {
      return 1;
    }
    return 0;
  }

  /// Orders can be cancelled until they are picked up.
  bool get _canCancel =>
      _orderId.isNotEmpty && !_cancelled && _step <= 1 && _status.isNotEmpty;

  String _pretty(String status) {
    final s = status.replaceAll('_', ' ').trim();
    if (s.isEmpty) return 'Order status';
    return s[0].toUpperCase() + s.substring(1);
  }

  ({String name, String phone})? get _driver {
    final raw = _trackRaw;
    final d = raw['driver'] ?? raw['rider'] ?? raw['delivery_partner'];
    String name = '';
    String phone = '';
    if (d is Map) {
      name = '${d['name'] ?? ''}'.trim();
      phone = '${d['phone'] ?? d['mobile'] ?? ''}'.trim();
    }
    name = name.isNotEmpty
        ? name
        : '${raw['rider_name'] ?? raw['driver_name'] ?? ''}'.trim();
    phone = phone.isNotEmpty
        ? phone
        : '${raw['rider_phone'] ?? raw['driver_phone'] ?? ''}'.trim();
    if (name.isEmpty && phone.isEmpty) return null;
    return (name: name, phone: phone);
  }

  Future<void> _cancelOrder() async {
    final id = _orderId;
    if (id.isEmpty) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (d) => AlertDialog(
        title: const Text('Cancel this order?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(d, false),
            child: const Text('Keep order'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(d, true),
            child: const Text('Cancel order'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await ref
          .read(ordersRepositoryProvider)
          .cancelOrder(id, reason: 'Cancelled by customer');
      ref.invalidate(ordersListProvider);
      ref.invalidate(orderDetailProvider(id));
      ref.invalidate(orderTrackRawProvider(id));
      if (!mounted) return;
      showAppToast(context, 'Order cancelled');
    } catch (e) {
      if (!mounted) return;
      showAppToast(context, e);
    }
  }

  Future<void> _contactDriver(String scheme) async {
    final phone = _driver?.phone ?? '';
    if (phone.isEmpty) {
      showAppToast(context, 'The delivery partner has not been assigned yet');
      return;
    }
    final uri = Uri(scheme: scheme, path: phone);
    if (!await launchUrl(uri) && mounted) {
      showAppToast(
        context,
        'Could not open ${scheme == 'tel' ? 'the dialer' : 'messages'}',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomPad = MediaQuery.paddingOf(context).bottom;
    final orderId = _orderId;
    TrackCoords? coords;
    if (orderId.isNotEmpty && !_cancelled) {
      coords = ref.watch(orderTrackCoordsProvider(orderId)).valueOrNull;
    }
    // Live rider/destination from the track API; fixed demo route otherwise.
    final live = coords != null && coords.hasRoute;
    final origin = live ? coords.rider! : _origin;
    final dest = live ? coords.dest! : _dest;
    final mid = live ? coords.center! : _mid;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: const Color(0xFFE8EEF2),
        body: Stack(
          fit: StackFit.expand,
          children: [
            GoogleMap(
              key: ValueKey(mid),
              initialCameraPosition: CameraPosition(target: mid, zoom: 14.8),
              style: _mapStyle,
              zoomControlsEnabled: false,
              myLocationButtonEnabled: false,
              compassEnabled: false,
              mapToolbarEnabled: false,
              polylines: {
                Polyline(
                  polylineId: const PolylineId('route'),
                  color: _green,
                  width: 5,
                  points: live ? [origin, dest] : [origin, mid, dest],
                ),
              },
              circles: {
                Circle(
                  circleId: const CircleId('dest'),
                  center: dest,
                  radius: 28,
                  fillColor: Colors.white,
                  strokeColor: _green,
                  strokeWidth: 3,
                ),
              },
              markers: {
                Marker(
                  markerId: const MarkerId('driver'),
                  position: live ? origin : mid,
                  icon: BitmapDescriptor.defaultMarkerWithHue(
                    BitmapDescriptor.hueGreen,
                  ),
                ),
              },
            ),

            // Header overlay
            SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        if (context.canPop()) {
                          context.pop();
                        } else {
                          context.go(AppRouter.v2Home);
                        }
                      },
                      child: Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.08),
                              blurRadius: 8,
                            ),
                          ],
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
                        'Tracking Order',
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
              ),
            ),

            // Map pin overlay (Figma Vector 14)
            Positioned(
              top: MediaQuery.sizeOf(context).height * 0.22,
              left: 0,
              right: 0,
              child: Center(
                child: Image.asset(
                  V2Assets.trackPin,
                  width: 40,
                  height: 48,
                  color: _green,
                  colorBlendMode: BlendMode.srcIn,
                  errorBuilder: (_, __, ___) =>
                      const Icon(Icons.location_on, size: 48, color: _green),
                ),
              ),
            ),

            // Bottom sheet
            Align(
              alignment: Alignment.bottomCenter,
              child: _buildSheet(bottomPad),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSheet(double bottomPad) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.68,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 10),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: const Color(0xFFE0E0E0),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          Flexible(
            child: ListView(
              padding: EdgeInsets.fromLTRB(20, 14, 20, 16 + bottomPad),
              shrinkWrap: true,
              physics: const BouncingScrollPhysics(),
              children: [
                _buildStatusHeader(),
                const SizedBox(height: 18),
                if (_cancelled)
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFDECEA),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.cancel_outlined, color: Colors.red.shade700),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'This order was cancelled. Any online payment is refunded to your original payment method.',
                            style: GoogleFonts.poppins(
                              fontSize: 12.5,
                              color: Colors.red.shade800,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                else ...[
                  _buildStepper(),
                  const SizedBox(height: 20),
                  _buildDriver(),
                ],
                const SizedBox(height: 20),
                Text(
                  'Products in order',
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 10),
                ..._buildItems(),
                if (_canCancel) ...[
                  const SizedBox(height: 6),
                  TextButton(
                    onPressed: _cancelOrder,
                    child: Text(
                      'Cancel order',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        color: Colors.red.shade700,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildItems() {
    final items = _detail?.items ?? const <OrderDetailItem>[];
    if (_orderId.isEmpty) {
      return [
        Text(
          'No orders yet',
          style: GoogleFonts.poppins(color: Colors.black54),
        ),
      ];
    }
    if (items.isEmpty) {
      return [
        Text(
          _detail == null ? 'Loading items…' : 'No items in this order',
          style: GoogleFonts.poppins(color: Colors.black54),
        ),
      ];
    }
    return [
      for (final item in items)
        _productRow((
          item.imageUrl,
          item.displayName,
          item.quantitySubtitle.replaceAll(', Price', ''),
          item.lineTotalLabel,
        )),
    ];
  }

  Widget _buildStatusHeader() {
    final total = _detail?.total ?? _listItem?.total;
    final number = _detail?.orderNumber.isNotEmpty == true
        ? _detail!.orderNumber
        : (_listItem?.orderNumber ?? '');
    final eta = '${_trackRaw['eta_mins'] ?? _trackRaw['eta'] ?? ''}'.trim();
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _orderId.isEmpty ? 'No active order' : _pretty(_status),
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: _cancelled ? Colors.red.shade700 : Colors.black,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                number,
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              total == null ? '--' : '₹ ${total.round()}',
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
            if (!_cancelled && eta.isNotEmpty && _step < 3)
              Text(
                'Arriving in $eta min',
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildStepper() {
    final steps = [
      (null, Icons.check_rounded, 'Accepted'),
      (V2Assets.trackPacked, Icons.inventory_2_outlined, 'Packed'),
      (V2Assets.trackPickup, Icons.local_shipping_outlined, 'Pickup'),
      (V2Assets.trackDelivered, Icons.home_outlined, 'Delivered'),
    ];

    return Column(
      children: [
        Row(
          children: List.generate(steps.length * 2 - 1, (i) {
            if (i.isOdd) {
              final afterStep = i ~/ 2;
              final done = afterStep < _step;
              return Expanded(
                child: Container(height: 3, color: done ? _green : _grey),
              );
            }
            final step = i ~/ 2;
            final done = step <= _step;
            final s = steps[step];
            return Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: done ? _green : _grey,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: step == 0
                  ? const Icon(
                      Icons.check_rounded,
                      size: 20,
                      color: Colors.white,
                    )
                  : Image.asset(
                      s.$1!,
                      width: 18,
                      height: 18,
                      color: done ? Colors.white : Colors.black87,
                      colorBlendMode: BlendMode.srcIn,
                      errorBuilder: (_, __, ___) => Icon(
                        s.$2,
                        size: 18,
                        color: done ? Colors.white : Colors.black87,
                      ),
                    ),
            );
          }),
        ),
        const SizedBox(height: 8),
        Row(
          children: List.generate(steps.length, (i) {
            return Expanded(
              child: Text(
                steps[i].$3,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildDriver() {
    final driver = _driver;
    return Row(
      children: [
        ClipOval(
          child: Container(
            width: 48,
            height: 48,
            color: _mint,
            child: const Icon(Icons.person, color: _green),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                driver == null
                    ? 'Delivery partner not assigned yet'
                    : (driver.name.isEmpty ? 'Delivery partner' : driver.name),
                style: GoogleFonts.poppins(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              Text(
                driver == null
                    ? 'We will assign one when your order is packed'
                    : 'Delivery Partner',
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
        if (driver != null && driver.phone.isNotEmpty) ...[
          GestureDetector(
            onTap: () => _contactDriver('tel'),
            child: _actionCircle(
              asset: V2Assets.trackCall,
              fallback: Icons.phone_outlined,
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () => _contactDriver('sms'),
            child: _actionCircle(
              asset: V2Assets.trackChat,
              fallback: Icons.chat_bubble_outline_rounded,
            ),
          ),
        ],
      ],
    );
  }

  Widget _actionCircle({required String asset, required IconData fallback}) {
    return Container(
      width: 42,
      height: 42,
      decoration: const BoxDecoration(color: _mint, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Image.asset(
        asset,
        width: 18,
        height: 18,
        color: _green,
        colorBlendMode: BlendMode.srcIn,
        errorBuilder: (_, __, ___) => Icon(fallback, size: 18, color: _green),
      ),
    );
  }

  Widget _productRow((String, String, String, String) p) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: _mint,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: SizedBox(
              width: 56,
              height: 56,
              child: p.$1.isEmpty
                  ? const ColoredBox(
                      color: Colors.white,
                      child: Icon(Icons.image_outlined),
                    )
                  : AppImage(path: p.$1, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  p.$2,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                Text(
                  p.$3,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),
          Text(
            p.$4,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
