import 'package:freezed_annotation/freezed_annotation.dart';

part 'financial_information.freezed.dart';
part 'financial_information.g.dart';

enum SourceOfFunds {
  @JsonValue("employment")
  employment("Employment"),
  @JsonValue("savings")
  savings("Savings"),
  @JsonValue("investments")
  investments("Investments"),
  @JsonValue("crypto")
  crypto("Crypto");

  final String title;

  const SourceOfFunds(this.title);
}

@freezed
class FinancialInformation with _$FinancialInformation {
  const factory FinancialInformation({
    required SourceOfFunds sourceOfFunds,
    required String estimatedAnnualIncome,
  }) = _FinancialInformation;

  factory FinancialInformation.fromJson(Map<String, Object?> json) =>
      _$FinancialInformationFromJson(json);
}
