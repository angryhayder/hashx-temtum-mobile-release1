// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'config.freezed.dart';
part 'config.g.dart';

@freezed
class Config with _$Config {
  const factory Config({
    @JsonKey(name: "total_supply") required int totalSupply,
    required String symbol,
    @JsonKey(name: "token_name") required String tokenName,
    required int decimals,
    @Default(false) @JsonKey(name: "is_paused") bool isPaused,
    @JsonKey(name: "conversion_rate") required num conversionRate,
  }) = _Config;

  factory Config.fromJson(Map<String, Object?> json) => _$ConfigFromJson(json);
}
