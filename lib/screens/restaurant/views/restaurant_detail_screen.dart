import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/restaurant_notifier.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/common/basket_notifier.dart';
import 'package:tourist/common/product_detail_notifier.dart';
import 'package:tourist/utils/constants.dart';
import 'package:tourist/utils/assets.dart';

import '../../../widgets/image_slider.dart';
import 'restaurant_service_configure_screen.dart';

class RestaurantDetailScreen extends StatefulWidget {
  static const routeName = "product_one_detail";

  const RestaurantDetailScreen({super.key});
  @override
  State<StatefulWidget> createState() => _RestaurantDetailScreenState();
}

class _RestaurantDetailScreenState extends State<RestaurantDetailScreen> {
  int? serviceId;
  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_isInitialized) {
      final args = ModalRoute.of(context)?.settings.arguments as Map?;
      serviceId = args?['serviceId'];

      if (serviceId != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          print("Service id is $serviceId");
          context.read<RestaurantNotifier>().getRestaurantServiceById(serviceId!);
          int count=context.read<BasketNotifier>().getServiceBasketCount(serviceId!);
          if(count==0){
            count=1;
          }
          context.read<RestaurantNotifier>().quantity= count;
        });
      }

      _isInitialized = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final restaurantServiceNotifier = context.watch<RestaurantNotifier>();
    final themeModel = context.watch<ThemeModel>();
    return Scaffold(
        backgroundColor: Constants.colorWhite,
        body: SafeArea(
            child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                icon: const Icon(
                  Icons.clear,
                  color: Constants.colorGray,
                )),
            restaurantServiceNotifier.isLoading
                ? SizedBox(
                    height: MediaQuery.of(context).size.height * 0.75,
                    child: Center(
                      child: SizedBox(
                          height: 100,
                          child: Lottie.asset("assets/images/progress.json")),
                    ))
                : (restaurantServiceNotifier.restaurantServiceModel != null)
                    ? Expanded(
                        child: SingleChildScrollView(
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(
                                  height: 8,
                                ),
                                CustomImageCarousel(
                                    imageUrls: restaurantServiceNotifier
                                        .restaurantServiceModel!.gallery),
                                // Stack(
                                //   children: [
                                //     ClipRRect(
                                //       borderRadius: BorderRadius.all(
                                //           Radius.circular(12)),
                                //       child: Image.asset(
                                //         "assets/images/sample_restaurant.png",
                                //         height: MediaQuery.of(context)
                                //                 .size
                                //                 .height *
                                //             0.3,
                                //         fit: BoxFit.cover,
                                //       ),
                                //     ),
                                //     Positioned(
                                //         top: 0,
                                //         bottom: 0,
                                //         left: 8,
                                //         child: RoundedIconButton(
                                //             Icon(
                                //               Icons.arrow_back_ios_outlined,
                                //               color: Constants.colorBlack,
                                //             ),
                                //             () {})),
                                //     Positioned(
                                //         top: 0,
                                //         bottom: 0,
                                //         right: 8,
                                //         child: RoundedIconButton(
                                //             Icon(
                                //               Icons
                                //                   .arrow_forward_ios_outlined,
                                //               color: Constants.colorBlack,
                                //             ),
                                //             () {})),
                                //   ],
                                // ),
                                const SizedBox(
                                  height: 16,
                                ),
                                Text(
                                  restaurantServiceNotifier.restaurantServiceModel!.public_name,
                                  style: const TextStyle(
                                      color: Constants.colorBlack,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700),
                                ),
                                const SizedBox(
                                  height: 2,
                                ),
                                Text(
                                  restaurantServiceNotifier.restaurantServiceModel!.full_description,
                                  style: const TextStyle(
                                      color: Constants.colorBlack,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14),
                                ),
                                const SizedBox(
                                  height: 16,
                                ),
                                RichText(
                                    text: TextSpan(
                                        text: "Start from ",
                                        style: const TextStyle(
                                            color: Constants.colorBlack,
                                            fontWeight: FontWeight.w500),
                                        children: [
                                      TextSpan(
                                          text:
                                              "TSW ${formatter.format(restaurantServiceNotifier.restaurantServiceModel!.base_price)}",
                                          style: const TextStyle(
                                              color: Constants.colorPrimary,
                                              fontWeight: FontWeight.w600))
                                    ])),
                                const SizedBox(
                                  height: 24,
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                        child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        SvgPicture.asset(
                                            "assets/icons/ic_vegan.svg"),
                                        const SizedBox(
                                          height: 4,
                                        ),
                                        Text(
                                          restaurantServiceNotifier.restaurantServiceModel!.dietary_tags.join(","),
                                          style: const TextStyle(
                                              color: Constants.colorGray,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w400),
                                        )
                                      ],
                                    )),
                                    Expanded(
                                        child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        SvgPicture.asset(
                                            "assets/icons/ic_starter.svg"),
                                        const SizedBox(
                                          height: 4,
                                        ),
                                        Text(
                                          restaurantServiceNotifier.restaurantServiceModel!.side_origin,
                                          style: const TextStyle(
                                              color: Constants.colorGray,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w400),
                                        )
                                      ],
                                    )),
                                    Expanded(
                                        child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        SvgPicture.asset(
                                            "assets/icons/ic_duration.svg"),
                                        const SizedBox(
                                          height: 4,
                                        ),
                                        Text(
                                          restaurantServiceNotifier.restaurantServiceModel!.prep_time,
                                          style: const TextStyle(
                                              color: Constants.colorGray,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w400),
                                        )
                                      ],
                                    ))
                                  ],
                                ),
                                const SizedBox(
                                  height: 24,
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    const Icon(
                                      Icons.warning_amber_sharp,
                                      color: Colors.amber,
                                      size: 18,
                                    ),
                                    const SizedBox(
                                      width: 4,
                                    ),
                                    const Text(
                                      "Allergy Disclaimer: ",
                                      style: TextStyle(
                                          color: Constants.colorBlack,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500),
                                    ),
                                    const SizedBox(
                                      width: 2,
                                    ),
                                    Text(
                                      restaurantServiceNotifier.restaurantServiceModel!.allergy_disclaimer,
                                      style: const TextStyle(
                                          color: Constants.colorGray,
                                          fontSize: 14),
                                    )
                                  ],
                                ),
                                const SizedBox(
                                  height: 12,
                                ),
                                Divider(
                                  color: Constants.colorGray
                                      .withValues(alpha: 0.2),
                                  thickness: 0.5,
                                ),
                                const SizedBox(
                                  height: 8,
                                ),
                                const Text(
                                  "Ingredients",
                                  style: TextStyle(
                                      color: Constants.colorBlack,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600),
                                ),
                                const SizedBox(
                                  height: 4,
                                ),
                                Text(
                                  restaurantServiceNotifier.restaurantServiceModel!.ingredient_list.join(","),
                                  style: const TextStyle(
                                      color: Constants.colorGray,
                                      fontWeight: FontWeight.w500),
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      "Serving size",
                                      style: TextStyle(
                                          color: Constants.colorBlack,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600),
                                    ),
                                    Text(
                                      restaurantServiceNotifier.restaurantServiceModel!.serving_size,
                                      style: const TextStyle(
                                          color: Constants.colorGray,
                                          fontWeight: FontWeight.w500),
                                    ),
                                    // Wrap(
                                    //   spacing: 8, // space between items
                                    //   children: productDetailProvider
                                    //       .productModel!.sizes
                                    //       .map((size) {
                                    //     return Container(
                                    //       padding: const EdgeInsets.symmetric(
                                    //           horizontal: 12, vertical: 6),
                                    //       decoration: BoxDecoration(
                                    //         color: Colors.grey[200],
                                    //         borderRadius:
                                    //             BorderRadius.circular(20),
                                    //       ),
                                    //       child: Text(
                                    //         size,
                                    //         style: const TextStyle(
                                    //           color: Constants.colorGray,
                                    //           fontWeight: FontWeight.w500,
                                    //         ),
                                    //       ),
                                    //     );
                                    //   }).toList(),
                                    // ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      "Garnish",
                                      style: TextStyle(
                                          color: Constants.colorBlack,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600),
                                    ),
                                    Text(
                                      "${restaurantServiceNotifier.restaurantServiceModel!.garnish}",
                                      style: const TextStyle(
                                          color: Constants.colorGray,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      "Side Origin",
                                      style: TextStyle(
                                          color: Constants.colorBlack,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600),
                                    ),
                                    Text(
                                      restaurantServiceNotifier.restaurantServiceModel!.side_origin,
                                      style: const TextStyle(
                                          color: Constants.colorGray,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 60,
                                )
                              ],
                            ),
                          ),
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
                                  'No products details !',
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

            restaurantServiceNotifier.restaurantServiceModel == null
                ? const SizedBox.shrink()
                : Container(
                    width: double.infinity,
                    height: 80,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Constants.colorPrimaryDark,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                        ),
                        onPressed: () {
                          Navigator.of(context, rootNavigator: true)
                              .pushNamed(RestaurantServiceConfigureScreen.routeName,arguments: restaurantServiceNotifier.restaurantServiceModel);
                        },
                        child: const Text(
                          "Place Order",
                          style: TextStyle(color: Constants.colorWhite),
                        )),
                  )
          ],
        )));
  }
}
