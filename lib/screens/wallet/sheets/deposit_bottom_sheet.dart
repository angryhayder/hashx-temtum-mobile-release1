import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/config_notifier.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/models/payment_method/payment_method.dart';
import 'package:tourist/utils/num_extensions.dart';
import 'package:tourist/screens/my_payment_methods/views/my_payment_methods.dart';
import 'package:tourist/widgets/buttons/default_button.dart';
import 'package:tuple/tuple.dart';

class DepositBottomSheet extends StatefulWidget {
  final ScrollController? scrollController;

  static Future<Tuple2<PaymentMethod, String>?> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.6, // You can adjust this value
        minChildSize: 0.4,
        maxChildSize: 0.9,
        expand: false,
        builder: (context, scrollController) =>
            DepositBottomSheet._(scrollController: scrollController),
      ),
    );
  }

  const DepositBottomSheet._({this.scrollController});

  @override
  State<DepositBottomSheet> createState() => _DepositBottomSheetState();
}

class _DepositBottomSheetState extends State<DepositBottomSheet> {
  final usdController = TextEditingController();

  final tswController = TextEditingController();
  String selectedCurrency = "USD";

  @override
  void dispose() {
    usdController.dispose();

    tswController.dispose();

    super.dispose();
  }

  void onTSWPriceChanged(String value) {
    var rate = context.read<ConfigNotifier>().config!.conversionRate;

    if (selectedCurrency == "USD") {
      rate = context.read<ConfigNotifier>().getConversionRate("USD");
    } else if (selectedCurrency == "ZAR") {
      rate = context.read<ConfigNotifier>().getConversionRate("ZAR");
    } else if (selectedCurrency == "EUR") {
      rate = context.read<ConfigNotifier>().getConversionRate("EUR");
    }

    final converted = value.isEmpty
        ? ''
        : (num.parse(value) * rate).removeDecimalZeroFormat;

    if (usdController.text != converted) {
      usdController.text = converted;
    }
  }

  void onUSDPriceChanged(String value) {
    var rate = context.read<ConfigNotifier>().config!.conversionRate;

    if (selectedCurrency == "USD") {
      rate = context.read<ConfigNotifier>().getConversionRate("USD");
    } else if (selectedCurrency == "ZAR") {
      rate = context.read<ConfigNotifier>().getConversionRate("ZAR");
    } else if (selectedCurrency == "EUR") {
      context.read<ConfigNotifier>().getConversionRate("EUR");
    }

    final converted = value.isEmpty
        ? ''
        : (num.parse(value) / rate).removeDecimalZeroFormat;

    if (tswController.text != converted) {
      tswController.text = converted;
    }
  }

  String? get tswPrice {
    final price = num.tryParse(tswController.text);

    if ((price ?? 0) > 0) {
      // if(selectedCurrency=="TSW"){
      return price!.removeDecimalZeroFormat;
      // }else if(selectedCurrency=="USD"){
      //   return ((price??0)/context.read<ConfigNotifier>().getConversionRate("USD")).removeDecimalZeroFormat;
      // }else if(selectedCurrency=="ZAR"){
      //   return ((price??0)/context.read<ConfigNotifier>().getConversionRate("ZAR")).removeDecimalZeroFormat;
      // }else{
      //   return ((price??0)/context.read<ConfigNotifier>().getConversionRate("EUR")).removeDecimalZeroFormat;
      // }
    }

    return null;
  }

  Future<void> submit() async {
    final selectedCard =
        await Navigator.of(context, rootNavigator: true).pushNamed(
              MyPaymentMethods.routeName,
              arguments: Tuple2(tswPrice, MyPaymentMethodsAction.pay),
            )
            as PaymentMethod?;

    if (mounted && (selectedCard != null)) {
      Navigator.pop(context, Tuple2(selectedCard, tswPrice!));
    }
  }

