// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'personal_information.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PersonalInformationImpl _$$PersonalInformationImplFromJson(
        Map<String, dynamic> json) =>
    _$PersonalInformationImpl(
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      gender: $enumDecode(_$GenderEnumMap, json['gender']),
      birthDay: json['birthDay'] as String,
      nationality: json['nationality'] as String,
    );

Map<String, dynamic> _$$PersonalInformationImplToJson(
        _$PersonalInformationImpl instance) =>
    <String, dynamic>{
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'gender': _$GenderEnumMap[instance.gender]!,
      'birthDay': instance.birthDay,
      'nationality': instance.nationality,
    };

const _$GenderEnumMap = {
  Gender.male: 'male',
  Gender.female: 'female',
};
