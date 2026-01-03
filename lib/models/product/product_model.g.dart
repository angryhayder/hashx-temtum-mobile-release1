// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProductModelImpl _$$ProductModelImplFromJson(Map<String, dynamic> json) =>
    _$ProductModelImpl(
      id: (json['id'] as num).toInt(),
      merchant_id: (json['merchant_id'] as num?)?.toInt(),
      name: json['name'] as String? ?? "",
      description: json['description'] as String? ?? "",
      category: json['category'] as String? ?? "",
      pricing: (json['pricing'] as num?)?.toDouble() ?? 0.0,
      images:
          (json['images'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      is_favorite: json['is_favorite'] as bool? ?? false,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      has_discount: json['has_discount'] as bool? ?? false,
      discount_type: json['discount_type'] as String? ?? "",
      discount_amount: (json['discount_amount'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$$ProductModelImplToJson(_$ProductModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'merchant_id': instance.merchant_id,
      'name': instance.name,
      'description': instance.description,
      'category': instance.category,
      'pricing': instance.pricing,
      'images': instance.images,
      'is_favorite': instance.is_favorite,
      'rating': instance.rating,
      'has_discount': instance.has_discount,
      'discount_type': instance.discount_type,
      'discount_amount': instance.discount_amount,
    };