  @override
  Widget build(BuildContext context) {
    // No more manual padding needed here
    final themeModel = context.watch<ThemeModel>();

    return GestureDetector(
      onTap: FocusScope.of(context).unfocus,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: themeModel.secondBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            controller: widget.scrollController, // Use the provided controller
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.all(4),
                  child: IconButton(
                    onPressed: Navigator.of(context).pop,
                    icon: Icon(Icons.clear, color: themeModel.textColor),
                  ),
                ),
                _TSWField(
                  controller: tswController,
                  onChanged: onTSWPriceChanged,
                ),
                _CurrencyField(
                  controller: usdController,
                  onChanged: onUSDPriceChanged,
                  onCurrencyChanged: (currency) {
                    setState(() {
                      selectedCurrency = currency;
                    });
                    onTSWPriceChanged(tswController.text);
                  },
                ),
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

class _CurrencyField extends StatefulWidget {
  final TextEditingController controller;
  final void Function(String)? onChanged; // Amount changed
  final void Function(String)? onCurrencyChanged; // Currency changed

  const _CurrencyField({
    required this.controller,
    required this.onChanged,
    required this.onCurrencyChanged,
  });

  @override
  State<_CurrencyField> createState() => _CurrencyFieldState();
}

class _CurrencyFieldState extends State<_CurrencyField> {
  String selectedCurrency = "USD";
  IconData selectedIcon = Icons.attach_money;
  Color selectedColor = Colors.green.shade900;
  String hintSymbol = "\$";

  final List<Map<String, dynamic>> currencies = [
    {
      "code": "USD",
      "icon": Icons.attach_money,
      "color": Colors.green,
      "symbol": "\$",
    },
    {
      "code": "ZAR",
      "icon": Icons.currency_exchange,
      "color": Colors.blue,
      "symbol": "R",
    },
    {"code": "EUR", "icon": Icons.euro, "color": Colors.indigo, "symbol": "€"},
  ];

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();

    return Container(
      padding: const EdgeInsets.all(30),
      child: Column(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(40),
            onTap: () async {
              final selected = await showMenu<String>(
                context: context,
                position: const RelativeRect.fromLTRB(150, 200, 150, 0),
                items: currencies.map((c) {
                  return PopupMenuItem<String>(
                    value: c["code"],
                    child: Row(
                      children: [
                        Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            color: (c["color"] as Color),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(c["icon"], size: 16, color: Colors.white),
                        ),
                        const SizedBox(width: 10),
                        Text(c["code"]),
                      ],
                    ),
                  );
                }).toList(),
              );

              if (selected != null && selected != selectedCurrency) {
                final currencyData = currencies.firstWhere(
                  (c) => c["code"] == selected,
                );

                setState(() {
                  selectedCurrency = selected;
                  selectedIcon = currencyData["icon"];
                  selectedColor = (currencyData["color"] as Color);
                  hintSymbol = currencyData["symbol"];
                });

                widget.onCurrencyChanged?.call(selectedCurrency);
              }
            },
            child: Container(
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
                    decoration: BoxDecoration(
                      color: selectedColor,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(selectedIcon, color: Colors.white),
                  ),
                  Expanded(
                    child: Text(selectedCurrency, textAlign: TextAlign.center),
                  ),
                  Icon(Icons.arrow_drop_down_sharp),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          _AmountTextField(
            controller: widget.controller,
            hintText: "0.00$hintSymbol",
            onChanged: widget.onChanged,
            enabled: true,
          ),
        ],
      ),
    );
  }
}

class _USDField extends StatelessWidget {
  final TextEditingController controller;

  final void Function(String)? onChanged;

  const _USDField({required this.controller, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();

    return Container(
      padding: const EdgeInsets.all(30),
      child: Column(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(40),
            onTap: () async {
              final selected = await showMenu<String>(
                context: context,
                position: const RelativeRect.fromLTRB(150, 200, 150, 0),
                items: [
                  _buildCurrencyItem(
                    "USD",
                    Icons.attach_money,
                    Colors.green.shade900,
                  ),
                  _buildCurrencyItem(
                    "ZAR",
                    Icons.currency_exchange,
                    Colors.blue.shade900,
                  ),
                  _buildCurrencyItem("EUR", Icons.euro, Colors.indigo.shade900),
                ],
              );

              if (selected != null) {
                // You can store the selected currency in a provider or state
              }
            },
            child: Container(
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
                    decoration: BoxDecoration(
                      color: Colors.green.shade900,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.attach_money, color: Colors.white),
                  ),
                  const Expanded(
                    child: Text("USD", textAlign: TextAlign.center),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          _AmountTextField(
            controller: controller,
            hintText: "0.00\$",
            onChanged: onChanged,
            enabled: true,
          ),
        ],
      ),
    );
  }

  PopupMenuItem<String> _buildCurrencyItem(
    String code,
    IconData icon,
    Color bgColor,
  ) {
    return PopupMenuItem(
      value: code,
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
            child: Icon(icon, size: 16, color: Colors.white),
          ),
          const SizedBox(width: 10),
          Text(code),
        ],
      ),
    );
  }
}

class _TSWField extends StatelessWidget {
  final TextEditingController controller;

  final void Function(String)? onChanged;

  const _TSWField({required this.controller, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();

    final configNotifier = context.watch<ConfigNotifier>();

    return Container(
      padding: const EdgeInsets.all(30),
      child: Column(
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
                  decoration: BoxDecoration(
                    color: themeModel.secondaryColor,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.currency_bitcoin,
                    color: Colors.white,
                  ),
                ),
                Expanded(
                  child: Text(
                    configNotifier.config!.symbol,
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _AmountTextField(
            controller: controller,
            hintText: "0.00",
            onChanged: onChanged,
            enabled: true,
          ),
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
        keyboardType: TextInputType.number,
        inputFormatters: [
          TextInputFormatter.withFunction((oldValue, newValue) {
            if (double.tryParse(newValue.text) != null ||
                int.tryParse(newValue.text) != null ||
                newValue.text.isEmpty) {
              return newValue;
            }

            return oldValue;
          }),
        ],
        onChanged: onChanged,
        decoration: InputDecoration(
          filled: false,
          hintText: hintText,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          hintStyle: themeModel.theme.textTheme.displayLarge?.copyWith(
            color: themeModel.secondTextColor,
          ),
        ),
      ),
    );
  }
}
