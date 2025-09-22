// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserImpl _$$UserImplFromJson(Map<String, dynamic> json) => _$UserImpl(
      id: (json['id'] as num).toInt(),
      email: json['email'] as String,
      phone: json['phone'] as String,
      firstname: json['firstname'] as String?,
      lastname: json['lastname'] as String?,
      birthdate: json['birthdate'] as String?,
      nationality: json['nationality'] as String?,
      gender: $enumDecodeNullable(_$GenderEnumMap, json['gender']),
      address1: json['address1'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      country: json['country'] as String?,
      zipcode: (json['zipcode'] as num?)?.toInt(),
      balance: (json['balance'] as num?)?.toInt() ?? 0,
      sourceOfFunds: json['source_of_funds'] as String?,
      estimatedAnnualIncome: json['estimated_annual_income'] as String?,
      idDocument: json['id_document'] as String?,
      idDocumentType: json['id_document_type'] as String?,
      signature: json['signature'] as String?,
      proofOfAddress: json['proof_of_address'] as String?,
    );

Map<String, dynamic> _$$UserImplToJson(_$UserImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'phone': instance.phone,
      'firstname': instance.firstname,
      'lastname': instance.lastname,
      'birthdate': instance.birthdate,
      'nationality': instance.nationality,
      'gender': _$GenderEnumMap[instance.gender],
      'address1': instance.address1,
      'city': instance.city,
      'state': instance.state,
      'country': instance.country,
      'zipcode': instance.zipcode,
      'balance': instance.balance,
      'source_of_funds': instance.sourceOfFunds,
      'estimated_annual_income': instance.estimatedAnnualIncome,
      'id_document': instance.idDocument,
      'id_document_type': instance.idDocumentType,
      'signature': instance.signature,
      'proof_of_address': instance.proofOfAddress,
    };

const _$GenderEnumMap = {
  Gender.male: 'male',
  Gender.female: 'female',
};
