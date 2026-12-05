import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/providers/kitchen_providers.dart';
import '../../../core/providers/location_user_providers.dart';
import '../../../core/routes/app_router.dart';
import '../../../core/utils/road_route.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/app_toast.dart';
import '../../../core/widgets/tip_sheet.dart';
import '../driver_chat_screen.dart';
import '../../../core/models/orders/track_coords.dart';

/// Figma Kitchen "Tracking Order" — light Google map with black route,
/// rounded white sheet: status, stepper, partner, products, tip banner.
class KistcherOrderTrackingScreen extends ConsumerWidget {
  const KistcherOrderTrackingScreen({super.key, this.orderId = ''});

  final String orderId;

  static const _ink = Color(0xFF181724);
  static const _accent = Color(0xFFF2D262);
  static const _pending = Color(0xFFDADADA);
  static const _cream = Color(0xFFFDF6DF);
  static const _productFill = Color(0xFFFDFBF1);

  /// Figma map: pale grey ground, white roads, soft green parks.
  static const _mapStyle = '''
[
  {"elementType":"geometry","stylers":[{"color":"#F2F2F2"}]},
  {"elementType":"labels.text.fill","stylers":[{"color":"#7A7A7A"}]},
  {"elementType":"labels.text.stroke","stylers":[{"color":"#FFFFFF"}]},
  {"featureType":"poi","elementType":"geometry","stylers":[{"color":"#ECECEC"}]},
  {"featureType":"poi.park","elementType":"geometry","stylers":[{"color":"#D7EBD0"}]},
  {"featureType":"road","elementType":"geometry","stylers":[{"color":"#FFFFFF"}]},
  {"featureType":"road","elementType":"geometry.stroke","stylers":[{"color":"#E2E2E2"}]},
  {"featureType":"road.arterial","elementType":"geometry","stylers":[{"color":"#E4E4E4"}]},
  {"featureType":"transit","stylers":[{"visibility":"off"}]},
  {"featureType":"water","elementType":"geometry","stylers":[{"color":"#A9D3F5"}]}
]
''';

  // Zig-zag route matching the Figma path shape.
  static const _route = [
    LatLng(10.5285, 76.2098),
    LatLng(10.5291, 76.2122),
    LatLng(10.5283, 76.2136),
    LatLng(10.5277, 76.2147),
    LatLng(10.5280, 76.2170),
    LatLng(10.5298, 76.2171),
    LatLng(10.5298, 76.2181),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Kitchen order only (GET /api/kitchen/orders/{id}/track); shop orders
    // are tracked on their own screen.
    final track = orderId.isEmpty
        ? null
        : ref.watch(kitchenTrackProvider(orderId)).valueOrNull;
    final rawStatus = track?.status ?? '';
    final cancelled = rawStatus.toLowerCase().contains('cancel');
    final status = orderId.isEmpty
        ? 'No active kitchen order'
        : (rawStatus.isEmpty ? 'Loading…' : rawStatus.replaceAll('_', ' '));
    final code = track?.orderNumber ?? '';
    final eta = !cancelled && (track?.etaMins.isNotEmpty ?? false)
        ? '${track!.etaMins} mins'
        : '';
    final activeStep = _stepFor(rawStatus);
    final coords = track != null && track.coords.hasRoute ? track.coords : null;
    final live = coords != null && coords.hasRoute;
    // Road route from Google (Routes API); straight line until it loads.
    final road = live
        ? ref
              .watch(roadRouteProvider(RouteKey(coords.rider!, coords.dest!)))
              .valueOrNull
        : null;
    final route = live
        ? routePoints(road, coords.rider!, coords.dest!)
        : _route;
    final camera = live ? coords.center! : const LatLng(10.5288, 76.2140);
    final media = MediaQuery.of(context);
    // Sheet starts where the Figma map ends (302 of a 932 frame).
    final sheetTop = (media.padding.top + 255).clamp(0.0, media.size.height);
    final initial = 1 - sheetTop / media.size.height;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: const Color(0xFFF2F2F2),
        body: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: sheetTop + 40,
              child: GoogleMap(
                // Rebuilt when the road route arrives so it is framed again.
                key: ValueKey('$camera-${route.length}'),
                initialCameraPosition: CameraPosition(
                  target: camera,
                  zoom: 15.6,
                ),
                onMapCreated: (c) {
                  if (!live || route.length < 2) return;
                  var so = route.first.latitude, no = so;
                  var we = route.first.longitude, ea = we;
                  for (final p in route) {
                    if (p.latitude < so) so = p.latitude;
                    if (p.latitude > no) no = p.latitude;
                    if (p.longitude < we) we = p.longitude;
                    if (p.longitude > ea) ea = p.longitude;
                  }
                  Future.delayed(const Duration(milliseconds: 300), () {
                    c.animateCamera(
                      CameraUpdate.newLatLngBounds(
                        LatLngBounds(
                          southwest: LatLng(so, we),
                          northeast: LatLng(no, ea),
                        ),
                        50,
                      ),
                    );
                  });
                },
                style: _mapStyle,
                padding: EdgeInsets.only(top: media.padding.top + 60),
                zoomControlsEnabled: false,
                myLocationButtonEnabled: false,
                compassEnabled: false,
                mapToolbarEnabled: false,
                polylines: {
                  Polyline(
                    polylineId: const PolylineId('route'),
                    color: Colors.black,
                    width: 5,
                    jointType: JointType.round,
                    points: route,
                  ),
                },
                circles: {
                  Circle(
                    circleId: const CircleId('dest'),
                    center: route.last,
                    radius: 14,
                    fillColor: Colors.white,
                    strokeColor: const Color(0xFFF3C046),
                    strokeWidth: 4,
                  ),
                },
                markers: {
                  Marker(
                    markerId: const MarkerId('rider'),
                    position: route.first,
                    icon: BitmapDescriptor.defaultMarkerWithHue(44),
                  ),
                },
              ),
            ),

