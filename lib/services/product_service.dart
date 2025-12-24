import 'dart:convert';
import 'package:tourist/models/app_exception.dart';
import 'package:tourist/models/cart/cart_model.dart';
import 'package:tourist/models/explore/category_model.dart';
import 'package:tourist/models/explore/restaurant/booking_request_model.dart';
import 'package:tourist/models/explore/shop/product_model.dart';
import 'package:tourist/models/merchant/merchant_model.dart';
import 'package:tourist/models/restaurant_service_model/restaurant_service_model.dart';
import 'package:tourist/utils/api_client.dart';
import 'package:tourist/utils/endpoints.dart';

class ProductService {
  Future<List<ProductModel>> getProductsByMerchant(int id) async {
    final result = await ApiClient.get(
      Endpoints.productsByMerchant(id),
      isAuthRequired: true,
    );

    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return List.from(
        data['result'],
      ).map((e) => ProductModel.fromJson(e)).toList();
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }

  Future<int> purchaseProducts(List<CartModel> items) async {
    final body = {
      "items": List.generate(items.length, (index) => items[index].toJson()),
    };

    final result = await ApiClient.post(
      Endpoints.purchaseProducts,
      isAuthRequired: true,
      body: body,
    );
    final data = json.decode(result.body);

    if (result.statusCode == 201) {
      return data['result']['id'];
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }

  Future<ProductModel> getProductsById(String id) async {
    final result = await ApiClient.get(
      Endpoints.productById(id),
      isAuthRequired: true,
    );

    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return ProductModel.fromJson(data['result']);
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }

  Future<MerchantModel> getMerchantData(String id) async {
    final result = await ApiClient.get(
      Endpoints.getMerchantData(id),
      isAuthRequired: true,
    );

    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return MerchantModel.fromJson(data['result']);
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }

  Future<List<RestaurantServiceModel>> getServicesByMerchant(int id) async {
    final result = await ApiClient.get(
      Endpoints.restaurantServicesByMerchant(id),
      isAuthRequired: true,
    );

    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return List.from(
        data['result'],
      ).map((e) => RestaurantServiceModel.fromJson(e)).toList();
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }

  Future<List<RestaurantServiceModel>> getServicesByMerchantFilter(
    int id,
    String filter,
  ) async {
    final result = await ApiClient.get(
      Endpoints.restaurantServicesByMerchantFilter(id, filter),
      isAuthRequired: true,
    );

    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return List.from(
        data['result'],
      ).map((e) => RestaurantServiceModel.fromJson(e)).toList();
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }

  Future<int> bookService(BookingRequest bookingRequest) async {
    final body = bookingRequest.toJson();

    final result = await ApiClient.post(
      Endpoints.bookService,
      isAuthRequired: true,
      body: body,
    );
    final data = json.decode(result.body);

    if (result.statusCode == 201) {
      return data['result']['id'];
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }

  Future<List<CategoryModel>> getShopCategories() async {
    final result = await ApiClient.get(
      Endpoints.shopCategories,
      isAuthRequired: true,
    );
    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      final categories = List.from(
        data,
      ).map((e) => CategoryModel.fromJson(e)).toList();
      categories.insert(0, CategoryModel(id: 0, label: "All"));

      return categories;
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }

  Future<List<CategoryModel>> getRestaurantCategories() async {
    final result = await ApiClient.get(
      Endpoints.restaurantCategories,
      isAuthRequired: true,
    );
    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      final categories = List.from(
        data,
      ).map((e) => CategoryModel.fromJson(e)).toList();
      categories.insert(0, CategoryModel(id: 0, label: "All"));

      return categories;
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }
}
