// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'merchant_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MerchantModelImpl _$$MerchantModelImplFromJson(Map<String, dynamic> json) =>
    _$MerchantModelImpl(
      id: (json['id'] as num).toInt(),
      shop_front_image: json['shop_front_image'] as String,
      shop_name: json['shop_name'] as String,
      products:
          (json['products'] as List<dynamic>?)
              ?.map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      services:
          (json['services'] as List<dynamic>?)
              ?.map(
                (e) =>
                    RestaurantServiceModel.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
      business_nature: json['business_nature'] as String,
    );

Map<String, dynamic> _$$MerchantModelImplToJson(_$MerchantModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'shop_front_image': instance.shop_front_image,
      'shop_name': instance.shop_name,
      'products': instance.products,
      'services': instance.services,
      'business_nature': instance.business_nature,
    };
