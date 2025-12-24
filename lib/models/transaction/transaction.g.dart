// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TransactionImpl _$$TransactionImplFromJson(Map<String, dynamic> json) =>
    _$TransactionImpl(
      id: (json['id'] as num).toInt(),
      from: json['from'] as String,
      to: json['to'] as String,
      amount: (json['amount'] as num).toInt(),
      hash: json['hash'] as String,
      action: $enumDecode(
        _$TransactionActionEnumMap,
        json['action'],
        unknownValue: TransactionAction.unknown,
      ),
      timestamp: json['timestamp'] as String,
      conversionRate: json['conversion_rate'] as num,
    );

Map<String, dynamic> _$$TransactionImplToJson(_$TransactionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'from': instance.from,
      'to': instance.to,
      'amount': instance.amount,
      'hash': instance.hash,
      'action': _$TransactionActionEnumMap[instance.action]!,
      'timestamp': instance.timestamp,
      'conversion_rate': instance.conversionRate,
    };

const _$TransactionActionEnumMap = {
  TransactionAction.purchaseToken: 'purchase-token',
  TransactionAction.purchaseProduct: 'purchase-product',
  TransactionAction.airdrop: 'airdrop',
  TransactionAction.reservation: 'reservation',
  TransactionAction.transfer: 'transfer',
  TransactionAction.unknown: 'unknown',
};
