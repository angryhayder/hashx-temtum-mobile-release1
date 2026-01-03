// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'personal_information.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PersonalInformation _$PersonalInformationFromJson(Map<String, dynamic> json) {
  return _PersonalInformation.fromJson(json);
}

/// @nodoc
mixin _$PersonalInformation {
  String get firstName => throw _privateConstructorUsedError;
  String get lastName => throw _privateConstructorUsedError;
  Gender get gender => throw _privateConstructorUsedError;
  String get birthDay => throw _privateConstructorUsedError;
  String get nationality => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PersonalInformationCopyWith<PersonalInformation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PersonalInformationCopyWith<$Res> {
  factory $PersonalInformationCopyWith(
    PersonalInformation value,
    $Res Function(PersonalInformation) then,
  ) = _$PersonalInformationCopyWithImpl<$Res, PersonalInformation>;
  @useResult
  $Res call({
    String firstName,
    String lastName,
    Gender gender,
    String birthDay,
    String nationality,
  });
}

/// @nodoc
class _$PersonalInformationCopyWithImpl<$Res, $Val extends PersonalInformation>
    implements $PersonalInformationCopyWith<$Res> {
  _$PersonalInformationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? firstName = null,
    Object? lastName = null,
    Object? gender = null,
    Object? birthDay = null,
    Object? nationality = null,
  }) {
    return _then(
      _value.copyWith(
            firstName: null == firstName
                ? _value.firstName
                : firstName // ignore: cast_nullable_to_non_nullable
                      as String,
            lastName: null == lastName
                ? _value.lastName
                : lastName // ignore: cast_nullable_to_non_nullable
                      as String,
            gender: null == gender
                ? _value.gender
                : gender // ignore: cast_nullable_to_non_nullable
                      as Gender,
            birthDay: null == birthDay
                ? _value.birthDay
                : birthDay // ignore: cast_nullable_to_non_nullable
                      as String,
            nationality: null == nationality
                ? _value.nationality
                : nationality // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PersonalInformationImplCopyWith<$Res>
    implements $PersonalInformationCopyWith<$Res> {
  factory _$$PersonalInformationImplCopyWith(
    _$PersonalInformationImpl value,
    $Res Function(_$PersonalInformationImpl) then,
  ) = __$$PersonalInformationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String firstName,
    String lastName,
    Gender gender,
    String birthDay,
    String nationality,
  });
}

/// @nodoc
class __$$PersonalInformationImplCopyWithImpl<$Res>
    extends _$PersonalInformationCopyWithImpl<$Res, _$PersonalInformationImpl>
    implements _$$PersonalInformationImplCopyWith<$Res> {
  __$$PersonalInformationImplCopyWithImpl(
    _$PersonalInformationImpl _value,
    $Res Function(_$PersonalInformationImpl) _then,
  ) : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? firstName = null,
    Object? lastName = null,
    Object? gender = null,
    Object? birthDay = null,
    Object? nationality = null,
  }) {
    return _then(
      _$PersonalInformationImpl(
        firstName: null == firstName
            ? _value.firstName
            : firstName // ignore: cast_nullable_to_non_nullable
                  as String,
        lastName: null == lastName
            ? _value.lastName
            : lastName // ignore: cast_nullable_to_non_nullable
                  as String,
        gender: null == gender
            ? _value.gender
            : gender // ignore: cast_nullable_to_non_nullable
                  as Gender,
        birthDay: null == birthDay
            ? _value.birthDay
            : birthDay // ignore: cast_nullable_to_non_nullable
                  as String,
        nationality: null == nationality
            ? _value.nationality
            : nationality // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PersonalInformationImpl implements _PersonalInformation {
  const _$PersonalInformationImpl({
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.birthDay,
    required this.nationality,
  });

  factory _$PersonalInformationImpl.fromJson(Map<String, dynamic> json) =>
      _$$PersonalInformationImplFromJson(json);

  @override
  final String firstName;
  @override
  final String lastName;
  @override
  final Gender gender;
  @override
  final String birthDay;
  @override
  final String nationality;

  @override
  String toString() {
    return 'PersonalInformation(firstName: $firstName, lastName: $lastName, gender: $gender, birthDay: $birthDay, nationality: $nationality)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PersonalInformationImpl &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.birthDay, birthDay) ||
                other.birthDay == birthDay) &&
            (identical(other.nationality, nationality) ||
                other.nationality == nationality));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    firstName,
    lastName,
    gender,
    birthDay,
    nationality,
  );

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PersonalInformationImplCopyWith<_$PersonalInformationImpl> get copyWith =>
      __$$PersonalInformationImplCopyWithImpl<_$PersonalInformationImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PersonalInformationImplToJson(this);
  }
}

abstract class _PersonalInformation implements PersonalInformation {
  const factory _PersonalInformation({
    required final String firstName,
    required final String lastName,
    required final Gender gender,
    required final String birthDay,
    required final String nationality,
  }) = _$PersonalInformationImpl;

  factory _PersonalInformation.fromJson(Map<String, dynamic> json) =
      _$PersonalInformationImpl.fromJson;

  @override
  String get firstName;
  @override
  String get lastName;
  @override
  Gender get gender;
  @override
  String get birthDay;
  @override
  String get nationality;
  @override
  @JsonKey(ignore: true)
  _$$PersonalInformationImplCopyWith<_$PersonalInformationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
