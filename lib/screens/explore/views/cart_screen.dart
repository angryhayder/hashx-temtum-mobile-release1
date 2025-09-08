import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/config_notifer.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/new_layout/utils/constants.dart';
import 'package:tourist/screens/explore/models/cart_provider.dart';
import 'package:tourist/screens/explore/views/checkout/checkout_screen.dart';
import 'package:tourist/screens/explore/widgets/cart_item.dart';
import 'package:tourist/utils/assets.dart';
import 'package:tourist/widgets/buttons/default_button.dart';
class CartScreen extends StatelessWidget {
  static const routeName = "/cart";
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = context.watch<CartProvider>();
    final items = cartProvider.items.values.toList();
    final themeModel = context.watch<ThemeModel>();
    final configNotifier = context.read<ConfigNotifier>();
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,
        title:  Text('My Cart',style:themeModel.theme.appBarTheme.titleTextStyle!.copyWith(color: Colors.black87) ,),
        leading: const BackButton(),
        centerTitle: true,
      ),
      body: cartProvider.items.isEmpty? Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(width: double.maxFinite,),
            SvgPicture.asset(Assets.kEmptyCartImage,height: MediaQuery.of(context).size.height/4,),
            const SizedBox(height: 40,),
            Text(
              'Your cart is empty !',
              style: themeModel.theme.appBarTheme.titleTextStyle!
                  .copyWith(color: Colors.black87),
            ),
             SizedBox(height: MediaQuery.of(context).size.height/5,),

          ],
        ),
      ):Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              padding: const EdgeInsets.all(16),
              itemBuilder: (context, index) {
                final item = items[index];
                return CartItemWidget(item: item);
              },
            ),
          ),
          Container(
            color: themeModel.secondBackgroundColor,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                const SizedBox(height: 32,),
                _buildRow("Sub Total:", "${formatter.format(cartProvider.subtotal)} ${configNotifier.config!.symbol}",themeModel),
                const SizedBox(height: 12,),
                _buildRow("Platform Fees:", "${formatter.format(cartProvider.platformFees)} ${configNotifier.config!.symbol}",themeModel),
                const SizedBox(height: 12,),
                Divider(color: themeModel.backgroundColor,),
                const SizedBox(height: 12,),
                _buildRow("Total:", "${formatter.format(cartProvider.total)} ${configNotifier.config!.symbol}", themeModel),
                const SizedBox(height: 32),
                DefaultButton(
                  color: themeModel.secondaryColor.withOpacity(items.isNotEmpty?1:.5),
                  width: double.maxFinite,
                  onPressed: () {
                    if(items.isNotEmpty){
                      Navigator.of(context,rootNavigator: true).pushNamed(CheckoutScreen.routeName);
                    }
                  },
                  child: Text(
                    'Checkout',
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

  Widget _buildRow(String label, String value,ThemeModel themeModel) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,style: themeModel.theme.textTheme.bodySmall!.copyWith(fontSize: 14),),
        Text(value, style:  themeModel.theme.textTheme.displaySmall!.copyWith(fontSize: 14)),
      ],
    );
  }
}
