// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

User _$UserFromJson(Map<String, dynamic> json) {
  return _User.fromJson(json);
}

/// @nodoc
mixin _$User {
  int get id => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get phone => throw _privateConstructorUsedError;
  String? get firstname => throw _privateConstructorUsedError;
  String? get lastname => throw _privateConstructorUsedError;
  String? get birthdate => throw _privateConstructorUsedError;
  String? get nationality => throw _privateConstructorUsedError;
  Gender? get gender => throw _privateConstructorUsedError;
  String? get address1 => throw _privateConstructorUsedError;
  String? get city => throw _privateConstructorUsedError;
  String? get state => throw _privateConstructorUsedError;
  String? get country => throw _privateConstructorUsedError;
  int? get zipcode => throw _privateConstructorUsedError;
  int get balance => throw _privateConstructorUsedError;
  @JsonKey(name: "source_of_funds")
  String? get sourceOfFunds => throw _privateConstructorUsedError;
  @JsonKey(name: "estimated_annual_income")
  String? get estimatedAnnualIncome => throw _privateConstructorUsedError;
  @JsonKey(name: "id_document")
  String? get idDocument => throw _privateConstructorUsedError;
  @JsonKey(name: "id_document_type")
  String? get idDocumentType => throw _privateConstructorUsedError;
  String? get signature => throw _privateConstructorUsedError;
  @JsonKey(name: "proof_of_address")
  String? get proofOfAddress => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserCopyWith<User> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserCopyWith<$Res> {
  factory $UserCopyWith(User value, $Res Function(User) then) =
      _$UserCopyWithImpl<$Res, User>;
  @useResult
  $Res call({
    int id,
    String email,
    String phone,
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
    int balance,
    @JsonKey(name: "source_of_funds") String? sourceOfFunds,
    @JsonKey(name: "estimated_annual_income") String? estimatedAnnualIncome,
    @JsonKey(name: "id_document") String? idDocument,
    @JsonKey(name: "id_document_type") String? idDocumentType,
    String? signature,
    @JsonKey(name: "proof_of_address") String? proofOfAddress,
  });
}

/// @nodoc
class _$UserCopyWithImpl<$Res, $Val extends User>
    implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? email = null,
    Object? phone = null,
    Object? firstname = freezed,
    Object? lastname = freezed,
    Object? birthdate = freezed,
    Object? nationality = freezed,
    Object? gender = freezed,
    Object? address1 = freezed,
    Object? city = freezed,
    Object? state = freezed,
    Object? country = freezed,
    Object? zipcode = freezed,
    Object? balance = null,
    Object? sourceOfFunds = freezed,
    Object? estimatedAnnualIncome = freezed,
    Object? idDocument = freezed,
    Object? idDocumentType = freezed,
    Object? signature = freezed,
    Object? proofOfAddress = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
            phone: null == phone
                ? _value.phone
                : phone // ignore: cast_nullable_to_non_nullable
                      as String,
            firstname: freezed == firstname
                ? _value.firstname
                : firstname // ignore: cast_nullable_to_non_nullable
                      as String?,
            lastname: freezed == lastname
                ? _value.lastname
                : lastname // ignore: cast_nullable_to_non_nullable
                      as String?,
            birthdate: freezed == birthdate
                ? _value.birthdate
                : birthdate // ignore: cast_nullable_to_non_nullable
                      as String?,
            nationality: freezed == nationality
                ? _value.nationality
                : nationality // ignore: cast_nullable_to_non_nullable
                      as String?,
            gender: freezed == gender
                ? _value.gender
                : gender // ignore: cast_nullable_to_non_nullable
                      as Gender?,
            address1: freezed == address1
                ? _value.address1
                : address1 // ignore: cast_nullable_to_non_nullable
                      as String?,
            city: freezed == city
                ? _value.city
                : city // ignore: cast_nullable_to_non_nullable
                      as String?,
            state: freezed == state
                ? _value.state
                : state // ignore: cast_nullable_to_non_nullable
                      as String?,
            country: freezed == country
                ? _value.country
                : country // ignore: cast_nullable_to_non_nullable
                      as String?,
            zipcode: freezed == zipcode
                ? _value.zipcode
                : zipcode // ignore: cast_nullable_to_non_nullable
                      as int?,
            balance: null == balance
                ? _value.balance
                : balance // ignore: cast_nullable_to_non_nullable
                      as int,
            sourceOfFunds: freezed == sourceOfFunds
                ? _value.sourceOfFunds
                : sourceOfFunds // ignore: cast_nullable_to_non_nullable
                      as String?,
            estimatedAnnualIncome: freezed == estimatedAnnualIncome
                ? _value.estimatedAnnualIncome
                : estimatedAnnualIncome // ignore: cast_nullable_to_non_nullable
                      as String?,
            idDocument: freezed == idDocument
                ? _value.idDocument
                : idDocument // ignore: cast_nullable_to_non_nullable
                      as String?,
            idDocumentType: freezed == idDocumentType
                ? _value.idDocumentType
                : idDocumentType // ignore: cast_nullable_to_non_nullable
                      as String?,
            signature: freezed == signature
                ? _value.signature
                : signature // ignore: cast_nullable_to_non_nullable
                      as String?,
            proofOfAddress: freezed == proofOfAddress
                ? _value.proofOfAddress
                : proofOfAddress // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UserImplCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$$UserImplCopyWith(
    _$UserImpl value,
    $Res Function(_$UserImpl) then,
  ) = __$$UserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String email,
    String phone,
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
    int balance,
    @JsonKey(name: "source_of_funds") String? sourceOfFunds,
    @JsonKey(name: "estimated_annual_income") String? estimatedAnnualIncome,
    @JsonKey(name: "id_document") String? idDocument,
    @JsonKey(name: "id_document_type") String? idDocumentType,
    String? signature,
    @JsonKey(name: "proof_of_address") String? proofOfAddress,
  });
}

