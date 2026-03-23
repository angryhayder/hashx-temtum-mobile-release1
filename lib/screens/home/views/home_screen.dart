import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tourist/common/home_notifier.dart';
import 'package:tourist/models/basket/basket_model.dart';
import 'package:tourist/models/experience/experience_model.dart';
import 'package:tourist/models/explore/shop/product_model.dart';
import 'package:tourist/models/merchant/merchant_model.dart';
import 'package:tourist/models/restaurant_service_model/restaurant_service_model.dart';
import 'package:tourist/models/shop/shop_model.dart';
import 'package:tourist/screens/home/widgets/category_product_screen.dart';
import 'package:tourist/screens/explore/providers/explore_provider.dart';
import 'package:tourist/screens/shop/views/products_screen.dart';
import 'package:tourist/widgets/custome_message.dart';
import 'package:upgrader/upgrader.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../common/theme_model.dart';
import '../../shop/views/product_details_screen.dart';
import '../../../../utils/assets.dart';
import '../../../../utils/toast_utils.dart';
import '../../../../common/basket_notifier.dart';
import '../../../utils/constants.dart';
import '../../../widgets/custom_chip.dart';
import '../../../widgets/custom_heading.dart';
import '../../../widgets/custom_search.dart';
import '../widgets/full_store_card.dart';
import '../widgets/store_card.dart';
import '../widgets/experience_card.dart';
import '../widgets/store_heading.dart';
import '../../basket/views/basket_screen.dart';
import '../../favourites/views/favourites_screen.dart';
import '../../restaurant/views/restaurant_detail_screen.dart';
import 'package:vibration/vibration.dart';

import '../../restaurant/views/restaurant_service_screen.dart';
import '../widgets/store_item_card.dart';

class HomeScreen extends StatefulWidget {
  static const routeName = "/home_page";

  const HomeScreen({super.key});

  @override
  State<StatefulWidget> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  int selectedIndex = 0;

  final List<String> tabs = [
    'All',
    'Restaurants',
    'Shops',
    'Hotels',
    'Safari & Guides',
    'Travels & Transportation',
  ];
  final List<String> restaurantFilters = [
    'Vegan',
    'Kosher',
    'Halal',
    'Vegetarian',
    'Siso',
    'Volatille',
    'Protein',
    'Meat',
  ];
  final List<String> productFilters = [
    'Accessories',
    'Beauty',
    'Food',
    'Electronics',
    'Clothing',
    'Local Product',
  ];
  String selectedShopCategory = "";
  List<String> selectedRestaurantFilters = [];
  bool isLoading = false;

