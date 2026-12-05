import 'package:google_maps_flutter/google_maps_flutter.dart';

/// Live map points from `/api/orders/{id}/track` and
/// `/api/kitchen/orders/{id}/track` (rider_lat/lng, dest_lat/lng, eta_mins).
class TrackCoords {
  const TrackCoords({this.rider, this.dest, this.etaMins = 0});

  final LatLng? rider;
  final LatLng? dest;
  final int etaMins;

  bool get hasRoute => rider != null && dest != null;

  /// Midpoint for the camera.
  LatLng? get center => hasRoute
      ? LatLng(
          (rider!.latitude + dest!.latitude) / 2,
          (rider!.longitude + dest!.longitude) / 2,
        )
      : rider ?? dest;

  static double? _d(dynamic v) =>
      v is num ? v.toDouble() : double.tryParse(v?.toString() ?? '');

  static LatLng? _point(dynamic lat, dynamic lng) {
    final a = _d(lat);
    final b = _d(lng);
    if (a == null || b == null || (a == 0 && b == 0)) return null;
    return LatLng(a, b);
  }

  factory TrackCoords.fromJson(Map<String, dynamic> json) {
    final driver = json['driver'] is Map ? json['driver'] as Map : const {};
    final drop = json['drop'] is Map ? json['drop'] as Map : const {};
    final pickup = json['pickup'] is Map ? json['pickup'] as Map : const {};
    LatLng? fromMap(Map m) =>
        _point(m['lat'] ?? m['latitude'], m['lng'] ?? m['longitude']);
    return TrackCoords(
      // Rider position; before pickup the store (pickup) is the start.
      rider:
          _point(json['rider_lat'], json['rider_lng']) ??
          fromMap(driver) ??
          fromMap(pickup),
      dest:
          _point(json['dest_lat'], json['dest_lng']) ??
          fromMap(drop) ??
          _point(json['drop_latitude'], json['drop_longitude']),
      etaMins: (_d(json['eta_mins']) ?? 0).round(),
    );
  }
}
