// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'restaurant_service_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

RestaurantServiceModel _$RestaurantServiceModelFromJson(
  Map<String, dynamic> json,
) {
  return _RestaurantServiceModel.fromJson(json);
}

/// @nodoc
mixin _$RestaurantServiceModel {
  int get id => throw _privateConstructorUsedError;
  int get merchant_id => throw _privateConstructorUsedError;
  String get product_type => throw _privateConstructorUsedError;
  String get product_code => throw _privateConstructorUsedError;
  String get public_name => throw _privateConstructorUsedError;
  String get short_description => throw _privateConstructorUsedError;
  String get full_description => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get hero_image => throw _privateConstructorUsedError;
  String? get category => throw _privateConstructorUsedError;
  String? get alt_text => throw _privateConstructorUsedError;
  List<String> get gallery => throw _privateConstructorUsedError;
  List<String> get ingredient_list => throw _privateConstructorUsedError;
  List<String> get dietary_tags => throw _privateConstructorUsedError;
  String get side_origin => throw _privateConstructorUsedError;
  String get serving_size => throw _privateConstructorUsedError;
  String? get garnish => throw _privateConstructorUsedError;
  double get base_price => throw _privateConstructorUsedError;
  List<ServiceVariantModel> get price_variants =>
      throw _privateConstructorUsedError;
  String get prep_time => throw _privateConstructorUsedError;
  List<ServiceVariantModel> get suggested_addons =>
      throw _privateConstructorUsedError;
  List<ServiceVariantModel> get beverage_pairings =>
      throw _privateConstructorUsedError;
  String get allergy_disclaimer => throw _privateConstructorUsedError;
  String get special_order_rules => throw _privateConstructorUsedError;
  String get cancellation_window => throw _privateConstructorUsedError;
  bool get is_favorite => throw _privateConstructorUsedError;
  double get rating => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RestaurantServiceModelCopyWith<RestaurantServiceModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RestaurantServiceModelCopyWith<$Res> {
  factory $RestaurantServiceModelCopyWith(
    RestaurantServiceModel value,
    $Res Function(RestaurantServiceModel) then,
  ) = _$RestaurantServiceModelCopyWithImpl<$Res, RestaurantServiceModel>;
  @useResult
  $Res call({
    int id,
    int merchant_id,
    String product_type,
    String product_code,
    String public_name,
    String short_description,
    String full_description,
    String status,
    String hero_image,
    String? category,
    String? alt_text,
    List<String> gallery,
    List<String> ingredient_list,
    List<String> dietary_tags,
    String side_origin,
    String serving_size,
    String? garnish,
    double base_price,
    List<ServiceVariantModel> price_variants,
    String prep_time,
    List<ServiceVariantModel> suggested_addons,
    List<ServiceVariantModel> beverage_pairings,
    String allergy_disclaimer,
    String special_order_rules,
    String cancellation_window,
    bool is_favorite,
    double rating,
  });
}

/// @nodoc
class _$RestaurantServiceModelCopyWithImpl<
  $Res,
  $Val extends RestaurantServiceModel
>
    implements $RestaurantServiceModelCopyWith<$Res> {
  _$RestaurantServiceModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? merchant_id = null,
    Object? product_type = null,
    Object? product_code = null,
    Object? public_name = null,
    Object? short_description = null,
    Object? full_description = null,
    Object? status = null,
    Object? hero_image = null,
    Object? category = freezed,
    Object? alt_text = freezed,
    Object? gallery = null,
    Object? ingredient_list = null,
    Object? dietary_tags = null,
    Object? side_origin = null,
    Object? serving_size = null,
    Object? garnish = freezed,
    Object? base_price = null,
    Object? price_variants = null,
    Object? prep_time = null,
    Object? suggested_addons = null,
    Object? beverage_pairings = null,
    Object? allergy_disclaimer = null,
    Object? special_order_rules = null,
    Object? cancellation_window = null,
    Object? is_favorite = null,
    Object? rating = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            merchant_id: null == merchant_id
                ? _value.merchant_id
                : merchant_id // ignore: cast_nullable_to_non_nullable
                      as int,
            product_type: null == product_type
                ? _value.product_type
                : product_type // ignore: cast_nullable_to_non_nullable
                      as String,
            product_code: null == product_code
                ? _value.product_code
                : product_code // ignore: cast_nullable_to_non_nullable
                      as String,
            public_name: null == public_name
                ? _value.public_name
                : public_name // ignore: cast_nullable_to_non_nullable
                      as String,
            short_description: null == short_description
                ? _value.short_description
                : short_description // ignore: cast_nullable_to_non_nullable
                      as String,
            full_description: null == full_description
                ? _value.full_description
                : full_description // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            hero_image: null == hero_image
                ? _value.hero_image
                : hero_image // ignore: cast_nullable_to_non_nullable
                      as String,
            category: freezed == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String?,
            alt_text: freezed == alt_text
                ? _value.alt_text
                : alt_text // ignore: cast_nullable_to_non_nullable
                      as String?,
            gallery: null == gallery
                ? _value.gallery
                : gallery // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            ingredient_list: null == ingredient_list
                ? _value.ingredient_list
                : ingredient_list // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            dietary_tags: null == dietary_tags
                ? _value.dietary_tags
                : dietary_tags // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            side_origin: null == side_origin
                ? _value.side_origin
                : side_origin // ignore: cast_nullable_to_non_nullable
                      as String,
            serving_size: null == serving_size
                ? _value.serving_size
                : serving_size // ignore: cast_nullable_to_non_nullable
                      as String,
            garnish: freezed == garnish
                ? _value.garnish
                : garnish // ignore: cast_nullable_to_non_nullable
                      as String?,
            base_price: null == base_price
                ? _value.base_price
                : base_price // ignore: cast_nullable_to_non_nullable
                      as double,
            price_variants: null == price_variants
                ? _value.price_variants
                : price_variants // ignore: cast_nullable_to_non_nullable
                      as List<ServiceVariantModel>,
            prep_time: null == prep_time
                ? _value.prep_time
                : prep_time // ignore: cast_nullable_to_non_nullable
                      as String,
            suggested_addons: null == suggested_addons
                ? _value.suggested_addons
                : suggested_addons // ignore: cast_nullable_to_non_nullable
                      as List<ServiceVariantModel>,
            beverage_pairings: null == beverage_pairings
                ? _value.beverage_pairings
                : beverage_pairings // ignore: cast_nullable_to_non_nullable
                      as List<ServiceVariantModel>,
            allergy_disclaimer: null == allergy_disclaimer
                ? _value.allergy_disclaimer
                : allergy_disclaimer // ignore: cast_nullable_to_non_nullable
                      as String,
            special_order_rules: null == special_order_rules
                ? _value.special_order_rules
                : special_order_rules // ignore: cast_nullable_to_non_nullable
                      as String,
            cancellation_window: null == cancellation_window
                ? _value.cancellation_window
                : cancellation_window // ignore: cast_nullable_to_non_nullable
                      as String,
            is_favorite: null == is_favorite
                ? _value.is_favorite
                : is_favorite // ignore: cast_nullable_to_non_nullable
                      as bool,
            rating: null == rating
                ? _value.rating
                : rating // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RestaurantServiceModelImplCopyWith<$Res>
    implements $RestaurantServiceModelCopyWith<$Res> {
  factory _$$RestaurantServiceModelImplCopyWith(
    _$RestaurantServiceModelImpl value,
    $Res Function(_$RestaurantServiceModelImpl) then,
  ) = __$$RestaurantServiceModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    int merchant_id,
    String product_type,
    String product_code,
    String public_name,
    String short_description,
    String full_description,
    String status,
    String hero_image,
    String? category,
    String? alt_text,
    List<String> gallery,
    List<String> ingredient_list,
    List<String> dietary_tags,
    String side_origin,
    String serving_size,
    String? garnish,
    double base_price,
    List<ServiceVariantModel> price_variants,
    String prep_time,
    List<ServiceVariantModel> suggested_addons,
    List<ServiceVariantModel> beverage_pairings,
    String allergy_disclaimer,
    String special_order_rules,
    String cancellation_window,
    bool is_favorite,
    double rating,
  });
}

