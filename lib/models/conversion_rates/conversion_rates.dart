



import 'package:freezed_annotation/freezed_annotation.dart';

part 'conversion_rates.freezed.dart';
part 'conversion_rates.g.dart';

@freezed
class ConversionRates with _$ConversionRates{
  factory ConversionRates({
    required String currency,
    required double rate
})=_ConversionRates;

  factory ConversionRates.fromJson(Map<String,dynamic>json) => _$ConversionRatesFromJson(json);
}