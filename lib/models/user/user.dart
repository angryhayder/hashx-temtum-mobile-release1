// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tourist/models/personal_information/personal_information.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
class User with _$User {
  const factory User({
    required int id,
    required String email,
    required String phone,
    String? firstname,
    String? lastname,
    String? birthdate,
    String? nationality,
    Gender? gender,
    String? address1,
    String? city,
    String? state,
    String? country,
    int? zipcode,
    @Default(0) int balance,
    @JsonKey(name: "source_of_funds") String? sourceOfFunds,
    @JsonKey(name: "estimated_annual_income") String? estimatedAnnualIncome,
    @JsonKey(name: "id_document") String? idDocument,
    @JsonKey(name: "id_document_type") String? idDocumentType,
    String? signature,
    @JsonKey(name: "proof_of_address") String? proofOfAddress,
  }) = _User;

  factory User.fromJson(Map<String, Object?> json) => _$UserFromJson(json);
}
