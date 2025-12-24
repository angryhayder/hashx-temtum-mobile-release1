import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/wallet_notifier.dart';

import '../../../../common/theme_model.dart';
import '../../../../utils/assets.dart';
import '../../../utils/constants.dart';
import '../../home/widgets/heading_widget.dart';

class TransactionReceiptScreen extends StatefulWidget {
  static const routeName = "transaction_receipt";

  const TransactionReceiptScreen({super.key});

  @override
  State<StatefulWidget> createState() => _TransactionReceiptScreenState();
}

class _TransactionReceiptScreenState extends State<TransactionReceiptScreen> {
  int txnId = -1;
  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_isInitialized) {
      final args = ModalRoute.of(context)?.settings.arguments as Map?;
      txnId = args?['txnId'];
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<WalletNotifier>().getTransactionReceipt(txnId);
      });

      _isInitialized = true;
    }
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();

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

            context.watch<WalletNotifier>().isLoading ||
                    context.watch<WalletNotifier>().transactionReceipt == null
                ? Expanded(
                    child: Center(
                      child: SizedBox(
                        height: 100,
                        child: Lottie.asset("assets/images/progress.json"),
                      ),
                    ),
                  )
                : (context.watch<WalletNotifier>().products.isNotEmpty)
                ? Expanded(
                    child: SingleChildScrollView(
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 20),
                            Center(
                              child: Image.asset(
                                "assets/images/success.png",
                                height: 100,
                              ),
                            ),
                            const SizedBox(height: 20),
                            HeadingWidget("Transaction Details"),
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
                                    context
                                        .read<WalletNotifier>()
                                        .transactionReceipt!
                                        .hash,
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
                                  "${formatter.format(context.read<WalletNotifier>().transactionReceipt!.amount)} ${context.read<WalletNotifier>().transactionReceipt!.currency}",
                                  style: TextStyle(
                                    color: Constants.colorBlack,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  "Conversion Rate",
                                  style: TextStyle(
                                    color: Constants.colorBlack,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                Text(
                                  formatter.format(
                                    context
                                        .read<WalletNotifier>()
                                        .transactionReceipt!
                                        .rate,
                                  ),
                                  style: TextStyle(
                                    color: Constants.colorBlack,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  "Amount (in TSW)",
                                  style: TextStyle(
                                    color: Constants.colorBlack,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                Text(
                                  "${formatter.format(context.read<WalletNotifier>().transactionReceipt!.amount * context.read<WalletNotifier>().transactionReceipt!.rate)} TSW",
                                  style: const TextStyle(
                                    color: Constants.colorBlack,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  "Transaction Time",
                                  style: TextStyle(
                                    color: Constants.colorBlack,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                Text(
                                  formatPrettyDateTime(
                                    context
                                        .read<WalletNotifier>()
                                        .transactionReceipt!
                                        .created_at,
                                  ),
                                  style: const TextStyle(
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
                              'No receipt available yet !',
                              style: themeModel
                                  .theme
                                  .appBarTheme
                                  .titleTextStyle!
                                  .copyWith(color: Colors.black87),
                            ),
                            // SizedBox(height: MediaQuery.of(context).size.height/5,),
                          ],
                        ),
                      ),
                    ),
                  ),

            context.watch<WalletNotifier>().isLoading ||
                    context.watch<WalletNotifier>().transactionReceipt == null
                ? const SizedBox()
                : Container(
                    width: double.infinity,
                    height: 80,
                    padding: const EdgeInsets.symmetric(
                      vertical: 16,
                      horizontal: 12,
                    ),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Constants.colorPrimaryDark,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                        ),
                      ),
                      onPressed: () {
                        Navigator.of(
                          context,
                        ).popUntil((route) => route.isFirst);
                      },
                      child: const Text(
                        "Done",
                        style: TextStyle(color: Constants.colorWhite),
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }

  String formatPrettyDateTime(String utcString) {
    // Parse the UTC timestamp
    DateTime dateTime = DateTime.parse(utcString).toLocal();

    // Format to pretty date-time
    return DateFormat("dd MMM yyyy, hh:mm a").format(dateTime);
  }
}
