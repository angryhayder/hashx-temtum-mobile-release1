

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tourist/data/restaurant_service_model/service_variant_model.dart';

part 'restaurant_service_model.freezed.dart';
part 'restaurant_service_model.g.dart';

@freezed
class RestaurantServiceModel with _$RestaurantServiceModel{
  factory RestaurantServiceModel({
    required int id,
    required int merchant_id,
    required String product_type,
    required String product_code,
    required String public_name,
    required String short_description,
    required String full_description,
    required String status,
    required String hero_image,
    String? category,
    String? alt_text,
    @Default([]) List<String> gallery,
    @Default([]) List<String> ingredient_list,
    @Default([]) List<String> dietary_tags,
    required String side_origin,
    required String serving_size,
    required String garnish,
    required double base_price,
    @Default([]) List<ServiceVariantModel> price_variants,
    required String prep_time,
    @Default([]) List<ServiceVariantModel> suggested_addons,
    @Default([]) List<ServiceVariantModel> beverage_pairings,
    required String allergy_disclaimer,
    required String special_order_rules,
    required String cancellation_window,
    required bool is_favorite,
    required double rating
})=_RestaurantServiceModel;

  factory RestaurantServiceModel.fromJson(Map<String,dynamic>json)=>_$RestaurantServiceModelFromJson(json);
}