/// @nodoc
class __$$UserImplCopyWithImpl<$Res>
    extends _$UserCopyWithImpl<$Res, _$UserImpl>
    implements _$$UserImplCopyWith<$Res> {
  __$$UserImplCopyWithImpl(_$UserImpl _value, $Res Function(_$UserImpl) _then)
    : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? email = null,
    Object? phone = null,
    Object? firstname = freezed,
    Object? lastname = freezed,
    Object? birthdate = freezed,
    Object? nationality = freezed,
    Object? gender = freezed,
    Object? address1 = freezed,
    Object? city = freezed,
    Object? state = freezed,
    Object? country = freezed,
    Object? zipcode = freezed,
    Object? balance = null,
    Object? sourceOfFunds = freezed,
    Object? estimatedAnnualIncome = freezed,
    Object? idDocument = freezed,
    Object? idDocumentType = freezed,
    Object? signature = freezed,
    Object? proofOfAddress = freezed,
  }) {
    return _then(
      _$UserImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        phone: null == phone
            ? _value.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String,
        firstname: freezed == firstname
            ? _value.firstname
            : firstname // ignore: cast_nullable_to_non_nullable
                  as String?,
        lastname: freezed == lastname
            ? _value.lastname
            : lastname // ignore: cast_nullable_to_non_nullable
                  as String?,
        birthdate: freezed == birthdate
            ? _value.birthdate
            : birthdate // ignore: cast_nullable_to_non_nullable
                  as String?,
        nationality: freezed == nationality
            ? _value.nationality
            : nationality // ignore: cast_nullable_to_non_nullable
                  as String?,
        gender: freezed == gender
            ? _value.gender
            : gender // ignore: cast_nullable_to_non_nullable
                  as Gender?,
        address1: freezed == address1
            ? _value.address1
            : address1 // ignore: cast_nullable_to_non_nullable
                  as String?,
        city: freezed == city
            ? _value.city
            : city // ignore: cast_nullable_to_non_nullable
                  as String?,
        state: freezed == state
            ? _value.state
            : state // ignore: cast_nullable_to_non_nullable
                  as String?,
        country: freezed == country
            ? _value.country
            : country // ignore: cast_nullable_to_non_nullable
                  as String?,
        zipcode: freezed == zipcode
            ? _value.zipcode
            : zipcode // ignore: cast_nullable_to_non_nullable
                  as int?,
        balance: null == balance
            ? _value.balance
            : balance // ignore: cast_nullable_to_non_nullable
                  as int,
        sourceOfFunds: freezed == sourceOfFunds
            ? _value.sourceOfFunds
            : sourceOfFunds // ignore: cast_nullable_to_non_nullable
                  as String?,
        estimatedAnnualIncome: freezed == estimatedAnnualIncome
            ? _value.estimatedAnnualIncome
            : estimatedAnnualIncome // ignore: cast_nullable_to_non_nullable
                  as String?,
        idDocument: freezed == idDocument
            ? _value.idDocument
            : idDocument // ignore: cast_nullable_to_non_nullable
                  as String?,
        idDocumentType: freezed == idDocumentType
            ? _value.idDocumentType
            : idDocumentType // ignore: cast_nullable_to_non_nullable
                  as String?,
        signature: freezed == signature
            ? _value.signature
            : signature // ignore: cast_nullable_to_non_nullable
                  as String?,
        proofOfAddress: freezed == proofOfAddress
            ? _value.proofOfAddress
            : proofOfAddress // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UserImpl implements _User {
  const _$UserImpl({
    required this.id,
    required this.email,
    required this.phone,
    this.firstname,
    this.lastname,
    this.birthdate,
    this.nationality,
    this.gender,
    this.address1,
    this.city,
    this.state,
    this.country,
    this.zipcode,
    this.balance = 0,
    @JsonKey(name: "source_of_funds") this.sourceOfFunds,
    @JsonKey(name: "estimated_annual_income") this.estimatedAnnualIncome,
    @JsonKey(name: "id_document") this.idDocument,
    @JsonKey(name: "id_document_type") this.idDocumentType,
    this.signature,
    @JsonKey(name: "proof_of_address") this.proofOfAddress,
  });

  factory _$UserImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserImplFromJson(json);

  @override
  final int id;
  @override
  final String email;
  @override
  final String phone;
  @override
  final String? firstname;
  @override
  final String? lastname;
  @override
  final String? birthdate;
  @override
  final String? nationality;
  @override
  final Gender? gender;
  @override
  final String? address1;
  @override
  final String? city;
  @override
  final String? state;
  @override
  final String? country;
  @override
  final int? zipcode;
  @override
  @JsonKey()
  final int balance;
  @override
  @JsonKey(name: "source_of_funds")
  final String? sourceOfFunds;
  @override
  @JsonKey(name: "estimated_annual_income")
  final String? estimatedAnnualIncome;
  @override
  @JsonKey(name: "id_document")
  final String? idDocument;
  @override
  @JsonKey(name: "id_document_type")
  final String? idDocumentType;
  @override
  final String? signature;
  @override
  @JsonKey(name: "proof_of_address")
  final String? proofOfAddress;

  @override
  String toString() {
    return 'User(id: $id, email: $email, phone: $phone, firstname: $firstname, lastname: $lastname, birthdate: $birthdate, nationality: $nationality, gender: $gender, address1: $address1, city: $city, state: $state, country: $country, zipcode: $zipcode, balance: $balance, sourceOfFunds: $sourceOfFunds, estimatedAnnualIncome: $estimatedAnnualIncome, idDocument: $idDocument, idDocumentType: $idDocumentType, signature: $signature, proofOfAddress: $proofOfAddress)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.firstname, firstname) ||
                other.firstname == firstname) &&
            (identical(other.lastname, lastname) ||
                other.lastname == lastname) &&
            (identical(other.birthdate, birthdate) ||
                other.birthdate == birthdate) &&
            (identical(other.nationality, nationality) ||
                other.nationality == nationality) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.address1, address1) ||
                other.address1 == address1) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.country, country) || other.country == country) &&
            (identical(other.zipcode, zipcode) || other.zipcode == zipcode) &&
            (identical(other.balance, balance) || other.balance == balance) &&
            (identical(other.sourceOfFunds, sourceOfFunds) ||
                other.sourceOfFunds == sourceOfFunds) &&
            (identical(other.estimatedAnnualIncome, estimatedAnnualIncome) ||
                other.estimatedAnnualIncome == estimatedAnnualIncome) &&
            (identical(other.idDocument, idDocument) ||
                other.idDocument == idDocument) &&
            (identical(other.idDocumentType, idDocumentType) ||
                other.idDocumentType == idDocumentType) &&
            (identical(other.signature, signature) ||
                other.signature == signature) &&
            (identical(other.proofOfAddress, proofOfAddress) ||
                other.proofOfAddress == proofOfAddress));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    email,
    phone,
    firstname,
    lastname,
    birthdate,
    nationality,
    gender,
    address1,
    city,
    state,
    country,
    zipcode,
    balance,
    sourceOfFunds,
    estimatedAnnualIncome,
    idDocument,
    idDocumentType,
    signature,
    proofOfAddress,
  ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      __$$UserImplCopyWithImpl<_$UserImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserImplToJson(this);
  }
}

