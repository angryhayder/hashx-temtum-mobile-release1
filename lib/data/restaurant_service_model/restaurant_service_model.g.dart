// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'restaurant_service_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RestaurantServiceModelImpl _$$RestaurantServiceModelImplFromJson(
        Map<String, dynamic> json) =>
    _$RestaurantServiceModelImpl(
      id: (json['id'] as num).toInt(),
      merchant_id: (json['merchant_id'] as num).toInt(),
      product_type: json['product_type'] as String? ?? "",
      product_code: json['product_code'] as String? ?? "",
      public_name: json['public_name'] as String? ?? "",
      short_description: json['short_description'] as String? ?? "",
      full_description: json['full_description'] as String? ?? "",
      status: json['status'] as String? ?? "",
      hero_image: json['hero_image'] as String? ?? "",
      category: json['category'] as String?,
      alt_text: json['alt_text'] as String?,
      gallery: (json['gallery'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      ingredient_list: (json['ingredient_list'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      dietary_tags: (json['dietary_tags'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      side_origin: json['side_origin'] as String? ?? "",
      serving_size: json['serving_size'] as String? ?? "",
      garnish: json['garnish'] as String?,
      base_price: (json['base_price'] as num?)?.toDouble() ?? 0.0,
      price_variants: (json['price_variants'] as List<dynamic>?)
              ?.map((e) =>
                  ServiceVariantModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      prep_time: json['prep_time'] as String? ?? "",
      suggested_addons: (json['suggested_addons'] as List<dynamic>?)
              ?.map((e) =>
                  ServiceVariantModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      beverage_pairings: (json['beverage_pairings'] as List<dynamic>?)
              ?.map((e) =>
                  ServiceVariantModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      allergy_disclaimer: json['allergy_disclaimer'] as String? ?? "",
      special_order_rules: json['special_order_rules'] as String? ?? "",
      cancellation_window: json['cancellation_window'] as String? ?? "",
      is_favorite: json['is_favorite'] as bool,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$$RestaurantServiceModelImplToJson(
        _$RestaurantServiceModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'merchant_id': instance.merchant_id,
      'product_type': instance.product_type,
      'product_code': instance.product_code,
      'public_name': instance.public_name,
      'short_description': instance.short_description,
      'full_description': instance.full_description,
      'status': instance.status,
      'hero_image': instance.hero_image,
      'category': instance.category,
      'alt_text': instance.alt_text,
      'gallery': instance.gallery,
      'ingredient_list': instance.ingredient_list,
      'dietary_tags': instance.dietary_tags,
      'side_origin': instance.side_origin,
      'serving_size': instance.serving_size,
      'garnish': instance.garnish,
      'base_price': instance.base_price,
      'price_variants': instance.price_variants,
      'prep_time': instance.prep_time,
      'suggested_addons': instance.suggested_addons,
      'beverage_pairings': instance.beverage_pairings,
      'allergy_disclaimer': instance.allergy_disclaimer,
      'special_order_rules': instance.special_order_rules,
      'cancellation_window': instance.cancellation_window,
      'is_favorite': instance.is_favorite,
      'rating': instance.rating,
    };
