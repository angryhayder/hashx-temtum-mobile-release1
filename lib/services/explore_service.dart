import 'dart:convert';
import 'package:tourist/data/app_exception.dart';
import 'package:tourist/data/explore/category_model.dart';
import 'package:tourist/data/explore/explore_service_model.dart';
import 'package:tourist/utils/api_client.dart';
import 'package:tourist/utils/endpoints.dart';

class ExploreService {
  Future<List<ExploreServiceModel>> getShops(String type) async {
    final result = await ApiClient.get(
      Endpoints.shopNature,
      isAuthRequired: true,
      queryParams: {
        "business_nature": type,
      },
    );
    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return List.from(data['result'])
          .map((e) => ExploreServiceModel.fromJson(e))
          .toList();
    } else {
      throw AppException(
          errorCode: result.statusCode,
          message: data['error'] ?? "Unknown Error!");
    }
  }
}