abstract class _User implements User {
  const factory _User({
    required final int id,
    required final String email,
    required final String phone,
    final String? firstname,
    final String? lastname,
    final String? birthdate,
    final String? nationality,
    final Gender? gender,
    final String? address1,
    final String? city,
    final String? state,
    final String? country,
    final int? zipcode,
    final int balance,
    @JsonKey(name: "source_of_funds") final String? sourceOfFunds,
    @JsonKey(name: "estimated_annual_income")
    final String? estimatedAnnualIncome,
    @JsonKey(name: "id_document") final String? idDocument,
    @JsonKey(name: "id_document_type") final String? idDocumentType,
    final String? signature,
    @JsonKey(name: "proof_of_address") final String? proofOfAddress,
  }) = _$UserImpl;

  factory _User.fromJson(Map<String, dynamic> json) = _$UserImpl.fromJson;

  @override
  int get id;
  @override
  String get email;
  @override
  String get phone;
  @override
  String? get firstname;
  @override
  String? get lastname;
  @override
  String? get birthdate;
  @override
  String? get nationality;
  @override
  Gender? get gender;
  @override
  String? get address1;
  @override
  String? get city;
  @override
  String? get state;
  @override
  String? get country;
  @override
  int? get zipcode;
  @override
  int get balance;
  @override
  @JsonKey(name: "source_of_funds")
  String? get sourceOfFunds;
  @override
  @JsonKey(name: "estimated_annual_income")
  String? get estimatedAnnualIncome;
  @override
  @JsonKey(name: "id_document")
  String? get idDocument;
  @override
  @JsonKey(name: "id_document_type")
  String? get idDocumentType;
  @override
  String? get signature;
  @override
  @JsonKey(name: "proof_of_address")
  String? get proofOfAddress;
  @override
  @JsonKey(ignore: true)
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
