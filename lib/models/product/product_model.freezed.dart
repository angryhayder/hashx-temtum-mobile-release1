// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ProductModel _$ProductModelFromJson(Map<String, dynamic> json) {
  return _ProductModel.fromJson(json);
}

/// @nodoc
mixin _$ProductModel {
  int get id => throw _privateConstructorUsedError;
  int? get merchant_id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  double get pricing => throw _privateConstructorUsedError;
  List<String> get images => throw _privateConstructorUsedError;
  bool get is_favorite => throw _privateConstructorUsedError;
  double get rating => throw _privateConstructorUsedError;
  bool get has_discount => throw _privateConstructorUsedError;
  String get discount_type => throw _privateConstructorUsedError;
  double get discount_amount => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProductModelCopyWith<ProductModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductModelCopyWith<$Res> {
  factory $ProductModelCopyWith(
    ProductModel value,
    $Res Function(ProductModel) then,
  ) = _$ProductModelCopyWithImpl<$Res, ProductModel>;
  @useResult
  $Res call({
    int id,
    int? merchant_id,
    String name,
    String description,
    String category,
    double pricing,
    List<String> images,
    bool is_favorite,
    double rating,
    bool has_discount,
    String discount_type,
    double discount_amount,
  });
}

/// @nodoc
class _$ProductModelCopyWithImpl<$Res, $Val extends ProductModel>
    implements $ProductModelCopyWith<$Res> {
  _$ProductModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? merchant_id = freezed,
    Object? name = null,
    Object? description = null,
    Object? category = null,
    Object? pricing = null,
    Object? images = null,
    Object? is_favorite = null,
    Object? rating = null,
    Object? has_discount = null,
    Object? discount_type = null,
    Object? discount_amount = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            merchant_id: freezed == merchant_id
                ? _value.merchant_id
                : merchant_id // ignore: cast_nullable_to_non_nullable
                      as int?,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String,
            pricing: null == pricing
                ? _value.pricing
                : pricing // ignore: cast_nullable_to_non_nullable
                      as double,
            images: null == images
                ? _value.images
                : images // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            is_favorite: null == is_favorite
                ? _value.is_favorite
                : is_favorite // ignore: cast_nullable_to_non_nullable
                      as bool,
            rating: null == rating
                ? _value.rating
                : rating // ignore: cast_nullable_to_non_nullable
                      as double,
            has_discount: null == has_discount
                ? _value.has_discount
                : has_discount // ignore: cast_nullable_to_non_nullable
                      as bool,
            discount_type: null == discount_type
                ? _value.discount_type
                : discount_type // ignore: cast_nullable_to_non_nullable
                      as String,
            discount_amount: null == discount_amount
                ? _value.discount_amount
                : discount_amount // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ProductModelImplCopyWith<$Res>
    implements $ProductModelCopyWith<$Res> {
  factory _$$ProductModelImplCopyWith(
    _$ProductModelImpl value,
    $Res Function(_$ProductModelImpl) then,
  ) = __$$ProductModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    int? merchant_id,
    String name,
    String description,
    String category,
    double pricing,
    List<String> images,
    bool is_favorite,
    double rating,
    bool has_discount,
    String discount_type,
    double discount_amount,
  });
}

