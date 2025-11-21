import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tourist/models/experience/experience_model.dart';
import 'package:tourist/models/merchant/merchant_model.dart';
import 'package:tourist/models/shop/shop_model.dart';

part 'home_data.freezed.dart';
part 'home_data.g.dart';

@freezed
class HomeData with _$HomeData {
  const factory HomeData({
    @JsonKey(name: "fastest_restaurant_near_you")
    required RestaurantStoreGroup fastestRestaurantNearYou,

    @JsonKey(name: "todays_offer")
    required List<MerchantModel> todaysOffer,

    @JsonKey(name: "featured_restaurants")
    required List<MerchantModel> featuredRestaurants,

    @JsonKey(name: "national_favourites")
    required List<MerchantModel> nationalFavourites,

    @JsonKey(name: "stores_near_you")
    required RestaurantStoreGroup storesNearYou,

    @JsonKey(name: "try_something_new")
    required List<MerchantModel> trySomethingNew,

    @JsonKey(name: "featured_grocery_stores")
    required List<MerchantModel> featuredGroceryStores,

    @JsonKey(name: "all_shops")
    required List<ShopModel> allShops,

    @JsonKey(name: "all_experiences")
    required List<ExperienceModel> allExperiences,
  }) = _HomeData;

  factory HomeData.fromJson(Map<String, dynamic> json) =>
      _$HomeDataFromJson(json);
}

@freezed
class RestaurantStoreGroup with _$RestaurantStoreGroup {
  const factory RestaurantStoreGroup({
    required List<MerchantModel> stores,
    required List<MerchantModel> restaurants,
  }) = _RestaurantStoreGroup;

  factory RestaurantStoreGroup.fromJson(Map<String, dynamic> json) =>
      _$RestaurantStoreGroupFromJson(json);
}