// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'financial_information.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FinancialInformationImpl _$$FinancialInformationImplFromJson(
        Map<String, dynamic> json) =>
    _$FinancialInformationImpl(
      sourceOfFunds: $enumDecode(_$SourceOfFundsEnumMap, json['sourceOfFunds']),
      estimatedAnnualIncome: json['estimatedAnnualIncome'] as String,
    );

Map<String, dynamic> _$$FinancialInformationImplToJson(
        _$FinancialInformationImpl instance) =>
    <String, dynamic>{
      'sourceOfFunds': _$SourceOfFundsEnumMap[instance.sourceOfFunds]!,
      'estimatedAnnualIncome': instance.estimatedAnnualIncome,
    };

const _$SourceOfFundsEnumMap = {
  SourceOfFunds.employment: 'employment',
  SourceOfFunds.savings: 'savings',
  SourceOfFunds.investments: 'investments',
  SourceOfFunds.crypto: 'crypto',
};
