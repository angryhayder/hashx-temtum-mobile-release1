import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tourist/common/basket_notifier.dart';
import 'package:tourist/utils/constants.dart';

import '../../../../common/theme_model.dart';
import '../../../../utils/assets.dart';
import '../widgets/order_history_item.dart';

class OrdersScreen extends StatefulWidget {
  static const routeName = "orders";

  const OrdersScreen({super.key});
  @override
  State<StatefulWidget> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<BasketNotifier>().getBasketHistory();
    });
  }

  @override
  Widget build(BuildContext context) {
    var basketProvider = context.watch<BasketNotifier>();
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
                    "Orders",
                    style: TextStyle(
                      color: Constants.colorBlack,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),

            basketProvider.isLoading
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
                : (basketProvider.basketHistory.isNotEmpty)
                ? Expanded(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 12),
                      child: ListView.builder(
                        itemCount: context
                            .watch<BasketNotifier>()
                            .basketHistory
                            .length,
                        shrinkWrap: true,
                        padding: const EdgeInsets.only(top: 20),
                        itemBuilder: (context, index) {
                          var basket = context
                              .watch<BasketNotifier>()
                              .basketHistory
                              .elementAt(index);
                          return OrderHistoryItem(
                            id: basket.id,
                            image: basket.merchant.front_image,
                            name:
                                basket.merchant.first_name +
                                " " +
                                basket.merchant.last_name,
                            totalItem: basket.items_count,
                            totalPrice: formatter.format(
                              basket.service_fees +
                                  basket.items
                                      .map(
                                        (item) => item.product != null
                                            ? ((item.product!.pricing -
                                                      calculateDiscount(
                                                        item
                                                            .product!
                                                            .has_discount,
                                                        item
                                                            .product!
                                                            .discount_type,
                                                        item.product!.pricing,
                                                        item
                                                            .product!
                                                            .discount_amount,
                                                      )) *
                                                  item.quantity)
                                            : (item.service!.base_price *
                                                  item.quantity),
                                      ) // get price for each
                                      .fold<double>(
                                        0,
                                        (sum, price) => sum + price,
                                      ),
                            ),
                            basketModel: basket,
                          );
                        },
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
                            const SizedBox(width: double.maxFinite),
                            SvgPicture.asset(
                              Assets.kNoItemImage,
                              height: MediaQuery.of(context).size.height / 3,
                            ),
                            const SizedBox(height: 20),
                            Text(
                              'No orders !',
                              style: themeModel
                                  .theme
                                  .appBarTheme
                                  .titleTextStyle!
                                  .copyWith(color: Colors.black87),
                            ),
                            // SizedBox(
                            // height: MediaQuery.of(context).size.height / 5,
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
}
