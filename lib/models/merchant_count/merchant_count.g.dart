// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'merchant_count.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MerchantCountImpl _$$MerchantCountImplFromJson(Map<String, dynamic> json) =>
    _$MerchantCountImpl(
      shops: (json['shops'] as num).toInt(),
      restaurants: (json['restaurants'] as num).toInt(),
    );

Map<String, dynamic> _$$MerchantCountImplToJson(_$MerchantCountImpl instance) =>
    <String, dynamic>{
      'shops': instance.shops,
      'restaurants': instance.restaurants,
    };