  Future<void> callData() async {
    try {
      setState(() {
        isLoading = true;
      });

      final position = await Utils.getUserCoordinates();
      context.read<HomeNotifier>().setPosition(position);

      // Run multiple API calls in parallel (faster)
      await Future.wait([context.read<HomeNotifier>().getHomeData()]);
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      callData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();

    return Scaffold(
      backgroundColor: themeModel.secondBackgroundColor,
      body: MyForcedUpdateAlert(
        upgrader: Upgrader(
          durationUntilAlertAgain: Duration.zero,
          messages: CustomMessages(),
        ),
        child: SafeArea(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            child: Stack(
              children: [
                Column(
                  children: [
                    Row(
                      children: [
                        Image.asset(
                          "assets/images/logoa.png",
                          height: 40,
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: () {
                            ToastUtils.show(
                              color: Colors.green,
                              "Feature is not implemented yet.",
                            );
                          },
                          icon: SvgPicture.asset(
                            "assets/icons/ic_notification.svg",
                          ),
                        ),
                        Stack(
                          alignment: Alignment.topRight,
                          children: [
                            IconButton(
                              icon:
                                  SvgPicture.asset("assets/icons/ic_cart.svg"),
                              onPressed: () {
                                Navigator.of(
                                  context,
                                  rootNavigator: true,
                                ).pushNamed(BasketScreen.routeName);
                              },
                            ),
                            if (context
                                .watch<BasketNotifier>()
                                .basketsResult
                                .isNotEmpty)
                              Positioned(
                                right: 5,
                                child: CircleAvatar(
                                  radius: 10,
                                  backgroundColor:
                                      themeModel.secondaryColor.withOpacity(.8),
                                  child: Transform.translate(
                                    offset: const Offset(0, -1.0),
                                    child: Text(
                                      context
                                          .watch<BasketNotifier>()
                                          .basketsResult
                                          .length
                                          .toString(),
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                        IconButton(
                          onPressed: () {
                            Navigator.of(
                              context,
                              rootNavigator: true,
                            ).pushNamed(FavouritesScreen.routeName);
                          },
                          icon: const Icon(Icons.favorite_outlined,
                              color: Colors.red),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const CustomSearchBar(hintText: "Search Item or Business"),
                    const SizedBox(height: 10),
                    PreferredSize(
                      preferredSize: const Size.fromHeight(48),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: List.generate(tabs.length, (index) {
                              return GestureDetector(
                                onTap: () async {
                                  setState(() {
                                    selectedIndex = index;
                                  });
                                  if (selectedIndex == 0) {
                                    callData();
                                  } else if (selectedIndex == 1) {
                                    setState(() {
                                      isLoading = true;
                                    });
                                    await context
                                        .read<HomeNotifier>()
                                        .getRestaurants(
                                          selectedRestaurantFilters
                                              .join(",")
                                              .replaceAll(" ", "_")
                                              .toLowerCase(),
                                        );
                                    setState(() {
                                      isLoading = false;
                                    });
                                  } else if (selectedIndex == 2) {
                                    setState(() {
                                      isLoading = true;
                                    });
                                    await context.read<HomeNotifier>().getShops(
                                          selectedShopCategory.toLowerCase(),
                                        );
                                    setState(() {
                                      isLoading = false;
                                    });
                                  }
                                },
                                child: _buildTab(tabs[index], index),
                              );
                            }),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (selectedIndex == 1 || selectedIndex == 2)
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: (selectedIndex == 1
                                  ? restaurantFilters
                                  : productFilters)
                              .map(
                                (filter) => GestureDetector(
                                  onTap: () {
                                    if (selectedIndex == 1) {
                                      if (selectedRestaurantFilters.contains(
                                        filter,
                                      )) {
                                        selectedRestaurantFilters.remove(
                                          filter,
                                        );
                                      } else {
                                        selectedRestaurantFilters.add(filter);
                                      }
                                      context
                                          .read<HomeNotifier>()
                                          .getRestaurants(
                                            selectedRestaurantFilters
                                                .join(",")
                                                .replaceAll(" ", "_")
                                                .toLowerCase(),
                                          );
                                    } else if (selectedIndex == 2) {
                                      if (selectedShopCategory == filter) {
                                        selectedShopCategory = "";
                                      } else {
                                        selectedShopCategory = filter;
                                      }
                                      context.read<HomeNotifier>().getShops(
                                            selectedShopCategory.toLowerCase(),
                                          );
                                    }
                                    setState(() {});
                                  },
                                  child: CustomChip(
                                    label: filter,
                                    isSelected: (selectedIndex == 1 &&
                                            selectedRestaurantFilters
                                                .contains(filter)) ||
                                        (selectedIndex == 2 &&
                                            selectedShopCategory == filter),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    isLoading
                        ? Expanded(
                            child: Shimmer.fromColors(
                              baseColor: Colors.grey.shade300!,
                              highlightColor: Colors.grey.shade100!,
                              child: ListView(
                                children: [
                                  // This part is for the "Fastest near you" section which is the first list.
                                  const SizedBox(height: 20),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        width: 150,
                                        height: 24,
                                        color: Colors.white,
                                      ),
                                      Container(
                                        width: 24,
                                        height: 24,
                                        color: Colors.white,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  // Horizontal scrollable list for Fastest near you
                                  SizedBox(
                                    height: 250,
                                    child: ListView.builder(
                                      scrollDirection: Axis.horizontal,
                                      itemCount: 2,
                                      itemBuilder: (context, index) {
                                        return Padding(
                                          padding: const EdgeInsets.only(
                                            right: 16.0,
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Container(
                                                width: 200,
                                                height: 150,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                              ),
                                              const SizedBox(height: 8),
                                              Container(
                                                width: 150,
                                                height: 16,
                                                color: Colors.white,
                                              ),
                                              const SizedBox(height: 4),
                                              Container(
                                                width: 100,
                                                height: 12,
                                                color: Colors.white,
                                              ),
                                              const SizedBox(height: 4),
                                              Container(
                                                width: 180,
                                                height: 12,
                                                color: Colors.white,
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  const SizedBox(height: 24),
                                  // This part is for the "Today's offers" section, or the second list.
                                  // Header section: Restaurant name, rating, and arrow
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // Circular placeholder for the restaurant logo
                                      Container(
                                        width: 48,
                                        height: 48,
                                        decoration: const BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      // Restaurant name and details
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              width: 180,
                                              height: 18,
                                              color: Colors.white,
                                            ),
                                            const SizedBox(height: 8),
                                            Container(
                                              width: 120,
                                              height: 12,
                                              color: Colors.white,
                                            ),
                                          ],
                                        ),
                                      ),
                                      // Arrow icon placeholder
                                      Container(
                                        width: 24,
                                        height: 24,
                                        color: Colors.white,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  // Horizontal list of food items
                                  SizedBox(
                                    height: 250,
                                    child: ListView.builder(
                                      scrollDirection: Axis.horizontal,
                                      itemCount: 3,
                                      itemBuilder: (context, index) {
                                        return Padding(
                                          padding: const EdgeInsets.only(
                                            right: 16.0,
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              // Food image placeholder with rounded corners
                                              Stack(
                                                children: [
                                                  Container(
                                                    width: 150,
                                                    height: 150,
                                                    decoration: BoxDecoration(
                                                      color: Colors.white,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                        8.0,
                                                      ),
                                                    ),
                                                  ),
                                                  // Plus icon placeholder
                                                  Positioned(
                                                    bottom: 8,
                                                    right: 8,
                                                    child: Container(
                                                      width: 30,
                                                      height: 30,
                                                      decoration:
                                                          const BoxDecoration(
                                                        color: Colors.white,
                                                        shape: BoxShape.circle,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(height: 8),
                                              // Food item title
                                              Container(
                                                width: 120,
                                                height: 16,
                                                color: Colors.white,
                                              ),
                                              const SizedBox(height: 4),
                                              // Details like price, rating, and time
                                              Container(
                                                width: 100,
                                                height: 12,
                                                color: Colors.white,
                                              ),
                                              const SizedBox(height: 4),
                                              Container(
                                                width: 140,
                                                height: 12,
                                                color: Colors.white,
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : (selectedIndex == 0 ||
                                (selectedIndex == 1 &&
                                    context
                                        .watch<HomeNotifier>()
                                        .restaurants
                                        .isNotEmpty) ||
                                (selectedIndex == 2 &&
                                    context
                                        .watch<HomeNotifier>()
                                        .shops
                                        .isNotEmpty))
                            ? Expanded(
                                child: RefreshIndicator(
                                  onRefresh: () async {
                                    await callData();
                                  },
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.vertical,
                                    physics:
                                        const AlwaysScrollableScrollPhysics(),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        if (selectedIndex == 0) ...[
                                          const SizedBox(height: 20),
                                          if (context
                                              .watch<HomeNotifier>()
                                              .fastestRestaurantNearYou
                                              .isNotEmpty) ...[
                                            CustomHeading("Fastest near you",
                                                () {
                                              Navigator.of(
                                                context,
                                                rootNavigator: true,
                                              ).pushNamed(
                                                CategoryProductPage.routeName,
                                                arguments: {
                                                  'categoryType':
                                                      "fastest_near_you",
                                                  'categoryName':
                                                      "Fastest near you",
                                                },
                                              );
                                            }),
                                            const SizedBox(height: 20),
                                            SizedBox(
                                              height: 200,
                                              child: ListView.builder(
                                                scrollDirection:
                                                    Axis.horizontal,
                                                shrinkWrap: true,
                                                itemCount: context
                                                    .watch<HomeNotifier>()
                                                    .fastestRestaurantNearYou
                                                    .length,
                                                itemBuilder: (context, index) {
                                                  MerchantModel merchant = context
                                                      .watch<HomeNotifier>()
                                                      .fastestRestaurantNearYou
                                                      .elementAt(index);

                                                  return InkWell(
                                                    onTap: () {
                                                      if (merchant
                                                              .business_nature ==
                                                          "shop") {
                                                        context
                                                            .read<
                                                                ExploreProvider>()
                                                            .showServiceDetails(
                                                                0);
                                                        Navigator.of(
                                                          context,
                                                          rootNavigator: true,
                                                        ).pushNamed(
                                                          ProductsScreen
                                                              .routeName,
                                                          arguments: {
                                                            'serviceId':
                                                                merchant.id,
                                                            'shopName': merchant
                                                                .shop_name,
                                                          },
                                                        );
                                                      } else {
                                                        Navigator.of(
                                                          context,
                                                          rootNavigator: true,
                                                        ).pushNamed(
                                                          RestaurantServiceScreen
                                                              .routeName,
                                                          arguments: {
                                                            'merchantId':
                                                                merchant.id,
                                                            'merchantName':
                                                                merchant
                                                                    .shop_name,
                                                          },
                                                        );
                                                      }
                                                    },
                                                    child: StoreCard(
                                                      storeName:
                                                          merchant.shop_name,
                                                      priceStartingAt:
                                                          "2.30 TSW",
                                                      storeTag: "Delivery Fee",
                                                      storeRating: "4.5",
                                                      storeDuration:
                                                          "20 - 30 min",
                                                      storeImage: merchant
                                                          .shop_front_image,
                                                      showSubheading: true,
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                            const SizedBox(height: 10),
                                            Divider(
                                              color: Constants.colorGray
                                                  .withValues(
                                                alpha: 0.3,
                                              ),
                                            ),
                                          ],
                                          const SizedBox(height: 10),
                                          if (context
                                              .watch<HomeNotifier>()
                                              .todaysOffer
                                              .isNotEmpty) ...[
                                            CustomHeading("Today's offers", () {
                                              Navigator.of(
                                                context,
                                                rootNavigator: true,
                                              ).pushNamed(
                                                CategoryProductPage.routeName,
                                                arguments: {
                                                  'categoryType':
                                                      "todays_offer",
                                                  'categoryName':
                                                      "Today's offers",
                                                },
                                              );
                                            }),
                                            const SizedBox(height: 20),
                                            SizedBox(
                                              height: 200,
                                              child: ListView.builder(
                                                scrollDirection:
                                                    Axis.horizontal,
                                                shrinkWrap: true,
                                                itemCount: context
                                                    .watch<HomeNotifier>()
                                                    .todaysOffer
                                                    .length,
                                                itemBuilder: (context, index) {
                                                  MerchantModel merchant =
                                                      context
                                                          .watch<HomeNotifier>()
                                                          .todaysOffer
                                                          .elementAt(index);

                                                  return InkWell(
                                                    onTap: () {
                                                      if (merchant
                                                              .business_nature ==
                                                          "shop") {
                                                        context
                                                            .read<
                                                                ExploreProvider>()
                                                            .showServiceDetails(
                                                                0);
                                                        Navigator.of(
                                                          context,
                                                          rootNavigator: true,
                                                        ).pushNamed(
                                                          ProductsScreen
                                                              .routeName,
                                                          arguments: {
                                                            'serviceId':
                                                                merchant.id,
                                                            'shopName': merchant
                                                                .shop_name,
                                                          },
                                                        );
                                                        // Navigator.of(context,rootNavigator: true).pushNamed(ProductTwoPage.routeName, arguments: {'merchantId': merchant.id,'merchantName': merchant.shop_name},);
                                                      } else {
                                                        Navigator.of(
                                                          context,
                                                          rootNavigator: true,
                                                        ).pushNamed(
                                                          RestaurantServiceScreen
                                                              .routeName,
                                                          arguments: {
                                                            'merchantId':
                                                                merchant.id,
                                                            'merchantName':
                                                                merchant
                                                                    .shop_name,
                                                          },
                                                        );
                                                      }
                                                    },
                                                    child: StoreCard(
                                                      storeName:
                                                          merchant.shop_name,
                                                      priceStartingAt: "2.30",
                                                      storeTag: "Delivery Fee",
                                                      storeRating: "4.5",
                                                      storeDuration:
                                                          "20 - 30 min",
                                                      storeImage: merchant
                                                          .shop_front_image,
                                                      showSubheading: true,
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                            const SizedBox(height: 10),
                                            Divider(
                                              color: Constants.colorGray
                                                  .withValues(
                                                alpha: 0.3,
                                              ),
                                            ),
                                          ],
                                          if (context
                                              .watch<HomeNotifier>()
                                              .featuredRestaurants
                                              .isNotEmpty) ...[
                                            ListView.builder(
                                              itemCount: context
                                                  .watch<HomeNotifier>()
                                                  .featuredRestaurants
                                                  .length,
                                              physics:
                                                  const NeverScrollableScrollPhysics(),
                                              shrinkWrap: true,
                                              itemBuilder: (context, index) {
                                                MerchantModel merchant = context
                                                    .watch<HomeNotifier>()
                                                    .featuredRestaurants
                                                    .elementAt(index);

                                                return Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    const SizedBox(height: 10),
                                                    InkWell(
                                                      onTap: () {
                                                        if (merchant
                                                                .business_nature ==
                                                            "shop") {
                                                          context
                                                              .read<
                                                                  ExploreProvider>()
                                                              .showServiceDetails(
                                                                  0);
                                                          Navigator.of(
                                                            context,
                                                            rootNavigator: true,
                                                          ).pushNamed(
                                                            ProductsScreen
                                                                .routeName,
                                                            arguments: {
                                                              'serviceId':
                                                                  merchant.id,
                                                              'shopName':
                                                                  merchant
                                                                      .shop_name,
                                                            },
                                                          );
                                                          // Navigator.of(context,rootNavigator: true).pushNamed(ProductTwoPage.routeName, arguments: {'merchantId': merchant.id,'merchantName': merchant.shop_name},);
                                                        } else {
                                                          Navigator.of(
                                                            context,
                                                            rootNavigator: true,
                                                          ).pushNamed(
                                                            RestaurantServiceScreen
                                                                .routeName,
                                                            arguments: {
                                                              'merchantId':
                                                                  merchant.id,
                                                              'merchantName':
                                                                  merchant
                                                                      .shop_name,
                                                            },
                                                          );
                                                        }
                                                      },
                                                      child: StoreHeading(
                                                        heading:
                                                            merchant.shop_name,
                                                        subHeading:
                                                            "Free Delivery",
                                                        rating: "4.5",
                                                        image: merchant
                                                            .shop_front_image,
                                                      ),
                                                    ),
                                                    const SizedBox(height: 16),
                                                    if (merchant
                                                        .services.isNotEmpty)
                                                      SizedBox(
                                                        height: 220,
                                                        child: ListView.builder(
                                                          scrollDirection:
                                                              Axis.horizontal,
                                                          shrinkWrap: true,
                                                          itemCount: merchant
                                                              .services.length,
                                                          itemBuilder:
                                                              (context, index) {
                                                            RestaurantServiceModel
                                                                service =
                                                                merchant
                                                                    .services
                                                                    .elementAt(
                                                                        index);

                                                            return InkWell(
                                                              onTap: () {
                                                                // if(merchant.business_nature=="shop"){
                                                                //   Navigator.of(context,rootNavigator: true).pushNamed(ProductDetailsScreen.routeName,
                                                                //       arguments: {
                                                                //         'product': product,
                                                                //       });
                                                                // }else{
                                                                Navigator.of(
                                                                  context,
                                                                  rootNavigator:
                                                                      true,
                                                                ).pushNamed(
                                                                  RestaurantDetailScreen
                                                                      .routeName,
                                                                  arguments: {
                                                                    'serviceId':
                                                                        service
                                                                            .id,
                                                                  },
                                                                );
                                                                // }
                                                              },
                                                              child:
                                                                  StoreItemCard(
                                                                itemName: service
                                                                    .public_name,
                                                                itemPrice:
                                                                    "${service.base_price} TSW",
                                                                itemRating:
                                                                    "${service.rating}",
                                                                itemDuration:
                                                                    "${service.prep_time} min",
                                                                itemImage: service
                                                                    .hero_image,
                                                                showPlus: false,
                                                                cartCount: context
                                                                    .watch<
                                                                        BasketNotifier>()
                                                                    .getServiceBasketCount(
                                                                      service
                                                                          .id,
                                                                    ),
                                                                onCartClicked:
                                                                    () async {
                                                                  if (context
                                                                          .read<
                                                                              BasketNotifier>()
                                                                          .getServiceBasketCount(
                                                                            service.id,
                                                                          ) >
                                                                      0) {
                                                                    int itemId = context
                                                                        .read<
                                                                            BasketNotifier>()
                                                                        .getItemIdByService(
                                                                          service
                                                                              .id,
                                                                        );
                                                                    await context
                                                                        .read<
                                                                            BasketNotifier>()
                                                                        .deleteBasketItem(
                                                                          itemId,
                                                                        );
                                                                  } else {
                                                                    // await context.read<BasketProvider>().addServiceToBasket(service.id, 1);
                                                                  }
                                                                  setState(
                                                                      () {});
                                                                },
                                                              ),
                                                            );
                                                          },
                                                        ),
                                                      ),
                                                    const SizedBox(height: 10),
                                                  ],
                                                );
                                              },
                                            ),
                                            Divider(
                                              color: Constants.colorGray
                                                  .withValues(
                                                alpha: 0.3,
                                              ),
                                            ),
                                            const SizedBox(height: 10),
                                          ],
                                          if (context
                                              .watch<HomeNotifier>()
                                              .nationalFavourite
                                              .isNotEmpty) ...[
                                            CustomHeading("National favourite",
                                                () {
                                              Navigator.of(
                                                context,
                                                rootNavigator: true,
                                              ).pushNamed(
                                                CategoryProductPage.routeName,
                                                arguments: {
                                                  'categoryType':
                                                      "national_favourite",
                                                  'categoryName':
                                                      "National favourite",
                                                },
                                              );
                                            }),
                                            const SizedBox(height: 20),
                                            SizedBox(
                                              height: 200,
                                              child: ListView.builder(
                                                scrollDirection:
                                                    Axis.horizontal,
                                                shrinkWrap: true,
                                                itemCount: context
                                                    .watch<HomeNotifier>()
                                                    .nationalFavourite
                                                    .length,
                                                itemBuilder: (context, index) {
                                                  MerchantModel merchant =
                                                      context
                                                          .watch<HomeNotifier>()
                                                          .nationalFavourite
                                                          .elementAt(index);

                                                  return InkWell(
                                                    onTap: () {
                                                      if (merchant
                                                              .business_nature ==
                                                          "shop") {
                                                        context
                                                            .read<
                                                                ExploreProvider>()
                                                            .showServiceDetails(
                                                                0);
                                                        Navigator.of(
                                                          context,
                                                          rootNavigator: true,
                                                        ).pushNamed(
                                                          ProductsScreen
                                                              .routeName,
                                                          arguments: {
                                                            'serviceId':
                                                                merchant.id,
                                                            'shopName': merchant
                                                                .shop_name,
                                                          },
                                                        );
                                                        // Navigator.of(context,rootNavigator: true).pushNamed(ProductTwoPage.routeName, arguments: {'merchantId': merchant.id,'merchantName': merchant.shop_name},);
                                                      } else {
                                                        Navigator.of(
                                                          context,
                                                          rootNavigator: true,
                                                        ).pushNamed(
                                                          RestaurantServiceScreen
                                                              .routeName,
                                                          arguments: {
                                                            'merchantId':
                                                                merchant.id,
                                                            'merchantName':
                                                                merchant
                                                                    .shop_name,
                                                          },
                                                        );
                                                      }
                                                    },
                                                    child: StoreCard(
                                                      storeName:
                                                          merchant.shop_name,
                                                      priceStartingAt: "2.30",
                                                      storeTag: "Delivery Fee",
                                                      storeRating: "4.5",
                                                      storeDuration:
                                                          "20 - 30 min",
                                                      storeImage: merchant
                                                          .shop_front_image,
                                                      showSubheading: true,
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                            const SizedBox(height: 20),
                                          ],
                                          if (context
                                              .watch<HomeNotifier>()
                                              .experiences
                                              .isNotEmpty) ...[
                                            SizedBox(
                                              height: 148,
                                              child: ListView.builder(
                                                scrollDirection:
                                                    Axis.horizontal,
                                                shrinkWrap: true,
                                                itemCount: context
                                                    .watch<HomeNotifier>()
                                                    .experiences
                                                    .length,
                                                itemBuilder: (context, index) {
                                                  ExperienceModel experience =
                                                      context
                                                          .watch<HomeNotifier>()
                                                          .experiences
                                                          .elementAt(index);

                                                  return InkWell(
                                                    onTap: () {
                                                      launchInBrowser(
                                                        experience.link,
                                                      );
                                                    },
                                                    child: ExperienceCard(
                                                      background: Colors.green
                                                          .withValues(
                                                              alpha: 0.08),
                                                      title: experience.name,
                                                      subTitle: experience
                                                          .description,
                                                      image: experience.image,
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                            const SizedBox(height: 20),
                                          ],
                                          if (context
                                              .watch<HomeNotifier>()
                                              .storesNearYou
                                              .isNotEmpty) ...[
                                            CustomHeading("Stores near you",
                                                () {
                                              Navigator.of(
                                                context,
                                                rootNavigator: true,
                                              ).pushNamed(
                                                CategoryProductPage.routeName,
                                                arguments: {
                                                  'categoryType':
                                                      "store_near_you",
                                                  'categoryName':
                                                      "Stores near you",
                                                },
                                              );
                                            }),
                                            const SizedBox(height: 20),
                                            SizedBox(
                                              height: 200,
                                              child: ListView.builder(
                                                scrollDirection:
                                                    Axis.horizontal,
                                                shrinkWrap: true,
                                                itemCount: context
                                                    .watch<HomeNotifier>()
                                                    .storesNearYou
                                                    .length,
                                                itemBuilder: (context, index) {
                                                  MerchantModel merchant =
                                                      context
                                                          .watch<HomeNotifier>()
                                                          .storesNearYou
                                                          .elementAt(index);

                                                  return InkWell(
                                                    onTap: () {
                                                      if (merchant
                                                              .business_nature ==
                                                          "shop") {
                                                        context
                                                            .read<
                                                                ExploreProvider>()
                                                            .showServiceDetails(
                                                                0);
                                                        Navigator.of(
                                                          context,
                                                          rootNavigator: true,
                                                        ).pushNamed(
                                                          ProductsScreen
                                                              .routeName,
                                                          arguments: {
                                                            'serviceId':
                                                                merchant.id,
                                                            'shopName': merchant
                                                                .shop_name,
                                                          },
                                                        );
                                                        // Navigator.of(context,rootNavigator: true).pushNamed(ProductTwoPage.routeName, arguments: {'merchantId': merchant.id,'merchantName': merchant.shop_name},);
                                                      } else {
                                                        Navigator.of(
                                                          context,
                                                          rootNavigator: true,
                                                        ).pushNamed(
                                                          RestaurantServiceScreen
                                                              .routeName,
                                                          arguments: {
                                                            'merchantId':
                                                                merchant.id,
                                                            'merchantName':
                                                                merchant
                                                                    .shop_name,
                                                          },
                                                        );
                                                      }
                                                    },
                                                    child: StoreCard(
                                                      storeName:
                                                          merchant.shop_name,
                                                      priceStartingAt:
                                                          "2.30 TSW",
                                                      storeTag: "Delivery Fee",
                                                      storeRating: "4.5",
                                                      storeDuration:
                                                          "20 - 30 min",
                                                      storeImage: merchant
                                                          .shop_front_image,
                                                      showSubheading: true,
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                            const SizedBox(height: 10),
                                            Divider(
                                              color: Constants.colorGray
                                                  .withValues(
                                                alpha: 0.3,
                                              ),
                                            ),
                                          ],
                                          if (context
                                              .watch<HomeNotifier>()
                                              .featuredGroceryStores
                                              .isNotEmpty) ...[
                                            ListView.builder(
                                              itemCount: context
                                                  .watch<HomeNotifier>()
                                                  .featuredGroceryStores
                                                  .length,
                                              shrinkWrap: true,
                                              physics:
                                                  const NeverScrollableScrollPhysics(),
                                              itemBuilder: (context, index) {
                                                MerchantModel merchant = context
                                                    .watch<HomeNotifier>()
                                                    .featuredGroceryStores
                                                    .elementAt(index);

                                                return Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    const SizedBox(height: 10),
                                                    InkWell(
                                                      onTap: () {
                                                        if (merchant
                                                                .business_nature ==
                                                            "shop") {
                                                          context
                                                              .read<
                                                                  ExploreProvider>()
                                                              .showServiceDetails(
                                                                  0);
                                                          Navigator.of(
                                                            context,
                                                            rootNavigator: true,
                                                          ).pushNamed(
                                                            ProductsScreen
                                                                .routeName,
                                                            arguments: {
                                                              'serviceId':
                                                                  merchant.id,
                                                              'shopName':
                                                                  merchant
                                                                      .shop_name,
                                                            },
                                                          );
                                                          // Navigator.of(context,rootNavigator: true).pushNamed(ProductTwoPage.routeName, arguments: {'merchantId': merchant.id,'merchantName': merchant.shop_name},);
                                                        } else {
                                                          Navigator.of(
                                                            context,
                                                            rootNavigator: true,
                                                          ).pushNamed(
                                                            RestaurantServiceScreen
                                                                .routeName,
                                                            arguments: {
                                                              'merchantId':
                                                                  merchant.id,
                                                              'merchantName':
                                                                  merchant
                                                                      .shop_name,
                                                            },
                                                          );
                                                        }
                                                      },
                                                      child: StoreHeading(
                                                        heading:
                                                            merchant.shop_name,
                                                        subHeading:
                                                            "From Cotsco Wholesale",
                                                        rating: "4.5",
                                                        image: merchant
                                                            .shop_front_image,
                                                        ratingAtLast: false,
                                                      ),
                                                    ),
                                                    const SizedBox(height: 16),
                                                    if (merchant
                                                        .products.isNotEmpty)
                                                      SizedBox(
                                                        height: 220,
                                                        child: ListView.builder(
                                                          scrollDirection:
                                                              Axis.horizontal,
                                                          shrinkWrap: true,
                                                          itemCount: merchant
                                                              .products.length,
                                                          itemBuilder:
                                                              (context, index) {
                                                            ProductModel
                                                                product =
                                                                merchant
                                                                    .products
                                                                    .elementAt(
                                                                        index);

                                                            return GestureDetector(
                                                              onTap: () {
                                                                if (merchant
                                                                        .business_nature ==
                                                                    "shop") {
                                                                  Navigator.of(
                                                                    context,
                                                                    rootNavigator:
                                                                        true,
                                                                  ).pushNamed(
                                                                    ProductDetailsScreen
                                                                        .routeName,
                                                                    arguments: {
                                                                      'product':
                                                                          product,
                                                                    },
                                                                  );
                                                                } else {
                                                                  Navigator.of(
                                                                    context,
                                                                    rootNavigator:
                                                                        true,
                                                                  ).pushNamed(
                                                                    RestaurantDetailScreen
                                                                        .routeName,
                                                                    arguments: {
                                                                      'serviceId':
                                                                          product
                                                                              .id,
                                                                    },
                                                                  );
                                                                }
                                                              },
                                                              child:
                                                                  StoreItemCard(
                                                                itemName:
                                                                    product
                                                                        .name,
                                                                itemPrice:
                                                                    "${product.pricing} TSW",
                                                                itemRating:
                                                                    "4.5",
                                                                itemDuration:
                                                                    "20 - 30 min",
                                                                cartCount: context
                                                                    .watch<
                                                                        BasketNotifier>()
                                                                    .getProductBasketCount(
                                                                      product
                                                                          .id,
                                                                    ),
                                                                itemImage: product
                                                                    .imageUrl,
                                                                onCartClicked:
                                                                    () async {
                                                                  if (context
                                                                          .read<
                                                                              BasketNotifier>()
                                                                          .getProductBasketCount(
                                                                            product.id,
                                                                          ) >
                                                                      0) {
                                                                    int itemId = context
                                                                        .read<
                                                                            BasketNotifier>()
                                                                        .getItemIdByProduct(
                                                                          product
                                                                              .id,
                                                                        );
                                                                    await context
                                                                        .read<
                                                                            BasketNotifier>()
                                                                        .deleteBasketItem(
                                                                          itemId,
                                                                        );
                                                                  } else {
                                                                    await context
                                                                        .read<
                                                                            BasketNotifier>()
                                                                        .addToBasket(
                                                                          product
                                                                              .id,
                                                                          1,
                                                                        );
                                                                  }
                                                                  setState(
                                                                      () {});
                                                                },
                                                              ),
                                                            );
                                                          },
                                                        ),
                                                      ),
                                                    const SizedBox(height: 10),
                                                  ],
                                                );
                                              },
                                            ),
                                            Divider(
                                              color: Constants.colorGray
                                                  .withValues(
                                                alpha: 0.3,
                                              ),
                                            ),
                                            const SizedBox(height: 10),
                                          ],
                                          if (context
                                              .watch<HomeNotifier>()
                                              .trySomethingNew
                                              .isNotEmpty) ...[
                                            CustomHeading("Try something new",
                                                () {
                                              Navigator.of(
                                                context,
                                                rootNavigator: true,
                                              ).pushNamed(
                                                CategoryProductPage.routeName,
                                                arguments: {
                                                  'categoryType':
                                                      "try_something_new",
                                                  'categoryName':
                                                      "Try something new",
                                                },
                                              );
                                            }),
                                            const SizedBox(height: 20),
                                            SizedBox(
                                              height: 200,
                                              child: ListView.builder(
                                                scrollDirection:
                                                    Axis.horizontal,
                                                shrinkWrap: true,
                                                itemCount: context
                                                    .watch<HomeNotifier>()
                                                    .trySomethingNew
                                                    .length,
                                                itemBuilder: (context, index) {
                                                  MerchantModel merchant =
                                                      context
                                                          .watch<HomeNotifier>()
                                                          .trySomethingNew
                                                          .elementAt(index);

                                                  return StoreCard(
                                                    storeName:
                                                        merchant.shop_name,
                                                    priceStartingAt: "2.30",
                                                    storeTag: "Delivery Fee",
                                                    storeRating: "4.5",
                                                    storeDuration:
                                                        "20 - 30 min",
                                                    storeImage: merchant
                                                        .shop_front_image,
                                                    showSubheading: true,
                                                  );
                                                },
                                              ),
                                            ),
                                            const SizedBox(height: 10),
                                            Divider(
                                              color: Constants.colorGray
                                                  .withValues(
                                                alpha: 0.3,
                                              ),
                                            ),
                                            const SizedBox(height: 10),
                                          ],
                                          if (false) ...[
                                            CustomHeading(
                                                "Hotels offers", () {}),
                                            const SizedBox(height: 20),
                                            const SizedBox(
                                              height: 200,
                                              child: Center(
                                                child: Text(
                                                  "Coming soon",
                                                  style: TextStyle(
                                                    color: Constants.colorBlack,
                                                    fontSize: 20,
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                ),
                                              ),
                                              // child: ListView.builder(
                                              //     scrollDirection: Axis.horizontal,
                                              //     shrinkWrap: true,
                                              //     itemCount: 10,
                                              //     itemBuilder: (context, index) {
                                              //       return StoreCard(
                                              //         storeName: "Chakalaka Steak House ",
                                              //         priceStartingAt: "2.30 TSW",
                                              //         storeTag: "Delivery Fee",
                                              //         storeRating: "4.5",
                                              //         storeDuration: "20 - 30 min",
                                              //         storeImage: "assets/images/sample_food.png",
                                              //         showSubheading: true,
                                              //       );
                                              //     }),
                                            ),
                                            const SizedBox(height: 10),
                                            Divider(
                                              color: Constants.colorGray
                                                  .withValues(
                                                alpha: 0.3,
                                              ),
                                            ),
                                            const SizedBox(height: 10),
                                          ],
                                          if (context
                                              .watch<HomeNotifier>()
                                              .allShops
                                              .isNotEmpty) ...[
                                            CustomHeading("All Stores", () {
                                              Navigator.of(
                                                context,
                                                rootNavigator: true,
                                              ).pushNamed(
                                                CategoryProductPage.routeName,
                                                arguments: {
                                                  'categoryType': "all_stores",
                                                  'categoryName': "All Stores",
                                                },
                                              );
                                            }),
                                            const SizedBox(height: 10),
                                            ListView.builder(
                                              scrollDirection: Axis.vertical,
                                              itemCount: context
                                                  .watch<HomeNotifier>()
                                                  .allShops
                                                  .length,
                                              shrinkWrap: true,
                                              physics:
                                                  const NeverScrollableScrollPhysics(),
                                              itemBuilder: (context, index) {
                                                ShopModel shop = context
                                                    .watch<HomeNotifier>()
                                                    .allShops
                                                    .elementAt(index);

                                                return InkWell(
                                                  onTap: () {
                                                    context
                                                        .read<ExploreProvider>()
                                                        .showServiceDetails(0);
                                                    Navigator.of(
                                                      context,
                                                      rootNavigator: true,
                                                    ).pushNamed(
                                                      ProductsScreen.routeName,
                                                      arguments: {
                                                        'serviceId': shop.id,
                                                        'shopName':
                                                            shop.shop_name,
                                                      },
                                                    );
                                                    // Navigator.of(context,rootNavigator: true).pushNamed(ProductTwoPage.routeName, arguments: {'merchantId': shop.id,'merchantName': shop.firstname+" "+shop.lastname},);
                                                  },
                                                  child: FullStoreCard(
                                                    storeName:
                                                        "${shop.shop_name}",
                                                    storeRating: '4.5',
                                                    storeDuration:
                                                        '20 - 30 min',
                                                    storeImage:
                                                        shop.shop_front_image,
                                                  ),
                                                );
                                              },
                                            ),
                                          ],
                                        ],
                                        if (selectedIndex == 1) ...[
                                          ListView.builder(
                                            itemCount: context
                                                .watch<HomeNotifier>()
                                                .restaurants
                                                .length,
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            shrinkWrap: true,
                                            itemBuilder: (context, index) {
                                              MerchantModel merchant = context
                                                  .watch<HomeNotifier>()
                                                  .restaurants
                                                  .elementAt(index);

                                              return Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  const SizedBox(height: 10),
                                                  InkWell(
                                                    onTap: () {
                                                      if (merchant
                                                              .business_nature ==
                                                          "shop") {
                                                        context
                                                            .read<
                                                                ExploreProvider>()
                                                            .showServiceDetails(
                                                                0);
                                                        Navigator.of(
                                                          context,
                                                          rootNavigator: true,
                                                        ).pushNamed(
                                                          ProductsScreen
                                                              .routeName,
                                                          arguments: {
                                                            'serviceId':
                                                                merchant.id,
                                                            'shopName': merchant
                                                                .shop_name,
                                                          },
                                                        );
                                                        // Navigator.of(context,rootNavigator: true).pushNamed(ProductTwoPage.routeName, arguments: {'merchantId': merchant.id,'merchantName': merchant.shop_name},);
                                                      } else {
                                                        Navigator.of(
                                                          context,
                                                          rootNavigator: true,
                                                        ).pushNamed(
                                                          RestaurantServiceScreen
                                                              .routeName,
                                                          arguments: {
                                                            'merchantId':
                                                                merchant.id,
                                                            'merchantName':
                                                                merchant
                                                                    .shop_name,
                                                          },
                                                        );
                                                      }
                                                    },
                                                    child: StoreHeading(
                                                      heading:
                                                          merchant.shop_name,
                                                      subHeading:
                                                          "Free Delivery",
                                                      rating: "4.5",
                                                      image: merchant
                                                          .shop_front_image,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 16),
                                                  if (merchant
                                                      .services.isNotEmpty)
                                                    SizedBox(
                                                      height: 220,
                                                      child: ListView.builder(
                                                        scrollDirection:
                                                            Axis.horizontal,
                                                        shrinkWrap: true,
                                                        itemCount: merchant
                                                            .services.length,
                                                        itemBuilder:
                                                            (context, index) {
                                                          RestaurantServiceModel
                                                              service = merchant
                                                                  .services
                                                                  .elementAt(
                                                                      index);

                                                          return InkWell(
                                                            onTap: () {
                                                              // if(merchant.business_nature=="shop"){
                                                              //   Navigator.of(context,rootNavigator: true).pushNamed(ProductDetailsScreen.routeName,
                                                              //       arguments: {
                                                              //         'product': product,
                                                              //       });
                                                              // }else{
                                                              Navigator.of(
                                                                context,
                                                                rootNavigator:
                                                                    true,
                                                              ).pushNamed(
                                                                RestaurantDetailScreen
                                                                    .routeName,
                                                                arguments: {
                                                                  'serviceId':
                                                                      service
                                                                          .id,
                                                                },
                                                              );
                                                              // }
                                                            },
                                                            child: StoreCard(
                                                              storeName: service
                                                                  .public_name,
                                                              priceStartingAt:
                                                                  "${service.base_price} TSW",
                                                              storeTag:
                                                                  "${service.short_description}",
                                                              storeRating:
                                                                  "${service.rating}",
                                                              storeDuration:
                                                                  "${service.prep_time} min",
                                                              storeImage: service
                                                                  .hero_image,
                                                              showSubheading:
                                                                  true,
                                                            ),
                                                            // child: StoreItemCard(
                                                            //   itemName: service.public_name,
                                                            //   itemPrice: "${service.base_price} TSW",
                                                            //   itemRating: "${service.rating}",
                                                            //   itemDuration: "${service.prep_time} min",
                                                            //   itemImage: service.hero_image,
                                                            //   cartCount: context.watch<BasketProvider>().getServiceBasketCount(service.id),
                                                            //   onCartClicked: ()async{
                                                            //     if(context.read<BasketProvider>().getServiceBasketCount(service.id)>0){
                                                            //       int itemId=context.read<BasketProvider>().getItemIdByService(service.id);
                                                            //       await context.read<BasketProvider>().deleteBasketItem(itemId);
                                                            //     }else{
                                                            //       // await context.read<BasketProvider>().addServiceToBasket(service.id, 1);
                                                            //       print("Cart count");
                                                            //       print(context.read<BasketProvider>().getServiceBasketCount(service.id));
                                                            //     }
                                                            //     setState(() {
                                                            //
                                                            //     });
                                                            //   },),
                                                          );
                                                        },
                                                      ),
                                                    ),
                                                  const SizedBox(height: 10),
                                                ],
                                              );
                                            },
                                          ),
                                        ],
                                        if (selectedIndex == 2) ...[
                                          ListView.builder(
                                            itemCount: context
                                                .watch<HomeNotifier>()
                                                .shops
                                                .length,
                                            shrinkWrap: true,
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            itemBuilder: (context, index) {
                                              MerchantModel merchant = context
                                                  .watch<HomeNotifier>()
                                                  .shops
                                                  .elementAt(index);

                                              return Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  const SizedBox(height: 10),
                                                  InkWell(
                                                    onTap: () {
                                                      if (merchant
                                                              .business_nature ==
                                                          "shop") {
                                                        context
                                                            .read<
                                                                ExploreProvider>()
                                                            .showServiceDetails(
                                                                0);
                                                        Navigator.of(
                                                          context,
                                                          rootNavigator: true,
                                                        ).pushNamed(
                                                          ProductsScreen
                                                              .routeName,
                                                          arguments: {
                                                            'serviceId':
                                                                merchant.id,
                                                            'shopName': merchant
                                                                .shop_name,
                                                          },
                                                        );
                                                        // Navigator.of(context,rootNavigator: true).pushNamed(ProductTwoPage.routeName, arguments: {'merchantId': merchant.id,'merchantName': merchant.shop_name},);
                                                      } else {
                                                        Navigator.of(
                                                          context,
                                                          rootNavigator: true,
                                                        ).pushNamed(
                                                          RestaurantServiceScreen
                                                              .routeName,
                                                          arguments: {
                                                            'merchantId':
                                                                merchant.id,
                                                            'merchantName':
                                                                merchant
                                                                    .shop_name,
                                                          },
                                                        );
                                                      }
                                                    },
                                                    child: StoreHeading(
                                                      heading:
                                                          merchant.shop_name,
                                                      subHeading:
                                                          "From Cotsco Wholesale",
                                                      rating: "4.5",
                                                      image: merchant
                                                          .shop_front_image,
                                                      ratingAtLast: false,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 16),
                                                  if (merchant
                                                      .products.isNotEmpty)
                                                    SizedBox(
                                                      height: 220,
                                                      child: ListView.builder(
                                                        scrollDirection:
                                                            Axis.horizontal,
                                                        shrinkWrap: true,
                                                        itemCount: merchant
                                                            .products.length,
                                                        itemBuilder:
                                                            (context, index) {
                                                          ProductModel product =
                                                              merchant.products
                                                                  .elementAt(
                                                                      index);

                                                          return GestureDetector(
                                                            onTap: () {
                                                              if (merchant
                                                                      .business_nature ==
                                                                  "shop") {
                                                                Navigator.of(
                                                                  context,
                                                                  rootNavigator:
                                                                      true,
                                                                ).pushNamed(
                                                                  ProductDetailsScreen
                                                                      .routeName,
                                                                  arguments: {
                                                                    'product':
                                                                        product,
                                                                  },
                                                                );
                                                              } else {
                                                                Navigator.of(
                                                                  context,
                                                                  rootNavigator:
                                                                      true,
                                                                ).pushNamed(
                                                                  RestaurantDetailScreen
                                                                      .routeName,
                                                                  arguments: {
                                                                    'serviceId':
                                                                        product
                                                                            .id,
                                                                  },
                                                                );
                                                              }
                                                            },
                                                            child:
                                                                StoreItemCard(
                                                              itemName:
                                                                  product.name,
                                                              itemPrice:
                                                                  "${product.pricing} TSW",
                                                              itemRating: "4.5",
                                                              itemDuration:
                                                                  "20 - 30 min",
                                                              cartCount: context
                                                                  .watch<
                                                                      BasketNotifier>()
                                                                  .getProductBasketCount(
                                                                    product.id,
                                                                  ),
                                                              itemImage: product
                                                                  .imageUrl,
                                                              onCartClicked:
                                                                  () async {
                                                                if (context
                                                                        .read<
                                                                            BasketNotifier>()
                                                                        .getProductBasketCount(
                                                                          product
                                                                              .id,
                                                                        ) >
                                                                    0) {
                                                                  int itemId = context
                                                                      .read<
                                                                          BasketNotifier>()
                                                                      .getItemIdByProduct(
                                                                        product
                                                                            .id,
                                                                      );
                                                                  await context
                                                                      .read<
                                                                          BasketNotifier>()
                                                                      .deleteBasketItem(
                                                                        itemId,
                                                                      );
                                                                } else {
                                                                  await context
                                                                      .read<
                                                                          BasketNotifier>()
                                                                      .addToBasket(
                                                                        product
                                                                            .id,
                                                                        1,
                                                                      );
                                                                }
                                                                setState(() {});
                                                              },
                                                            ),
                                                          );
                                                        },
                                                      ),
                                                    ),
                                                  const SizedBox(height: 10),
                                                ],
                                              );
                                            },
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ),
                              )
                            : (selectedIndex == 0 ||
                                    selectedIndex == 1 ||
                                    selectedIndex == 2)
                                ? Expanded(
                                    child: Center(
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 30.0,
                                        ),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            const SizedBox(
                                                width: double.maxFinite),
                                            SvgPicture.asset(
                                              Assets.kNoItemImage,
                                              height: MediaQuery.of(context)
                                                      .size
                                                      .height /
                                                  3,
                                            ),
                                            const SizedBox(height: 20),
                                            Text(
                                              'No models available yet !',
                                              style: themeModel.theme
                                                  .appBarTheme.titleTextStyle!
                                                  .copyWith(
                                                      color: Colors.black87),
                                            ),
                                            // SizedBox(height: MediaQuery.of(context).size.height/5,),
                                          ],
                                        ),
                                      ),
                                    ),
                                  )
                                : const SizedBox.shrink(),
                    if (selectedIndex > 2)
                      const Expanded(
                        child: Center(
                          child: Text(
                            "Coming Soon",
                            style: TextStyle(
                              color: Constants.colorPrimary,
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),

                if (context.read<BasketNotifier>().basketsResult.isNotEmpty)
                  const BasketShakeWidget(),
                // Positioned(
                //   bottom: 16,
                //   left: 0,
                //   right: 0,
                //   child: Center(
                //     child: ConstrainedBox(
                //       constraints: BoxConstraints(
                //         maxWidth: MediaQuery.of(context).size.width * 0.6,
                //       ),
                //       child: InkWell(
                //         onTap: (){
                //           Navigator.of(context,rootNavigator: true).pushNamed(BasketPage.routeName);
                //         },
                //         child: Container(
                //           height: 52,
                //           decoration: BoxDecoration(
                //             color: Constants.colorBlack,
                //             borderRadius: const BorderRadius.all(Radius.circular(80)),
                //             boxShadow: [
                //               BoxShadow(
                //                 color: Colors.black.withOpacity(0.3), // soft black shadow
                //                 blurRadius: 8, // how soft
                //                 offset: const Offset(0, 4), // downward shadow
                //               ),
                //             ],
                //           ),
                //           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                //           child: Row(
                //             mainAxisSize: MainAxisSize.min, // wrap content
                //             children: [
                //               const Icon(Icons.shopping_cart_outlined, color: Constants.colorWhite),
                //               const SizedBox(width: 4),
                //               Flexible(
                //                 child: Text(
                //                   "${context.read<BasketProvider>().basketsResult.length} Open Baskets",
                //                   style: const TextStyle(
                //                     color: Constants.colorWhite,
                //                     fontSize: 16,
                //                     fontWeight: FontWeight.w600,
                //                   ),
                //                   overflow: TextOverflow.ellipsis, // truncates if too long
                //                 ),
                //               ),
                //             ],
                //           ),
                //         ),
                //       ),
                //     ),
                //   ),
                // )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTab(String title, int index) {
    bool isSelected = selectedIndex == index;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: isSelected
                ? Constants.colorBlack
                : Constants.colorSecondaryBackground,
            width: 3,
          ),
        ),
      ),
      child: Text(
        title,
        style: TextStyle(
          color: isSelected ? Constants.colorBlack : Constants.colorBlack,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }

  Future<void> launchInBrowser(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication, // Opens in browser
    )) {
      ToastUtils.show(color: Colors.red, "Cannot launch url");
    }
  }
}

class BasketShakeWidget extends StatefulWidget {
  const BasketShakeWidget({super.key});

  @override
  _BasketShakeWidgetState createState() => _BasketShakeWidgetState();
}

class _BasketShakeWidgetState extends State<BasketShakeWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  int _prevLength = 0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600), // longer for bigger shake
    );

    // More intense shake
    _animation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0, end: -16), weight: 1),
      TweenSequenceItem(tween: Tween(begin: -16, end: 16), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 16, end: -16), weight: 2),
      TweenSequenceItem(tween: Tween(begin: -16, end: 8), weight: 1),
      TweenSequenceItem(tween: Tween(begin: 8, end: 0), weight: 1),
    ]).animate(_controller);

    _controller.addStatusListener((status) async {
      if (status == AnimationStatus.forward) {
        if (await Vibration.hasVibrator() ?? false) {
          Vibration.vibrate(duration: 100); // short vibration
        }
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  int _getTotalItems(List<BasketModel> baskets) {
    return baskets.fold(0, (sum, basket) => sum + basket.items.length);
  }

  @override
  Widget build(BuildContext context) {
    final basketsResult = context.watch<BasketNotifier>().basketsResult;
    final totalItems = _getTotalItems(basketsResult);

    if (_prevLength != totalItems) {
      _prevLength = totalItems;
      _controller.forward(from: 0.0);
    }

    if (basketsResult.isEmpty) return const SizedBox();

    return Positioned(
      bottom: 8,
      left: 0,
      right: 0,
      child: Center(
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(_animation.value, 0),
              child: child,
            );
          },
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.6,
            ),
            child: InkWell(
              onTap: () {
                Navigator.of(
                  context,
                  rootNavigator: true,
                ).pushNamed(BasketScreen.routeName);
              },
              child: Container(
                height: 32,
                decoration: BoxDecoration(
                  color: Constants.colorBlack,
                  borderRadius: const BorderRadius.all(Radius.circular(80)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.shopping_cart_outlined,
                      color: Constants.colorWhite,
                      size: 20,
                    ),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        "${basketsResult.length} Open Baskets",
                        style: const TextStyle(
                          color: Constants.colorWhite,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
