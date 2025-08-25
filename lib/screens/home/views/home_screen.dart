import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/auth.dart';
import 'package:tourist/common/config_notifer.dart';
import 'package:tourist/common/purchases_notifier.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/common/transactions_notifier.dart';
import 'package:tourist/data/config/config.dart';
import 'package:tourist/data/transaction/transaction.dart';
import 'package:tourist/extensions/num_extensions.dart';
import 'package:tourist/new_layout/screens/transaction_receipt.dart';
import 'package:tourist/screens/deposit/deposit_bottom_sheet.dart';
import 'package:tourist/screens/explore/views/explore_screen.dart';
import 'package:tourist/screens/explore/views/service_items_screen.dart';
import 'package:tourist/screens/my_profile/views/my_profile_screen.dart';
import 'package:tourist/screens/scan/view/qr_scan_screen.dart';
import 'package:tourist/widgets/bounce.dart';
import 'package:tourist/widgets/error_screen.dart';
import 'package:tuple/tuple.dart';

class HomeScreen extends StatefulWidget {
  static const routeName = "/home";
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();

    return Scaffold(
      backgroundColor: themeModel.secondBackgroundColor,
      body: NotificationListener(
        onNotification: (ScrollNotification notification) {
          if (notification is ScrollEndNotification) {
            if (_scrollController.position.extentAfter < 100) {
              final transactionsNotifier = context.read<TransactionsNotifier>();
              transactionsNotifier.loadMore();
            }
          }
          return false;
        },
        child: RefreshIndicator(
          onRefresh: () async {
            final auth = context.read<Auth>();
            final transactionsNotifier = context.read<TransactionsNotifier>();
            final configNotifier = context.read<ConfigNotifier>();
            await configNotifier.load();
            await configNotifier.getConversionRates();
            await auth.refresh();
            await transactionsNotifier.load();
          },
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            controller: _scrollController,
            slivers: [
              Selector2<Auth, ConfigNotifier, Tuple2<int, Config>>(
                  selector: (context, auth, configNotifier) =>
                      Tuple2(auth.user?.balance ?? 0, configNotifier.config!),
                  builder: (_, data, __) {
                    final balance = data.item1;
                    final config = data.item2;
                    return SliverAppBar(
                      elevation: 0,
                      pinned: true,
                      automaticallyImplyLeading: false,
                      surfaceTintColor: Colors.transparent,
                      backgroundColor: themeModel.secondaryColor,
                      title: const Text('TSW Tourist App'),
                      actions: [
                        IconButton(
                          onPressed: () => Navigator.of(context,rootNavigator: true).pushNamed(MyProfileScreen.routeName),
                          icon: const Icon(Icons.person_outline,
                              color: Colors.white),
                        ),
                      ],
                      centerTitle: true,
                      collapsedHeight: 120 + MediaQuery.of(context).padding.top,
                      expandedHeight: 200 + MediaQuery.of(context).padding.top,
                      flexibleSpace: SafeArea(
                        bottom: false,
                        child: Center(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 57),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "$balance ${config.symbol}",
                                  style: themeModel.theme.textTheme.displayLarge
                                      ?.copyWith(color: Colors.white),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  "\$${(balance * config.conversionRate).removeDecimalZeroFormat}",
                                  style: themeModel.theme.textTheme.bodyMedium
                                      ?.copyWith(
                                          color: themeModel.backgroundColor),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
              SliverPersistentHeader(
                pinned: true,
                delegate: _Header(),
              ),
              Consumer<TransactionsNotifier>(
                builder: (context, transactionsNotifier, _) {
                  final hasError = transactionsNotifier.hasError;
                  final isLoading = transactionsNotifier.isLoading;

                  if (hasError) {
                    return SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        child: ErrorScreen(
                            onReload: () => transactionsNotifier.load()),
                      ),
                    );
                  } else if (isLoading) {
                    return SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        child: Center(
                          child: SizedBox(
                              height: 100,
                              child:
                                  Lottie.asset("assets/images/progress.json")),
                        ),
                      ),
                    );
                  }

                  final transactions = transactionsNotifier.transactions;

                  return SliverPadding(
                    padding: EdgeInsets.only(
                        bottom: 20 + MediaQuery.of(context).padding.bottom),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          if (index == 0) {
                            return Container(
                              padding: const EdgeInsets.all(20),
                              child: Text(
                                "Latest transactions",
                                style: themeModel.theme.textTheme.bodyLarge,
                              ),
                            );
                          }

                          return _TranscationCard(
                              transaction: transactions[index - 1]);
                        },
                        childCount: transactions.length + 1,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Header extends SliverPersistentHeaderDelegate {
  _Header();

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    final themeModel = context.watch<ThemeModel>();

    return SizedBox(
      height: 120,
      child: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
                width: double.infinity,
                height: 50,
                color: themeModel.secondaryColor),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: themeModel.secondBackgroundColor,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: _ActionButton(
                      iconData: Icons.add_circle_outline,
                      title: "Deposit",
                      onPressed: () async {
                        final data = await DepositBottomSheet.show(context);

                        if (context.mounted && data != null) {
                          final purchasesNotifier = context.read<PurchasesNotifier>();
                          int txnId=await purchasesNotifier.purchase(
                            context,
                            amount: data.item2,
                            paymentMethodId: data.item1.id,
                          );

                          if(txnId>0){
                            Navigator.of(context,rootNavigator: true).pushNamed(TransactionReceipt.routeName,arguments: {'txnId':txnId});
                          }
                        }
                      },
                    ),
                  ),
                  Flexible(
                    child: _ActionButton(
                      iconData: Icons.document_scanner_outlined,
                      title: "Scan",
                      onPressed: () => Navigator.of(context,rootNavigator: true).pushNamed(QRScanScreen.routeName),
                    ),
                  ),
                  Flexible(
                    child: _ActionButton(
                      iconData: Icons.map,
                      title: "Explore",
                      onPressed: () => Navigator.of(context,rootNavigator: true).pushNamed(ExploreScreen.routeName),
                    ),
                  ),
                  Flexible(
                    child: _ActionButton(
                      iconData: Icons.shopping_bag_outlined,
                      title: "Shop",
                      onPressed: () => Navigator.of(context,rootNavigator: true).pushNamed(ServiceItemsScreen.routeName,arguments: {'shopName':"Saif",'serviceId':5}),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  double get maxExtent => 120;

  @override
  double get minExtent => 120;

  @override
  bool shouldRebuild(SliverPersistentHeaderDelegate oldDelegate) {
    return true;
  }
}

class _ActionButton extends StatelessWidget {
  final IconData iconData;
  final String title;
  final void Function() onPressed;
  const _ActionButton(
      {required this.iconData, required this.title, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();

    return Bounce(
      onPressed: onPressed,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: themeModel.backgroundColor,
            ),
            child: Icon(iconData, size: 25, color: themeModel.textColor),
          ),
          const SizedBox(height: 5),
          Text(title, style: themeModel.theme.textTheme.bodyMedium)
        ],
      ),
    );
  }
}

class _TranscationCard extends StatelessWidget {
  final Transaction transaction;

  const _TranscationCard({required this.transaction});

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();

    final configNotifier = context.watch<ConfigNotifier>();

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(60),
        color: themeModel.backgroundColor,
      ),
      child: Row(
        children: [
          Icon(transaction.amount >= 0 ? Icons.south_west : Icons.north_east,
              color: transaction.amount >= 0 ? Colors.green : Colors.red,
              size: 25),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                        child: Text(
                            "${transaction.amount} ${configNotifier.config!.symbol}",
                            style: themeModel.theme.textTheme.bodyLarge)),
                    const SizedBox(width: 20),
                    Text(
                      transaction.action.title,
                      style: themeModel.theme.textTheme.bodyLarge?.copyWith(
                        color:
                            transaction.amount >= 0 ? Colors.green : Colors.red,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        "\$${(transaction.amount * transaction.conversionRate).removeDecimalZeroFormat}",
                        style: themeModel.theme.textTheme.bodyMedium
                            ?.copyWith(color: themeModel.thirdTextColor),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Text(
                      DateFormat("MMM dd, yyyy")
                          .format(DateTime.parse(transaction.timestamp)),
                      style: themeModel.theme.textTheme.bodyMedium
                          ?.copyWith(color: themeModel.thirdTextColor),
                    ),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
