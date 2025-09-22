import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/config_notifier.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/models/payment_method/payment_method.dart';
import 'package:tourist/utils/constants.dart';
import 'package:tourist/common/payment_methods_notifier.dart';
import 'package:tourist/screens/my_payment_methods/widgets/custom_card.dart';
import 'package:tourist/widgets/buttons/default_button.dart';
import 'package:tourist/widgets/error_screen.dart';

class MyPaymentMethods extends StatefulWidget {
  static const routeName = "/my-payment-methods";

  final MyPaymentMethodsAction action;
  final String? amount;
  const MyPaymentMethods(
      {super.key, this.action = MyPaymentMethodsAction.pay, this.amount});

  @override
  State<MyPaymentMethods> createState() => _MyPaymentMethodsState();
}

class _MyPaymentMethodsState extends State<MyPaymentMethods> {
  PaymentMethod? selectedCard;

  @override
  Widget build(BuildContext context) {
    final themeModel = Provider.of<ThemeModel>(context);

    final paymentMethodsNotifier = context.watch<PaymentMethodsNotifier>();

    final paymentMethods = paymentMethodsNotifier.paymentMethods;

    final configNotifier = context.watch<ConfigNotifier>();

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: themeModel.secondaryColor,
        title: const Text("My cards"),
        centerTitle: true,
        leadingWidth: 100,
        leading: GestureDetector(
          onTap: () {
            Navigator.of(context).pop();
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: const Row(
              children: [
                Icon(
                  Icons.keyboard_arrow_left_outlined,
                  color: Constants.colorWhite,
                ),
                Text(
                  "Back",
                  style: TextStyle(color: Constants.colorWhite),
                )
              ],
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add, size: 22, color: Colors.white),
            onPressed: () =>
                context.read<PaymentMethodsNotifier>().addCard(context),
          )
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: paymentMethodsNotifier.hasError
                    ? ErrorScreen(onReload: () => paymentMethodsNotifier.load())
                    : paymentMethodsNotifier.isLoading
                        ? Center(
                            child: SizedBox(
                                height: 100,
                                child: Lottie.asset(
                                    "assets/images/progress.json")),
                          )
                        : RefreshIndicator(
                            onRefresh: paymentMethodsNotifier.load,
                            child: ListView.builder(
                              physics: const AlwaysScrollableScrollPhysics(),
                              padding: EdgeInsets.only(
                                  top: 20,
                                  bottom:
                                      MediaQuery.of(context).padding.bottom +
                                          100),
                              itemBuilder: (context, position) {
                                return DebitCard(
                                  index: position,
                                  id: paymentMethods[position].id,
                                  lastDigit: paymentMethods[position].last4,
                                  onPressed: () {
                                    if (widget.action ==
                                        MyPaymentMethodsAction.pay) {
                                      setState(() {
                                        selectedCard = paymentMethods[position];
                                      });
                                    }
                                  },
                                  isSelected: widget.action ==
                                          MyPaymentMethodsAction.pay
                                      ? selectedCard == paymentMethods[position]
                                      : null,
                                );
                                // return PaymentMethodCard(
                                //   onPressed: () {
                                //     if (widget.action ==
                                //         MyPaymentMethodsAction.pay) {
                                //       setState(() {
                                //         selectedCard = paymentMethods[position];
                                //       });
                                //     }
                                //   },
                                //   isSelected: widget.action ==
                                //           MyPaymentMethodsAction.pay
                                //       ? selectedCard == paymentMethods[position]
                                //       : null,
                                //   paymentMethod: paymentMethods[position],
                                // );
                              },
                              itemCount: paymentMethods.length,
                            ),
                          ),
              ),
            ],
          ),
          if (widget.action == MyPaymentMethodsAction.pay)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: SafeArea(
                top: false,
                child: Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: themeModel.secondaryColor,
                    boxShadow: [
                      BoxShadow(color: themeModel.shadowColor, blurRadius: 10)
                    ],
                  ),
                  child: Row(
                    children: [
                      // DefaultButton(
                      //   width: 80,
                      //   height: 45,
                      //   color: themeModel.backgroundColor,
                      //   onPressed:  () => Navigator.pop(context),
                      //   child: Text("Back",style: TextStyle(color: themeModel.accentColor),),
                      // ),
                      // TextButton(
                      //   style: TextButton.styleFrom(
                      //     backgroundColor: themeModel.backgroundColor,
                      //     shape: const CircleBorder(),
                      //     elevation: 0,
                      //   ),
                      //   child: Padding(
                      //     padding: const EdgeInsets.all(5),
                      //     child: Icon(
                      //       Icons.arrow_back,
                      //       size: 18,
                      //       color: themeModel.textColor,
                      //     ),
                      //   ),
                      //   onPressed: () => Navigator.pop(context),
                      // ),
                      const Spacer(),
                      if (widget.action == MyPaymentMethodsAction.pay)
                        DefaultButton(
                          width: 180,
                          height: 45,
                          color: selectedCard != null
                              ? Colors.green
                              : themeModel.thirdTextColor,
                          onPressed: selectedCard != null
                              ? () => Navigator.pop(context, selectedCard!)
                              : null,
                          child: const Center(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text("Confirm Purchase"),
                                // SizedBox(width: 8,),
                                // Icon(Icons.arrow_forward,color: Constants.colorWhite,)
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

enum MyPaymentMethodsAction { select, pay }
