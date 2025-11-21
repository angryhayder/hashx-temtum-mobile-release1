import 'dart:convert';
import 'package:tourist/models/app_exception.dart';
import 'package:tourist/models/basket/basket_model.dart';
import 'package:tourist/models/cart/cart_model.dart';
import 'package:tourist/models/explore/category_model.dart';
import 'package:tourist/models/explore/restaurant/booking_request_model.dart';
import 'package:tourist/models/explore/restaurant/service_model.dart';
import 'package:tourist/models/explore/shop/product_model.dart';
import 'package:tourist/models/restaurant_service_model/service_variant_model.dart';
import 'package:tourist/utils/api_client.dart';
import 'package:tourist/utils/endpoints.dart';

class BasketService {
  Future<BasketModel> addToBasket(int productId, int quantity) async {
    final body = {
      "items": [
        {"product_id": productId, "quantity": quantity}
      ]
    };

    final result = await ApiClient.post(Endpoints.addToBasket,
        isAuthRequired: true, body: body);
    final data = json.decode(result.body);

    if (result.statusCode == 201) {
      return BasketModel.fromJson(data['result']);
    } else {
      throw AppException(
          errorCode: result.statusCode,
          message: data['error'] ?? "Unknown Error!");
    }
  }

  Future<BasketModel> addServiceToBasket(int serviceId, int quantity,
      List<String> addOns, List<String> beverages) async {
    final body = {
      "items": [
        {
          "service_id": serviceId,
          "quantity": quantity,
          "models": {
            "add_ons": addOns,
            "beverage_pairings": beverages,
          }
        }
      ]
    };

    final result = await ApiClient.post(Endpoints.addToBasket,
        isAuthRequired: true, body: body);
    final data = json.decode(result.body);

    if (result.statusCode == 201) {
      return BasketModel.fromJson(data['result']);
    } else {
      throw AppException(
          errorCode: result.statusCode,
          message: data['error'] ?? "Unknown Error!");
    }
  }

  Future<bool> updateBasketItemQuantity(int itemId, int quantity) async {
    final body = {"quantity": quantity};

    final result = await ApiClient.put(
        Endpoints.updateBasketItemQuantity(itemId),
        isAuthRequired: true,
        body: body);
    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return true;
    } else {
      throw AppException(
          errorCode: result.statusCode,
          message: data['error'] ?? "Unknown Error!");
    }
  }

  Future<bool> updateBasket(
      int basketId, String from, String to, int guestsCount) async {
    final body = {
      "models": {"from": from, "to": to, "guests_count": guestsCount}
    };

    final result = await ApiClient.put(Endpoints.updateBasket(basketId),
        isAuthRequired: true, body: body);
    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return true;
    } else {
      throw AppException(
          errorCode: result.statusCode,
          message: data['error'] ?? "Unknown Error!");
    }
  }

  Future<bool> deleteBasketItem(int itemId) async {
    final result = await ApiClient.delete(Endpoints.deleteBasketItem(itemId),
        isAuthRequired: true);
    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return true;
    } else {
      throw AppException(
          errorCode: result.statusCode,
          message: data['error'] ?? "Unknown Error!");
    }
  }

  Future<List<BasketModel>> getTouristBasket() async {
    final result =
        await ApiClient.get(Endpoints.touristBasket, isAuthRequired: true);
    print("🟢 Response status: ${result.statusCode}");
    print("📦 Response body: ${result.body}");
    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return List.from(data['result'])
          .map((e) => BasketModel.fromJson(e))
          .toList();
    } else {
      throw AppException(
          errorCode: result.statusCode,
          message: data['error'] ?? "Unknown Error from getTouristBasket!");
    }
  }

  Future<BasketModel> purchaseBasket(int basketId) async {
    final result = await ApiClient.post(Endpoints.purchaseBasket(basketId),
        isAuthRequired: true);

    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return BasketModel.fromJson(data['result']);
    } else {
      throw AppException(
          errorCode: result.statusCode,
          message: data['error'] ?? "Unknown Error!");
    }
  }

  Future<bool> deleteBasket(int basketId) async {
    final result = await ApiClient.delete(Endpoints.deleteBasket(basketId),
        isAuthRequired: true);

    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return true;
    } else {
      throw AppException(
          errorCode: result.statusCode,
          message: data['error'] ?? "Unknown Error!");
    }
  }

  Future<List<BasketModel>> getBasketHistory() async {
    final result =
        await ApiClient.get(Endpoints.basketHistory, isAuthRequired: true);

    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return List.from(data['result'])
          .map((e) => BasketModel.fromJson(e))
          .toList();
    } else {
      throw AppException(
          errorCode: result.statusCode,
          message: data['error'] ?? "Unknown Error!");
    }
  }
}
