import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/auth.dart';
import 'package:tourist/common/config_notifer.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/common/transactions_notifier.dart';
import 'package:tourist/screens/explore/models/cart_provider.dart';
import 'package:tourist/screens/home/views/home_screen.dart';
import 'package:tourist/utils/assets.dart';
import 'package:tourist/widgets/buttons/default_button.dart';

class TransactionScreen extends StatelessWidget {
  static const routeName = "/transaction";

  const TransactionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();
    final auth = context.read<Auth>();
    final configNotifier = context.read<ConfigNotifier>();
    final cartProvider = context.read<CartProvider>();

    return Scaffold(
      backgroundColor: themeModel.secondBackgroundColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,
        title: Text(
          'Transaction Completed',
          style: themeModel.theme.appBarTheme.titleTextStyle!
              .copyWith(color: Colors.black87),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Image.asset(
              Assets.kTransactionImage,
              width: double.infinity,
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
                Divider(
                  color: themeModel.backgroundColor,
                ),
                const SizedBox(
                  height: 12,
                ),
                _buildRow(
                    "Transaction ID",
                    cartProvider.transactionId.toString(),
                    themeModel),
                const SizedBox(
                  height: 12,
                ),
                _buildRow("Current balance", "${auth.user!.balance} ${configNotifier.config!.symbol}", themeModel),
                const SizedBox(height: 32),
                DefaultButton(
                  width: double.maxFinite,
                  onPressed: () async{
                     context.read<TransactionsNotifier>().load();
                      Navigator.of(context).pushNamedAndRemoveUntil(
                        HomeScreen.routeName, // replace with your actual route name
                            (Route<dynamic> route) => false,
                      );

                  },
                  child: Text(
                    'Continue',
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
