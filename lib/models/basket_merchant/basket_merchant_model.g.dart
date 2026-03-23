// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'basket_merchant_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BasketMerchantModelImpl _$$BasketMerchantModelImplFromJson(
        Map<String, dynamic> json) =>
    _$BasketMerchantModelImpl(
      id: (json['id'] as num).toInt(),
      first_name: json['first_name'] as String? ?? "",
      last_name: json['last_name'] as String? ?? "",
      shopname: json['shopname'] as String? ?? "",
      business_nature: json['business_nature'] as String? ?? "",
      front_image: json['front_image'] as String? ?? "",
    );

Map<String, dynamic> _$$BasketMerchantModelImplToJson(
        _$BasketMerchantModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'first_name': instance.first_name,
      'last_name': instance.last_name,
      'shopname': instance.shopname,
      'business_nature': instance.business_nature,
      'front_image': instance.front_image,
    };
