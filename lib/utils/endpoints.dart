class Endpoints {
  Endpoints._();

  static const kyc = "/tourist/register/kyc";
  static const register = "/tourist/register";
  static const login = "/tourist/login";
  static const me = "/tourist";
  static const paymentMethods = "/tourist/payment-methods";
  static const purchase = "/tx/purchase";
  static const config = "/config";
  static const conversionRates = "/config/conversion-rates";
  static String transactions(int page) => "/tourist/tx?page=$page";
  static String productsByMerchant(int id) => '/products/merchant/$id';
  static String restaurantServicesByMerchant(int id) =>
      '/restaurant-service/merchant/$id';
  static String restaurantServicesByMerchantFilter(int id, String filter) =>
      '/restaurant-service/merchant/$id';
  static String productById(String id) => '/products/$id';
  static String getMerchantData(String id) =>
      '/tourist/get-merchant-models/$id';
  static String purchaseProducts = '/tx/purchase-product';
  static String bookService = '/restaurant-reservation';
  static String shopCategories = '/tourist/shop-categories';
  static String restaurantCategories = '/tourist/restaurant-categories';
  static String shopNature = '/tourist/shop-nature';
  static String ordersHistory = '/tourist/orders';
  static String reservationHistory = '/restaurant-reservation/tourist';

  static String fastestNearYou(double lat, double lng) =>
      '/merchant/fastest?lat=$lat&lng=$lng';
  static String storesNearYou(double lat, double lng) =>
      '/merchant/near-you?lat=$lat&lng=$lng';
  static String todaysOffer = '/merchant/todays-offer';
  static String featuredRestaurant = '/merchant/featured';
  static String restaurants = '/tourist/restaurants';
  static String nationalFavourite = '/merchant/national-favourite';
  static String featuredGroceryStore = '/products/grouped/merchant';
  static String stores(String filter) => '/tourist/shops$filter';
  static String trySomethingNew = '/merchant/try-something-new';

  static String homeData(double lat, double lng) =>
      '/merchant/home-data?lat=$lat&lng=$lng';
  static String search(String query) => '/merchant/search?query=$query';

  static String products(String filter) => '/products$filter';
  static String services(String filter) => '/restaurant-service$filter';

  static String allShops = '/tourist/shops';
  static String experiences = '/experiences';
  static String merchantCount = '/tourist/merchants/count';

  static String favourites = '/favorites';
  static String removeFavourite(int id, String kind) =>
      '/favorites/items/$id?kind=$kind';

  static String addToBasket = '/baskets';
  static String deleteBasketItem(int itemId) => '/baskets/items/$itemId';
  static String updateBasketItemQuantity(int itemId) =>
      '/baskets/items/$itemId';
  static String updateBasket(int basketId) => '/baskets/$basketId';
  static String touristBasket = '/baskets';
  static String basketHistory = '/baskets/history';
  static String purchaseBasket(int basketId) => '/baskets/purchase/$basketId';
  static String deleteBasket(int basketId) => '/baskets/$basketId';
  static String transactionReceipt(int txnId) => '/tx/receipt/$txnId';

  static String getRestaurantServiceById(int serviceId) =>
      '/restaurant-service/tourist/$serviceId';
  static String getRestaurantServices(int merchantId, String filter) =>
      '/restaurant-service/merchant/$merchantId$filter';
}
