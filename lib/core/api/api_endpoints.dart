/// API paths (appended to [kApiBaseUrl]).
abstract final class ApiEndpoints {
  static const String sendOtp = '/api/auth/send-otp';
  static const String resendOtp = '/api/auth/resend-otp';
  static const String verifyOtp = '/api/auth/verify-otp';
  static const String signup = '/api/auth/signup';
  static const String login = '/api/auth/login';
  static const String forgotPassword = '/api/auth/forgot-password';
  static const String socialLogin = '/api/auth/social-login';
  static const String logout = '/api/auth/logout';

  static const String banners = '/api/banners';
  static const String categories = '/api/categories';
  static const String products = '/api/products';
  static const String filters = '/api/filters';
  static const String shopBestValue = '/api/shop/best-value';
  static const String shopTodaysDeals = '/api/shop/todays-deals';

  static String productById(String id) => '/api/products/$id';
  static String productReviews(String id) => '/api/products/$id/reviews';

  static const String cart = '/api/cart';
  static const String cartAdd = '/api/cart/add';
  static String cartUpdate(String lineId) => '/api/cart/update/$lineId';
  static String cartRemove(String lineId) => '/api/cart/remove/$lineId';

  static const String favorites = '/api/favorites';
  static const String favoritesAdd = '/api/favorites/add';
  static const String favoritesCategories = '/api/favorites/categories';
  static const String favoritesAddToCart = '/api/favorites/add-to-cart';
  static const String favoritesMoveToCart = '/api/favorites/move-to-cart';
  static String favoriteMoveOne(String productId) =>
      '/api/favorites/$productId/move-to-cart';
  static String favoritesRemove(String productId) =>
      '/api/favorites/remove/$productId';

  static const String locationsZones = '/api/locations/zones';
  static const String locationsAreas = '/api/locations/areas';
  static const String locationsPincodes = '/api/locations/pincodes';
  static const String userAddresses = '/api/user/addresses';
  static String userAddressById(int id) => '/api/user/addresses/$id';
  static String userAddressDefault(int id) => '/api/user/addresses/$id/default';
  static const String userDetails = '/api/user/details';
  static const String userChangePassword = '/api/user/change-password';
  static const String userRewardWallet = '/api/user/reward-wallet';
  static const String userFcmToken = '/api/user/fcm-token';
  static const String userLocation = '/api/user/location';
  static const String userAddressWithLocation =
      '/api/user/address-with-location';

  static const String orders = '/api/orders';
  static String orderById(String id) => '/api/orders/$id';
  static const String ordersCheckout = '/api/orders/checkout';
  static const String promoCodes = '/api/promo-codes';
  static const String ordersCreatePayment = '/api/orders/create-payment';
  static const String ordersPlace = '/api/orders/place';
  static const String ordersPlaceInstant = '/api/orders/place-instant';
  static const String ordersPlacePreorder = '/api/orders/place-preorder';
  static const String ordersVerifyPayment = '/api/orders/verify-payment';
  static const String ordersPaymentCallback = '/api/orders/payment-callback';
  static String orderTrack(String id) => '/api/orders/$id/track';
  static String orderCancel(String id) => '/api/orders/$id/cancel';
  static String orderTip(String id) => '/api/orders/$id/tip';
  static String orderDriverChat(String id) => '/api/orders/$id/driver-chat';

  static const String notifications = '/api/notifications';
  static const String notificationsUnreadCount =
      '/api/notifications/unread-count';
  static String notificationRead(String id) => '/api/notifications/$id/read';
  static const String notificationsReadAll = '/api/notifications/read-all';
  static const String aiSuggestions = '/api/ai/suggestions';
  static const String aiChat = '/api/ai/chat';
  static const String aiVoice = '/api/ai/voice';
  static const String aiListParse = '/api/ai/shopping-list/parse';
  static const String aiListBuildCart = '/api/ai/shopping-list/build-cart';
  static const String aiListAddSelected = '/api/ai/shopping-list/add-selected';
  static const String help = '/api/help';
  static const String helpTopics = '/api/help/topics';

  // Rewards / referral / avatar (28 Nov release, Bearer).
  static const String rewardsCheckIn = '/api/rewards/check-in';
  static const String rewardsTasks = '/api/rewards/tasks';
  static String rewardsTaskClaim(String key) => '/api/rewards/tasks/$key/claim';
  static const String rewardsAds = '/api/rewards/ads';
  static String rewardsAdWatched(int slot) => '/api/rewards/ads/$slot/watched';
  static const String userReferral = '/api/user/referral';
  static const String userAvatar = '/api/user/avatar';
  static const String about = '/api/about';
  static const String privacy = '/api/privacy';
  static const String services = '/api/services';
  static const String servicesRecommended = '/api/services/recommended';
  static const String servicesProviders = '/api/services/providers';
  static String serviceProvider(String id) => '/api/services/providers/$id';
  static const String servicesSlots = '/api/services/slots';
  static const String servicesBookings = '/api/services/bookings';
  static String serviceById(String id) => '/api/services/$id';

