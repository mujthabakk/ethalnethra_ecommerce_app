import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;

/// Google web-service key (Places API (New) + Routes API enabled). The same
/// key the location picker uses. The manifest key is for the map SDK only.
const kGoogleWebServicesKey = 'AIzaSyDeZfR1JbD48ALnFRTPu29OWK8hQVXgfxQ';

/// Start/end of a route. Rounded to ~100 m so a rider moving a few metres
/// reuses the cached route instead of calling Google on every GPS ping.
@immutable
class RouteKey {
  RouteKey(LatLng from, LatLng to)
    : fromLat = _r(from.latitude),
      fromLng = _r(from.longitude),
      toLat = _r(to.latitude),
      toLng = _r(to.longitude);

  final double fromLat, fromLng, toLat, toLng;

  static double _r(double v) => (v * 1000).roundToDouble() / 1000;

  @override
  bool operator ==(Object other) =>
      other is RouteKey &&
      other.fromLat == fromLat &&
      other.fromLng == fromLng &&
      other.toLat == toLat &&
      other.toLng == toLng;

  @override
  int get hashCode => Object.hash(fromLat, fromLng, toLat, toLng);
}

/// Road-following points between two places (Google Routes API, two-wheeler
/// route). Empty when Google gives no route; callers then draw a straight
/// line.
final roadRouteProvider = FutureProvider.family<List<LatLng>, RouteKey>((
  ref,
  key,
) async {
  ref.keepAlive();
  return fetchRoadRoute(
    LatLng(key.fromLat, key.fromLng),
    LatLng(key.toLat, key.toLng),
  );
});

Future<List<LatLng>> fetchRoadRoute(LatLng from, LatLng to) async {
  Map<String, dynamic> point(LatLng p) => {
    'location': {
      'latLng': {'latitude': p.latitude, 'longitude': p.longitude},
    },
  };
  try {
    final res = await http
        .post(
          Uri.parse(
            'https://routes.googleapis.com/directions/v2:computeRoutes',
          ),
          headers: {
            'Content-Type': 'application/json',
            'X-Goog-Api-Key': kGoogleWebServicesKey,
            'X-Goog-FieldMask': 'routes.polyline.encodedPolyline',
          },
          body: jsonEncode({
            'origin': point(from),
            'destination': point(to),
            'travelMode': 'TWO_WHEELER',
          }),
        )
        .timeout(const Duration(seconds: 12));
    if (res.statusCode != 200) {
      debugPrint('Routes API ${res.statusCode}: ${res.body}');
      return const [];
    }
    final data = jsonDecode(res.body);
    final routes = data is Map ? data['routes'] : null;
    if (routes is! List || routes.isEmpty) return const [];
    final encoded = routes.first['polyline']?['encodedPolyline'];
    if (encoded is! String || encoded.isEmpty) return const [];
    return decodePolyline(encoded);
  } catch (e) {
    debugPrint('Routes API failed: $e');
    return const [];
  }
}

/// Google encoded polyline → points.
List<LatLng> decodePolyline(String encoded) {
  final points = <LatLng>[];
  var index = 0, lat = 0, lng = 0;
  while (index < encoded.length) {
    for (var i = 0; i < 2; i++) {
      var shift = 0, result = 0, b = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20 && index < encoded.length);
      final delta = (result & 1) != 0 ? ~(result >> 1) : (result >> 1);
      if (i == 0) {
        lat += delta;
      } else {
        lng += delta;
      }
    }
    points.add(LatLng(lat / 1e5, lng / 1e5));
  }
  return points;
}

/// Points to draw from [from] to [to]: the road route when it has loaded,
/// joined to the exact rider/destination points, else a straight line.
List<LatLng> routePoints(List<LatLng>? road, LatLng from, LatLng to) {
  if (road == null || road.length < 2) return [from, to];
  return [from, ...road, to];
}
