// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ws_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WsResponseImpl _$$WsResponseImplFromJson(Map<String, dynamic> json) =>
    _$WsResponseImpl(
      event: $enumDecode(_$EventTypeEnumMap, json['event'],
          unknownValue: EventType.unknown),
      message: json['message'] as String,
    );

Map<String, dynamic> _$$WsResponseImplToJson(_$WsResponseImpl instance) =>
    <String, dynamic>{
      'event': _$EventTypeEnumMap[instance.event]!,
      'message': instance.message,
    };

const _$EventTypeEnumMap = {
  EventType.paymentTransactionSuccess: 'payment_transaction_success',
  EventType.paymentMethodAdded: 'payment_method_added',
  EventType.airdropTransactionSuccess: 'airdrop_transaction_success',
  EventType.conversionRateUpdated: 'conversion_rate_updated',
  EventType.unknown: 'unknown',
};
