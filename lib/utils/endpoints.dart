class Endpoints {
  Endpoints._();

  static const kyc = "/tourist/register/kyc";
  static const register = "/tourist/register";
  static const login = "/tourist/login";
  static const me = "/tourist";
  static const paymentMethods = "/tourist/payment-methods";
  static const purchase = "/tx/purchase";
  static const config = "/config";
  static String transactions(int page) => "/tourist/tx?page=$page";
  static String productsByMerchant(int id)=>'/products/merchant/$id';
  static String restaurantServicesByMerchant(int id)=>'/restaurant-service/merchant/$id';
  static String productById(String id)=>'/products/$id';
  static String purchaseProducts ='/tx/purchase-product';
  static String bookService ='/restaurant-reservation';
  static String shopCategories ='/tourist/shop-categories';
  static String restaurantCategories ='/tourist/restaurant-categories';
  static String shopNature ='/tourist/shop-nature';
  static String ordersHistory ='/tourist/orders';
  static String reservationHistory ='/restaurant-reservation/tourist';


}
