// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ConfigImpl _$$ConfigImplFromJson(Map<String, dynamic> json) => _$ConfigImpl(
      totalSupply: (json['total_supply'] as num).toInt(),
      symbol: json['symbol'] as String,
      tokenName: json['token_name'] as String,
      decimals: (json['decimals'] as num).toInt(),
      isPaused: json['is_paused'] as bool? ?? false,
      conversionRate: json['conversion_rate'] as num,
    );

Map<String, dynamic> _$$ConfigImplToJson(_$ConfigImpl instance) =>
    <String, dynamic>{
      'total_supply': instance.totalSupply,
      'symbol': instance.symbol,
      'token_name': instance.tokenName,
      'decimals': instance.decimals,
      'is_paused': instance.isPaused,
      'conversion_rate': instance.conversionRate,
    };
