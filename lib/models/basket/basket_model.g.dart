// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'basket_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BasketModelImpl _$$BasketModelImplFromJson(Map<String, dynamic> json) =>
    _$BasketModelImpl(
      id: (json['id'] as num).toInt(),
      items_count: (json['items_count'] as num?)?.toInt() ?? 0,
      total: (json['total'] as num?)?.toDouble() ?? 0.0,
      service_fees: (json['service_fees'] as num?)?.toDouble() ?? 0.0,
      merchant: BasketMerchantModel.fromJson(
        json['merchant'] as Map<String, dynamic>,
      ),
      data: json['data'] == null
          ? null
          : RestaurantServiceData.fromJson(
              json['data'] as Map<String, dynamic>,
            ),
      items: (json['items'] as List<dynamic>)
          .map((e) => BasketItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      tx_hash: json['tx_hash'] as String? ?? "",
      previous_balance: (json['previous_balance'] as num?)?.toDouble() ?? 0.0,
      new_balance: (json['new_balance'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$$BasketModelImplToJson(_$BasketModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'items_count': instance.items_count,
      'total': instance.total,
      'service_fees': instance.service_fees,
      'merchant': instance.merchant,
      'data': instance.data,
      'items': instance.items,
      'tx_hash': instance.tx_hash,
      'previous_balance': instance.previous_balance,
      'new_balance': instance.new_balance,
    };
