import 'package:dio/dio.dart';

import '../api/api_endpoints.dart';
import '../models/orders/orders_models.dart';

class OrdersRepository {
  OrdersRepository(this._dio);

  final Dio _dio;

  /// GET /api/orders is paginated: walk every page so delivered and
  /// cancelled (older) orders are listed too, not only the first page.
  Future<OrdersListResponse> fetchOrders() async {
    final response = await _dio.get<Map<String, dynamic>>(ApiEndpoints.orders);
    final data = response.data;
    if (data == null) throw Exception('Empty orders response');
    final first = OrdersListResponse.fromJson(data);
    if (first.lastPage <= 1) return first;
    final all = [...first.orders];
    final seen = {for (final o in all) o.id};
    for (var page = 2; page <= first.lastPage && page <= 20; page++) {
      try {
        final r = await _dio.get<Map<String, dynamic>>(
          ApiEndpoints.orders,
          queryParameters: {'page': page},
        );
        if (r.data == null) break;
        final next = OrdersListResponse.fromJson(r.data!);
        for (final o in next.orders) {
          if (seen.add(o.id)) all.add(o);
        }
      } catch (_) {
        break;
      }
    }
    return first.copyWith(orders: all, currentPage: first.lastPage);
  }

  /// Available Mart promo codes (GET /api/promo-codes).
  Future<List<PromoCode>> fetchPromoCodes() async {
    final response = await _dio.get<dynamic>(ApiEndpoints.promoCodes);
    final data = response.data;
    final raw = data is Map
        ? (data['promo_codes'] ?? data['coupons'] ?? data['data'])
        : data;
    if (raw is! List) return const [];
    return [
      for (final e in raw)
        if (e is Map) PromoCode.fromJson(Map<String, dynamic>.from(e)),
    ].where((p) => p.code.isNotEmpty && !p.isExpired).toList();
  }

  Future<CheckoutResponse> checkout({
    required int addressId,
    required String type,
    String promoCode = '',
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiEndpoints.ordersCheckout,
      data: {
        'address_id': addressId,
        'type': type,
        if (promoCode.isNotEmpty) 'promo_code': promoCode,
      },
    );
    final data = response.data;
    if (data == null) throw Exception('Empty checkout response');
    return CheckoutResponse.fromJson(data);
  }

  /// PDF contract: `{ "amount": 66, "currency": "INR" }`.
  Future<CreatePaymentResponse> createPaymentOrder({
    required num amount,
    String currency = 'INR',
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiEndpoints.ordersCreatePayment,
      data: {'amount': amount, 'currency': currency},
    );
    final data = response.data;
    if (data == null) throw Exception('Empty create payment response');
    return CreatePaymentResponse.fromJson(data);
  }

  /// 6 Dec handover: the server works out the amount from the cart, address
  /// and coupon. Keep the same address / type / promo for placement.
  Future<CreatePaymentResponse> createPayment({
    required int addressId,
    required String type,
    String promoCode = '',
    bool useRewardCoins = false,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiEndpoints.ordersCreatePayment,
      data: {
        'order_type': type,
        'type': type, // older servers
        'address_id': addressId,
        if (promoCode.isNotEmpty) 'promo_code': promoCode,
        'use_reward_coins': useRewardCoins,
      },
    );
    final data = response.data;
    if (data == null) throw Exception('Empty create payment response');
    return CreatePaymentResponse.fromJson(data);
  }

  Future<PlaceOrderResponse> placeOrder({
    required int addressId,
    required PaymentMethod paymentMethod,
    required bool isInstantCart,
    bool useRewardCoins = false,
    String promoCode = '',
    String paymentIntentId = '',
    String razorpayPaymentId = '',
  }) async {
    final path = isInstantCart
        ? ApiEndpoints.ordersPlace
        : ApiEndpoints.ordersPlacePreorder;
    final response = await _dio.post<Map<String, dynamic>>(
      path,
      data: {
        'address_id': addressId,
        'payment_method': paymentMethod.apiValue,
        'use_reward_coins': useRewardCoins,
        if (promoCode.isNotEmpty) 'promo_code': promoCode,
        ..._onlineFields(paymentIntentId, razorpayPaymentId),
      },
    );
    final data = response.data;
    if (data == null) throw Exception('Empty place order response');
    return PlaceOrderResponse.fromJson(data);
  }

