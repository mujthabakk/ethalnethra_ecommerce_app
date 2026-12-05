import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/utils/road_route.dart';
import '../../core/models/orders/orders_models.dart';
import '../../core/providers/location_user_providers.dart';
import '../../core/routes/app_router.dart';
import 'driver_chat_screen.dart';
import '../../core/models/orders/track_coords.dart';

import '../../core/widgets/app_network_image.dart';
import '../../core/widgets/app_toast.dart';
import '../../core/widgets/tip_sheet.dart';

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

  /// Bottom sheet starts collapsed (status + steps) so the map is visible;
  /// "View more" shows driver, products, tip and cancel.
  bool _expanded = false;

  GoogleMapController? _map;
  String _fittedFor = '';

  /// Zooms the map so the whole route (rider → delivery point) is visible.
  void _fitRoute(List<LatLng> points) {
    final map = _map;
    if (map == null || points.length < 2) return;
    final sig = '${points.length}:${points.first}:${points.last}';
    if (sig == _fittedFor) return;
    _fittedFor = sig;
    var s = points.first.latitude, n = s;
    var w = points.first.longitude, e = w;
    for (final p in points) {
      if (p.latitude < s) s = p.latitude;
      if (p.latitude > n) n = p.latitude;
      if (p.longitude < w) w = p.longitude;
      if (p.longitude > e) e = p.longitude;
    }
    // Bottom padding keeps the route above the details sheet.
    map.animateCamera(
      CameraUpdate.newLatLngBounds(
        LatLngBounds(southwest: LatLng(s, w), northeast: LatLng(n, e)),
        70,
      ),
    );
  }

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
      if (d['is_assigned'] == false) return null;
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
    // Road route from Google (Routes API); straight line until it loads.
    final road = live
        ? ref.watch(roadRouteProvider(RouteKey(origin, dest))).valueOrNull
        : null;
    final routeLine = live
        ? routePoints(road, origin, dest)
        : const [_origin, _mid, _dest];
    if (live) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _fitRoute(routeLine));
    }

    // Opened with go() after payment: system back returns to Home
    // instead of closing the app.
    return PopScope(
      canPop: context.canPop(),
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) context.go(AppRouter.v2Home);
      },
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.dark,
        child: Scaffold(
          backgroundColor: const Color(0xFFE8EEF2),
          appBar: AppBar(
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.white,
            elevation: 0,
            scrolledUnderElevation: 0,
            centerTitle: true,
            systemOverlayStyle: SystemUiOverlayStyle.dark,
            leading: IconButton(
              tooltip: 'Back',
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 18,
                color: Colors.black,
              ),
              onPressed: () {
                if (context.canPop()) {
                  context.pop();
                } else {
                  context.go(AppRouter.v2Home);
                }
              },
            ),
            title: Text(
              'Track Order',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
            bottom: const PreferredSize(
              preferredSize: Size.fromHeight(1),
              child: Divider(height: 1, thickness: 1, color: Color(0xFFEDEDED)),
            ),
          ),
          body: Stack(
            fit: StackFit.expand,
            children: [
              GoogleMap(
                key: ValueKey(mid),
                initialCameraPosition: CameraPosition(target: mid, zoom: 14.8),
                onMapCreated: (c) {
                  _map = c;
                  _fittedFor = '';
                  if (live) _fitRoute(routeLine);
                },
                padding: EdgeInsets.only(
                  top: 16,
                  bottom: MediaQuery.sizeOf(context).height * 0.3,
                ),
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
                    points: routeLine,
                    jointType: JointType.round,
                    startCap: Cap.roundCap,
                    endCap: Cap.roundCap,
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
                    infoWindow: const InfoWindow(title: 'Delivery partner'),
                    icon: BitmapDescriptor.defaultMarkerWithHue(
                      BitmapDescriptor.hueGreen,
                    ),
                  ),
                  // Delivery location pin sits on the real map point.
                  Marker(
                    markerId: const MarkerId('dest'),
                    position: dest,
                    infoWindow: const InfoWindow(title: 'Delivery location'),
                    icon: BitmapDescriptor.defaultMarkerWithHue(
                      BitmapDescriptor.hueRed,
                    ),
                  ),
                },
              ),

              // Bottom sheet
              Align(
                alignment: Alignment.bottomCenter,
                child: _buildSheet(bottomPad),
              ),
            ],
          ),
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
                else
                  _buildStepper(),
                // Delivery partner assignment status: always visible.
                if (!_cancelled) ...[
                  const SizedBox(height: 16),
                  _buildDriver(),
                ],
                AnimatedSize(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeInOut,
                  alignment: Alignment.topCenter,
                  child: _expanded
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: _buildMoreDetails(),
                        )
                      : const SizedBox(width: double.infinity),
                ),
                const SizedBox(height: 8),
                _buildViewToggle(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// "View more" / "View less" under the steps.
  Widget _buildViewToggle() {
    return Center(
      child: TextButton.icon(
        onPressed: () => setState(() => _expanded = !_expanded),
        style: TextButton.styleFrom(
          foregroundColor: _green,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: _mint),
          ),
        ),
        iconAlignment: IconAlignment.end,
        icon: Icon(
          _expanded
              ? Icons.keyboard_arrow_up_rounded
              : Icons.keyboard_arrow_down_rounded,
          size: 20,
        ),
        label: Text(
          _expanded ? 'View less' : 'View more',
          style: GoogleFonts.poppins(
            fontSize: 13.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  /// Products, tip and cancel: shown after "View more".
  List<Widget> _buildMoreDetails() {
    return [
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
      if (!_cancelled && _orderId.isNotEmpty) ...[
        const SizedBox(height: 14),
        DriverTipBanner(
          onPay: () => showDriverTipSheet(
            context,
            send: (amount) =>
                ref.read(ordersRepositoryProvider).tip(_orderId, amount),
          ),
        ),
      ],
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
    ];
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
    final code =
        '${_trackRaw['delivery_code'] ?? _trackRaw['delivery_otp'] ?? _trackRaw['otp'] ?? ''}'
            .trim();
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
              if (code.isNotEmpty && !_cancelled && _step < 3) ...[
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD1E0CF),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    'Delivery code: $code',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF0E5A03),
                    ),
                  ),
                ),
                Text(
                  'Share this code with the driver at delivery',
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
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
            if (!_cancelled && _step < 3)
              Text(
                eta.isEmpty || eta == 'null'
                    ? 'ETA pending'
                    : 'Arriving in $eta min',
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
    // Material icons: the old Figma exports were wrong (Pickup was a chat
    // bubble, Delivered was blank).
    final steps = [
      (null, Icons.check_rounded, 'Accepted'),
      (null, Icons.inventory_2_outlined, 'Packed'),
      (null, Icons.delivery_dining_rounded, 'On the way'),
      (null, Icons.home_rounded, 'Delivered'),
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
              child: Icon(
                s.$2,
                size: 21,
                color: done ? Colors.white : Colors.black54,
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
    final d = _trackRaw['driver'];
    final avatar = d is Map ? '${d['avatar_url'] ?? ''}' : '';
    return Row(
      children: [
        ClipOval(
          child: Container(
            width: 48,
            height: 48,
            color: _mint,
            child: driver != null && avatar.startsWith('http')
                ? Image.network(
                    avatar,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        const Icon(Icons.person, color: _green),
                  )
                : const Icon(Icons.person, color: _green),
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
        // Always visible; before a partner is assigned they explain why.
        GestureDetector(
          onTap: () => _contactDriver('tel'),
          child: _actionCircle(
            icon: Icons.call_rounded,
            enabled: driver != null && driver.phone.isNotEmpty,
          ),
        ),
        const SizedBox(width: 10),
        GestureDetector(
          // In-app chat: GET/POST /api/orders/{id}/driver-chat.
          onTap: () {
            if (driver == null) {
              showAppToast(
                context,
                'You can chat once a delivery partner is assigned',
              );
              return;
            }
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => DriverChatScreen(
                  orderId: _orderId,
                  driverName: driver.name,
                ),
              ),
            );
          },
          child: _actionCircle(
            icon: Icons.chat_bubble_rounded,
            enabled: driver != null,
          ),
        ),
      ],
    );
  }

  Widget _actionCircle({required IconData icon, required bool enabled}) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: enabled ? _mint : const Color(0xFFEDEDED),
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Icon(icon, size: 19, color: enabled ? _green : Colors.black38),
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
