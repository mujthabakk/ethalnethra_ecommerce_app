import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../api/api_endpoints.dart';
import '../api/api_exception.dart';
import '../../views/v2desgin/service/buy_sell/buy_sell_data.dart';
import '../../views/v2desgin/service/real_estate/real_estate_data.dart';
import '../../views/v2desgin/service/service_data.dart';
import '../../views/v2desgin/service/spare_parts/spare_parts_data.dart';

class ServiceCatalog {
  const ServiceCatalog({
    this.categories = const [],
    this.recommended = const [],
  });

  final List<ServiceCategory> categories;
  final List<RecommendedService> recommended;
}

class ServiceBooking {
  const ServiceBooking({
    required this.id,
    required this.providerName,
    required this.date,
    required this.timeSlot,
    required this.amount,
    required this.status,
    required this.addressLine,
    this.serviceName = '',
    this.subtitle = '',
    this.imageUrl = '',
    this.phone = '',
  });

  final String id;
  final String providerName;
  final String date;
  final String timeSlot;
  final int amount;
  final String status;
  final String addressLine;

  /// Optional fields; the list falls back to provider name / issues.
  final String serviceName;
  final String subtitle;
  final String imageUrl;
  final String phone;
}

/// Body of the Service Enquiry form.
class ServiceEnquiry {
  const ServiceEnquiry({
    required this.name,
    required this.phone,
    required this.service,
    required this.location,
    this.message = '',
    this.contactMethod = 'phone',
    this.providerId,
    this.referenceType,
    this.referenceId,
  });

  final String name;
  final String phone;
  final String service;
  final String location;
  final String message;

  /// `phone` or `whatsapp`.
  final String contactMethod;
  final String? providerId;

  /// provider / property / spare_part / buy_sell_listing.
  final String? referenceType;
  final String? referenceId;

  Map<String, dynamic> toJson() => {
        'name': name,
        'phone': phone,
        'service': service,
        'location': location,
        if (message.isNotEmpty) 'message': message,
        'contact_method': contactMethod,
        if (providerId != null && providerId!.isNotEmpty)
          'provider_id': providerId,
        if (referenceType != null) 'reference_type': referenceType,
        if (referenceId != null && referenceId!.isNotEmpty)
          'reference_id': referenceId,
      };
}

class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.text,
    required this.from,
    required this.sentAt,
  });

  final String id;
  final String text;
  final String from;
  final String sentAt;
}

class ProductReview {
  const ProductReview({
    required this.id,
    required this.userName,
    required this.rating,
    required this.comment,
    required this.date,
  });

  final String id;
  final String userName;
  final int rating;
  final String comment;
  final String date;
}

/// Services, real estate, spare parts, and buy-and-sell calls from the
/// mobile API contract. A 404 returns an empty list. Screens do not
/// substitute the old sample catalogues.
class MarketplaceRepository {
  MarketplaceRepository(this._dio);

  final Dio _dio;

  Future<ServiceCatalog> fetchServiceCatalog({String query = ''}) async {
    final services = await _get(
      ApiEndpoints.services,
      query: query.trim().isEmpty ? null : {'q': query.trim()},
    );
    final recommended = await _get(ApiEndpoints.servicesRecommended);
    return ServiceCatalog(
      categories: _serviceCategories(services),
      recommended: _recommended(recommended),
    );
  }

  Future<List<ServiceProvider>> fetchProviders({String category = ''}) async {
    final data = await _get(
      ApiEndpoints.servicesProviders,
      query: category.trim().isEmpty ? null : {'category': category.trim()},
    );
    return _providers(data);
  }

  Future<List<String>> fetchSlots(String date) async {
    final data = await _get(ApiEndpoints.servicesSlots, query: {'date': date});
    if (data is List) {
      return data.map((item) => item.toString()).where((s) => s.isNotEmpty).toList();
    }
    if (data is Map) {
      final raw = data['slots'] ?? data['data'];
      if (raw is List) {
        return raw.map((item) => item.toString()).where((s) => s.isNotEmpty).toList();
      }
    }
    return const [];
  }

  Future<String> createBooking({
    required String providerId,
    required List<String> issueIds,
    required String date,
    required String timeSlot,
    required int? addressId,
    required String paymentMethod,
    required int amount,
  }) async {
    final response = await _send(
      () => _dio.post(
        ApiEndpoints.servicesBookings,
        data: {
          'provider_id': providerId,
          'issue_ids': issueIds,
          'date': date,
          'time_slot': timeSlot,
          if (addressId != null) 'address_id': addressId,
          'payment_method': paymentMethod,
          'amount': amount,
        },
      ),
    );
    final data = response.data;
    if (data is Map) return _s(data['id']);
    return '';
  }