/// @nodoc
class __$$RestaurantServiceModelImplCopyWithImpl<$Res>
    extends
        _$RestaurantServiceModelCopyWithImpl<$Res, _$RestaurantServiceModelImpl>
    implements _$$RestaurantServiceModelImplCopyWith<$Res> {
  __$$RestaurantServiceModelImplCopyWithImpl(
    _$RestaurantServiceModelImpl _value,
    $Res Function(_$RestaurantServiceModelImpl) _then,
  ) : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? merchant_id = null,
    Object? product_type = null,
    Object? product_code = null,
    Object? public_name = null,
    Object? short_description = null,
    Object? full_description = null,
    Object? status = null,
    Object? hero_image = null,
    Object? category = freezed,
    Object? alt_text = freezed,
    Object? gallery = null,
    Object? ingredient_list = null,
    Object? dietary_tags = null,
    Object? side_origin = null,
    Object? serving_size = null,
    Object? garnish = freezed,
    Object? base_price = null,
    Object? price_variants = null,
    Object? prep_time = null,
    Object? suggested_addons = null,
    Object? beverage_pairings = null,
    Object? allergy_disclaimer = null,
    Object? special_order_rules = null,
    Object? cancellation_window = null,
    Object? is_favorite = null,
    Object? rating = null,
  }) {
    return _then(
      _$RestaurantServiceModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        merchant_id: null == merchant_id
            ? _value.merchant_id
            : merchant_id // ignore: cast_nullable_to_non_nullable
                  as int,
        product_type: null == product_type
            ? _value.product_type
            : product_type // ignore: cast_nullable_to_non_nullable
                  as String,
        product_code: null == product_code
            ? _value.product_code
            : product_code // ignore: cast_nullable_to_non_nullable
                  as String,
        public_name: null == public_name
            ? _value.public_name
            : public_name // ignore: cast_nullable_to_non_nullable
                  as String,
        short_description: null == short_description
            ? _value.short_description
            : short_description // ignore: cast_nullable_to_non_nullable
                  as String,
        full_description: null == full_description
            ? _value.full_description
            : full_description // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        hero_image: null == hero_image
            ? _value.hero_image
            : hero_image // ignore: cast_nullable_to_non_nullable
                  as String,
        category: freezed == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
        alt_text: freezed == alt_text
            ? _value.alt_text
            : alt_text // ignore: cast_nullable_to_non_nullable
                  as String?,
        gallery: null == gallery
            ? _value._gallery
            : gallery // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        ingredient_list: null == ingredient_list
            ? _value._ingredient_list
            : ingredient_list // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        dietary_tags: null == dietary_tags
            ? _value._dietary_tags
            : dietary_tags // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        side_origin: null == side_origin
            ? _value.side_origin
            : side_origin // ignore: cast_nullable_to_non_nullable
                  as String,
        serving_size: null == serving_size
            ? _value.serving_size
            : serving_size // ignore: cast_nullable_to_non_nullable
                  as String,
        garnish: freezed == garnish
            ? _value.garnish
            : garnish // ignore: cast_nullable_to_non_nullable
                  as String?,
        base_price: null == base_price
            ? _value.base_price
            : base_price // ignore: cast_nullable_to_non_nullable
                  as double,
        price_variants: null == price_variants
            ? _value._price_variants
            : price_variants // ignore: cast_nullable_to_non_nullable
                  as List<ServiceVariantModel>,
        prep_time: null == prep_time
            ? _value.prep_time
            : prep_time // ignore: cast_nullable_to_non_nullable
                  as String,
        suggested_addons: null == suggested_addons
            ? _value._suggested_addons
            : suggested_addons // ignore: cast_nullable_to_non_nullable
                  as List<ServiceVariantModel>,
        beverage_pairings: null == beverage_pairings
            ? _value._beverage_pairings
            : beverage_pairings // ignore: cast_nullable_to_non_nullable
                  as List<ServiceVariantModel>,
        allergy_disclaimer: null == allergy_disclaimer
            ? _value.allergy_disclaimer
            : allergy_disclaimer // ignore: cast_nullable_to_non_nullable
                  as String,
        special_order_rules: null == special_order_rules
            ? _value.special_order_rules
            : special_order_rules // ignore: cast_nullable_to_non_nullable
                  as String,
        cancellation_window: null == cancellation_window
            ? _value.cancellation_window
            : cancellation_window // ignore: cast_nullable_to_non_nullable
                  as String,
        is_favorite: null == is_favorite
            ? _value.is_favorite
            : is_favorite // ignore: cast_nullable_to_non_nullable
                  as bool,
        rating: null == rating
            ? _value.rating
            : rating // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RestaurantServiceModelImpl implements _RestaurantServiceModel {
  _$RestaurantServiceModelImpl({
    required this.id,
    required this.merchant_id,
    this.product_type = "",
    this.product_code = "",
    this.public_name = "",
    this.short_description = "",
    this.full_description = "",
    this.status = "",
    this.hero_image = "",
    this.category,
    this.alt_text,
    final List<String> gallery = const [],
    final List<String> ingredient_list = const [],
    final List<String> dietary_tags = const [],
    this.side_origin = "",
    this.serving_size = "",
    this.garnish,
    this.base_price = 0.0,
    final List<ServiceVariantModel> price_variants = const [],
    this.prep_time = "",
    final List<ServiceVariantModel> suggested_addons = const [],
    final List<ServiceVariantModel> beverage_pairings = const [],
    this.allergy_disclaimer = "",
    this.special_order_rules = "",
    this.cancellation_window = "",
    required this.is_favorite,
    this.rating = 0.0,
  }) : _gallery = gallery,
       _ingredient_list = ingredient_list,
       _dietary_tags = dietary_tags,
       _price_variants = price_variants,
       _suggested_addons = suggested_addons,
       _beverage_pairings = beverage_pairings;

  factory _$RestaurantServiceModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RestaurantServiceModelImplFromJson(json);

  @override
  final int id;
  @override
  final int merchant_id;
  @override
  @JsonKey()
  final String product_type;
  @override
  @JsonKey()
  final String product_code;
  @override
  @JsonKey()
  final String public_name;
  @override
  @JsonKey()
  final String short_description;
  @override
  @JsonKey()
  final String full_description;
  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey()
  final String hero_image;
  @override
  final String? category;
  @override
  final String? alt_text;
  final List<String> _gallery;
  @override
  @JsonKey()
  List<String> get gallery {
    if (_gallery is EqualUnmodifiableListView) return _gallery;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_gallery);
  }

  final List<String> _ingredient_list;
  @override
  @JsonKey()
  List<String> get ingredient_list {
    if (_ingredient_list is EqualUnmodifiableListView) return _ingredient_list;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_ingredient_list);
  }

  final List<String> _dietary_tags;
  @override
  @JsonKey()
  List<String> get dietary_tags {
    if (_dietary_tags is EqualUnmodifiableListView) return _dietary_tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_dietary_tags);
  }

  @override
  @JsonKey()
  final String side_origin;
  @override
  @JsonKey()
  final String serving_size;
  @override
  final String? garnish;
  @override
  @JsonKey()
  final double base_price;
  final List<ServiceVariantModel> _price_variants;
  @override
  @JsonKey()
  List<ServiceVariantModel> get price_variants {
    if (_price_variants is EqualUnmodifiableListView) return _price_variants;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_price_variants);
  }

  @override
  @JsonKey()
  final String prep_time;
  final List<ServiceVariantModel> _suggested_addons;
  @override
  @JsonKey()
  List<ServiceVariantModel> get suggested_addons {
    if (_suggested_addons is EqualUnmodifiableListView)
      return _suggested_addons;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_suggested_addons);
  }

  final List<ServiceVariantModel> _beverage_pairings;
  @override
  @JsonKey()
  List<ServiceVariantModel> get beverage_pairings {
    if (_beverage_pairings is EqualUnmodifiableListView)
      return _beverage_pairings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_beverage_pairings);
  }

  @override
  @JsonKey()
  final String allergy_disclaimer;
  @override
  @JsonKey()
  final String special_order_rules;
  @override
  @JsonKey()
  final String cancellation_window;
  @override
  final bool is_favorite;
  @override
  @JsonKey()
  final double rating;

  @override
  String toString() {
    return 'RestaurantServiceModel(id: $id, merchant_id: $merchant_id, product_type: $product_type, product_code: $product_code, public_name: $public_name, short_description: $short_description, full_description: $full_description, status: $status, hero_image: $hero_image, category: $category, alt_text: $alt_text, gallery: $gallery, ingredient_list: $ingredient_list, dietary_tags: $dietary_tags, side_origin: $side_origin, serving_size: $serving_size, garnish: $garnish, base_price: $base_price, price_variants: $price_variants, prep_time: $prep_time, suggested_addons: $suggested_addons, beverage_pairings: $beverage_pairings, allergy_disclaimer: $allergy_disclaimer, special_order_rules: $special_order_rules, cancellation_window: $cancellation_window, is_favorite: $is_favorite, rating: $rating)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RestaurantServiceModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.merchant_id, merchant_id) ||
                other.merchant_id == merchant_id) &&
            (identical(other.product_type, product_type) ||
                other.product_type == product_type) &&
            (identical(other.product_code, product_code) ||
                other.product_code == product_code) &&
            (identical(other.public_name, public_name) ||
                other.public_name == public_name) &&
            (identical(other.short_description, short_description) ||
                other.short_description == short_description) &&
            (identical(other.full_description, full_description) ||
                other.full_description == full_description) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.hero_image, hero_image) ||
                other.hero_image == hero_image) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.alt_text, alt_text) ||
                other.alt_text == alt_text) &&
            const DeepCollectionEquality().equals(other._gallery, _gallery) &&
            const DeepCollectionEquality().equals(
              other._ingredient_list,
              _ingredient_list,
            ) &&
            const DeepCollectionEquality().equals(
              other._dietary_tags,
              _dietary_tags,
            ) &&
            (identical(other.side_origin, side_origin) ||
                other.side_origin == side_origin) &&
            (identical(other.serving_size, serving_size) ||
                other.serving_size == serving_size) &&
            (identical(other.garnish, garnish) || other.garnish == garnish) &&
            (identical(other.base_price, base_price) ||
                other.base_price == base_price) &&
            const DeepCollectionEquality().equals(
              other._price_variants,
              _price_variants,
            ) &&
            (identical(other.prep_time, prep_time) ||
                other.prep_time == prep_time) &&
            const DeepCollectionEquality().equals(
              other._suggested_addons,
              _suggested_addons,
            ) &&
            const DeepCollectionEquality().equals(
              other._beverage_pairings,
              _beverage_pairings,
            ) &&
            (identical(other.allergy_disclaimer, allergy_disclaimer) ||
                other.allergy_disclaimer == allergy_disclaimer) &&
            (identical(other.special_order_rules, special_order_rules) ||
                other.special_order_rules == special_order_rules) &&
            (identical(other.cancellation_window, cancellation_window) ||
                other.cancellation_window == cancellation_window) &&
            (identical(other.is_favorite, is_favorite) ||
                other.is_favorite == is_favorite) &&
            (identical(other.rating, rating) || other.rating == rating));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    merchant_id,
    product_type,
    product_code,
    public_name,
    short_description,
    full_description,
    status,
    hero_image,
    category,
    alt_text,
    const DeepCollectionEquality().hash(_gallery),
    const DeepCollectionEquality().hash(_ingredient_list),
    const DeepCollectionEquality().hash(_dietary_tags),
    side_origin,
    serving_size,
    garnish,
    base_price,
    const DeepCollectionEquality().hash(_price_variants),
    prep_time,
    const DeepCollectionEquality().hash(_suggested_addons),
    const DeepCollectionEquality().hash(_beverage_pairings),
    allergy_disclaimer,
    special_order_rules,
    cancellation_window,
    is_favorite,
    rating,
  ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RestaurantServiceModelImplCopyWith<_$RestaurantServiceModelImpl>
  get copyWith =>
      __$$RestaurantServiceModelImplCopyWithImpl<_$RestaurantServiceModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RestaurantServiceModelImplToJson(this);
  }
}

