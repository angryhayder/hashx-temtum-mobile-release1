import 'dart:convert';
import 'package:tourist/models/restaurant_service_model/restaurant_service_model.dart';

import '../models/app_exception.dart';
import '../utils/api_client.dart';
import '../utils/endpoints.dart';

class RestaurantService {
  Future<RestaurantServiceModel> getRestaurantServiceById(int serviceId) async {
    final result = await ApiClient.get(
      Endpoints.getRestaurantServiceById(serviceId),
      isAuthRequired: true,
    );
    final data = json.decode(result.body);

    print(data);
    if (result.statusCode == 200) {
      return RestaurantServiceModel.fromJson(data['result']);
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }

  Future<List<RestaurantServiceModel>> getRestaurantServices(
    int merchantId,
    String filter,
  ) async {
    final result = await ApiClient.get(
      Endpoints.getRestaurantServices(merchantId, filter),
      isAuthRequired: true,
    );
    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return (data['result'] as List)
          .map((result) => RestaurantServiceModel.fromJson(result))
          .toList();
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }
}
