import 'package:dio/dio.dart';

import '../api/api_endpoints.dart';
import '../api/api_exception.dart';
import '../models/commerce/favorites_dtos.dart';

class FavoritesRepository {
  FavoritesRepository(this._dio);

  final Dio _dio;

  Future<List<FavoriteProductDto>> fetchFavorites() async {
    try {
      // GET /api/favorites returns a plain JSON array `[...]` (older
      // builds wrapped it in {products: [...]}); accept both.
      final response = await _dio.get<dynamic>(ApiEndpoints.favorites);
      final data = response.data;
      if (data is List) {
        return data
            .whereType<Map>()
            .map(
              (e) => FavoriteProductDto.fromJson(Map<String, dynamic>.from(e)),
            )
            .toList();
      }
      if (data is Map) {
        final map = Map<String, dynamic>.from(data);
        final inner = map['data'] ?? map['favorites'];
        if (map['products'] == null && inner is List) {
          map['products'] = inner;
        }
        return FavoritesListResponse.fromJson(map).products;
      }
      return const [];
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<void> addFavorite(int productId) async {
    try {
      await _dio.post<void>(
        ApiEndpoints.favoritesAdd,
        data: {'product_id': productId},
      );
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<void> removeFavorite(String productId) async {
    try {
      await _dio.delete<void>(ApiEndpoints.favoritesRemove(productId));
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// Adds every favorite to the cart.
  Future<void> addAllFavoritesToCart() async {
    try {
      await _dio.post<void>(ApiEndpoints.favoritesAddToCart);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// Moves one bookmarked product into the cart.
  Future<void> moveOneFavoriteToCart(String productId) async {
    try {
      await _dio.post<void>(ApiEndpoints.favoriteMoveOne(productId));
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// Moves only the given products from favorites to cart.
  Future<void> moveFavoritesToCart(List<int> productIds) async {
    try {
      await _dio.post<void>(
        ApiEndpoints.favoritesMoveToCart,
        data: {'product_ids': productIds},
      );
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}
