import 'package:dio/dio.dart';

import '../api/api_endpoints.dart';
import '../api/api_exception.dart';
import '../models/orders/orders_models.dart' show BillCharge;
import '../models/orders/track_coords.dart';
import '../models/safe_json_parse.dart'
    show billDiscountFromJson, billExtraChargesFromJson;

class ServiceTile {
  const ServiceTile({
    required this.code,
    required this.title,
    required this.imageUrl,
    required this.status,
  });

  final String code;
  final String title;
  final String imageUrl;
  final String status;
}

class KitchenCategory {
  const KitchenCategory({
    required this.id,
    required this.name,
    required this.icon,
  });

  final String id;
  final String name;
  final String icon;
}

class KitchenRestaurant {
  const KitchenRestaurant({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.rating,
    required this.etaMins,
    required this.deliveryFee,
    required this.imageUrl,
    this.cuisines = const [],
    this.isVeg = false,
    this.heroImageUrl = '',
    this.logoUrl = '',
    this.priceRange = '',
    this.isFavorite = false,
  });

  /// Saved by the logged-in user (`is_favorite`).
  final bool isFavorite;

  final String id;
  final String name;
  final String subtitle;
  final String rating;
  final String etaMins;
  final String deliveryFee;
  final String imageUrl;
  final List<String> cuisines;
  final bool isVeg;

  /// `hero_image_url` / `logo_url` from GET /api/kitchen/restaurants/{id}.
  final String heroImageUrl;
  final String logoUrl;

  /// e.g. "250-500" (list and search responses).
  final String priceRange;
}

class KitchenDeal {
  const KitchenDeal({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.oldPrice,
    required this.discount,
    required this.imageUrl,
    this.isVeg,
    this.menuItemId = '',
    this.restaurantId = '',
    this.endsAt,
  });

  /// When the offer ends (`ends_at` / `expires_at`), if the API sends it.
  final DateTime? endsAt;

  /// Dish and restaurant the deal belongs to (hot_deals on /kitchen/home).
  final String menuItemId;
  final String restaurantId;

  final String id;
  final String title;
  final String subtitle;
  final int price;
  final int oldPrice;
  final int discount;
  final String imageUrl;

  /// `is_veg` when the API sends it; `null` = unknown.
  final bool? isVeg;
}

class KitchenMenuItem {
  const KitchenMenuItem({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    this.restaurantId = '',
    this.restaurantName = '',
    this.isVeg = false,
    this.rating = '',
    this.description = '',
    this.sizes = const [],
    this.sizePrices = const {},
    this.etaMins = '',
    this.deliveryFee = '',
  });

  /// From GET /api/kitchen/menu-items/{id}.
  final String etaMins;
  final String deliveryFee;

  final String id;
  final String name;
  final int price;
  final String imageUrl;

  /// Size options from GET /api/kitchen/menu-items/{id}; empty = no sizes.
  final List<String> sizes;

  /// Price per size (`sizes: [{name, price}]`); 0 = use [price].
  final Map<String, int> sizePrices;
  final String restaurantId;
  final String restaurantName;
  final bool isVeg;
  final String rating;
  final String description;
}

class KitchenOffer {
  const KitchenOffer({
    required this.title,
    required this.detail,
    this.code = '',
  });

  final String title;
  final String detail;

  /// Promo code to apply in the cart (e.g. BIRYANI50).
  final String code;
}

class KitchenMenuSection {
  const KitchenMenuSection({required this.name, required this.items});

  final String name;
  final List<KitchenMenuItem> items;
}

class KitchenCartLine {
  const KitchenCartLine({
    required this.id,
    required this.menuItemId,
    required this.name,
    required this.price,
    required this.qty,
    required this.imageUrl,
    this.size = '',
    this.restaurantName = '',
  });

  final String id;
  final String menuItemId;
  final String name;
  final int price;
  final int qty;
  final String imageUrl;
  final String size;
  final String restaurantName;
}

class KitchenCart {
  const KitchenCart({
    this.restaurantId = '',
    this.restaurantName = '',
    this.items = const [],
    this.subtotal = 0,
    this.deliveryCharge = 0,
    this.discount = 0,
    this.total = 0,
    this.extraCharges = const [],
  });

