import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tourist/models/restaurant_service_model/service_variant_model.dart';

part 'restaurant_service_model.freezed.dart';
part 'restaurant_service_model.g.dart';

@freezed
class RestaurantServiceModel with _$RestaurantServiceModel {
  factory RestaurantServiceModel({
    required int id,
    required int merchant_id,
    @Default("") String product_type,
    @Default("") String product_code,
    @Default("") String public_name,
    @Default("") String short_description,
    @Default("") String full_description,
    @Default("") String status,
    @Default("") String hero_image,
    String? category,
    String? alt_text,
    @Default([]) List<String> gallery,
    @Default([]) List<String> ingredient_list,
    @Default([]) List<String> dietary_tags,
    @Default("") String side_origin,
    @Default("") String serving_size,
    String? garnish,
    @Default(0.0) double base_price,
    @Default([]) List<ServiceVariantModel> price_variants,
    @Default("") String prep_time,
    @Default([]) List<ServiceVariantModel> suggested_addons,
    @Default([]) List<ServiceVariantModel> beverage_pairings,
    @Default("") String allergy_disclaimer,
    @Default("") String special_order_rules,
    @Default("") String cancellation_window,
    required bool is_favorite,
    @Default(0.0) double rating,
  }) = _RestaurantServiceModel;

  factory RestaurantServiceModel.fromJson(Map<String, dynamic> json) =>
      _$RestaurantServiceModelFromJson(json);
}