            // Header over the map
            Positioned(
              top: media.padding.top + 35,
              left: 28,
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      if (context.canPop()) {
                        context.pop();
                      } else {
                        context.go(AppRouter.kistcherHome);
                      }
                    },
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.12),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.arrow_back,
                        size: 20,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  const SizedBox(width: 60),
                  Text(
                    'Tracking Order',
                    style: GoogleFonts.poppins(
                      fontSize: 17,
                      fontWeight: FontWeight.w500,
                      color: _ink,
                    ),
                  ),
                ],
              ),
            ),

            DraggableScrollableSheet(
              initialChildSize: initial,
              minChildSize: initial,
              maxChildSize: 0.92,
              builder: (context, controller) => Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(35),
                  ),
                  border: Border.all(color: const Color(0xFFCFCFCF)),
                ),
                child: ListView(
                  controller: controller,
                  physics: const ClampingScrollPhysics(),
                  padding: EdgeInsets.fromLTRB(
                    30,
                    26,
                    28,
                    30 + media.padding.bottom,
                  ),
                  children: [
                    _buildStatus(status, eta, code),
                    const SizedBox(height: 28),
                    if (cancelled)
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFDECEA),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text(
                          'This order was cancelled. Any online payment is refunded to your original payment method.',
                          style: GoogleFonts.poppins(
                            fontSize: 12.5,
                            color: Colors.red.shade800,
                          ),
                        ),
                      )
                    else if (orderId.isNotEmpty) ...[
                      _buildStepper(activeStep),
                      if ((track?.deliveryCode ?? '').isNotEmpty &&
                          activeStep < 3) ...[
                        const SizedBox(height: 26),
                        _buildDeliveryCode(track!.deliveryCode),
                      ],
                      const SizedBox(height: 40),
                      _buildPartner(
                        context,
                        track?.driverName ?? '',
                        track?.driverPhone ?? '',
                        assignedFlag: track?.driverAssigned ?? false,
                        avatar: track?.driverAvatar ?? '',
                      ),
                    ],
                    const SizedBox(height: 34),
                    Text(
                      'Products in order',
                      style: GoogleFonts.poppins(
                        fontSize: 16.5,
                        fontWeight: FontWeight.w500,
                        color: _ink,
                      ),
                    ),
                    const SizedBox(height: 22),
                    if (track == null || track.items.isEmpty)
                      Text(
                        code.isEmpty
                            ? 'Your dishes will appear here.'
                            : 'Order $code',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: Colors.black54,
                        ),
                      )
                    else
                      for (final line in track.items) ...[
                        _buildProduct((
                          line.imageUrl,
                          line.name,
                          line.size.isEmpty
                              ? 'Qty ${line.qty}'
                              : '${line.size} · Qty ${line.qty}',
                          '₹ ${line.price * (line.qty == 0 ? 1 : line.qty)}',
                        )),
                        const SizedBox(height: 12),
                      ],
                    if (orderId.isNotEmpty && !cancelled && track != null) ...[
                      const SizedBox(height: 24),
                      DriverTipBanner(
                        color: _cream,
                        accent: Colors.black,
                        onPay: () => showDriverTipSheet(
                          context,
                          accent: Colors.black,
                          send: (amount) => ref
                              .read(kitchenRepositoryProvider)
                              .tip(orderId, amount),
                        ),
                      ),
                      // Cancel only before the food is picked up.
                      if (activeStep <= 1)
                        TextButton(
                          onPressed: () => _cancel(context, ref),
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
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _cancel(BuildContext context, WidgetRef ref) async {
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
      await ref.read(kitchenRepositoryProvider).cancelOrder(orderId);
      ref.invalidate(kitchenTrackProvider(orderId));
      if (context.mounted) showAppToast(context, 'Order cancelled');
    } catch (e) {
      if (context.mounted) showAppToast(context, e);
    }
  }

  int _stepFor(String status) {
    final value = status.toLowerCase();
    if (value.contains('deliver')) return 3;
    if (value.contains('pick') ||
        value.contains('way') ||
        value.contains('dispatch')) {
      return 2;
    }
    if (value.contains('pack')) return 1;
    if (value.contains('accept') ||
        value.contains('confirm') ||
        value.contains('place')) {
      return 0;
    }
    return 0;
  }

  Widget _buildStatus(String status, String eta, String code) {
    TextStyle big() => GoogleFonts.poppins(
      fontSize: 17,
      fontWeight: FontWeight.w500,
      color: _ink,
      height: 1.3,
    );
    TextStyle small() => GoogleFonts.poppins(
      fontSize: 12.5,
      fontWeight: FontWeight.w300,
      color: _ink,
      height: 1.3,
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(status, style: big()),
              const SizedBox(height: 7),
              Text(
                eta.isEmpty ? 'Tracking updates after dispatch' : eta,
                style: small(),
              ),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(code.isEmpty ? '—' : code, style: big()),
            const SizedBox(height: 7),
            Text('Your code', style: small()),
          ],
        ),
      ],
    );
  }

  Widget _buildStepper(int activeStep) {
    const steps = [
      (Icons.check_rounded, 0.0, 0.0, 'Accepted'),
      (Icons.soup_kitchen_outlined, 0.0, 0.0, 'Preparing'),
      (Icons.delivery_dining_rounded, 0.0, 0.0, 'On the way'),
      (Icons.home_rounded, 0.0, 0.0, 'Delivered'),
    ];
    const circle = 38.0;

    return SizedBox(
      height: 58,
      child: LayoutBuilder(
        builder: (context, c) {
          // Figma step centres within the 372px content width.
          final w = c.maxWidth;
          final centers = [16.0, 0.34 * w, 0.65 * w, w - 17];
          return Stack(
            clipBehavior: Clip.none,
            children: [
              for (var i = 0; i < steps.length - 1; i++)
                Positioned(
                  left: centers[i],
                  width: centers[i + 1] - centers[i],
                  top: circle / 2 - 1,
                  height: 2,
                  child: ColoredBox(color: i < activeStep ? _accent : _pending),
                ),
              for (var i = 0; i < steps.length; i++) ...[
                Positioned(
                  left: centers[i] - circle / 2,
                  top: 0,
                  child: Container(
                    width: circle,
                    height: circle,
                    decoration: BoxDecoration(
                      color: i <= activeStep ? _accent : _pending,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      steps[i].$1,
                      size: 20,
                      color: i <= activeStep ? Colors.black : Colors.black45,
                    ),
                  ),
                ),
                Positioned(
                  left: centers[i] - 40,
                  width: 80,
                  top: circle + 4,
                  child: Text(
                    steps[i].$4,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w400,
                      color: _ink,
                    ),
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }

  /// Handover OTP card (`delivery_code` from the track API).
  Widget _buildDeliveryCode(String code) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: BoxDecoration(
        color: _cream,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _accent),
      ),
      child: Row(
        children: [
          const Icon(Icons.lock_outline_rounded, color: _ink),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Delivery code',
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: _ink,
                  ),
                ),
                Text(
                  'Share with the delivery partner at handover',
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),
          Text(
            code,
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              letterSpacing: 4,
              color: _ink,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPartner(
    BuildContext context,
    String driverName,
    String driverPhone, {
    bool assignedFlag = false,
    String avatar = '',
  }) {
    Future<void> open(String scheme) async {
      if (driverPhone.isEmpty) {
        showAppToast(context, 'The delivery partner has not been assigned yet');
        return;
      }
      final ok = await launchUrl(Uri(scheme: scheme, path: driverPhone));
      if (!ok && context.mounted) {
        showAppToast(
          context,
          'Could not open ${scheme == 'tel' ? 'the dialer' : 'messages'}',
        );
      }
    }

    final assigned =
        assignedFlag || driverName.isNotEmpty || driverPhone.isNotEmpty;
    Widget action(IconData icon, bool enabled, VoidCallback onTap) =>
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: 43,
            height: 43,
            decoration: BoxDecoration(
              color: enabled ? _cream : const Color(0xFFEDEDED),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Icon(
              icon,
              size: 20,
              color: enabled ? Colors.black : Colors.black38,
            ),
          ),
        );

    return Row(
      children: [
        // Driver photo from the API (`driver.avatar_url`), else an icon.
        ClipOval(
          child: avatar.startsWith('http')
              ? Image.network(
                  avatar,
                  width: 46,
                  height: 46,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const CircleAvatar(
                    radius: 23,
                    backgroundColor: _cream,
                    child: Icon(Icons.person, color: Colors.black),
                  ),
                )
              : const CircleAvatar(
                  radius: 23,
                  backgroundColor: _cream,
                  child: Icon(Icons.person, color: Colors.black),
                ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                assigned
                    ? (driverName.isEmpty ? 'Delivery partner' : driverName)
                    : 'Delivery partner not assigned yet',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: _ink,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                'Delivery Partner',
                style: GoogleFonts.poppins(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w300,
                  color: _ink,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
        // Always visible; before assignment a tap explains why.
        action(Icons.call_rounded, driverPhone.isNotEmpty, () => open('tel')),
        const SizedBox(width: 12),
        action(
          Icons.chat_bubble_rounded,
          assigned,
          // In-app chat: GET/POST /api/kitchen/orders/{id}/driver-chat.
          () {
            if (!assigned) {
              showAppToast(
                context,
                'You can chat once a delivery partner is assigned',
              );
              return;
            }
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => DriverChatScreen(
                  orderId: orderId,
                  kitchen: true,
                  driverName: driverName,
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildProduct((String, String, String, String) p) {
    return Container(
      height: 96,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: _productFill,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: p.$1.isEmpty
                ? const SizedBox(width: 92, height: 84)
                : AppImage(
                    path: p.$1,
                    width: 92,
                    height: 84,
                    fit: BoxFit.cover,
                  ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  p.$2,
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    color: _ink,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  p.$3,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w300,
                    color: _ink,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  p.$4,
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: _ink,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Shop order coordinates when the screen shows a shop order instead.
TrackCoords? shopTrackCoords(WidgetRef ref, String? orderId) {
  if (orderId == null || orderId.isEmpty) return null;
  return ref.watch(orderTrackCoordsProvider(orderId)).valueOrNull;
}