  final String restaurantId;
  final String restaurantName;
  final List<KitchenCartLine> items;
  final int subtotal;
  final int deliveryCharge;
  final int discount;
  final int total;

  /// Packaging fee, taxes, platform fee… from the v3 pricing breakdown.
  final List<BillCharge> extraCharges;
}

class KitchenHomeData {
  const KitchenHomeData({
    this.categories = const [],
    this.restaurants = const [],
    this.deals = const [],
    this.banners = const [],
    this.vegOnlyDefault = false,
  });

  final List<KitchenCategory> categories;
  final List<KitchenRestaurant> restaurants;
  final List<KitchenDeal> deals;
  final List<String> banners;

  /// `veg_only_default` from GET /api/kitchen/home.
  final bool vegOnlyDefault;
}

class KitchenTrack {
  const KitchenTrack({
    this.orderNumber = '',
    this.status = '',
    this.activeStep = 0,
    this.etaMins = '',
    this.driverName = '',
    this.driverPhone = '',
    this.coords = const TrackCoords(),
    this.items = const [],
    this.total = 0,
    this.deliveryCode = '',
    this.driverAssigned = false,
    this.driverAvatar = '',
  });

  /// 4-digit handover OTP (`delivery_code`); empty when cancelled.
  final String deliveryCode;

  /// `driver.is_assigned` — enables Call / Chat.
  final bool driverAssigned;
  final String driverAvatar;

  /// Dishes in the order, when the track API sends them (`items`).
  final List<KitchenCartLine> items;
  final int total;

  /// Rider / drop coordinates for the map.
  final TrackCoords coords;

  final String orderNumber;
  final String status;
  final int activeStep;
  final String etaMins;
  final String driverName;
  final String driverPhone;
}

/// Every kitchen, services, and shop-deal call from the mobile API PDF.
/// One row of `GET /api/kitchen/orders`.
class KitchenOrderSummary {
  const KitchenOrderSummary({
    required this.id,
    this.orderNumber = '',
    this.status = '',
    this.restaurantName = '',
    this.total = 0,
    this.createdAt = '',
    this.dishes = const [],
  });

  final String id;
  final String orderNumber;
  final String status;
  final String restaurantName;
  final int total;
  final String createdAt;
  final List<String> dishes;
}

class KitchenRepository {
  KitchenRepository(this._dio);

  final Dio _dio;

  Future<List<ServiceTile>> fetchServices() async {
    final data = await _get(ApiEndpoints.services);
    return _maps(data)
        .map((item) {
          return ServiceTile(
            code: _s(item['service_code'] ?? item['id']),
            title: _s(item['title'] ?? item['name']),
            imageUrl: _s(item['image_url'] ?? item['image']),
            status: _s(item['status']),
          );
        })
        .where((item) => item.title.isNotEmpty)
        .toList();
  }

  Future<KitchenHomeData> fetchHome() async {
    final data = await _get(ApiEndpoints.kitchenHome);
    if (data is! Map) {
      return const KitchenHomeData();
    }
    final map = Map<String, dynamic>.from(data);
    return KitchenHomeData(
      categories: _categories(map['categories']),
      restaurants: _restaurants(map['restaurants'] ?? map['top_restaurants']),
      deals: _deals(map['hot_deals'] ?? map['deals']),
      vegOnlyDefault: map['veg_only_default'] == true,
      banners: _maps(map['banners'])
          .map((item) => _s(item['image_url'] ?? item['title']))
          .where((item) => item.isNotEmpty)
          .toList(),
    );
  }

  Future<List<KitchenCategory>> fetchCategories() async {
    final data = await _get(ApiEndpoints.kitchenCategories);
    if (data is Map && data['categories'] != null) {
      return _categories(data['categories']);
    }
    return _categories(data);
  }

  Future<List<KitchenDeal>> fetchHotDeals() async {
    final data = await _get(ApiEndpoints.kitchenHotDeals);
    if (data is Map) {
      return _deals(data['deals'] ?? data['data'] ?? data['items']);
    }
    return _deals(data);
  }