  /// Service Enquiry form (guest or Bearer).
  static const String servicesEnquiry = '/api/services/enquiry';
  static const String servicesEnquiries = '/api/services/enquiries';

  static String serviceBooking(String id) => '/api/services/bookings/$id';
  static String serviceChat(String providerId) =>
      '/api/services/chats/$providerId';
  static const String realEstateProperties = '/api/real-estate/properties';
  static String realEstateProperty(String id) =>
      '/api/real-estate/properties/$id';
  static const String realEstateFilters = '/api/real-estate/filters';
  static const String realEstateFavorites = '/api/real-estate/favorites';
  static String realEstateFavorite(String id) =>
      '/api/real-estate/favorites/$id';
  static const String spareParts = '/api/spare-parts';
  static String sparePart(String id) => '/api/spare-parts/$id';
  static const String sparePartCategories = '/api/spare-parts/categories';
  static const String sparePartFilters = '/api/spare-parts/filters';
  static const String buySellCategories = '/api/buy-sell/categories';
  static const String buySellListings = '/api/buy-sell/listings';
  static String buySellListing(String id) => '/api/buy-sell/listings/$id';
  static const String buySellFavorites = '/api/buy-sell/favorites';
  static String buySellFavorite(String id) => '/api/buy-sell/favorites/$id';

  static const String kitchenHome = '/api/kitchen/home';
  static const String kitchenCategories = '/api/kitchen/categories';
  static const String kitchenHotDeals = '/api/kitchen/hot-deals';
  static const String kitchenRestaurants = '/api/kitchen/restaurants';
  static String kitchenRestaurant(String id) => '/api/kitchen/restaurants/$id';
  static String kitchenRestaurantOffers(String id) =>
      '/api/kitchen/restaurants/$id/offers';
  static String kitchenRestaurantMenu(String id) =>
      '/api/kitchen/restaurants/$id/menu';
  static const String kitchenSearch = '/api/kitchen/search';
  static const String kitchenFilters = '/api/kitchen/filters';
  static String kitchenMenuItem(String id) => '/api/kitchen/menu-items/$id';
  static String kitchenOftenOrdered(String id) =>
      '/api/kitchen/menu-items/$id/often-ordered';

  static const String kitchenCart = '/api/kitchen/cart';
  static const String kitchenCartAdd = '/api/kitchen/cart/add';
  static String kitchenCartUpdate(String id) => '/api/kitchen/cart/update/$id';
  static String kitchenCartRemove(String id) => '/api/kitchen/cart/remove/$id';
  static const String kitchenPromo = '/api/kitchen/promo/apply';
  static const String kitchenOrders = '/api/kitchen/orders';
  static const String kitchenCheckout = '/api/kitchen/orders/checkout';
  static const String kitchenPlaceOrder = '/api/kitchen/orders/place';
  static String kitchenOrderTrack(String id) => '/api/kitchen/orders/$id/track';
  static const String kitchenCreatePayment =
      '/api/kitchen/orders/create-payment';
  static String kitchenOrderCancel(String id) =>
      '/api/kitchen/orders/$id/cancel';
  static String kitchenOrderTip(String id) => '/api/kitchen/orders/$id/tip';
  static String kitchenOrderDriverChat(String id) =>
      '/api/kitchen/orders/$id/driver-chat';

  static const String kitchenWishlist = '/api/kitchen/wishlist';
  static const String kitchenFavoriteRestaurants =
      '/api/kitchen/favorites/restaurants';
  static String kitchenFavoriteRestaurant(String id) =>
      '/api/kitchen/favorites/restaurants/$id';
  static const String kitchenWishlistAdd = '/api/kitchen/wishlist/add';
  static const String kitchenWishlistCategories =
      '/api/kitchen/wishlist/categories';
  static String kitchenWishlistRemove(String id) =>
      '/api/kitchen/wishlist/remove/$id';

  // Enterprise V1 (Bearer = same Sanctum token as /api/*).
  static const String v1ServiceCategories = '/api/v1/services/categories';
  static const String v1ServiceListings = '/api/v1/services/listings';

  /// Quotation enquiry — used by the Service Enquiry form.
  static const String v1ServiceEnquiry = '/api/v1/services/enquiry';
}
