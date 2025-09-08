import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/auth.dart';
import 'package:tourist/common/config_notifer.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/new_layout/utils/constants.dart';
import 'package:tourist/screens/explore/models/cart_provider.dart';
import 'package:tourist/screens/explore/models/explore_provider.dart';
import 'package:tourist/screens/explore/models/service_items_provider.dart';
import 'package:tourist/utils/assets.dart';
import 'package:tourist/widgets/buttons/default_button.dart';

class CheckoutScreen extends StatelessWidget {
  static const routeName = "/checkout";

  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = context.watch<CartProvider>();
    final items = cartProvider.items.values.toList();
    final themeModel = context.watch<ThemeModel>();
    final auth = context.read<Auth>();
    final configNotifier = context.read<ConfigNotifier>();
    final isShop = context.read<ExploreProvider>().selectedServiceIndex == 0;
    final serviceItemsProvider = context.watch<ServiceItemsProvider>();

    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,
        title: Text(
          'Checkout',
          style: themeModel.theme.appBarTheme.titleTextStyle!
              .copyWith(color: Colors.black87),
        ),
        leading: const BackButton(),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Image.asset(
              Assets.kCheckoutImage,
              fit: BoxFit.cover,
            ),
          ),
          Container(
            color: themeModel.secondBackgroundColor,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                const SizedBox(
                  height: 32,
                ),
                _buildRow(isShop ? "Cart Items" : "Order",
                    isShop ? "${items.length} Items" : "", themeModel),
                const SizedBox(
                  height: 12,
                ),
                if (isShop)
                  ...List.generate(
                      items.length,
                      (index) => Padding(
                            padding: const EdgeInsets.only(bottom: 12.0),
                            child: _buildRow(
                                '${items[index].title} - ${items[index].quantity}',
                                "${formatter.format(cartProvider.getPriceByItem(items[index]))} ${configNotifier.config!.symbol}",
                                themeModel),
                          ))
                else ...[
                  _buildRow(
                      "${serviceItemsProvider.quantity} x ${serviceItemsProvider.selectedService!.name}",
                      "${serviceItemsProvider.selectedService!.pricing * serviceItemsProvider.quantity} ${configNotifier.config!.symbol}",
                      themeModel),
                  ...List.generate(
                      serviceItemsProvider.getSelectedAddons().length,
                      (index) => Padding(
                            padding: const EdgeInsets.only(bottom: 12.0),
                            child: _buildRow(
                                "${serviceItemsProvider.quantity} x ${serviceItemsProvider.getSelectedAddons()[index].name}",
                                "${serviceItemsProvider.getSelectedAddons()[index].price * serviceItemsProvider.quantity} ${configNotifier.config!.symbol}",
                                themeModel),
                          )),
                ],
                _buildRow(
                    "Sub Total:",
                    "${isShop? formatter.format(cartProvider.subtotal):formatter.format(serviceItemsProvider.calculatePrice())} ${configNotifier.config!.symbol}",
                    themeModel),
                const SizedBox(
                  height: 12,
                ),
                _buildRow(
                    "Platform Fees:",
                    "${isShop ? formatter.format(cartProvider.platformFees) : 0.0} ${configNotifier.config!.symbol}",
                    themeModel),
                const SizedBox(
                  height: 12,
                ),
                Divider(
                  color: themeModel.backgroundColor,
                ),
                const SizedBox(
                  height: 12,
                ),
                _buildRow(
                    "Total:",
                    "${isShop ? formatter.format(cartProvider.total) : formatter.format(serviceItemsProvider.calculatePrice())} ${configNotifier.config!.symbol}",
                    themeModel),
                const SizedBox(
                  height: 12,
                ),
                Divider(
                  color: themeModel.backgroundColor,
                ),
                const SizedBox(
                  height: 12,
                ),
                _buildRow(
                    "Current balance",
                    "${auth.user!.balance} ${configNotifier.config!.symbol}",
                    themeModel),
                const SizedBox(
                  height: 12,
                ),
                _buildRow(
                    "Balance after purchase",
                    "${isShop ? formatter.format(cartProvider.getBalanceAfterPurchase(auth.user!.balance)) : formatter.format(serviceItemsProvider.getBalanceAfterPurchase(auth.user!.balance))} ${configNotifier.config!.symbol}",
                    themeModel),
                const SizedBox(height: 32),
                DefaultButton(
                  color: themeModel.secondaryColor
                      .withOpacity(cartProvider.isLoading ? .7 : 1),
                  width: double.maxFinite,
                  onPressed: () async {
                    if (!cartProvider.isLoading && isShop) {
                      await cartProvider.purchaseProducts(context);
                    }else if(!serviceItemsProvider.isLoading && !isShop){
                      await serviceItemsProvider.bookService(context);
                    }
                  },
                  child: cartProvider.isLoading || serviceItemsProvider.isLoading
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                        )
                      : Text(
                          'Confirm Transaction',
                          style: themeModel.theme.textTheme.displaySmall!
                              .copyWith(color: Colors.white),
                        ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value, ThemeModel themeModel) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: themeModel.theme.textTheme.bodySmall!.copyWith(fontSize: 14),
        ),
        Text(value,
            style: themeModel.theme.textTheme.displaySmall!
                .copyWith(fontSize: 14)),
      ],
    );
  }
}
