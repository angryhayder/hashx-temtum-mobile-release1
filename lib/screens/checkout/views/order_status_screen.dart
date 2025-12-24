import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tourist/models/basket/basket_model.dart';
import 'package:tourist/utils/constants.dart';

import '../../home/widgets/heading_widget.dart';

class OrderStatusScreen extends StatefulWidget {
  static const routeName = "order_status";

  const OrderStatusScreen({super.key});
  @override
  State<StatefulWidget> createState() => _OrderStatusScreenState();
}

class _OrderStatusScreenState extends State<OrderStatusScreen> {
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
                    "Transaction Completed",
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
                      Center(
                        child: Image.asset("assets/images/img_txn_success.png"),
                      ),
                      const SizedBox(height: 20),
                      HeadingWidget("Transaction Details"),
                      const SizedBox(height: 20),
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
                            icon: SvgPicture.asset("assets/icons/ic_open.svg"),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      const Divider(color: Constants.colorGray2),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Amount",
                            style: TextStyle(
                              color: Constants.colorBlack,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Text(
                            "${formatter.format(basketModel!.service_fees + basketModel!.items.map((item) => item.product != null ? ((item.product!.pricing - calculateDiscount(item.product!.has_discount, item.product!.discount_type, item.product!.pricing, item.product!.discount_amount)) * item.quantity) : (item.service!.base_price * item.quantity)) // get price for each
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
                            "Current Balance",
                            style: TextStyle(
                              color: Constants.colorBlack,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Text(
                            "${formatter.format(basketModel!.new_balance)} TSW",
                            style: TextStyle(
                              color: Constants.colorBlack,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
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
                  "Continue",
                  style: TextStyle(color: Constants.colorWhite),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
