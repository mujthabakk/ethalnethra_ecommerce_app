import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/location/area_item.dart';
import '../models/location/pincode_item.dart';
import '../models/location/zone_item.dart';
import '../models/user/user_details_models.dart';
import '../models/orders/orders_models.dart';
import '../models/user/user_address_models.dart';
import '../repositories/account_repository.dart';
import '../repositories/content_repository.dart';
import '../repositories/locations_repository.dart';
import '../repositories/orders_repository.dart';
import '../repositories/user_profile_repository.dart';
import 'auth_providers.dart';
import '../models/orders/track_coords.dart';

final locationsRepositoryProvider = Provider<LocationsRepository>((ref) {
  return LocationsRepository(ref.watch(dioProvider));
});

final userProfileRepositoryProvider = Provider<UserProfileRepository>((ref) {
  return UserProfileRepository(ref.watch(dioProvider));
});

final ordersRepositoryProvider = Provider<OrdersRepository>((ref) {
  return OrdersRepository(ref.watch(dioProvider));
});

final userAddressesProvider = FutureProvider.autoDispose<List<UserAddressDto>>((
  ref,
) async {
  return ref.watch(userProfileRepositoryProvider).fetchAddresses();
});

final ordersListProvider = FutureProvider.autoDispose<OrdersListResponse>((
  ref,
) async {
  return ref.watch(ordersRepositoryProvider).fetchOrders();
});

final orderTrackRawProvider = FutureProvider.autoDispose
    .family<Map<String, dynamic>, String>((ref, orderId) async {
      return ref.watch(ordersRepositoryProvider).fetchOrderTrackRaw(orderId);
    });

final orderTrackProvider = FutureProvider.autoDispose
    .family<OrderTrackResponse, String>((ref, orderId) async {
      return OrderTrackResponse.fromJson(
        await ref.watch(orderTrackRawProvider(orderId).future),
      );
    });

/// Rider / destination points for the tracking map (same request).
final orderTrackCoordsProvider = FutureProvider.autoDispose
    .family<TrackCoords, String>((ref, orderId) async {
      return TrackCoords.fromJson(
        await ref.watch(orderTrackRawProvider(orderId).future),
      );
    });

final orderDetailProvider = FutureProvider.autoDispose
    .family<OrderDetailResponse, String>((ref, orderId) async {
      return ref.watch(ordersRepositoryProvider).fetchOrderDetail(orderId);
    });

final zonesProvider = FutureProvider.autoDispose<List<ZoneItem>>((ref) async {
  return ref.watch(locationsRepositoryProvider).fetchZones();
});

final areasForZoneProvider = FutureProvider.autoDispose
    .family<List<AreaItem>, int>((ref, zoneId) async {
      return ref.watch(locationsRepositoryProvider).fetchAreas(zoneId: zoneId);
    });

final pincodesForAreaProvider = FutureProvider.autoDispose
    .family<List<PincodeItem>, int>((ref, areaId) async {
      return ref
          .watch(locationsRepositoryProvider)
          .fetchPincodes(areaId: areaId);
    });

final userDetailsProvider = FutureProvider.autoDispose<UserDetails>((
  ref,
) async {
  return ref.watch(userProfileRepositoryProvider).fetchUserDetails();
});

final contentRepositoryProvider = Provider<ContentRepository>((ref) {
  return ContentRepository(ref.watch(dioProvider));
});

final notificationsProvider = FutureProvider.autoDispose<GroupedNotifications>((
  ref,
) async {
  return ref.watch(contentRepositoryProvider).fetchNotifications();
});

final helpFaqsProvider =
    FutureProvider.autoDispose<List<({String question, String answer})>>((
      ref,
    ) async {
      return ref.watch(contentRepositoryProvider).fetchHelp();
    });

final helpCenterProvider = FutureProvider.autoDispose<HelpCenter>((ref) async {
  return ref.watch(contentRepositoryProvider).fetchHelpCenter();
});

final privacyPolicyProvider = FutureProvider.autoDispose<PrivacyPolicy>((
  ref,
) async {
  return ref.watch(contentRepositoryProvider).fetchPrivacy();
});

final aboutProvider = FutureProvider.autoDispose<Map<String, dynamic>>((
  ref,
) async {
  return ref.watch(contentRepositoryProvider).fetchAbout();
});

final rewardWalletProvider = FutureProvider.autoDispose<Map<String, dynamic>>((
  ref,
) async {
  return ref.watch(userProfileRepositoryProvider).fetchRewardWallet();
});

