import 'package:freezed_annotation/freezed_annotation.dart';

part 'personal_information.freezed.dart';
part 'personal_information.g.dart';

enum Gender {
  @JsonValue("male")
  male("Man"),
  @JsonValue("female")
  female("Woman");

  final String title;

  const Gender(this.title);
}

@freezed
class PersonalInformation with _$PersonalInformation {
  const factory PersonalInformation({
    required String firstName,
    required String lastName,
    required Gender gender,
    required String birthDay,
    required String nationality,
  }) = _PersonalInformation;

  factory PersonalInformation.fromJson(Map<String, Object?> json) =>
      _$PersonalInformationFromJson(json);
}
