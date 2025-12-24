import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_receipt.freezed.dart';
part 'transaction_receipt.g.dart';

@freezed
class TransactionReceipt with _$TransactionReceipt {
  factory TransactionReceipt({
    required int amount,
    @Default("") String currency,
    @Default("") String hash,
    @Default(0.0) double rate,
    @Default("") String status,
    @Default("") String created_at,
  }) = _TransactionReceipt;

  factory TransactionReceipt.fromJson(Map<String, dynamic> json) =>
      _$TransactionReceiptFromJson(json);
}
