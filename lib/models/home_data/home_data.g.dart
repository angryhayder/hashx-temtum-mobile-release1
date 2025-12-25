// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HomeDataImpl _$$HomeDataImplFromJson(Map<String, dynamic> json) =>
    _$HomeDataImpl(
      fastestRestaurantNearYou: RestaurantStoreGroup.fromJson(
          json['fastest_restaurant_near_you'] as Map<String, dynamic>),
      todaysOffer: (json['todays_offer'] as List<dynamic>)
          .map((e) => MerchantModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      featuredRestaurants: (json['featured_restaurants'] as List<dynamic>)
          .map((e) => MerchantModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      nationalFavourites: (json['national_favourites'] as List<dynamic>)
          .map((e) => MerchantModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      storesNearYou: RestaurantStoreGroup.fromJson(
          json['stores_near_you'] as Map<String, dynamic>),
      trySomethingNew: (json['try_something_new'] as List<dynamic>)
          .map((e) => MerchantModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      featuredGroceryStores: (json['featured_grocery_stores'] as List<dynamic>)
          .map((e) => MerchantModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      allShops: (json['all_shops'] as List<dynamic>)
          .map((e) => ShopModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      allExperiences: (json['all_experiences'] as List<dynamic>)
          .map((e) => ExperienceModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$HomeDataImplToJson(_$HomeDataImpl instance) =>
    <String, dynamic>{
      'fastest_restaurant_near_you': instance.fastestRestaurantNearYou,
      'todays_offer': instance.todaysOffer,
      'featured_restaurants': instance.featuredRestaurants,
      'national_favourites': instance.nationalFavourites,
      'stores_near_you': instance.storesNearYou,
      'try_something_new': instance.trySomethingNew,
      'featured_grocery_stores': instance.featuredGroceryStores,
      'all_shops': instance.allShops,
      'all_experiences': instance.allExperiences,
    };

_$RestaurantStoreGroupImpl _$$RestaurantStoreGroupImplFromJson(
        Map<String, dynamic> json) =>
    _$RestaurantStoreGroupImpl(
      stores: (json['stores'] as List<dynamic>)
          .map((e) => MerchantModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      restaurants: (json['restaurants'] as List<dynamic>)
          .map((e) => MerchantModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$RestaurantStoreGroupImplToJson(
        _$RestaurantStoreGroupImpl instance) =>
    <String, dynamic>{
      'stores': instance.stores,
      'restaurants': instance.restaurants,
    };
