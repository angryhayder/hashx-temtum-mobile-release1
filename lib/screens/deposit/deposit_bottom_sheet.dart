import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/config_notifer.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/data/payment_method/payment_method.dart';
import 'package:tourist/extensions/num_extensions.dart';
import 'package:tourist/screens/my_payment_methods/views/my_payment_methods.dart';
import 'package:tourist/widgets/buttons/default_button.dart';
import 'package:tuple/tuple.dart';

class DepositBottomSheet extends StatefulWidget {
  static Future<Tuple2<PaymentMethod, String>?> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: const DepositBottomSheet._(),
      ),
    );
  }

  const DepositBottomSheet._();

  @override
  State<DepositBottomSheet> createState() => _DepositBottomSheetState();
}

class _DepositBottomSheetState extends State<DepositBottomSheet> {
  final usdController = TextEditingController();
  final tswController = TextEditingController();

  @override
  void dispose() {
    usdController.dispose();
    tswController.dispose();
    super.dispose();
  }

  final double factor = 4.2;

  void onTSWPriceChanged(String value) {
    final configNotifier = context.read<ConfigNotifier>();
    final conversionRate = configNotifier.config!.conversionRate;

    if (value.isEmpty) {
      usdController.clear();
    } else {
      usdController.text = (num.parse(value) * conversionRate).removeDecimalZeroFormat;
    }
    setState(() {});
  }

  void onUSDPriceChanged(String value) {
    final configNotifier = context.read<ConfigNotifier>();
    final conversionRate = configNotifier.config!.conversionRate;

    if (value.isEmpty) {
      tswController.clear();
    } else {
      tswController.text = (num.parse(value) / conversionRate).removeDecimalZeroFormat;
    }
    setState(() {});
  }

  String? get tswPrice {
    final price = num.tryParse(tswController.text);

    if ((price ?? 0) > 0) {
      return price!.removeDecimalZeroFormat;
    }

    return null;
  }

  Future<void> submit() async {
    final selectedCard = await Navigator.of(context,rootNavigator: true).pushNamed(MyPaymentMethods.routeName,
        arguments: Tuple2(tswPrice, MyPaymentMethodsAction.pay)) as PaymentMethod?;

    if (mounted && (selectedCard != null)) {
      Navigator.pop(context, Tuple2(selectedCard, tswPrice!));
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();
    return GestureDetector(
      onTap: FocusScope.of(context).unfocus,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: themeModel.backgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  color: themeModel.secondBackgroundColor,
                  width: double.infinity,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.all(4),
                  child: IconButton(
                    onPressed: Navigator.of(context).pop,
                    icon: Icon(Icons.clear, color: themeModel.textColor),
                  ),
                ),
                _TSWField(controller: tswController, onChanged: onTSWPriceChanged),
                _TSWField(controller: usdController, onChanged: onUSDPriceChanged),
                // _USDField(controller: usdController),
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: DefaultButton(
                    width: 200,
                    height: 45,
                    onPressed: tswPrice != null ? submit : null,
                    color: tswPrice != null ? null : themeModel.thirdTextColor,
                    child: const Text("Add to wallet"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _USDField extends StatelessWidget {
  final TextEditingController controller;

  const _USDField({required this.controller});

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();
    return Container(
      width: double.infinity,
      color: themeModel.backgroundColor,
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 150,
            height: 45,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
              color: themeModel.secondBackgroundColor,
            ),
            child: Row(
              children: [
                Container(
                  width: 35,
                  height: double.infinity,
                  margin: const EdgeInsets.symmetric(vertical: 5),
                  decoration: BoxDecoration(color: Colors.green.shade900, shape: BoxShape.circle),
                  child: const Icon(Icons.attach_money, color: Colors.white),
                ),
                Expanded(
                  child: Text(
                    "USD",
                    style: themeModel.theme.textTheme.displayMedium,
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _AmountTextField(controller: controller, hintText: "0.00\$", enabled: false),
        ],
      ),
    );
  }
}

class _TSWField extends StatelessWidget {
  final TextEditingController controller;
  final void Function(String) onChanged;
  const _TSWField({required this.controller, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();
    final configNotifier = context.watch<ConfigNotifier>();

    return Container(
      width: double.infinity,
      color: themeModel.secondBackgroundColor,
      padding: const EdgeInsets.all(30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 150,
            height: 45,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
              color: themeModel.backgroundColor,
            ),
            child: Row(
              children: [
                Container(
                  width: 35,
                  height: double.infinity,
                  margin: const EdgeInsets.symmetric(vertical: 5),
                  decoration: BoxDecoration(color: themeModel.secondaryColor, shape: BoxShape.circle),
                  child: const Icon(Icons.currency_bitcoin, color: Colors.white),
                ),
                Expanded(
                  child: Text(
                    configNotifier.config!.symbol,
                    style: themeModel.theme.textTheme.displayMedium,
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _AmountTextField(controller: controller, hintText: "0.00", onChanged: onChanged, enabled: true),
        ],
      ),
    );
  }
}

class _AmountTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final bool enabled;
  final void Function(String)? onChanged;

  const _AmountTextField({
    required this.enabled,
    required this.controller,
    required this.hintText,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();

    return SizedBox(
      width: 200,
      child: TextField(
        enabled: enabled,
        controller: controller,
        textAlign: TextAlign.center,
        style: themeModel.theme.textTheme.displayLarge,
        inputFormatters: [
          TextInputFormatter.withFunction(
            (oldValue, newValue) {
              if (int.tryParse(newValue.text) != null || newValue.text.isEmpty) {
                return newValue;
              }

              return oldValue;
            },
          ),
        ],
        onChanged: onChanged,
        decoration: InputDecoration(
          filled: false,
          hintText: hintText,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
          hintStyle: themeModel.theme.textTheme.displayLarge?.copyWith(color: themeModel.secondTextColor),
        ),
      ),
    );
  }
}
