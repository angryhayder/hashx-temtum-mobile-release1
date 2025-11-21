import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

import '../../../../common/restaurant_notifier.dart';
import '../../../../common/theme_model.dart';
import '../../../../utils/assets.dart';
import '../../../utils/constants.dart';
import '../widgets/restaurant_card.dart';
import '../../shop/widgets/product_card.dart';
import 'restaurant_detail_screen.dart';

class RestaurantServiceScreen extends StatefulWidget {
  static const routeName = "restaurant_service_page";

  const RestaurantServiceScreen();

  @override
  State<StatefulWidget> createState() => _RestaurantServiceScreenState();
}

class _RestaurantServiceScreenState extends State<RestaurantServiceScreen> {
  int selectedIndex = 0;
  int? merchantId;
  String? merchantName;
  final List<String> tabs = ['All','Vegan', 'Kosher', 'Halal', 'Vegetarian','Siso','Volatille','Protein','Meat'];


  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_isInitialized) {
      final args = ModalRoute.of(context)?.settings.arguments as Map?;
      merchantId = args?['merchantId'];
      merchantName = args?['merchantName'] ?? '';

      if (merchantId != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          context.read<RestaurantNotifier>().getRestaurantServices(merchantId!,"");
        });
      }

      _isInitialized = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final restaurantNotifier = context.watch<RestaurantNotifier>();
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
                    icon: const Icon(Icons.arrow_back_rounded,
                        color: Constants.colorBlack),
                  ),
                ),
                Center(
                  child: Text(
                    merchantName ?? '',
                    style: const TextStyle(
                      color: Constants.colorBlack,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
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
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                          });

                          if(tabs[index]=="All"){
                            context.read<RestaurantNotifier>().getRestaurantServices(merchantId!,"");
                          }else{
                            context.read<RestaurantNotifier>().getRestaurantServices(merchantId!,tabs[index].toLowerCase());
                          }
                        },
                        child: _buildTab(tabs[index], index),
                      );
                    }),
                  ),
                ),
              ),
            ),
            restaurantNotifier.isLoading
                ? SizedBox(
                    height: MediaQuery.of(context).size.height * 0.8,
                    child: Center(
                      child: SizedBox(
                          height: 100,
                          child: Lottie.asset("assets/images/progress.json")),
                    ))
                : (restaurantNotifier.restaurantServices.isNotEmpty)
                    ? Expanded(
                        child: ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount:
                              (restaurantNotifier.restaurantServices.length / 5)
                                  .ceil(), // 4 grid + 1 full width = 5
                          itemBuilder: (context, groupIndex) {
                            // Calculate start index for this group
                            final startIndex = groupIndex * 5;

                            // Extract grid items
                            final gridItems = restaurantNotifier
                                .restaurantServices
                                .skip(startIndex)
                                .take(4)
                                .toList();

                            // Full width card item (if exists)
                            final fullWidthItemIndex = startIndex + 4;
                            final hasFullWidthItem = fullWidthItemIndex <
                                restaurantNotifier.restaurantServices.length;
                            final fullWidthItem = hasFullWidthItem
                                ? restaurantNotifier
                                    .restaurantServices[fullWidthItemIndex]
                                : null;

                            return Column(
                              children: [
                                // Grid of 4 items
                                GridView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemCount: gridItems.length,
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    crossAxisSpacing: 8,
                                    mainAxisSpacing: 12,
                                    childAspectRatio: 0.72,
                                  ),
                                  itemBuilder: (context, index) {
                                    final product = gridItems[index];
                                    return GestureDetector(
                                      onTap: () {
                                        print("product id"+product.id.toString());
                                        Navigator.of(context,
                                            rootNavigator: true)
                                            .pushNamed(
                                          RestaurantDetailScreen.routeName,
                                          arguments: {
                                            'serviceId': product.id
                                          },
                                        );
                                      },
                                      child: RestaurantCard(
                                          itemImage: product.hero_image,
                                          itemName: product.public_name,
                                          itemTag:
                                              product.dietary_tags.join(","),
                                          itemRating: "${product.rating}",
                                          priceStartingAt:
                                              "${product.base_price} TSW",
                                          isFav: product.is_favorite!),
                                    );
                                  },
                                ),

                                // Full width card (if exists)
                                if (fullWidthItem != null)
                                  InkWell(
                                      onTap: () {
                                        Navigator.of(context,
                                                rootNavigator: true)
                                            .pushNamed(
                                          RestaurantDetailScreen.routeName,
                                          arguments: {
                                            'serviceId': fullWidthItem.id
                                          },
                                        );
                                      },
                                      child: ProductCard(
                                        itemImage: fullWidthItem.hero_image,
                                        itemOffer: "-5% from 7PM to 9M",
                                        itemName: fullWidthItem.public_name,
                                        itemTag: fullWidthItem.dietary_tags
                                            .join(","),
                                        itemDuration:
                                            "${fullWidthItem.prep_time} min",
                                        itemRating: "${fullWidthItem.rating}",
                                        priceStartingAt:
                                            "${fullWidthItem.base_price} TSW",
                                        isFav: false,
                                      ))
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
                                const SizedBox(
                                  width: double.maxFinite,
                                ),
                                SvgPicture.asset(
                                  Assets.kNoItemImage,
                                  height: MediaQuery.of(context).size.height / 3,
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
                                Text(
                                  'No products available yet !',
                                  style: themeModel
                                      .theme.appBarTheme.titleTextStyle!
                                      .copyWith(color: Colors.black87),
                                ),
                                // SizedBox(
                                //   height: MediaQuery.of(context).size.height / 5,
                                // ),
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
}
