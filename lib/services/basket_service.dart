import 'dart:convert';
import 'package:tourist/data/app_exception.dart';
import 'package:tourist/data/basket/basket_model.dart';
import 'package:tourist/data/cart/cart_model.dart';
import 'package:tourist/data/explore/category_model.dart';
import 'package:tourist/data/explore/restaurant/booking_request_model.dart';
import 'package:tourist/data/explore/restaurant/service_model.dart';
import 'package:tourist/data/explore/shop/product_model.dart';
import 'package:tourist/utils/api_client.dart';
import 'package:tourist/utils/endpoints.dart';

class BasketService {
  Future<int> addToBasket(int productId, int quantity) async {
    final body = {
      "items": [
        {"product_id": productId, "quantity": quantity}
      ]
    };
    final result = await ApiClient.post(Endpoints.addToBasket,
        isAuthRequired: true, body: body);
    final data = json.decode(result.body);

    if (result.statusCode == 201) {
      return data['result']['id'];
    } else {
      throw AppException(
          errorCode: result.statusCode,
          message: data['error'] ?? "Unknown Error!");
    }
  }

  Future<List<BasketsModel>> getTouristBasket() async {
    final result = await ApiClient.get(
        Endpoints.touristBasket, isAuthRequired: true);

    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return List.from(data['result'])
          .map((e) => BasketsModel.fromJson(e))
          .toList();
    } else {
      throw AppException(errorCode: result.statusCode,
          message: data['error'] ?? "Unknown Error!");
    }
  }

}
