// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'ws_response.freezed.dart';
part 'ws_response.g.dart';

enum EventType {
  @JsonValue("payment_transaction_success")
  paymentTransactionSuccess,
  @JsonValue("payment_method_added")
  paymentMethodAdded,
  @JsonValue("airdrop_transaction_success")
  airdropTransactionSuccess,
  @JsonValue("conversion_rate_updated")
  conversionRateUpdated,
  unknown;
}

@freezed
class WsResponse with _$WsResponse {
  const factory WsResponse({
    @JsonKey(unknownEnumValue: EventType.unknown) required EventType event,
    required String message,
  }) = _WsResponse;

  factory WsResponse.fromJson(Map<String, Object?> json) =>
      _$WsResponseFromJson(json);
}