  Future<List<KitchenRestaurant>> fetchRestaurants({
    String category = '',
  }) async {
    final data = await _get(
      ApiEndpoints.kitchenRestaurants,
      query: {
        if (category.isNotEmpty) 'category': category,
        'page': 1,
        'limit': 50,
      },
    );
    if (data is Map) {
      return _restaurants(data['restaurants'] ?? data['data']);
    }
    return _restaurants(data);
  }

  Future<List<KitchenRestaurant>> search(
    String query, {
    List<String> filters = const [],
  }) async {
    final data = await _get(
      ApiEndpoints.kitchenSearch,
      query: {'q': query, if (filters.isNotEmpty) 'filters': filters.join(',')},
    );
    if (data is Map) {
      final restaurants = _restaurants(
        data['restaurants'] ?? data['results'] ?? data['data'],
      );
      if (restaurants.isNotEmpty) return restaurants;
    }
    return _restaurants(data);
  }

  /// Search chips from GET /api/kitchen/filters (`chips: [...]`).
  Future<List<String>> fetchFilterChips() async {
    final data = await fetchFilters();
    final chips = data['chips'];
    return chips is List
        ? chips.map((e) => e.toString()).where((e) => e.isNotEmpty).toList()
        : const [];
  }

  Future<Map<String, dynamic>> fetchFilters() async {
    final data = await _get(ApiEndpoints.kitchenFilters);
    if (data is Map<String, dynamic>) return data;
    if (data is Map) return Map<String, dynamic>.from(data);
    return const {};
  }

  Future<KitchenRestaurant?> fetchRestaurant(String id) async {
    final data = await _get(ApiEndpoints.kitchenRestaurant(id));
    if (data is! Map) return null;
    final map = Map<String, dynamic>.from(data);
    if (map['name'] == null && map['restaurant'] is Map) {
      return _restaurant(Map<String, dynamic>.from(map['restaurant'] as Map));
    }
    if (map['status'] == true && map['name'] == null) return null;
    return _restaurant(map);
  }

  Future<List<KitchenOffer>> fetchOffers(String restaurantId) async {
    final data = await _get(ApiEndpoints.kitchenRestaurantOffers(restaurantId));
    final raw = data is Map
        ? (data['offers'] ?? data['coupons'] ?? data['data'])
        : data;
    return _maps(raw)
        .map((item) {
          return KitchenOffer(
            title: _s(item['title'] ?? item['code'] ?? item['discount']),
            detail: _s(
              item['description'] ?? item['detail'] ?? item['min_order'],
            ),
            code: _s(item['code'] ?? item['promo_code']),
          );
        })
        .where((item) => item.title.isNotEmpty)
        .toList();
  }

  Future<List<KitchenMenuSection>> fetchMenu(String restaurantId) async {
    final data = await _get(ApiEndpoints.kitchenRestaurantMenu(restaurantId));
    // Live format: {categories: ["Popular", ...], items: [{..., category}]}.
    // Group the flat dish list by its `category`, in the API's order.
    if (data is Map && data['items'] is List) {
      final items = _maps(data['items']);
      final order = <String>[
        for (final c
            in (data['categories'] is List
                ? data['categories'] as List
                : const []))
          if (c is String && c.trim().isNotEmpty) c.trim(),
      ];
      final grouped = <String, List<KitchenMenuItem>>{};
      for (final raw in items) {
        final dish = _menuItem(raw);
        if (dish.name.isEmpty) continue;
        final cat = _s(raw['category']).isEmpty ? 'Menu' : _s(raw['category']);
        grouped.putIfAbsent(cat, () => []).add(dish);
      }
      final names = [
        ...order.where(grouped.containsKey),
        ...grouped.keys.where((k) => !order.contains(k)),
      ];
      return [
        for (final name in names)
          KitchenMenuSection(name: name, items: grouped[name]!),
      ];
    }
    final raw = data is Map
        ? (data['categories'] ?? data['menu'] ?? data['data'])
        : data;
    if (raw is! List) return const [];
    final sections = <KitchenMenuSection>[];
    for (final item in raw) {
      if (item is! Map) continue;
      final map = Map<String, dynamic>.from(item);
      final name = _s(map['category_name'] ?? map['name']);
      final items = _menuItems(map['items'] ?? map['dishes']);
      if (name.isEmpty && items.isEmpty) continue;
      sections.add(KitchenMenuSection(name: name, items: items));
    }
    return sections;
  }

