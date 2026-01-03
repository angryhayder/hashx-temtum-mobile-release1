import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/home_notifier.dart';

import '../../../common/theme_model.dart';
import '../../../utils/assets.dart';
import '../../../utils/constants.dart';
import 'category_store_card.dart';
import '../../restaurant/views/restaurant_service_screen.dart';
import 'full_store_card.dart';

class CategoryProductPage extends StatefulWidget {
  static const routeName = "category_product";
  const CategoryProductPage();

  @override
  State<StatefulWidget> createState() => _CategoryProductPageState();
}

class _CategoryProductPageState extends State<CategoryProductPage> {
  String? categoryName;
  String? categoryType;
  bool _isInitialized = false;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isInitialized) {
      final args = ModalRoute.of(context)?.settings.arguments as Map?;
      categoryType = args?['categoryType'];
      categoryName = args?['categoryName'] ?? '';

      if (categoryType == "fastest_near_you") {
        context.read<HomeNotifier>().getFastestRestaurantNearYou();
      } else if (categoryType == "todays_offer") {
        context.read<HomeNotifier>().getTodaysOffer();
      } else if (categoryType == "national_favourite") {
        context.read<HomeNotifier>().getNationalFavourites();
      } else if (categoryType == "store_near_you") {
        context.read<HomeNotifier>().getStoresNearYou();
      } else if (categoryType == "try_something_new") {
        context.read<HomeNotifier>().getTrySomethingNew();
      } else if (categoryType == "all_stores") {
        context.read<HomeNotifier>().getAllShops();
      }
      _isInitialized = true;
    }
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
                Center(
                  child: Text(
                    categoryName ?? '',
                    style: const TextStyle(
                      color: Constants.colorBlack,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),

            homeProvider.isLoading
                ? SizedBox(
                    height: MediaQuery.of(context).size.height * 0.8,
                    child: Center(
                      child: SizedBox(
                        height: 100,
                        child: Lottie.asset("assets/images/progress.json"),
                      ),
                    ),
                  )
                : ((categoryType == "fastest_near_you" &&
                          homeProvider.fastestRestaurantNearYou.isNotEmpty) ||
                      (categoryType == "todays_offer" &&
                          homeProvider.todaysOffer.isNotEmpty) ||
                      (categoryType == "national_favourite" &&
                          homeProvider.nationalFavourite.isNotEmpty) ||
                      (categoryType == "store_near_you" &&
                          homeProvider.storesNearYou.isNotEmpty) ||
                      (categoryType == "try_something_new" &&
                          homeProvider.trySomethingNew.isNotEmpty) ||
                      (categoryType == "all_stores" &&
                          homeProvider.allShops.isNotEmpty))
                ? Expanded(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: categoryType == "fastest_near_you"
                          ? homeProvider.fastestRestaurantNearYou.length
                          : categoryType == "todays_offer"
                          ? homeProvider.todaysOffer.length
                          : categoryType == "national_favourite"
                          ? homeProvider.nationalFavourite.length
                          : categoryType == "store_near_you"
                          ? homeProvider.storesNearYou.length
                          : categoryType == "try_something_new"
                          ? homeProvider.trySomethingNew.length
                          : homeProvider.allShops.length,
                      padding: const EdgeInsets.only(
                        left: 10,
                        right: 10,
                        bottom: 10,
                        top: 10,
                      ),
                      itemBuilder: (context, index) {
                        if (categoryType == "all_stores") {
                          var shop = homeProvider.allShops[index];

                          return FullStoreCard(
                            storeName: "${shop.firstname} ${shop.lastname}",
                            storeRating: '4.5',
                            storeDuration: '20 - 30 min',
                            storeImage: shop.shop_front_image,
                          );
                        } else {
                          var merchant = (categoryType == "fastest_near_you"
                              ? homeProvider.fastestRestaurantNearYou
                              : categoryType == "todays_offer"
                              ? homeProvider.todaysOffer
                              : categoryType == "national_favourite"
                              ? homeProvider.nationalFavourite
                              : categoryType == "try_something_new"
                              ? homeProvider.trySomethingNew
                              : homeProvider.storesNearYou)[index];
                          return InkWell(
                            onTap: () {
                              Navigator.of(
                                context,
                                rootNavigator: true,
                              ).pushNamed(
                                RestaurantServiceScreen.routeName,
                                arguments: {
                                  'merchantId': merchant.id,
                                  'merchantName': merchant.shop_name,
                                },
                              );
                            },
                            child: CategoryStoreCard(
                              storeName: merchant.shop_name,
                              priceStartingAt: "2.30 TSW",
                              storeTag: "Delivery Fee",
                              storeRating: "4.5",
                              storeDuration: "20 - 30 min",
                              storeImage: merchant.shop_front_image,
                              showSubheading: true,
                            ),
                          );
                        }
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
