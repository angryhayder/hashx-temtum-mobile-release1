import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';
import 'package:tourist/models/basket/basket_model.dart';
import 'package:tourist/screens/basket_history/views/receipt_screen.dart';
import 'package:tourist/utils/constants.dart';

import '../../home/widgets/heading_widget.dart';
import '../../restaurant/views/restaurant_service_screen.dart';
import '../../shop/views/products_screen.dart';

class OrderDetailScreen extends StatefulWidget {
  static const routeName = "order_detail";

  const OrderDetailScreen({super.key});
  @override
  State<StatefulWidget> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  BasketModel? basketModel;
  bool _isInitialized = false;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isInitialized) {
      final args = ModalRoute.of(context)?.settings.arguments as BasketModel?;
      basketModel = args;
      _isInitialized = true;
    }
  }

  @override
  Widget build(BuildContext context) {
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
                    "Order Details",
                    style: TextStyle(
                      color: Constants.colorBlack,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            basketModel == null
                ? SizedBox(
                    height: MediaQuery.of(context).size.height * 0.75,
                    child: Center(
                      child: SizedBox(
                        height: 100,
                        child: Lottie.asset("assets/images/progress.json"),
                      ),
                    ),
                  )
                : Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            color: Constants.colorSecondaryBackground,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 16,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset("assets/icons/ic_success.svg"),
                                const SizedBox(width: 4),
                                const Text(
                                  "Purchase completed",
                                  style: TextStyle(
                                    color: Constants.colorBlack,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          "Purchase",
                                          style: TextStyle(
                                            color: Constants.colorBlack,
                                            fontSize: 20,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        InkWell(
                                          onTap: () {
                                            if (basketModel!
                                                    .merchant
                                                    .business_nature ==
                                                "restaurant") {
                                              Navigator.of(
                                                context,
                                                rootNavigator: true,
                                              ).pushNamed(
                                                RestaurantServiceScreen
                                                    .routeName,
                                                arguments: {
                                                  'merchantId':
                                                      basketModel!.merchant.id,
                                                  'merchantName':
                                                      basketModel!
                                                          .merchant
                                                          .first_name +
                                                      " " +
                                                      basketModel!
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
                                                  'serviceId':
                                                      basketModel!.merchant.id,
                                                  'shopName':
                                                      basketModel!
                                                          .merchant
                                                          .first_name +
                                                      " " +
                                                      basketModel!
                                                          .merchant
                                                          .last_name,
                                                },
                                              );
                                            }
                                          },
                                          child: RichText(
                                            text: TextSpan(
                                              text: "From ",
                                              style: TextStyle(
                                                color: Constants.colorGray,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w400,
                                              ),
                                              children: [
                                                TextSpan(
                                                  text: basketModel!
                                                      .merchant
                                                      .shopname,
                                                  style: TextStyle(
                                                    color: Constants.colorBlack,
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w400,
                                                    decoration: TextDecoration
                                                        .underline,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    ClipRRect(
                                      borderRadius: const BorderRadius.all(
                                        Radius.circular(8),
                                      ),
                                      child: CachedNetworkImage(
                                        imageUrl:
                                            basketModel!.merchant.front_image,
                                        height: 72,
                                        width: 72,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 20),
                                const Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "Order ID: 5377494",
                                      style: TextStyle(
                                        color: Constants.colorBlack,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    Text(
                                      "20 July, 2025",
                                      style: TextStyle(
                                        color: Constants.colorGray,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                const Divider(color: Constants.colorGray2),

                                if (basketModel!.merchant.business_nature ==
                                        "restaurant" &&
                                    basketModel!.data != null)
                                  Container(
                                    color: Constants.colorGray2,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 12,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Text(
                                                    formatDate(
                                                      basketModel!.data!.from,
                                                    ),
                                                    style: const TextStyle(
                                                      color:
                                                          Constants.colorBlack,
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                  const SizedBox(width: 8),
                                                  Text(
                                                    formatTime(
                                                      basketModel!.data!.from,
                                                    ),
                                                    style: const TextStyle(
                                                      color:
                                                          Constants.colorGray,
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                  ),
                                                  const SizedBox(width: 4),
                                                  const Icon(
                                                    Icons
                                                        .arrow_forward_outlined,
                                                    color: Constants.colorGray,
                                                    size: 20,
                                                  ),
                                                  const SizedBox(width: 4),
                                                  Text(
                                                    formatTime(
                                                      basketModel!.data!.to,
                                                    ),
                                                    style: const TextStyle(
                                                      color:
                                                          Constants.colorGray,
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(height: 6),
                                              Text(
                                                "${basketModel!.data!.guests_count} Guests",
                                                style: const TextStyle(
                                                  color: Constants.colorGray,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                const SizedBox(height: 10),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        HeadingWidget("Purchase Details"),
                                        const SizedBox(height: 4),
                                        Text(
                                          "${basketModel!.items_count} Items included",
                                          style: TextStyle(
                                            color: Constants.colorGray,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ],
                                    ),

                                    IconButton(
                                      onPressed: () {
                                        Navigator.of(
                                          context,
                                          rootNavigator: true,
                                        ).pushNamed(
                                          ReceiptScreen.routeName,
                                          arguments: basketModel,
                                        );
                                      },
                                      icon: const Icon(
                                        Icons.credit_card,
                                        color: Constants.colorBlack,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                ListView.builder(
                                  itemCount: basketModel!.items.length,
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    var basketItem = basketModel!.items
                                        .elementAt(index);
                                    if (basketModel!.merchant.business_nature ==
                                        "shop") {
                                      return _buildProductItem(
                                        basketItem.quantity,
                                        basketItem.product!.name,
                                        basketItem.product!.description,
                                        formatter.format(
                                          basketItem.product!.pricing -
                                              calculateDiscount(
                                                basketItem
                                                    .product!
                                                    .has_discount,
                                                basketItem
                                                    .product!
                                                    .discount_type,
                                                basketItem.product!.pricing,
                                                basketItem
                                                    .product!
                                                    .discount_amount,
                                              ),
                                        ),
                                      );
                                    } else {
                                      return _buildProductItem(
                                        basketItem.quantity,
                                        basketItem.service!.public_name,
                                        basketItem.service!.short_description,
                                        basketItem.service!.base_price
                                            .toString(),
                                      );
                                    }
                                  },
                                ),
                                const SizedBox(height: 20),
                                const Divider(color: Constants.colorGray2),
                                const SizedBox(height: 10),
                                HeadingWidget("Summary"),
                                const SizedBox(height: 16),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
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
                                      "${formatter.format(basketModel!.items.map((item) => item.product != null ? ((item.product!.pricing - calculateDiscount(item.product!.has_discount, item.product!.discount_type, item.product!.pricing, item.product!.discount_amount)) * item.quantity) : (item.service!.base_price * item.quantity)) // get price for each
                                      .fold<double>(0, (sum, price) => sum + price))} TSW",
                                      style: const TextStyle(
                                        color: Constants.colorBlack,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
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
                                      "${formatter.format(basketModel!.service_fees)} TSW",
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
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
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
                                      "${formatter.format(basketModel!.service_fees + basketModel!.items.map((item) => item.product != null ? ((item.product!.pricing - calculateDiscount(item.product!.has_discount, item.product!.discount_type, item.product!.pricing, item.product!.discount_amount)) * item.quantity) : (item.service!.base_price * item.quantity)) // get price for each
                                          .fold<double>(0, (sum, price) => sum + price))} TSW",
                                      style: TextStyle(
                                        color: Constants.colorBlack,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 40),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
            Container(
              width: double.infinity,
              height: 80,
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Constants.colorPrimaryDark,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                ),
                onPressed: () {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
                child: const Text(
                  "Reorder",
                  style: TextStyle(color: Constants.colorWhite),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductItem(
    int quantity,
    String name,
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
              style: const TextStyle(color: Constants.colorBlack, fontSize: 16),
            ),
          ),
          Expanded(
            flex: 5,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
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
              "${price} TSW",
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
