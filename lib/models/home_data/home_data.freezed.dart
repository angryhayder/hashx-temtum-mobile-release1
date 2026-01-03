// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

HomeData _$HomeDataFromJson(Map<String, dynamic> json) {
  return _HomeData.fromJson(json);
}

/// @nodoc
mixin _$HomeData {
  @JsonKey(name: "fastest_restaurant_near_you")
  RestaurantStoreGroup get fastestRestaurantNearYou =>
      throw _privateConstructorUsedError;
  @JsonKey(name: "todays_offer")
  List<MerchantModel> get todaysOffer => throw _privateConstructorUsedError;
  @JsonKey(name: "featured_restaurants")
  List<MerchantModel> get featuredRestaurants =>
      throw _privateConstructorUsedError;
  @JsonKey(name: "national_favourites")
  List<MerchantModel> get nationalFavourites =>
      throw _privateConstructorUsedError;
  @JsonKey(name: "stores_near_you")
  RestaurantStoreGroup get storesNearYou => throw _privateConstructorUsedError;
  @JsonKey(name: "try_something_new")
  List<MerchantModel> get trySomethingNew => throw _privateConstructorUsedError;
  @JsonKey(name: "featured_grocery_stores")
  List<MerchantModel> get featuredGroceryStores =>
      throw _privateConstructorUsedError;
  @JsonKey(name: "all_shops")
  List<ShopModel> get allShops => throw _privateConstructorUsedError;
  @JsonKey(name: "all_experiences")
  List<ExperienceModel> get allExperiences =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $HomeDataCopyWith<HomeData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeDataCopyWith<$Res> {
  factory $HomeDataCopyWith(HomeData value, $Res Function(HomeData) then) =
      _$HomeDataCopyWithImpl<$Res, HomeData>;
  @useResult
  $Res call({
    @JsonKey(name: "fastest_restaurant_near_you")
    RestaurantStoreGroup fastestRestaurantNearYou,
    @JsonKey(name: "todays_offer") List<MerchantModel> todaysOffer,
    @JsonKey(name: "featured_restaurants")
    List<MerchantModel> featuredRestaurants,
    @JsonKey(name: "national_favourites")
    List<MerchantModel> nationalFavourites,
    @JsonKey(name: "stores_near_you") RestaurantStoreGroup storesNearYou,
    @JsonKey(name: "try_something_new") List<MerchantModel> trySomethingNew,
    @JsonKey(name: "featured_grocery_stores")
    List<MerchantModel> featuredGroceryStores,
    @JsonKey(name: "all_shops") List<ShopModel> allShops,
    @JsonKey(name: "all_experiences") List<ExperienceModel> allExperiences,
  });

  $RestaurantStoreGroupCopyWith<$Res> get fastestRestaurantNearYou;
  $RestaurantStoreGroupCopyWith<$Res> get storesNearYou;
}

/// @nodoc
class _$HomeDataCopyWithImpl<$Res, $Val extends HomeData>
    implements $HomeDataCopyWith<$Res> {
  _$HomeDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fastestRestaurantNearYou = null,
    Object? todaysOffer = null,
    Object? featuredRestaurants = null,
    Object? nationalFavourites = null,
    Object? storesNearYou = null,
    Object? trySomethingNew = null,
    Object? featuredGroceryStores = null,
    Object? allShops = null,
    Object? allExperiences = null,
  }) {
    return _then(
      _value.copyWith(
            fastestRestaurantNearYou: null == fastestRestaurantNearYou
                ? _value.fastestRestaurantNearYou
                : fastestRestaurantNearYou // ignore: cast_nullable_to_non_nullable
                      as RestaurantStoreGroup,
            todaysOffer: null == todaysOffer
                ? _value.todaysOffer
                : todaysOffer // ignore: cast_nullable_to_non_nullable
                      as List<MerchantModel>,
            featuredRestaurants: null == featuredRestaurants
                ? _value.featuredRestaurants
                : featuredRestaurants // ignore: cast_nullable_to_non_nullable
                      as List<MerchantModel>,
            nationalFavourites: null == nationalFavourites
                ? _value.nationalFavourites
                : nationalFavourites // ignore: cast_nullable_to_non_nullable
                      as List<MerchantModel>,
            storesNearYou: null == storesNearYou
                ? _value.storesNearYou
                : storesNearYou // ignore: cast_nullable_to_non_nullable
                      as RestaurantStoreGroup,
            trySomethingNew: null == trySomethingNew
                ? _value.trySomethingNew
                : trySomethingNew // ignore: cast_nullable_to_non_nullable
                      as List<MerchantModel>,
            featuredGroceryStores: null == featuredGroceryStores
                ? _value.featuredGroceryStores
                : featuredGroceryStores // ignore: cast_nullable_to_non_nullable
                      as List<MerchantModel>,
            allShops: null == allShops
                ? _value.allShops
                : allShops // ignore: cast_nullable_to_non_nullable
                      as List<ShopModel>,
            allExperiences: null == allExperiences
                ? _value.allExperiences
                : allExperiences // ignore: cast_nullable_to_non_nullable
                      as List<ExperienceModel>,
          )
          as $Val,
    );
  }

  @override
  @pragma('vm:prefer-inline')
  $RestaurantStoreGroupCopyWith<$Res> get fastestRestaurantNearYou {
    return $RestaurantStoreGroupCopyWith<$Res>(
      _value.fastestRestaurantNearYou,
      (value) {
        return _then(_value.copyWith(fastestRestaurantNearYou: value) as $Val);
      },
    );
  }

  @override
  @pragma('vm:prefer-inline')
  $RestaurantStoreGroupCopyWith<$Res> get storesNearYou {
    return $RestaurantStoreGroupCopyWith<$Res>(_value.storesNearYou, (value) {
      return _then(_value.copyWith(storesNearYou: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$HomeDataImplCopyWith<$Res>
    implements $HomeDataCopyWith<$Res> {
  factory _$$HomeDataImplCopyWith(
    _$HomeDataImpl value,
    $Res Function(_$HomeDataImpl) then,
  ) = __$$HomeDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: "fastest_restaurant_near_you")
    RestaurantStoreGroup fastestRestaurantNearYou,
    @JsonKey(name: "todays_offer") List<MerchantModel> todaysOffer,
    @JsonKey(name: "featured_restaurants")
    List<MerchantModel> featuredRestaurants,
    @JsonKey(name: "national_favourites")
    List<MerchantModel> nationalFavourites,
    @JsonKey(name: "stores_near_you") RestaurantStoreGroup storesNearYou,
    @JsonKey(name: "try_something_new") List<MerchantModel> trySomethingNew,
    @JsonKey(name: "featured_grocery_stores")
    List<MerchantModel> featuredGroceryStores,
    @JsonKey(name: "all_shops") List<ShopModel> allShops,
    @JsonKey(name: "all_experiences") List<ExperienceModel> allExperiences,
  });

  @override
  $RestaurantStoreGroupCopyWith<$Res> get fastestRestaurantNearYou;
  @override
  $RestaurantStoreGroupCopyWith<$Res> get storesNearYou;
}

/// @nodoc
class __$$HomeDataImplCopyWithImpl<$Res>
    extends _$HomeDataCopyWithImpl<$Res, _$HomeDataImpl>
    implements _$$HomeDataImplCopyWith<$Res> {
  __$$HomeDataImplCopyWithImpl(
    _$HomeDataImpl _value,
    $Res Function(_$HomeDataImpl) _then,
  ) : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fastestRestaurantNearYou = null,
    Object? todaysOffer = null,
    Object? featuredRestaurants = null,
    Object? nationalFavourites = null,
    Object? storesNearYou = null,
    Object? trySomethingNew = null,
    Object? featuredGroceryStores = null,
    Object? allShops = null,
    Object? allExperiences = null,
  }) {
    return _then(
      _$HomeDataImpl(
        fastestRestaurantNearYou: null == fastestRestaurantNearYou
            ? _value.fastestRestaurantNearYou
            : fastestRestaurantNearYou // ignore: cast_nullable_to_non_nullable
                  as RestaurantStoreGroup,
        todaysOffer: null == todaysOffer
            ? _value._todaysOffer
            : todaysOffer // ignore: cast_nullable_to_non_nullable
                  as List<MerchantModel>,
        featuredRestaurants: null == featuredRestaurants
            ? _value._featuredRestaurants
            : featuredRestaurants // ignore: cast_nullable_to_non_nullable
                  as List<MerchantModel>,
        nationalFavourites: null == nationalFavourites
            ? _value._nationalFavourites
            : nationalFavourites // ignore: cast_nullable_to_non_nullable
                  as List<MerchantModel>,
        storesNearYou: null == storesNearYou
            ? _value.storesNearYou
            : storesNearYou // ignore: cast_nullable_to_non_nullable
                  as RestaurantStoreGroup,
        trySomethingNew: null == trySomethingNew
            ? _value._trySomethingNew
            : trySomethingNew // ignore: cast_nullable_to_non_nullable
                  as List<MerchantModel>,
        featuredGroceryStores: null == featuredGroceryStores
            ? _value._featuredGroceryStores
            : featuredGroceryStores // ignore: cast_nullable_to_non_nullable
                  as List<MerchantModel>,
        allShops: null == allShops
            ? _value._allShops
            : allShops // ignore: cast_nullable_to_non_nullable
                  as List<ShopModel>,
        allExperiences: null == allExperiences
            ? _value._allExperiences
            : allExperiences // ignore: cast_nullable_to_non_nullable
                  as List<ExperienceModel>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$HomeDataImpl implements _HomeData {
  const _$HomeDataImpl({
    @JsonKey(name: "fastest_restaurant_near_you")
    required this.fastestRestaurantNearYou,
    @JsonKey(name: "todays_offer")
    required final List<MerchantModel> todaysOffer,
    @JsonKey(name: "featured_restaurants")
    required final List<MerchantModel> featuredRestaurants,
    @JsonKey(name: "national_favourites")
    required final List<MerchantModel> nationalFavourites,
    @JsonKey(name: "stores_near_you") required this.storesNearYou,
    @JsonKey(name: "try_something_new")
    required final List<MerchantModel> trySomethingNew,
    @JsonKey(name: "featured_grocery_stores")
    required final List<MerchantModel> featuredGroceryStores,
    @JsonKey(name: "all_shops") required final List<ShopModel> allShops,
    @JsonKey(name: "all_experiences")
    required final List<ExperienceModel> allExperiences,
  }) : _todaysOffer = todaysOffer,
       _featuredRestaurants = featuredRestaurants,
       _nationalFavourites = nationalFavourites,
       _trySomethingNew = trySomethingNew,
       _featuredGroceryStores = featuredGroceryStores,
       _allShops = allShops,
       _allExperiences = allExperiences;

  factory _$HomeDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$HomeDataImplFromJson(json);

  @override
  @JsonKey(name: "fastest_restaurant_near_you")
  final RestaurantStoreGroup fastestRestaurantNearYou;
  final List<MerchantModel> _todaysOffer;
  @override
  @JsonKey(name: "todays_offer")
  List<MerchantModel> get todaysOffer {
    if (_todaysOffer is EqualUnmodifiableListView) return _todaysOffer;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_todaysOffer);
  }

  final List<MerchantModel> _featuredRestaurants;
  @override
  @JsonKey(name: "featured_restaurants")
  List<MerchantModel> get featuredRestaurants {
    if (_featuredRestaurants is EqualUnmodifiableListView)
      return _featuredRestaurants;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_featuredRestaurants);
  }

  final List<MerchantModel> _nationalFavourites;
  @override
  @JsonKey(name: "national_favourites")
  List<MerchantModel> get nationalFavourites {
    if (_nationalFavourites is EqualUnmodifiableListView)
      return _nationalFavourites;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_nationalFavourites);
  }

  @override
  @JsonKey(name: "stores_near_you")
  final RestaurantStoreGroup storesNearYou;
  final List<MerchantModel> _trySomethingNew;
  @override
  @JsonKey(name: "try_something_new")
  List<MerchantModel> get trySomethingNew {
    if (_trySomethingNew is EqualUnmodifiableListView) return _trySomethingNew;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_trySomethingNew);
  }

  final List<MerchantModel> _featuredGroceryStores;
  @override
  @JsonKey(name: "featured_grocery_stores")
  List<MerchantModel> get featuredGroceryStores {
    if (_featuredGroceryStores is EqualUnmodifiableListView)
      return _featuredGroceryStores;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_featuredGroceryStores);
  }

  final List<ShopModel> _allShops;
  @override
  @JsonKey(name: "all_shops")
  List<ShopModel> get allShops {
    if (_allShops is EqualUnmodifiableListView) return _allShops;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_allShops);
  }

  final List<ExperienceModel> _allExperiences;
  @override
  @JsonKey(name: "all_experiences")
  List<ExperienceModel> get allExperiences {
    if (_allExperiences is EqualUnmodifiableListView) return _allExperiences;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_allExperiences);
  }

  @override
  String toString() {
    return 'HomeData(fastestRestaurantNearYou: $fastestRestaurantNearYou, todaysOffer: $todaysOffer, featuredRestaurants: $featuredRestaurants, nationalFavourites: $nationalFavourites, storesNearYou: $storesNearYou, trySomethingNew: $trySomethingNew, featuredGroceryStores: $featuredGroceryStores, allShops: $allShops, allExperiences: $allExperiences)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeDataImpl &&
            (identical(
                  other.fastestRestaurantNearYou,
                  fastestRestaurantNearYou,
                ) ||
                other.fastestRestaurantNearYou == fastestRestaurantNearYou) &&
            const DeepCollectionEquality().equals(
              other._todaysOffer,
              _todaysOffer,
            ) &&
            const DeepCollectionEquality().equals(
              other._featuredRestaurants,
              _featuredRestaurants,
            ) &&
            const DeepCollectionEquality().equals(
              other._nationalFavourites,
              _nationalFavourites,
            ) &&
            (identical(other.storesNearYou, storesNearYou) ||
                other.storesNearYou == storesNearYou) &&
            const DeepCollectionEquality().equals(
              other._trySomethingNew,
              _trySomethingNew,
            ) &&
            const DeepCollectionEquality().equals(
              other._featuredGroceryStores,
              _featuredGroceryStores,
            ) &&
            const DeepCollectionEquality().equals(other._allShops, _allShops) &&
            const DeepCollectionEquality().equals(
              other._allExperiences,
              _allExperiences,
            ));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    fastestRestaurantNearYou,
    const DeepCollectionEquality().hash(_todaysOffer),
    const DeepCollectionEquality().hash(_featuredRestaurants),
    const DeepCollectionEquality().hash(_nationalFavourites),
    storesNearYou,
    const DeepCollectionEquality().hash(_trySomethingNew),
    const DeepCollectionEquality().hash(_featuredGroceryStores),
    const DeepCollectionEquality().hash(_allShops),
    const DeepCollectionEquality().hash(_allExperiences),
  );

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$HomeDataImplCopyWith<_$HomeDataImpl> get copyWith =>
      __$$HomeDataImplCopyWithImpl<_$HomeDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HomeDataImplToJson(this);
  }
}

