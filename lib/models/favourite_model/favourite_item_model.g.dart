// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favourite_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FavouriteItemModelImpl _$$FavouriteItemModelImplFromJson(
        Map<String, dynamic> json) =>
    _$FavouriteItemModelImpl(
      product_id: (json['product_id'] as num?)?.toInt(),
      quantity: (json['quantity'] as num).toInt(),
      service_id: (json['service_id'] as num?)?.toInt(),
      add_ons: (json['add_ons'] as List<dynamic>?)
          ?.map((e) => ServiceVariantModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      beverage_pairings: (json['beverage_pairings'] as List<dynamic>?)
          ?.map((e) => ServiceVariantModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$FavouriteItemModelImplToJson(
        _$FavouriteItemModelImpl instance) =>
    <String, dynamic>{
      'product_id': instance.product_id,
      'quantity': instance.quantity,
      'service_id': instance.service_id,
      'add_ons': instance.add_ons,
      'beverage_pairings': instance.beverage_pairings,
    };
