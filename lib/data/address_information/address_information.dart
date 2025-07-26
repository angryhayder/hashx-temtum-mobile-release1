import 'package:freezed_annotation/freezed_annotation.dart';

part 'address_information.freezed.dart';
part 'address_information.g.dart';

@freezed
class AddressInformation with _$AddressInformation {
  const factory AddressInformation({
    required String streetName,
    required String city,
    required String state,
    required String postalCode,
    required String country,
  }) = _AddressInformation;

  factory AddressInformation.fromJson(Map<String, Object?> json) => _$AddressInformationFromJson(json);
}