abstract class _HomeData implements HomeData {
  const factory _HomeData({
    @JsonKey(name: "fastest_restaurant_near_you")
    required final RestaurantStoreGroup fastestRestaurantNearYou,
    @JsonKey(name: "todays_offer")
    required final List<MerchantModel> todaysOffer,
    @JsonKey(name: "featured_restaurants")
    required final List<MerchantModel> featuredRestaurants,
    @JsonKey(name: "national_favourites")
    required final List<MerchantModel> nationalFavourites,
    @JsonKey(name: "stores_near_you")
    required final RestaurantStoreGroup storesNearYou,
    @JsonKey(name: "try_something_new")
    required final List<MerchantModel> trySomethingNew,
    @JsonKey(name: "featured_grocery_stores")
    required final List<MerchantModel> featuredGroceryStores,
    @JsonKey(name: "all_shops") required final List<ShopModel> allShops,
    @JsonKey(name: "all_experiences")
    required final List<ExperienceModel> allExperiences,
  }) = _$HomeDataImpl;

  factory _HomeData.fromJson(Map<String, dynamic> json) =
      _$HomeDataImpl.fromJson;

  @override
  @JsonKey(name: "fastest_restaurant_near_you")
  RestaurantStoreGroup get fastestRestaurantNearYou;
  @override
  @JsonKey(name: "todays_offer")
  List<MerchantModel> get todaysOffer;
  @override
  @JsonKey(name: "featured_restaurants")
  List<MerchantModel> get featuredRestaurants;
  @override
  @JsonKey(name: "national_favourites")
  List<MerchantModel> get nationalFavourites;
  @override
  @JsonKey(name: "stores_near_you")
  RestaurantStoreGroup get storesNearYou;
  @override
  @JsonKey(name: "try_something_new")
  List<MerchantModel> get trySomethingNew;
  @override
  @JsonKey(name: "featured_grocery_stores")
  List<MerchantModel> get featuredGroceryStores;
  @override
  @JsonKey(name: "all_shops")
  List<ShopModel> get allShops;
  @override
  @JsonKey(name: "all_experiences")
  List<ExperienceModel> get allExperiences;
  @override
  @JsonKey(ignore: true)
  _$$HomeDataImplCopyWith<_$HomeDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RestaurantStoreGroup _$RestaurantStoreGroupFromJson(Map<String, dynamic> json) {
  return _RestaurantStoreGroup.fromJson(json);
}

/// @nodoc
mixin _$RestaurantStoreGroup {
  List<MerchantModel> get stores => throw _privateConstructorUsedError;
  List<MerchantModel> get restaurants => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RestaurantStoreGroupCopyWith<RestaurantStoreGroup> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RestaurantStoreGroupCopyWith<$Res> {
  factory $RestaurantStoreGroupCopyWith(
    RestaurantStoreGroup value,
    $Res Function(RestaurantStoreGroup) then,
  ) = _$RestaurantStoreGroupCopyWithImpl<$Res, RestaurantStoreGroup>;
  @useResult
  $Res call({List<MerchantModel> stores, List<MerchantModel> restaurants});
}

/// @nodoc
class _$RestaurantStoreGroupCopyWithImpl<
  $Res,
  $Val extends RestaurantStoreGroup
>
    implements $RestaurantStoreGroupCopyWith<$Res> {
  _$RestaurantStoreGroupCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? stores = null, Object? restaurants = null}) {
    return _then(
      _value.copyWith(
            stores: null == stores
                ? _value.stores
                : stores // ignore: cast_nullable_to_non_nullable
                      as List<MerchantModel>,
            restaurants: null == restaurants
                ? _value.restaurants
                : restaurants // ignore: cast_nullable_to_non_nullable
                      as List<MerchantModel>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RestaurantStoreGroupImplCopyWith<$Res>
    implements $RestaurantStoreGroupCopyWith<$Res> {
  factory _$$RestaurantStoreGroupImplCopyWith(
    _$RestaurantStoreGroupImpl value,
    $Res Function(_$RestaurantStoreGroupImpl) then,
  ) = __$$RestaurantStoreGroupImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<MerchantModel> stores, List<MerchantModel> restaurants});
}

/// @nodoc
class __$$RestaurantStoreGroupImplCopyWithImpl<$Res>
    extends _$RestaurantStoreGroupCopyWithImpl<$Res, _$RestaurantStoreGroupImpl>
    implements _$$RestaurantStoreGroupImplCopyWith<$Res> {
  __$$RestaurantStoreGroupImplCopyWithImpl(
    _$RestaurantStoreGroupImpl _value,
    $Res Function(_$RestaurantStoreGroupImpl) _then,
  ) : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? stores = null, Object? restaurants = null}) {
    return _then(
      _$RestaurantStoreGroupImpl(
        stores: null == stores
            ? _value._stores
            : stores // ignore: cast_nullable_to_non_nullable
                  as List<MerchantModel>,
        restaurants: null == restaurants
            ? _value._restaurants
            : restaurants // ignore: cast_nullable_to_non_nullable
                  as List<MerchantModel>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RestaurantStoreGroupImpl implements _RestaurantStoreGroup {
  const _$RestaurantStoreGroupImpl({
    required final List<MerchantModel> stores,
    required final List<MerchantModel> restaurants,
  }) : _stores = stores,
       _restaurants = restaurants;

  factory _$RestaurantStoreGroupImpl.fromJson(Map<String, dynamic> json) =>
      _$$RestaurantStoreGroupImplFromJson(json);

  final List<MerchantModel> _stores;
  @override
  List<MerchantModel> get stores {
    if (_stores is EqualUnmodifiableListView) return _stores;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_stores);
  }

  final List<MerchantModel> _restaurants;
  @override
  List<MerchantModel> get restaurants {
    if (_restaurants is EqualUnmodifiableListView) return _restaurants;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_restaurants);
  }

  @override
  String toString() {
    return 'RestaurantStoreGroup(stores: $stores, restaurants: $restaurants)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RestaurantStoreGroupImpl &&
            const DeepCollectionEquality().equals(other._stores, _stores) &&
            const DeepCollectionEquality().equals(
              other._restaurants,
              _restaurants,
            ));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_stores),
    const DeepCollectionEquality().hash(_restaurants),
  );

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RestaurantStoreGroupImplCopyWith<_$RestaurantStoreGroupImpl>
  get copyWith =>
      __$$RestaurantStoreGroupImplCopyWithImpl<_$RestaurantStoreGroupImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RestaurantStoreGroupImplToJson(this);
  }
}

abstract class _RestaurantStoreGroup implements RestaurantStoreGroup {
  const factory _RestaurantStoreGroup({
    required final List<MerchantModel> stores,
    required final List<MerchantModel> restaurants,
  }) = _$RestaurantStoreGroupImpl;

  factory _RestaurantStoreGroup.fromJson(Map<String, dynamic> json) =
      _$RestaurantStoreGroupImpl.fromJson;

  @override
  List<MerchantModel> get stores;
  @override
  List<MerchantModel> get restaurants;
  @override
  @JsonKey(ignore: true)
  _$$RestaurantStoreGroupImplCopyWith<_$RestaurantStoreGroupImpl>
  get copyWith => throw _privateConstructorUsedError;
}
