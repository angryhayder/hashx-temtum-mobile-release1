import 'dart:convert';

import 'package:tourist/models/basket/basket_model.dart';
import 'package:tourist/models/experience/experience_model.dart';
import 'package:tourist/models/favourite_model/favourite_model.dart';
import 'package:tourist/models/home_data/home_data.dart';
import 'package:tourist/models/merchant/merchant_model.dart';
import 'package:tourist/models/shop/shop_model.dart';

import '../models/app_exception.dart';
import '../utils/api_client.dart';
import '../utils/endpoints.dart';

class HomeService {
  Future<List<MerchantModel>> getFastestRestaurantsNearYou(
    double lat,
    double lng,
  ) async {
    final result = await ApiClient.get(
      Endpoints.fastestNearYou(lat, lng),
      isAuthRequired: true,
    );

    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return (data['result']['restaurants'] as List)
          .map((restaurant) => MerchantModel.fromJson(restaurant))
          .toList();
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }

  Future<List<MerchantModel>> getTodaysOffer() async {
    final result = await ApiClient.get(
      Endpoints.todaysOffer,
      isAuthRequired: true,
    );

    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return (data['result'] as List)
          .map((restaurant) => MerchantModel.fromJson(restaurant))
          .toList();
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }

  Future<List<MerchantModel>> getFeaturedRestaurants() async {
    final result = await ApiClient.get(
      Endpoints.featuredRestaurant,
      isAuthRequired: true,
    );

    final data = json.decode(result.body);
    if (result.statusCode == 200) {
      return (data['result'] as List)
          .map((restaurant) => MerchantModel.fromJson(restaurant))
          .toList();
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }

  Future<List<MerchantModel>> getRestaurants() async {
    final result = await ApiClient.get(
      Endpoints.restaurants,
      isAuthRequired: true,
    );

    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return (data['result'] as List)
          .map((restaurant) => MerchantModel.fromJson(restaurant))
          .toList();
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }

  Future<List<MerchantModel>> getNationalFavourite() async {
    final result = await ApiClient.get(
      Endpoints.nationalFavourite,
      isAuthRequired: true,
    );

    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return (data['result'] as List)
          .map((restaurant) => MerchantModel.fromJson(restaurant))
          .toList();
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }

  Future<List<MerchantModel>> getStoresNearYou(double lat, double lng) async {
    final result = await ApiClient.get(
      Endpoints.storesNearYou(lat, lng),
      isAuthRequired: true,
    );

    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return (data['result']['stores'] as List)
          .map((restaurant) => MerchantModel.fromJson(restaurant))
          .toList();
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }

  Future<List<MerchantModel>> getFeaturedGroceryStores() async {
    final result = await ApiClient.get(
      Endpoints.featuredGroceryStore,
      isAuthRequired: true,
    );

    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return (data['result'] as List)
          .map((restaurant) => MerchantModel.fromJson(restaurant))
          .toList();
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }

  Future<List<MerchantModel>> getStores(String filter) async {
    final result = await ApiClient.get(
      Endpoints.stores(filter),
      isAuthRequired: true,
    );

    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return (data['result'] as List)
          .map((restaurant) => MerchantModel.fromJson(restaurant))
          .toList();
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }

  Future<List<MerchantModel>> getTrySomethingNew() async {
    final result = await ApiClient.get(
      Endpoints.trySomethingNew,
      isAuthRequired: true,
    );

    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return (data['result'] as List)
          .map((restaurant) => MerchantModel.fromJson(restaurant))
          .toList();
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }

  Future<List<ShopModel>> getAllStores() async {
    final result = await ApiClient.get(
      Endpoints.allShops,
      isAuthRequired: true,
    );

    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return (data['result'] as List)
          .map((shop) => ShopModel.fromJson(shop))
          .toList();
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }

  Future<List<ExperienceModel>> getAllExperiences() async {
    final result = await ApiClient.get(
      Endpoints.experiences,
      isAuthRequired: true,
    );

    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return (data['result'] as List)
          .map((shop) => ExperienceModel.fromJson(shop))
          .toList();
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }

  Future<List<BasketModel>> getAllFavourites() async {
    final result = await ApiClient.get(
      Endpoints.favourites,
      isAuthRequired: true,
    );

    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return (data['result'] as List)
          .map((favourite) => BasketModel.fromJson(favourite))
          .toList();
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }

  Future<BasketModel> addToFavourite(FavouriteModel fav) async {
    final body = fav.toJson();
    final result = await ApiClient.post(
      Endpoints.favourites,
      isAuthRequired: true,
      body: body,
    );

    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return BasketModel.fromJson(data['result']);
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }

  Future<bool> removeFavourite(int id, String kind) async {
    final result = await ApiClient.delete(
      Endpoints.removeFavourite(id, kind),
      isAuthRequired: true,
    );

    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return true;
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }

  Future<HomeData> getHomData(double lat, double lng) async {
    final result = await ApiClient.get(
      Endpoints.homeData(lat, lng),
      isAuthRequired: true,
    );
    final data = json.decode(result.body);
    if (result.statusCode == 200) {
      return HomeData.fromJson(data['result']);
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }
}
