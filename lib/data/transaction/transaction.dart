// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction.freezed.dart';
part 'transaction.g.dart';

enum TransactionAction {
  @JsonValue("purchase-token")
  purchaseToken("purchase-token"),
  @JsonValue("purchase-product")
  purchaseProduct("purchase-product"),
  @JsonValue("airdrop")
  airdrop("Airdrop"),
  @JsonValue("reservation")
  reservation("Reservation"),
  @JsonValue("transfer")
  transfer("transfer"),
  unknown("Unknown");

  final String title;
  const TransactionAction(this.title);
}

@freezed
class Transaction with _$Transaction {
  const factory Transaction({
    required int id,
    required String from,
    required String to,
    required int amount,
    required String hash,
    @JsonKey(unknownEnumValue: TransactionAction.unknown)
    required TransactionAction action,
    required String timestamp,
    @JsonKey(name: "conversion_rate") required num conversionRate,
  }) = _Transaction;

  factory Transaction.fromJson(Map<String, Object?> json) =>
      _$TransactionFromJson(json);
}


/*
   {
            "id": 108,
            "from": "0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266",
            "to": "0xcC18362994E464898C2dE21C46132456Ef6111EA",
            "amount": 2,
            "hash": "0xe52558047450840a229e1fa0616f9b9dd942f8c90cb39027c499e04c170f1483",
            "action": "purchase",
            "timestamp": "2024-09-24T13:55:48.876149Z",
            "conversion_rate": 3
        },

*/