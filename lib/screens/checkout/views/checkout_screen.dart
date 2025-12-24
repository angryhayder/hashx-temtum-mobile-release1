import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/basket_notifier.dart';
import 'package:tourist/utils/constants.dart';

import '../../home/widgets/heading_widget.dart';
import '../../restaurant/views/restaurant_service_screen.dart';
import '../../shop/views/products_screen.dart';
import 'order_status_screen.dart';

class CheckoutScreen extends StatefulWidget {
  static const routeName = "checkout";

  const CheckoutScreen({super.key});
  @override
  State<StatefulWidget> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  bool isItemShown = true;

  @override
  Widget build(BuildContext context) {
    final basketProvider = context.watch<BasketNotifier>();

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
                    icon: const Icon(Icons.clear, color: Constants.colorBlack),
                  ),
                ),
                const Center(
                  child: Text(
                    "Checkout",
                    style: TextStyle(
                      color: Constants.colorBlack,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Your Basket",
                                style: TextStyle(
                                  color: Constants.colorBlack,
                                  fontSize: 24,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 8),
                              InkWell(
                                onTap: () {
                                  if (basketProvider
                                          .basketModel!
                                          .merchant
                                          .business_nature ==
                                      "restaurant") {
                                    Navigator.of(
                                      context,
                                      rootNavigator: true,
                                    ).pushNamed(
                                      RestaurantServiceScreen.routeName,
                                      arguments: {
                                        'merchantId': basketProvider
                                            .basketModel!
                                            .merchant
                                            .id,
                                        'merchantName':
                                            basketProvider
                                                .basketModel!
                                                .merchant
                                                .first_name +
                                            " " +
                                            basketProvider
                                                .basketModel!
                                                .merchant
                                                .last_name,
                                      },
                                    );
                                  } else {
                                    Navigator.of(
                                      context,
                                      rootNavigator: true,
                                    ).pushNamed(
                                      ProductsScreen.routeName,
                                      arguments: {
                                        'serviceId': basketProvider
                                            .basketModel!
                                            .merchant
                                            .id,
                                        'shopName':
                                            basketProvider
                                                .basketModel!
                                                .merchant
                                                .first_name +
                                            " " +
                                            basketProvider
                                                .basketModel!
                                                .merchant
                                                .last_name,
                                      },
                                    );
                                  }
                                },
                                child: RichText(
                                  text: TextSpan(
                                    text:
                                        basketProvider
                                                .basketModel!
                                                .merchant!
                                                .business_nature ==
                                            "restaurant"
                                        ? "Reservation at "
                                        : "Purchase from ",
                                    style: const TextStyle(
                                      color: Constants.colorGray,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    children: [
                                      TextSpan(
                                        text:
                                            basketProvider
                                                .basketModel!
                                                .merchant
                                                .first_name +
                                            " " +
                                            basketProvider
                                                .basketModel!
                                                .merchant!
                                                .last_name,
                                        style: const TextStyle(
                                          color: Constants.colorBlack,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                          decoration: TextDecoration.underline,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      if (basketProvider
                                  .basketModel!
                                  .merchant
                                  .business_nature ==
                              "restaurant" &&
                          basketProvider.basketModel!.data != null) ...[
                        const SizedBox(height: 30),
                        HeadingWidget("Reservation Details"),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            const Icon(
                              Icons.date_range,
                              color: Constants.colorBlack,
                              size: 20,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              "${formatDate(basketProvider.basketModel!.data!.from)}",
                              style: TextStyle(
                                color: Constants.colorBlack,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            const Icon(
                              Icons.access_time_sharp,
                              color: Constants.colorBlack,
                              size: 20,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              "${formatTime(basketProvider.basketModel!.data!.from)}",
                              style: TextStyle(
                                color: Constants.colorBlack,
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Icon(
                              Icons.arrow_forward_outlined,
                              color: Constants.colorGray,
                              size: 20,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              "${formatTime(basketProvider.basketModel!.data!.to)}",
                              style: TextStyle(
                                color: Constants.colorBlack,
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            const Icon(
                              Icons.person_outline,
                              color: Constants.colorBlack,
                              size: 20,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              "${basketProvider.basketModel!.data!.guests_count} Guests",
                              style: TextStyle(
                                color: Constants.colorBlack,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ],

                      const SizedBox(height: 20),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            isItemShown = !isItemShown;
                          });
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "${basketProvider.basketModel!.items_count} Items included",
                              style: TextStyle(
                                color: Constants.colorBlack,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  isItemShown = !isItemShown;
                                });
                              },
                              icon: Icon(
                                isItemShown
                                    ? Icons.keyboard_arrow_up
                                    : Icons.keyboard_arrow_down,
                                color: Constants.colorBlack,
                              ),
                            ),
                          ],
                        ),
                      ),

                      if (isItemShown) ...[
                        const SizedBox(height: 8),
                        ListView.builder(
                          itemCount: basketProvider.basketModel!.items.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            if (basketProvider
                                    .basketModel!
                                    .merchant
                                    .business_nature ==
                                "restaurant") {
                              return _buildProductItem(
                                basketProvider.basketModel!.items
                                    .elementAt(index)
                                    .quantity,
                                basketProvider.basketModel!.items
                                    .elementAt(index)
                                    .service!
                                    .public_name,
                                basketProvider.basketModel!.items
                                    .elementAt(index)
                                    .service!
                                    .short_description,
                                basketProvider.basketModel!.items
                                    .elementAt(index)
                                    .service!
                                    .base_price
                                    .toString(),
                              );
                            } else {
                              return _buildProductItem(
                                basketProvider.basketModel!.items
                                    .elementAt(index)
                                    .quantity,
                                basketProvider.basketModel!.items
                                    .elementAt(index)
                                    .product!
                                    .name,
                                basketProvider.basketModel!.items
                                    .elementAt(index)
                                    .product!
                                    .description,
                                formatter.format(
                                  basketProvider.basketModel!.items
                                          .elementAt(index)
                                          .product!
                                          .pricing -
                                      calculateDiscount(
                                        basketProvider.basketModel!.items
                                            .elementAt(index)
                                            .product!
                                            .has_discount,
                                        basketProvider.basketModel!.items
                                            .elementAt(index)
                                            .product!
                                            .discount_type,
                                        basketProvider.basketModel!.items
                                            .elementAt(index)
                                            .product!
                                            .pricing,
                                        basketProvider.basketModel!.items
                                            .elementAt(index)
                                            .product!
                                            .discount_amount,
                                      ),
                                ),
                              );
                            }
                          },
                        ),
                        const SizedBox(height: 20),
                      ],
                      const Divider(color: Constants.colorGray2),
                      const SizedBox(height: 10),
                      HeadingWidget("Summary"),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Items",
                            style: TextStyle(
                              color: Constants.colorBlack,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Text(
                            "${formatter.format(context.read<BasketNotifier>().basketModel!.items.map((item) => item.product != null ? ((item.product!.pricing - calculateDiscount(item.product!.has_discount, item.product!.discount_type, item.product!.pricing, item.product!.discount_amount)) * item.quantity) : (item.service!.base_price * item.quantity)) // get price for each
                            .fold<double>(0, (sum, price) => sum + price))} TSW",
                            style: TextStyle(
                              color: Constants.colorBlack,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Row(
                            children: [
                              Text(
                                "Platform fees",
                                style: TextStyle(
                                  color: Constants.colorBlack,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              SizedBox(width: 2),
                              Icon(
                                Icons.info_outline,
                                color: Constants.colorBlack,
                                size: 14,
                              ),
                            ],
                          ),
                          Text(
                            "${formatter.format(basketProvider.basketModel!.service_fees)} TSW",
                            style: TextStyle(
                              color: Constants.colorBlack,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Total",
                            style: TextStyle(
                              color: Constants.colorBlack,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            "${formatter.format(context.read<BasketNotifier>().basketModel!.service_fees + context.read<BasketNotifier>().basketModel!.items.map((item) => item.product != null ? ((item.product!.pricing - calculateDiscount(item.product!.has_discount, item.product!.discount_type, item.product!.pricing, item.product!.discount_amount)) * item.quantity) : (item.service!.base_price * item.quantity)) // get price for each
                                .fold<double>(0, (sum, price) => sum + price))} TSW",
                            style: const TextStyle(
                              color: Constants.colorBlack,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              width: double.infinity,
              height: 80,
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Constants.colorPrimaryDark,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                        ),
                      ),
                      onPressed: context.watch<BasketNotifier>().isLoading
                          ? null
                          : () {
                              if (context.read<BasketNotifier>().isLoading) {
                                return;
                              }
                              context
                                  .read<BasketNotifier>()
                                  .purchaseBasket(
                                    basketProvider.basketModel!.id,
                                  )
                                  .then((value) {
                                    if (value != null) {
                                      Navigator.of(
                                        context,
                                        rootNavigator: true,
                                      ).pushReplacementNamed(
                                        OrderStatusScreen.routeName,
                                        arguments: value,
                                      );
                                    }
                                  })
                                  .onError((error, stack) {
                                    // handle error if needed
                                  });
                            },
                      child: const Text(
                        "Confirm and pay",
                        style: TextStyle(color: Constants.colorWhite),
                      ),
                    ),
                  ),
                  if (context
                      .watch<BasketNotifier>()
                      .isLoading) // ⬅️ show loader
                    Positioned.fill(
                      child: IgnorePointer(
                        child: Center(
                          child: Lottie.asset(
                            "assets/images/progress.json", // same loader as ProductDetailsScreen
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
    );
  }

  Widget _buildProductItem(
    int quantity,
    String title,
    String description,
    String price,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Text(
              "${quantity}X",
              style: TextStyle(color: Constants.colorBlack, fontSize: 16),
            ),
          ),
          Expanded(
            flex: 5,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Constants.colorBlack,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    color: Constants.colorGray,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              "$price TSW",
              style: const TextStyle(
                color: Constants.colorBlack,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
