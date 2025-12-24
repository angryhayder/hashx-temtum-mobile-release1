import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';

import '../../../../models/basket/basket_model.dart';
import '../../../utils/constants.dart';
import '../../home/widgets/heading_widget.dart';

class ReceiptScreen extends StatefulWidget {
  static const routeName = "receipt_page";

  const ReceiptScreen();
  @override
  State<StatefulWidget> createState() => _ReceiptScreenState();
}

class _ReceiptScreenState extends State<ReceiptScreen> {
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
                    icon: const Icon(Icons.clear, color: Constants.colorBlack),
                  ),
                ),
                const Center(
                  child: Text(
                    "Order Receipt",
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
                            margin: const EdgeInsets.symmetric(horizontal: 12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 20),
                                Center(
                                  child: Image.asset(
                                    "assets/images/img_txn_success.png",
                                    width: 80,
                                    height: 80,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                const Center(
                                  child: Text(
                                    "Purchase completed successfully",
                                    style: TextStyle(
                                      color: Constants.colorBlack,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 20),
                                const Divider(color: Constants.colorGray2),
                                const SizedBox(height: 10),
                                HeadingWidget("Purchase Details"),
                                const SizedBox(height: 4),
                                Text(
                                  "${basketModel!.items_count} Items included",
                                  style: const TextStyle(
                                    color: Constants.colorGray,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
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
                                const SizedBox(height: 10),
                                const Divider(color: Constants.colorGray2),
                                const SizedBox(height: 10),
                                const Text(
                                  "Transaction ID",
                                  style: TextStyle(
                                    color: Constants.colorBlack,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        basketModel!.tx_hash,
                                        style: const TextStyle(
                                          color: Constants.colorGray,
                                          fontWeight: FontWeight.w400,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    IconButton(
                                      onPressed: () {},
                                      icon: SvgPicture.asset(
                                        "assets/icons/ic_open.svg",
                                      ),
                                    ),
                                  ],
                                ),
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
                                      style: const TextStyle(
                                        color: Constants.colorBlack,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                const Divider(color: Constants.colorGray2),
                                const SizedBox(height: 16),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      "Previous Balance",
                                      style: TextStyle(
                                        color: Constants.colorBlack,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    Text(
                                      "${formatter.format(basketModel!.previous_balance)} TSW",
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
                                    const Text(
                                      "Current Balance",
                                      style: TextStyle(
                                        color: Constants.colorBlack,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    Text(
                                      "${formatter.format(basketModel!.new_balance)} TSW",
                                      style: const TextStyle(
                                        color: Constants.colorBlack,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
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
              "${formatter.format(price)} TSW",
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
