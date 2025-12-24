import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tourist/models/basket_merchant/basket_merchant_model.dart';
import 'package:tourist/models/restaurant_service_model/restaurant_service_model.dart';
import 'package:tourist/screens/shop/views/products_screen.dart';
import 'package:tourist/utils/constants.dart';

import '../../../../common/home_notifier.dart';
import '../../../../common/theme_model.dart';
import '../../../../models/product/product_model.dart';
import '../../../../utils/assets.dart';
import '../../../../common/basket_notifier.dart';
import '../../home/widgets/store_heading.dart';
import '../../home/widgets/store_item_card.dart';
import '../../shop/views/product_details_screen.dart';
import '../../restaurant/views/restaurant_detail_screen.dart';
import '../../restaurant/views/restaurant_service_screen.dart';

class FavouritesScreen extends StatefulWidget {
  static const routeName = "favourites";

  const FavouritesScreen();

  @override
  State<StatefulWidget> createState() => _FavouritesScreenState();
}

class _FavouritesScreenState extends State<FavouritesScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<HomeNotifier>().getAllFavourites();
    });
  }

  @override
  Widget build(BuildContext context) {
    final homeProvider = context.watch<HomeNotifier>();
    final themeModel = context.watch<ThemeModel>();

    return Scaffold(
      backgroundColor: Constants.colorWhite,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    icon: const Icon(
                      Icons.arrow_back_rounded,
                      color: Constants.colorBlack,
                    ),
                  ),
                ),
                const Center(
                  child: Text(
                    'Favourites',
                    style: TextStyle(
                      color: Constants.colorBlack,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),

            homeProvider.isLoading
                ? Expanded(
                    child: Shimmer.fromColors(
                      baseColor: Colors.grey.shade300,
                      highlightColor: Colors.grey.shade100,
                      child: ListView.builder(
                        itemCount: 4, // Number of shimmer items to display
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16.0,
                              vertical: 12.0,
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Placeholder for the logo/image
                                Container(
                                  width: 60,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                // Placeholder for the title and subtitle text
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const SizedBox(height: 8),
                                      Container(
                                        width:
                                            180, // Placeholder for the main title
                                        height: 18,
                                        color: Colors.white,
                                      ),
                                      const SizedBox(height: 8),
                                      Container(
                                        width:
                                            100, // Placeholder for the subtitle/item count
                                        height: 14,
                                        color: Colors.white,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 16),
                                // Placeholder for the price
                                Padding(
                                  padding: const EdgeInsets.only(top: 8.0),
                                  child: Container(
                                    width: 70,
                                    height: 18,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  )
                : (homeProvider.favourites.isNotEmpty)
                ? Expanded(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: homeProvider.favourites.length,
                      padding: const EdgeInsets.only(
                        left: 10,
                        right: 10,
                        bottom: 10,
                        top: 10,
                      ),
                      itemBuilder: (context, index) {
                        BasketMerchantModel merchant = context
                            .watch<HomeNotifier>()
                            .favourites
                            .elementAt(index)
                            .merchant;

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 10),
                            InkWell(
                              onTap: () {
                                if (merchant.business_nature == "shop") {
                                  Navigator.of(
                                    context,
                                    rootNavigator: true,
                                  ).pushNamed(
                                    ProductsScreen.routeName,
                                    arguments: {
                                      'serviceId': merchant.id,
                                      'shopName': merchant.shopname,
                                    },
                                  );
                                } else {
                                  Navigator.of(
                                    context,
                                    rootNavigator: true,
                                  ).pushNamed(
                                    RestaurantServiceScreen.routeName,
                                    arguments: {
                                      'merchantId': merchant.id,
                                      'merchantName': merchant.shopname,
                                    },
                                  );
                                }
                              },
                              child: StoreHeading(
                                heading: merchant.shopname,
                                subHeading: "From Cotsco Wholesale",
                                rating: "4.5",
                                showArrow: false,
                                image: merchant.front_image,
                                ratingAtLast: false,
                              ),
                            ),
                            const SizedBox(height: 16),
                            if (context
                                .watch<HomeNotifier>()
                                .favourites
                                .elementAt(index)
                                .items
                                .isNotEmpty)
                              SizedBox(
                                height: 220,
                                child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  shrinkWrap: true,
                                  itemCount: context
                                      .watch<HomeNotifier>()
                                      .favourites
                                      .elementAt(index)
                                      .items
                                      .length,
                                  itemBuilder: (context, i) {
                                    ProductModel? product = context
                                        .watch<HomeNotifier>()
                                        .favourites
                                        .elementAt(index)
                                        .items
                                        .elementAt(i)
                                        .product;
                                    RestaurantServiceModel? restaurant = context
                                        .watch<HomeNotifier>()
                                        .favourites
                                        .elementAt(index)
                                        .items
                                        .elementAt(i)
                                        .service;
                                    return InkWell(
                                      onTap: () {
                                        if (merchant.business_nature ==
                                            "shop") {
                                          Navigator.of(
                                            context,
                                            rootNavigator: true,
                                          ).pushNamed(
                                            ProductDetailsScreen.routeName,
                                            arguments: {'product': product},
                                          );
                                        } else {
                                          Navigator.of(
                                            context,
                                            rootNavigator: true,
                                          ).pushNamed(
                                            RestaurantDetailScreen.routeName,
                                            arguments: {
                                              'serviceId': restaurant!.id,
                                            },
                                          );
                                        }
                                      },
                                      child: StoreItemCard(
                                        itemName:
                                            merchant.business_nature == "shop"
                                            ? product!.name
                                            : restaurant!.public_name,
                                        itemPrice:
                                            "${merchant.business_nature == "shop" ? product!.pricing : restaurant!.base_price} TSW",
                                        itemRating: "4.5",
                                        itemDuration: "20 - 30 min",
                                        cartCount:
                                            merchant.business_nature == "shop"
                                            ? context
                                                  .watch<BasketNotifier>()
                                                  .getProductBasketCount(
                                                    product!.id,
                                                  )
                                            : context
                                                  .watch<BasketNotifier>()
                                                  .getServiceBasketCount(
                                                    restaurant!.id,
                                                  ),
                                        itemImage:
                                            merchant.business_nature == "shop"
                                            ? product!.images.isNotEmpty
                                                  ? product.images.first
                                                  : ""
                                            : restaurant!.hero_image,
                                        onCartClicked: () async {},
                                        showPlus: false,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            const SizedBox(height: 20),
                          ],
                        );
                      },
                    ),
                  )
                : Expanded(
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const SizedBox(width: double.maxFinite),
                            SvgPicture.asset(
                              Assets.kNoItemImage,
                              height: MediaQuery.of(context).size.height / 3,
                            ),
                            const SizedBox(height: 20),
                            Text(
                              'No stores available yet !',
                              style: themeModel
                                  .theme
                                  .appBarTheme
                                  .titleTextStyle!
                                  .copyWith(color: Colors.black87),
                            ),
                            // SizedBox(height: MediaQuery.of(context).size.height/5,),
                          ],
                        ),
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
