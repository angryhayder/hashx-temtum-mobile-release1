import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'signature_information.freezed.dart';
part 'signature_information.g.dart';

@freezed
class SignatureInformation with _$SignatureInformation {
  const factory SignatureInformation({
    required String firstName,
    required String lastName,
    required String date,
  }) = _SignatureInformation;

  factory SignatureInformation.fromJson(Map<String, Object?> json) => _$SignatureInformationFromJson(json);
}
