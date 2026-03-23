// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_receipt.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TransactionReceiptImpl _$$TransactionReceiptImplFromJson(
        Map<String, dynamic> json) =>
    _$TransactionReceiptImpl(
      amount: (json['amount'] as num).toInt(),
      currency: json['currency'] as String? ?? "",
      hash: json['hash'] as String? ?? "",
      rate: (json['rate'] as num?)?.toDouble() ?? 0.0,
      status: json['status'] as String? ?? "",
      created_at: json['created_at'] as String? ?? "",
    );

Map<String, dynamic> _$$TransactionReceiptImplToJson(
        _$TransactionReceiptImpl instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'currency': instance.currency,
      'hash': instance.hash,
      'rate': instance.rate,
      'status': instance.status,
      'created_at': instance.created_at,
    };