  Future<KitchenMenuItem?> fetchMenuItem(String id) async {
    final data = await _get(ApiEndpoints.kitchenMenuItem(id));
    if (data is! Map) return null;
    final map = Map<String, dynamic>.from(data);
    if (map['name'] == null) return null;
    return _menuItem(map);
  }

  Future<List<KitchenMenuItem>> fetchOftenOrdered(String id) async {
    final data = await _get(ApiEndpoints.kitchenOftenOrdered(id));
    if (data is Map) {
      return _menuItems(data['items'] ?? data['products'] ?? data['data']);
    }
    return _menuItems(data);
  }

  Future<KitchenCart> fetchCart() async {
    final data = await _get(ApiEndpoints.kitchenCart);
    return _cart(data);
  }

  Future<void> addToCart({
    required String restaurantId,
    required String menuItemId,
    int quantity = 1,
    String size = 'Regular',
  }) async {
    await _send(
      () => _dio.post(
        ApiEndpoints.kitchenCartAdd,
        data: {
          'restaurant_id': int.tryParse(restaurantId) ?? restaurantId,
          'menu_item_id': int.tryParse(menuItemId) ?? menuItemId,
          'quantity': quantity,
          if (size.isNotEmpty) 'size': size,
          'customizations': const [],
        },
      ),
    );
  }

  Future<void> updateCartItem(String lineId, {required int quantity}) async {
    await _send(
      () => _dio.put(
        ApiEndpoints.kitchenCartUpdate(lineId),
        data: {'quantity': quantity},
      ),
    );
  }

  Future<void> removeCartItem(String lineId) async {
    await _send(() => _dio.delete(ApiEndpoints.kitchenCartRemove(lineId)));
  }

  Future<void> applyPromo(String code) async {
    await _send(
      () => _dio.post(ApiEndpoints.kitchenPromo, data: {'code': code}),
    );
  }

  Future<Map<String, dynamic>> checkout({required int addressId}) async {
    final response = await _send(
      () => _dio.post(
        ApiEndpoints.kitchenCheckout,
        data: {'address_id': addressId},
      ),
    );
    final data = response.data;
    if (data is Map<String, dynamic>) return data;
    if (data is Map) return Map<String, dynamic>.from(data);
    return const {};
  }

  /// Razorpay order for a kitchen order: POST /api/kitchen/orders/create-payment.
  /// Returns the raw body (`payment_link`, `razorpay_order_id`, `amount`...).
  Future<Map<String, dynamic>> createPayment({
    required int addressId,
    required String paymentMethod,
    String? promoCode,
  }) async {
    final response = await _send(
      () => _dio.post(
        ApiEndpoints.kitchenCreatePayment,
        data: {
          'address_id': addressId,
          'payment_method': paymentMethod,
          if (promoCode != null && promoCode.isNotEmpty)
            'promo_code': promoCode,
        },
      ),
    );
    final data = response.data;
    if (data is Map<String, dynamic>) return data;
    if (data is Map) return Map<String, dynamic>.from(data);
    return const {};
  }

  Future<Map<String, dynamic>> placeOrder({
    required int addressId,
    required String paymentMethod,
    String? promoCode,
    Map<String, String> razorpay = const {},
  }) async {
    final response = await _send(
      () => _dio.post(
        ApiEndpoints.kitchenPlaceOrder,
        data: {
          'address_id': addressId,
          'payment_method': paymentMethod,
          if (promoCode != null && promoCode.isNotEmpty)
            'promo_code': promoCode,
          // razorpay_payment_id / razorpay_order_id / razorpay_signature
          ...razorpay,
        },
      ),
    );
    final data = response.data;
    if (data is Map<String, dynamic>) return data;
    if (data is Map) return Map<String, dynamic>.from(data);
    return const {};
  }

