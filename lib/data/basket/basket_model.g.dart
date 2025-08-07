// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'basket_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BasketModelImpl _$$BasketModelImplFromJson(Map<String, dynamic> json) =>
    _$BasketModelImpl(
      id: (json['id'] as num).toInt(),
      items_count: (json['items_count'] as num).toInt(),
      merchant: BasketMerchantModel.fromJson(
          json['merchant'] as Map<String, dynamic>),
      items: (json['items'] as List<dynamic>)
          .map((e) => BasketItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$BasketModelImplToJson(_$BasketModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'items_count': instance.items_count,
      'merchant': instance.merchant,
      'items': instance.items,
    };