abstract class _RestaurantServiceModel implements RestaurantServiceModel {
  factory _RestaurantServiceModel({
    required final int id,
    required final int merchant_id,
    final String product_type,
    final String product_code,
    final String public_name,
    final String short_description,
    final String full_description,
    final String status,
    final String hero_image,
    final String? category,
    final String? alt_text,
    final List<String> gallery,
    final List<String> ingredient_list,
    final List<String> dietary_tags,
    final String side_origin,
    final String serving_size,
    final String? garnish,
    final double base_price,
    final List<ServiceVariantModel> price_variants,
    final String prep_time,
    final List<ServiceVariantModel> suggested_addons,
    final List<ServiceVariantModel> beverage_pairings,
    final String allergy_disclaimer,
    final String special_order_rules,
    final String cancellation_window,
    required final bool is_favorite,
    final double rating,
  }) = _$RestaurantServiceModelImpl;

  factory _RestaurantServiceModel.fromJson(Map<String, dynamic> json) =
      _$RestaurantServiceModelImpl.fromJson;

  @override
  int get id;
  @override
  int get merchant_id;
  @override
  String get product_type;
  @override
  String get product_code;
  @override
  String get public_name;
  @override
  String get short_description;
  @override
  String get full_description;
  @override
  String get status;
  @override
  String get hero_image;
  @override
  String? get category;
  @override
  String? get alt_text;
  @override
  List<String> get gallery;
  @override
  List<String> get ingredient_list;
  @override
  List<String> get dietary_tags;
  @override
  String get side_origin;
  @override
  String get serving_size;
  @override
  String? get garnish;
  @override
  double get base_price;
  @override
  List<ServiceVariantModel> get price_variants;
  @override
  String get prep_time;
  @override
  List<ServiceVariantModel> get suggested_addons;
  @override
  List<ServiceVariantModel> get beverage_pairings;
  @override
  String get allergy_disclaimer;
  @override
  String get special_order_rules;
  @override
  String get cancellation_window;
  @override
  bool get is_favorite;
  @override
  double get rating;
  @override
  @JsonKey(ignore: true)
  _$$RestaurantServiceModelImplCopyWith<_$RestaurantServiceModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}