  /// POST /api/kitchen/orders/{id}/cancel.
  Future<void> cancelOrder(
    String orderId, {
    String reason = 'Cancelled by customer',
  }) async {
    await _send(
      () => _dio.post(
        ApiEndpoints.kitchenOrderCancel(orderId),
        data: {'reason': reason},
      ),
    );
  }

  /// POST /api/kitchen/orders/{id}/tip {amount}; raw body (may hold a
  /// Razorpay `payment_link`).
  Future<Map<String, dynamic>> tip(String orderId, num amount) async {
    final response = await _send(
      () => _dio.post(
        ApiEndpoints.kitchenOrderTip(orderId),
        data: {'amount': amount},
      ),
    );
    final data = response.data;
    return data is Map ? Map<String, dynamic>.from(data) : const {};
  }

  /// Kitchen order history (all pages, newest first).
  Future<List<KitchenOrderSummary>> fetchOrders() async {
    final out = <KitchenOrderSummary>[];
    final seen = <String>{};
    for (var page = 1; page <= 20; page++) {
      final data = await _get(
        ApiEndpoints.kitchenOrders,
        query: {'page': page, 'limit': 15},
      );
      if (data is! Map) break;
      final rows = _maps(data['orders'] ?? data['data']);
      for (final o in rows) {
        final id = _s(o['id']);
        if (id.isEmpty || !seen.add(id)) continue;
        out.add(
          KitchenOrderSummary(
            id: id,
            orderNumber: _s(o['order_number']),
            status: _s(o['status']),
            restaurantName: _s(o['restaurant_name']),
            total: _i(o['total']),
            createdAt: _s(o['created_at']),
            dishes: _maps(o['items'])
                .map((e) {
                  final n = _s(e['name']);
                  final q = _i(e['qty'] ?? e['quantity']);
                  return q > 1 ? '$n x$q' : n;
                })
                .where((n) => n.isNotEmpty)
                .toList(),
          ),
        );
      }
      final last = _i(data['last_page']);
      if (rows.isEmpty || last <= page) break;
    }
    return out;
  }

  Future<KitchenTrack> trackOrder(String orderId) async {
    final data = await _get(ApiEndpoints.kitchenOrderTrack(orderId));
    if (data is! Map) return const KitchenTrack();
    final map = Map<String, dynamic>.from(data);
    final driver = map['driver'];
    return KitchenTrack(
      orderNumber: _s(map['order_number']),
      status: _s(map['status']),
      activeStep: int.tryParse(_s(map['active_step'])) ?? 0,
      etaMins: _s(map['eta_mins']),
      driverName: driver is Map ? _s(driver['name']) : '',
      driverAvatar: driver is Map ? _s(driver['avatar_url']) : '',
      driverAssigned: driver is Map
          ? (driver['is_assigned'] is bool
                ? driver['is_assigned'] as bool
                : _s(driver['name']).isNotEmpty ||
                      _s(driver['phone']).isNotEmpty)
          : false,
      deliveryCode: _s(map['delivery_code'] ?? map['delivery_otp']),
      driverPhone: driver is Map
          ? _s(driver['phone'] ?? driver['mobile'])
          : _s(map['driver_phone'] ?? map['rider_phone']),
      coords: TrackCoords.fromJson(map),
      items: _maps(map['items'] ?? map['order_items']).map((item) {
        return KitchenCartLine(
          id: _s(item['id']),
          menuItemId: _s(item['menu_item_id']),
          name: _s(item['name']),
          price: _i(item['price']),
          qty: _i(item['qty'] ?? item['quantity']),
          imageUrl: _s(item['image_url']),
          size: _s(item['size']),
          restaurantName: '',
        );
      }).toList(),
      total: _i(map['total']),
    );
  }