  Future<List<ServiceBooking>> fetchBookings() async {
    final data = await _get(ApiEndpoints.servicesBookings);
    return _maps(data is Map ? data['data'] ?? data['bookings'] : data).map((item) {
      final issues = _maps(item['issues']);
      return ServiceBooking(
        id: _s(item['id']),
        providerName: _s(item['provider_name'] ?? item['provider']),
        date: _s(item['date']),
        timeSlot: _s(item['time_slot']),
        amount: _i(item['amount']),
        status: _s(item['status']),
        addressLine: _s(item['address_line']),
        serviceName: _s(item['service_name'] ?? item['service'] ?? item['category']),
        subtitle: _s(item['subtitle']).isNotEmpty
            ? _s(item['subtitle'])
            : issues.map((e) => _s(e['title'])).where((t) => t.isNotEmpty).join(', '),
        imageUrl: _s(item['image_url'] ?? item['image']),
        phone: _s(item['phone'] ?? item['provider_phone']),
      );
    }).where((item) => item.id.isNotEmpty).toList();
  }

  /// POST /api/services/enquiries. Throws [ApiException] with a readable
  /// message — including when the server has not published the route.
  Future<String> submitEnquiry(ServiceEnquiry enquiry) async {
    try {
      final response = await _dio.post<dynamic>(
        ApiEndpoints.servicesEnquiries,
        data: enquiry.toJson(),
      );
      final data = response.data;
      if (data is Map) {
        if (data['status'] == false) {
          throw ApiException(
            _s(data['message']).isEmpty
                ? 'Could not send your enquiry'
                : _s(data['message']),
          );
        }
        final inner = data['data'];
        return _s(data['id'] ?? (inner is Map ? inner['id'] : null));
      }
      return '';
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        throw ApiException(
          'Enquiries are not available yet. Please call us instead.',
          statusCode: 404,
        );
      }
      throw ApiException.fromDio(e);
    }
  }

  Future<List<ChatMessage>> fetchChat(String providerId) async {
    final data = await _get(ApiEndpoints.serviceChat(providerId));
    final raw = data is Map ? data['messages'] ?? data['data'] : data;
    return _maps(raw).map((item) {
      return ChatMessage(
        id: _s(item['id']),
        text: _s(item['text'] ?? item['message']),
        from: _s(item['from'] ?? item['sender']),
        sentAt: _s(item['sent_at']),
      );
    }).toList();
  }

  Future<void> sendChat(String providerId, String message) async {
    await _send(
      () => _dio.post(
        ApiEndpoints.serviceChat(providerId),
        data: {'message': message},
      ),
    );
  }

  Future<List<Property>> fetchProperties({
    String query = '',
    String? type,
    String? deal,
    bool featured = false,
    bool nearby = false,
  }) async {
    final data = await _get(
      ApiEndpoints.realEstateProperties,
      query: {
        if (query.trim().isNotEmpty) 'q': query.trim(),
        if (type != null && type.isNotEmpty) 'type': type,
        if (deal != null && deal.isNotEmpty) 'deal': deal,
        if (featured) 'featured': 1,
        if (nearby) 'nearby': 1,
      },
    );
    return _properties(data);
  }

  Future<({List<String> types, List<String> listings})> fetchRealEstateFilters() async {
    var data = await _get(ApiEndpoints.realEstateFilters);
    if (data is Map && data['data'] is Map) data = data['data'];
    if (data is! Map) {
      return (types: const <String>[], listings: const <String>[]);
    }
    final map = Map<String, dynamic>.from(data);
    List<String> strings(dynamic raw) {
      if (raw is! List) return const [];
      return raw.map((e) => e.toString()).where((e) => e.isNotEmpty).toList();
    }

    return (
      types: strings(map['property_types']),
      listings: strings(map['listing_filters']),
    );
  }

  Future<void> togglePropertyFavorite(String id, {required bool add}) async {
    if (add) {
      await _send(
        () => _dio.post(ApiEndpoints.realEstateFavorites, data: {'property_id': id}),
      );
    } else {
      await _send(() => _dio.delete(ApiEndpoints.realEstateFavorite(id)));
    }
  }

  Future<List<SparePart>> fetchSpareParts({
    String chip = '',
    String category = '',
    String query = '',
  }) async {
    final data = await _get(
      ApiEndpoints.spareParts,
      query: {
        if (chip.isNotEmpty && chip != 'All') 'chip': chip,
        if (category.isNotEmpty) 'category': category,
        if (query.trim().isNotEmpty) 'q': query.trim(),
      },
    );
    return _parts(data);
  }

  Future<List<PartCategory>> fetchSpareCategories() async {
    final data = await _get(ApiEndpoints.sparePartCategories);
    return _maps(data).map((item) {
      return PartCategory(
        _s(item['name'] ?? item['title']),
        _s(item['image_url'] ?? item['image']),
      );
    }).where((item) => item.name.isNotEmpty).toList();
  }

  Future<List<String>> fetchSpareChips() async {
    final data = await _get(ApiEndpoints.sparePartFilters);
    if (data is Map && data['chips'] is List) {
      return (data['chips'] as List).map((e) => e.toString()).toList();
    }
    if (data is List) return data.map((e) => e.toString()).toList();
    return const ['All'];
  }

  Future<List<BuySellCategory>> fetchBuySellCategories() async {
    final data = await _get(ApiEndpoints.buySellCategories);
    return _maps(data).map((item) {
      return BuySellCategory(
        _s(item['name']),
        _s(item['key'] ?? item['id']),
        image: _s(item['image_url'] ?? item['image']),
        icon: Icons.category_outlined,
      );
    }).where((item) => item.name.isNotEmpty).toList();
  }

  Future<List<BuySellListing>> fetchListings({
    String query = '',
    String? category,
    String condition = 'all',
    String sort = 'relevance',
  }) async {
    final data = await _get(
      ApiEndpoints.buySellListings,
      query: {
        if (query.trim().isNotEmpty) 'q': query.trim(),
        if (category != null && category.isNotEmpty) 'category': category,
        if (condition != 'all') 'condition': condition,
        if (sort != 'relevance') 'sort': sort,
      },
    );
    return _listings(data);
  }

  Future<void> toggleListingFavorite(String id, {required bool add}) async {
    if (add) {
      await _send(
        () => _dio.post(ApiEndpoints.buySellFavorites, data: {'listing_id': id}),
      );
    } else {
      await _send(() => _dio.delete(ApiEndpoints.buySellFavorite(id)));
    }
  }

  Future<({List<ProductReview> reviews, String average, int total})> fetchReviews(
    String productId,
  ) async {
    final data = await _get(ApiEndpoints.productReviews(productId));
    if (data is! Map) {
      return (reviews: const <ProductReview>[], average: '', total: 0);
    }
    final map = Map<String, dynamic>.from(data);
    return (
      reviews: _reviews(map['reviews']),
      average: _s(map['average_rating']),
      total: _i(map['total_reviews']),
    );
  }

  Future<void> submitReview({
    required String productId,
    required int rating,
    required String comment,
  }) async {
    await _send(
      () => _dio.post(
        ApiEndpoints.productReviews(productId),
        data: {'rating': rating, 'comment': comment},
      ),
    );
  }

  List<ServiceCategory> _serviceCategories(dynamic data) {
    return _maps(data).map((item) {
      final route = _s(item['route']).isEmpty ? 'providers' : _s(item['route']);
      return ServiceCategory(
        name: _s(item['title'] ?? item['name']),
        image: _s(item['image_url'] ?? item['image']),
        route: route,
        code: _s(item['service_code'] ?? item['id']),
      );
    }).where((item) => item.name.isNotEmpty).toList();
  }

  List<RecommendedService> _recommended(dynamic data) {
    return _maps(data).map((item) {
      return RecommendedService(
        title: _s(item['title'] ?? item['name']),
        image: _s(item['image_url'] ?? item['image']),
        duration: _s(item['duration']),
        rating: _s(item['rating']),
        priceRange: _s(item['price_range']),
        category: _s(item['category']),
      );
    }).where((item) => item.title.isNotEmpty).toList();
  }

  List<ServiceProvider> _providers(dynamic data) {
    return _maps(data).map((item) {
      final issues = _maps(item['issues']).map((issue) {
        return ServiceIssue(
          _s(issue['title'] ?? issue['name']),
          _i(issue['price']),
          minutes: _i(issue['minutes']) == 0 ? 30 : _i(issue['minutes']),
          id: _s(issue['id']),
        );
      }).toList();
      return ServiceProvider(
        id: _s(item['id']),
        name: _s(item['name']),
        tag: _s(item['tag']),
        title: _s(item['title']),
        phone: _s(item['phone']),
        avatar: _s(item['avatar_url'] ?? item['avatar']),
        pricePerDay: _i(item['price_per_day']),
        rating: _s(item['rating']),
        reviews: _i(item['reviews']),
        distanceKm: _s(item['distance_km']),
        issues: issues,
      );
    }).where((item) => item.name.isNotEmpty).toList();
  }

  List<Property> _properties(dynamic data) {
    return _maps(data is Map ? data['data'] ?? data['properties'] : data).map((item) {
      final deal = _s(item['deal']).toLowerCase() == 'sale'
          ? DealType.sale
          : DealType.rent;
      final gallery = item['gallery'];
      return Property(
        id: _s(item['id']),
        name: _s(item['name'] ?? item['title']),
        image: _s(item['image_url'] ?? item['image']),
        location: _s(item['location']),
        price: _i(item['price']),
        deal: deal,
        type: _s(item['type']).isEmpty ? 'House' : _s(item['type']),
        beds: _i(item['beds']),
        baths: _i(item['baths']),
        sqft: _i(item['sqft']),
        rating: _s(item['rating']),
        reviews: _i(item['reviews']),
        readyToMove: item['ready_to_move'] == true,
        popular: item['popular'] == true,
        isNew: item['is_new'] == true,
        gallery: gallery is List
            ? gallery.map((e) => e?.toString()).toList()
            : const [],
        extraPhotos: _i(item['extra_photos']),
        phone: _s(item['phone']),
        description: _s(item['description']),
        localities: _maps(item['localities'])
            .map((e) => NearbyLocality(_s(e['label'] ?? e['name']), Icons.place_outlined))
            .toList(),
      );
    }).where((item) => item.name.isNotEmpty).toList();
  }

  List<SparePart> _parts(dynamic data) {
    return _maps(data).map((item) {
      return SparePart(
        id: _s(item['id']),
        name: _s(item['name'] ?? item['title']),
        model: _s(item['model']),
        category: _s(item['category']),
        chip: _s(item['chip']),
        image: _s(item['image_url'] ?? item['image']),
        price: _i(item['price']),
        description: _s(item['description']),
        rating: _s(item['rating']),
        reviews: _i(item['reviews']),
        galleryCount: _i(item['gallery_count']) == 0 ? 1 : _i(item['gallery_count']),
        phone: _s(item['phone']),
        specs: _maps(item['specs']).map((spec) {
          return PartSpec(
            value: _s(spec['value']),
            unit: _s(spec['unit']),
            label: _s(spec['label']),
            icon: SparePartsAssets.wrench,
            progress: 0.6,
          );
        }).toList(),
      );
    }).where((item) => item.name.isNotEmpty).toList();
  }

  List<BuySellListing> _listings(dynamic data) {
    return _maps(data).map((item) {
      final details = <(String, String)>[];
      for (final row in _maps(item['details'])) {
        details.add((_s(row['label']), _s(row['value'])));
      }
      return BuySellListing(
        id: _s(item['id']),
        title: _s(item['title'] ?? item['name']),
        fullTitle: _s(item['full_title'] ?? item['title']),
        image: _s(item['image_url'] ?? item['image']),
        price: _i(item['price']),
        category: _s(item['category']),
        isNew: item['is_new'] == true,
        featured: item['featured'] == true,
        conditionDetail: _s(item['condition_detail']),
        location: _s(item['location']),
        postedAgo: _s(item['posted_ago']),
        postedIn: _s(item['posted_in']),
        rating: _s(item['rating']),
        reviews: _i(item['reviews']),
        dealTag: _s(item['deal_tag']),
        memoryOptions: _strings(item['memory_options']),
        colorOptions: _strings(item['color_options']),
        details: details,
        phone: _s(item['phone']),
      );
    }).where((item) => item.title.isNotEmpty).toList();
  }

  List<ProductReview> _reviews(dynamic raw) {
    return _maps(raw).map((item) {
      return ProductReview(
        id: _s(item['id']),
        userName: _s(item['user_name']),
        rating: _i(item['rating']),
        comment: _s(item['comment']),
        date: _s(item['date']),
      );
    }).toList();
  }

  Future<dynamic> _get(String path, {Map<String, dynamic>? query}) async {
    try {
      final response = await _dio.get<dynamic>(path, queryParameters: query);
      final data = response.data;
      if (data is Map && data['data'] is List) return data['data'];
      return data;
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return null;
      throw ApiException.fromDio(e);
    }
  }

  Future<Response<dynamic>> _send(Future<Response<dynamic>> Function() call) async {
    try {
      return await call();
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  List<Map<String, dynamic>> _maps(dynamic raw) {
    if (raw is! List) return const [];
    return raw.whereType<Map>().map((item) => Map<String, dynamic>.from(item)).toList();
  }

  List<String> _strings(dynamic raw) {
    if (raw is! List) return const [];
    return raw.map((e) => e.toString()).where((e) => e.isNotEmpty).toList();
  }

  String _s(dynamic value) => value == null ? '' : value.toString();

  int _i(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.round();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }
}
