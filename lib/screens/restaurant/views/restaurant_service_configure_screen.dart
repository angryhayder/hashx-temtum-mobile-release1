import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/restaurant_notifier.dart';
import 'package:tourist/models/restaurant_service_model/restaurant_service_model.dart';
import 'package:tourist/common/basket_notifier.dart';
import 'package:tourist/utils/constants.dart';

import '../widgets/service_config_feature.dart';
import '../../basket/views/basket_screen.dart';
import 'make_reservation_screen.dart';

class RestaurantServiceConfigureScreen extends StatefulWidget {
  static const routeName = "product_one_configure";

  const RestaurantServiceConfigureScreen({super.key});

  @override
  State<StatefulWidget> createState() =>
      _RestaurantServiceConfigureScreenState();
}

class _RestaurantServiceConfigureScreenState
    extends State<RestaurantServiceConfigureScreen> {
  RestaurantServiceModel? restaurantServiceModel = null;
  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isInitialized) {
      final args =
          ModalRoute.of(context)?.settings.arguments as RestaurantServiceModel;
      WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
        restaurantServiceModel = args;
        context.read<RestaurantNotifier>().addOns = context
            .read<BasketNotifier>()
            .getServiceAddOns(restaurantServiceModel!.id);
        context.read<RestaurantNotifier>().beverages = context
            .read<BasketNotifier>()
            .getServiceBeverages(restaurantServiceModel!.id);
      });
      _isInitialized = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final restaurantNotifier = context.watch<RestaurantNotifier>();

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
                    "Configure Order",
                    style: TextStyle(
                      color: Constants.colorBlack,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            restaurantNotifier.isLoading
                ? SizedBox(
                    height: MediaQuery.of(context).size.height * 0.8,
                    child: Center(
                      child: SizedBox(
                        height: 100,
                        child: Lottie.asset("assets/images/progress.json"),
                      ),
                    ),
                  )
                : Expanded(
                    child: SingleChildScrollView(
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 20),
                            // if(restaurantServiceModel!.suggested_addons.isNotEmpty)
                            ServiceConfigFeature(
                              title: "Choose Add-Ons",
                              subTitle: "",
                              isRequired: false,
                              variants:
                                  restaurantServiceModel!.suggested_addons,
                              type: "addon",
                            ),
                            // if(restaurantServiceModel!.beverage_pairings.isNotEmpty)
                            ServiceConfigFeature(
                              title: "Suggested Beverages",
                              subTitle: "",
                              isRequired: false,
                              variants:
                                  restaurantServiceModel!.beverage_pairings,
                              type: "beverage",
                            ),

                            // ListView.builder(
                            //     itemCount: variantTypes.length,
                            //     physics: const NeverScrollableScrollPhysics(),
                            //     shrinkWrap: true,
                            //     itemBuilder: (context,index){
                            //       VariantTypeModel variantType=variantTypes.elementAt(index);
                            //       return ProductConfigFeature(title: variantType.title, subTitle: variantType.subTitle, isRequired: variantType.isRequired, variants: variantType.variants);
                            //     }),

                            // if(restaurantServiceModel!.special_order_rules.isNotEmpty)
                            _buildHeadingSubHeading(
                              "Special Order Rule",
                              restaurantServiceModel!
                                      .special_order_rules
                                      .isNotEmpty
                                  ? restaurantServiceModel!.special_order_rules
                                  : "-",
                            ),
                            _buildHeadingSubHeading(
                              "Cancellation Terms",
                              "Cancellable up to ${restaurantServiceModel!.cancellation_window} hour before pickup.",
                            ),
                            const SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ),
                  ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              color: Constants.colorWhite,
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Quantity",
                        style: TextStyle(
                          color: Constants.colorBlack,
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          InkWell(
                            onTap: () {
                              setState(() {
                                if (restaurantNotifier.quantity > 1) {
                                  restaurantNotifier.quantity =
                                      restaurantNotifier.quantity - 1;
                                }
                              });
                            },
                            child: SvgPicture.asset(
                              "assets/icons/ic_minus.svg",
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Text(
                              "${restaurantNotifier.quantity}",
                              style: const TextStyle(
                                color: Constants.colorBlack,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              setState(() {
                                restaurantNotifier.quantity =
                                    restaurantNotifier.quantity + 1;
                              });
                            },
                            child: SvgPicture.asset("assets/icons/ic_plus.svg"),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Container(
                    width: double.infinity,
                    height: 80,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Constants.colorPrimaryDark,
                              shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(10),
                                ),
                              ),
                            ),
                            onPressed: context.watch<BasketNotifier>().isLoading
                                ? null
                                : () {
                                    context
                                        .read<BasketNotifier>()
                                        .addServiceToBasket(
                                          restaurantNotifier
                                              .restaurantServiceModel!
                                              .id,
                                          restaurantNotifier.quantity,
                                          restaurantNotifier.addOns
                                              .map((addOn) => addOn.name)
                                              .toList(),
                                          restaurantNotifier.beverages
                                              .map((bev) => bev.name)
                                              .toList(),
                                        )
                                        .then((value) {
                                          if (context
                                                  .read<BasketNotifier>()
                                                  .getDataByBasketId(
                                                    restaurantNotifier
                                                        .restaurantServiceModel!
                                                        .id,
                                                  ) !=
                                              null) {
                                            Navigator.popUntil(
                                              context,
                                              (route) => route.isFirst,
                                            );
                                            Navigator.of(
                                              context,
                                              rootNavigator: true,
                                            ).pushNamed(BasketScreen.routeName);
                                          } else {
                                            Navigator.of(
                                              context,
                                              rootNavigator: true,
                                            ).pushNamed(
                                              MakeReservationScreen.routeName,
                                            );
                                          }
                                        })
                                        .onError((error, stack) {
                                          // handle error if needed
                                        });
                                  },
                            child: Text(
                              "Add ${restaurantNotifier.quantity} for ${formatter.format(restaurantNotifier.quantity * (restaurantServiceModel!.base_price + restaurantNotifier.addOns.fold(0, (sum, item) => sum + item.price) + restaurantNotifier.beverages.fold(0, (sum, item) => sum + item.price)))} TSW",
                              style: const TextStyle(
                                color: Constants.colorWhite,
                              ),
                            ),
                          ),
                        ),
                        if (context.watch<BasketNotifier>().isLoading)
                          Positioned.fill(
                            child: IgnorePointer(
                              child: Center(
                                child: Lottie.asset(
                                  "assets/images/progress.json",
                                  height: 36,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeadingSubHeading(String heading, String subHeading) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        Text(
          heading,
          style: const TextStyle(
            color: Constants.colorBlack,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subHeading,
          style: const TextStyle(
            color: Constants.colorGray,
            fontWeight: FontWeight.w400,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}