  /// Favourite restaurants of the logged-in user.
  Future<List<KitchenRestaurant>> fetchFavoriteRestaurants() async {
    final data = await _get(ApiEndpoints.kitchenFavoriteRestaurants);
    final raw = data is Map
        ? (data['restaurants'] ?? data['favorites'] ?? data['data'])
        : data;
    // Rows may be the restaurant itself or {restaurant: {...}}.
    return _maps(raw)
        .map(
          (m) => m['restaurant'] is Map
              ? Map<String, dynamic>.from(m['restaurant'] as Map)
              : m,
        )
        .map(_restaurant)
        .where((r) => r.id.isNotEmpty)
        .toList();
  }

  Future<void> addFavoriteRestaurant(String id) async {
    await _send(() => _dio.post(ApiEndpoints.kitchenFavoriteRestaurant(id)));
  }

  Future<void> removeFavoriteRestaurant(String id) async {
    await _send(
      () => _dio.delete(ApiEndpoints.kitchenFavoriteRestaurant(id)),
    );
  }

  Future<List<KitchenMenuItem>> fetchWishlist() async {
    final data = await _get(ApiEndpoints.kitchenWishlist);
    final raw = data is Map
        ? (data['items'] ?? data['data'] ?? data['wishlist'])
        : data;
    // Wishlist rows may have their own `id`; the dish is `menu_item_id`
    // (used by add/remove), so prefer it.
    return _maps(raw)
        .map((row) {
          final map = Map<String, dynamic>.from(row);
          final dish = map['menu_item'];
          if (dish is Map) {
            map.addAll({
              for (final e in dish.entries)
                if (map[e.key] == null) '${e.key}': e.value,
            });
          }
          if (map['menu_item_id'] != null) map['id'] = map['menu_item_id'];
          return _menuItem(map);
        })
        .where((item) => item.name.isNotEmpty)
        .toList();
  }

  Future<void> addWishlist(String menuItemId) async {
    await _send(
      () => _dio.post(
        ApiEndpoints.kitchenWishlistAdd,
        data: {'menu_item_id': int.tryParse(menuItemId) ?? menuItemId},
      ),
    );
  }

  Future<void> removeWishlist(String menuItemId) async {
    await _send(
      () => _dio.delete(ApiEndpoints.kitchenWishlistRemove(menuItemId)),
    );
  }

  Future<dynamic> _get(String path, {Map<String, dynamic>? query}) async {
    try {
      final response = await _dio.get<dynamic>(path, queryParameters: query);
      return response.data;
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return null;
      throw ApiException.fromDio(e);
    }
  }