final aiSuggestionsProvider = FutureProvider.autoDispose<List<String>>((
  ref,
) async {
  return ref.watch(contentRepositoryProvider).fetchAiSuggestions();
});

class SaveAddressUiState {
  const SaveAddressUiState({this.isLoading = false, this.errorMessage});

  final bool isLoading;
  final String? errorMessage;

  SaveAddressUiState copyWith({
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return SaveAddressUiState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class SaveAddressNotifier extends Notifier<SaveAddressUiState> {
  @override
  SaveAddressUiState build() => const SaveAddressUiState();

  Future<bool> submit({
    required String label,
    required int zoneId,
    required int areaId,
    required String addressLine,
    required String pincodeId,
    int? addressId,
    bool isDefault = false,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final repo = ref.read(userProfileRepositoryProvider);
      if (addressId != null) {
        await repo.updateAddress(
          addressId: addressId,
          label: label,
          zoneId: zoneId,
          areaId: areaId,
          addressLine: addressLine,
          pincodeId: pincodeId,
        );
      } else {
        await repo.createAddress(
          label: label,
          zoneId: zoneId,
          areaId: areaId,
          addressLine: addressLine,
          pincodeId: pincodeId,
          isDefault: isDefault,
        );
      }
      ref.invalidate(userAddressesProvider);
      state = const SaveAddressUiState();
      return true;
    } catch (e) {
      state = SaveAddressUiState(isLoading: false, errorMessage: e.toString());
      return false;
    }
  }

  Future<bool> deleteAddress(int addressId) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      await ref.read(userProfileRepositoryProvider).deleteAddress(addressId);
      ref.invalidate(userAddressesProvider);
      state = const SaveAddressUiState();
      return true;
    } catch (e) {
      state = SaveAddressUiState(isLoading: false, errorMessage: e.toString());
      return false;
    }
  }

  Future<bool> setDefaultAddress(int addressId) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      await ref
          .read(userProfileRepositoryProvider)
          .setDefaultAddress(addressId);
      ref.invalidate(userAddressesProvider);
      state = const SaveAddressUiState();
      return true;
    } catch (e) {
      state = SaveAddressUiState(isLoading: false, errorMessage: e.toString());
      return false;
    }
  }
}

final saveAddressNotifierProvider =
    NotifierProvider<SaveAddressNotifier, SaveAddressUiState>(
      SaveAddressNotifier.new,
    );

class UpdateProfileUiState {
  const UpdateProfileUiState({this.isLoading = false, this.errorMessage});

  final bool isLoading;
  final String? errorMessage;

  UpdateProfileUiState copyWith({
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return UpdateProfileUiState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class UpdateProfileNotifier extends Notifier<UpdateProfileUiState> {
  @override
  UpdateProfileUiState build() => const UpdateProfileUiState();

  Future<bool> submit({
    required String name,
    required String email,
    required String phone,
    String? gender,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      await ref
          .read(userProfileRepositoryProvider)
          .updateUserDetails(
            name: name,
            email: email,
            phone: phone,
            gender: gender,
          );
      ref.invalidate(userDetailsProvider);
      state = const UpdateProfileUiState();
      return true;
    } catch (e) {
      state = UpdateProfileUiState(
        isLoading: false,
        errorMessage: e.toString(),
      );
      return false;
    }
  }
}

final updateProfileNotifierProvider =
    NotifierProvider<UpdateProfileNotifier, UpdateProfileUiState>(
      UpdateProfileNotifier.new,
    );

final accountRepositoryProvider = Provider<AccountRepository>((ref) {
  return AccountRepository(ref.watch(dioProvider));
});

final checkInProvider = FutureProvider.autoDispose<CheckInState>((ref) {
  return ref.watch(accountRepositoryProvider).fetchCheckIn();
});

final rewardTasksProvider = FutureProvider.autoDispose<List<RewardTask>>((ref) {
  return ref.watch(accountRepositoryProvider).fetchTasks();
});

final adsProgressProvider = FutureProvider.autoDispose<AdsProgress>((ref) {
  return ref.watch(accountRepositoryProvider).fetchAds();
});

final referralProvider = FutureProvider.autoDispose<Referral>((ref) {
  return ref.watch(accountRepositoryProvider).fetchReferral();
});

final avatarUrlProvider = FutureProvider.autoDispose<String>((ref) {
  return ref.watch(accountRepositoryProvider).fetchAvatarUrl();
});

final helpTopicsProvider = FutureProvider.autoDispose<List<HelpTopic>>((ref) {
  return ref.watch(accountRepositoryProvider).fetchHelpTopics();
});
