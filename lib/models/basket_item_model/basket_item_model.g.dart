// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'basket_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BasketItemModelImpl _$$BasketItemModelImplFromJson(
        Map<String, dynamic> json) =>
    _$BasketItemModelImpl(
      id: (json['id'] as num).toInt(),
      product: json['product'] == null
          ? null
          : ProductModel.fromJson(json['product'] as Map<String, dynamic>),
      service: json['service'] == null
          ? null
          : RestaurantServiceModel.fromJson(
              json['service'] as Map<String, dynamic>),
      quantity: (json['quantity'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$BasketItemModelImplToJson(
        _$BasketItemModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'product': instance.product,
      'service': instance.service,
      'quantity': instance.quantity,
    };