  Future<Response<dynamic>> _send(
    Future<Response<dynamic>> Function() call,
  ) async {
    try {
      return await call();
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  List<Map<String, dynamic>> _maps(dynamic raw) {
    if (raw is! List) return const [];
    return raw
        .whereType<Map>()
        .map((item) => Map<String, dynamic>.from(item))
        .toList();
  }

  String _s(dynamic value) => value == null ? '' : value.toString();

  int _i(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.round();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  List<KitchenCategory> _categories(dynamic raw) {
    return _maps(raw)
        .map((item) {
          return KitchenCategory(
            id: _s(item['id']),
            name: _s(item['name'] ?? item['title']),
            icon: _s(item['icon'] ?? item['icon_url'] ?? item['image_url']),
          );
        })
        .where((item) => item.name.isNotEmpty)
        .toList();
  }

  List<KitchenRestaurant> _restaurants(dynamic raw) {
    return _maps(
      raw,
    ).map(_restaurant).where((item) => item.name.isNotEmpty).toList();
  }

  KitchenRestaurant _restaurant(Map<String, dynamic> item) {
    final cuisines = item['cuisines'];
    return KitchenRestaurant(
      id: _s(item['id']),
      name: _s(item['name'] ?? item['title']),
      subtitle: _s(item['subtitle'] ?? item['address']),
      rating: _s(item['rating']),
      etaMins: _s(item['eta_mins'] ?? item['mins']),
      deliveryFee: _s(item['delivery_fee']),
      imageUrl: _s(
        item['image_url'] ?? item['image'] ?? item['hero_image_url'],
      ),
      cuisines: cuisines is List
          ? cuisines.map((e) => e.toString()).toList()
          : _s(item['categories'])
                .split('|')
                .map((e) => e.trim())
                .where((e) => e.isNotEmpty)
                .toList(),
      isVeg: item['is_veg'] == true,
      heroImageUrl: _s(item['hero_image_url']),
      logoUrl: _s(item['logo_url']),
      priceRange: _s(item['price_range']),
      isFavorite: item['is_favorite'] == true,
    );
  }

  List<KitchenDeal> _deals(dynamic raw) {
    return _maps(raw)
        .map((item) {
          return KitchenDeal(
            endsAt: DateTime.tryParse(
              _s(
                item['ends_at'] ??
                    item['expires_at'] ??
                    item['valid_till'] ??
                    item['end_time'],
              ),
            )?.toLocal(),
            id: _s(item['id']),
            title: _s(item['title'] ?? item['name']),
            subtitle: _s(item['subtitle'] ?? item['badge']),
            price: _i(item['price']),
            oldPrice: _i(item['old_price'] ?? item['price']),
            discount: _i(
              item['discount_percent'] ??
                  item['discount_percentage'] ??
                  item['discount'],
            ),
            imageUrl: _s(item['image_url'] ?? item['image']),
            isVeg: item['is_veg'] is bool ? item['is_veg'] as bool : null,
            menuItemId: _s(item['menu_item_id']),
            restaurantId: _s(item['restaurant_id']),
          );
        })
        .where((item) => item.title.isNotEmpty)
        .toList();
  }

  List<KitchenMenuItem> _menuItems(dynamic raw) {
    return _maps(
      raw,
    ).map(_menuItem).where((item) => item.name.isNotEmpty).toList();
  }

  KitchenMenuItem _menuItem(Map<String, dynamic> item) {
    return KitchenMenuItem(
      id: _s(item['id'] ?? item['menu_item_id']),
      name: _s(item['name'] ?? item['title']),
      price: _i(item['price']),
      // Detail responses send `images: [...]` instead of `image_url`.
      imageUrl: _s(
        item['image_url'] ??
            item['image'] ??
            (item['images'] is List && (item['images'] as List).isNotEmpty
                ? (item['images'] as List).first
                : null),
      ),
      restaurantId: _s(item['restaurant_id']),
      restaurantName: _s(item['restaurant_name']),
      isVeg: item['is_veg'] == true,
      rating: _s(item['rating']),
      description: _s(item['description']),
      etaMins: _s(item['eta_mins']),
      deliveryFee: _s(item['delivery_fee']),
      sizes: item['sizes'] is List
          ? (item['sizes'] as List)
                .map((e) => e is Map ? _s(e['name'] ?? e['label']) : _s(e))
                .where((e) => e.isNotEmpty)
                .toList()
          : const [],
      sizePrices: {
        if (item['sizes'] is List)
          for (final e in (item['sizes'] as List).whereType<Map>())
            if (_s(e['name'] ?? e['label']).isNotEmpty)
              _s(e['name'] ?? e['label']): _i(e['price']),
      },
    );
  }

  KitchenCart _cart(dynamic data) {
    if (data is! Map) return const KitchenCart();
    final map = Map<String, dynamic>.from(data);
    final restaurant = map['restaurant'];
    final lines = _maps(map['items']).map((item) {
      return KitchenCartLine(
        id: _s(item['id']),
        menuItemId: _s(item['menu_item_id']),
        name: _s(item['name']),
        price: _i(item['price']),
        qty: _i(item['qty'] ?? item['quantity']),
        imageUrl: _s(item['image_url']),
        size: _s(item['size']),
        restaurantName: restaurant is Map ? _s(restaurant['name']) : '',
      );
    }).toList();
    return KitchenCart(
      restaurantId: restaurant is Map ? _s(restaurant['id']) : '',
      restaurantName: restaurant is Map ? _s(restaurant['name']) : '',
      items: lines,
      subtotal: _i(map['subtotal']),
      deliveryCharge: _i(map['delivery_charge'] ?? map['delivery_fee']),
      discount: billDiscountFromJson(map).round(),
      total: _i(map['total']),
      extraCharges: billExtraChargesFromJson(map),
    );
  }
}