  Future<PlaceOrderResponse> placeInstant({
    required int addressId,
    required String paymentMethod,
    bool useRewardCoins = false,
    String promoCode = '',
    String paymentIntentId = '',
    String razorpayPaymentId = '',
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiEndpoints.ordersPlaceInstant,
      data: {
        'address_id': addressId,
        'payment_method': paymentMethod,
        'use_reward_coins': useRewardCoins,
        if (promoCode.isNotEmpty) 'promo_code': promoCode,
        ..._onlineFields(paymentIntentId, razorpayPaymentId),
      },
    );
    final data = response.data;
    if (data == null) throw Exception('Empty place order response');
    return PlaceOrderResponse.fromJson(data);
  }

  /// Online orders: the intent from create-payment + the captured Razorpay
  /// payment id. COD sends neither.
  Map<String, dynamic> _onlineFields(String intentId, String paymentId) => {
    if (intentId.isNotEmpty)
      'payment_intent_id': int.tryParse(intentId) ?? intentId,
    if (paymentId.isNotEmpty) 'razorpay_payment_id': paymentId,
  };

  /// Legacy: returns 503 on the 6 Dec backend. Not used as proof of payment.
  Future<Map<String, dynamic>> verifyPayment({
    required String razorpayOrderId,
    required String razorpayPaymentId,
    required String razorpaySignature,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiEndpoints.ordersVerifyPayment,
      data: {
        'razorpay_order_id': razorpayOrderId,
        'razorpay_payment_id': razorpayPaymentId,
        'razorpay_signature': razorpaySignature,
      },
    );
    return response.data ?? const {};
  }

  Future<OrderDetailResponse> fetchOrderDetail(String orderId) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.orderById(orderId),
    );
    final data = response.data;
    if (data == null) throw Exception('Empty order detail response');
    return OrderDetailResponse.fromJson(data);
  }

  Future<OrderTrackResponse> fetchOrderTrack(String orderId) async =>
      OrderTrackResponse.fromJson(await fetchOrderTrackRaw(orderId));

  /// Raw track JSON (status + rider/destination coordinates).
  Future<Map<String, dynamic>> fetchOrderTrackRaw(String orderId) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.orderTrack(orderId),
    );
    final data = response.data;
    if (data == null) throw Exception('Empty order track response');
    return data;
  }

  Future<CancelOrderResponse> cancelOrder(
    String orderId, {
    String reason = 'Changed my mind',
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiEndpoints.orderCancel(orderId),
      data: {'reason': reason},
    );
    final data = response.data;
    if (data == null) throw Exception('Empty cancel order response');
    return CancelOrderResponse.fromJson(data);
  }

  /// Driver tip: POST /api/orders/{id}/tip {amount}. Returns the raw body
  /// (may contain a Razorpay `payment_link`).
  Future<Map<String, dynamic>> tip(String orderId, num amount) async {
    final response = await _dio.post<dynamic>(
      ApiEndpoints.orderTip(orderId),
      data: {'amount': amount},
    );
    final data = response.data;
    return data is Map ? Map<String, dynamic>.from(data) : const {};
  }
}


/// One Mart promo code from GET /api/promo-codes.
class PromoCode {
  const PromoCode({
    required this.code,
    this.title = '',
    this.description = '',
    this.discountType = '',
    this.discountValue = 0,
    this.maxDiscount = 0,
    this.minOrder = 0,
    this.validTill,
  });

  factory PromoCode.fromJson(Map<String, dynamic> j) {
    num n(dynamic v) => v is num ? v : num.tryParse('${v ?? ''}') ?? 0;
    return PromoCode(
      code: '${j['code'] ?? ''}'.trim().toUpperCase(),
      title: '${j['title'] ?? ''}'.trim(),
      description: '${j['description'] ?? ''}'.trim(),
      discountType: '${j['discount_type'] ?? ''}'.trim().toLowerCase(),
      discountValue: n(j['discount_value']),
      maxDiscount: n(j['max_discount']),
      minOrder: n(j['min_order']),
      validTill: DateTime.tryParse('${j['valid_till'] ?? ''}')?.toLocal(),
    );
  }

  final String code;
  final String title;
  final String description;
  final String discountType; // percent | flat
  final num discountValue;
  final num maxDiscount;
  final num minOrder;
  final DateTime? validTill;

  bool get isExpired =>
      validTill != null && validTill!.isBefore(DateTime.now());

  /// Short line, e.g. "20% off · up to ₹100 · min ₹50".
  String get summary {
    if (description.isNotEmpty) return description;
    final parts = <String>[
      if (discountType == 'percent' && discountValue > 0)
        '${discountValue.round()}% off'
      else if (discountValue > 0)
        '₹${discountValue.round()} off',
      if (maxDiscount > 0) 'up to ₹${maxDiscount.round()}',
      if (minOrder > 0) 'min order ₹${minOrder.round()}',
    ];
    return parts.join(' · ');
  }
}