/// @nodoc
class __$$ProductModelImplCopyWithImpl<$Res>
    extends _$ProductModelCopyWithImpl<$Res, _$ProductModelImpl>
    implements _$$ProductModelImplCopyWith<$Res> {
  __$$ProductModelImplCopyWithImpl(
    _$ProductModelImpl _value,
    $Res Function(_$ProductModelImpl) _then,
  ) : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? merchant_id = freezed,
    Object? name = null,
    Object? description = null,
    Object? category = null,
    Object? pricing = null,
    Object? images = null,
    Object? is_favorite = null,
    Object? rating = null,
    Object? has_discount = null,
    Object? discount_type = null,
    Object? discount_amount = null,
  }) {
    return _then(
      _$ProductModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        merchant_id: freezed == merchant_id
            ? _value.merchant_id
            : merchant_id // ignore: cast_nullable_to_non_nullable
                  as int?,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String,
        pricing: null == pricing
            ? _value.pricing
            : pricing // ignore: cast_nullable_to_non_nullable
                  as double,
        images: null == images
            ? _value._images
            : images // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        is_favorite: null == is_favorite
            ? _value.is_favorite
            : is_favorite // ignore: cast_nullable_to_non_nullable
                  as bool,
        rating: null == rating
            ? _value.rating
            : rating // ignore: cast_nullable_to_non_nullable
                  as double,
        has_discount: null == has_discount
            ? _value.has_discount
            : has_discount // ignore: cast_nullable_to_non_nullable
                  as bool,
        discount_type: null == discount_type
            ? _value.discount_type
            : discount_type // ignore: cast_nullable_to_non_nullable
                  as String,
        discount_amount: null == discount_amount
            ? _value.discount_amount
            : discount_amount // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ProductModelImpl implements _ProductModel {
  const _$ProductModelImpl({
    required this.id,
    this.merchant_id,
    this.name = "",
    this.description = "",
    this.category = "",
    this.pricing = 0.0,
    final List<String> images = const [],
    this.is_favorite = false,
    this.rating = 0.0,
    this.has_discount = false,
    this.discount_type = "",
    this.discount_amount = 0.0,
  }) : _images = images;

  factory _$ProductModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductModelImplFromJson(json);

  @override
  final int id;
  @override
  final int? merchant_id;
  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey()
  final String category;
  @override
  @JsonKey()
  final double pricing;
  final List<String> _images;
  @override
  @JsonKey()
  List<String> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @override
  @JsonKey()
  final bool is_favorite;
  @override
  @JsonKey()
  final double rating;
  @override
  @JsonKey()
  final bool has_discount;
  @override
  @JsonKey()
  final String discount_type;
  @override
  @JsonKey()
  final double discount_amount;

  @override
  String toString() {
    return 'ProductModel(id: $id, merchant_id: $merchant_id, name: $name, description: $description, category: $category, pricing: $pricing, images: $images, is_favorite: $is_favorite, rating: $rating, has_discount: $has_discount, discount_type: $discount_type, discount_amount: $discount_amount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.merchant_id, merchant_id) ||
                other.merchant_id == merchant_id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.pricing, pricing) || other.pricing == pricing) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            (identical(other.is_favorite, is_favorite) ||
                other.is_favorite == is_favorite) &&
            (identical(other.rating, rating) || other.rating == rating) &&
            (identical(other.has_discount, has_discount) ||
                other.has_discount == has_discount) &&
            (identical(other.discount_type, discount_type) ||
                other.discount_type == discount_type) &&
            (identical(other.discount_amount, discount_amount) ||
                other.discount_amount == discount_amount));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    merchant_id,
    name,
    description,
    category,
    pricing,
    const DeepCollectionEquality().hash(_images),
    is_favorite,
    rating,
    has_discount,
    discount_type,
    discount_amount,
  );

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductModelImplCopyWith<_$ProductModelImpl> get copyWith =>
      __$$ProductModelImplCopyWithImpl<_$ProductModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductModelImplToJson(this);
  }
}

abstract class _ProductModel implements ProductModel {
  const factory _ProductModel({
    required final int id,
    final int? merchant_id,
    final String name,
    final String description,
    final String category,
    final double pricing,
    final List<String> images,
    final bool is_favorite,
    final double rating,
    final bool has_discount,
    final String discount_type,
    final double discount_amount,
  }) = _$ProductModelImpl;

  factory _ProductModel.fromJson(Map<String, dynamic> json) =
      _$ProductModelImpl.fromJson;

  @override
  int get id;
  @override
  int? get merchant_id;
  @override
  String get name;
  @override
  String get description;
  @override
  String get category;
  @override
  double get pricing;
  @override
  List<String> get images;
  @override
  bool get is_favorite;
  @override
  double get rating;
  @override
  bool get has_discount;
  @override
  String get discount_type;
  @override
  double get discount_amount;
  @override
  @JsonKey(ignore: true)
  _$$ProductModelImplCopyWith<_$ProductModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
