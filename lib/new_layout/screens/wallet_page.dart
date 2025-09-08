import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:showcaseview/showcaseview.dart';
import 'package:tourist/common/wallet_notifier.dart';
import 'package:tourist/data/product/product_model.dart';
import 'package:tourist/data/restaurant_service_model/restaurant_service_model.dart';
import 'package:tourist/extensions/num_extensions.dart';
import 'package:tourist/new_layout/screens/restaurant_service_page.dart';
import 'package:tourist/new_layout/screens/shop_product_details.dart';
import 'package:tourist/new_layout/screens/shops_page.dart';
import 'package:tourist/new_layout/screens/transaction_receipt.dart';
import 'package:tourist/new_layout/utils/constants.dart';
import 'package:tuple/tuple.dart';

import '../../common/auth.dart';
import '../../common/config_notifer.dart';
import '../../common/purchases_notifier.dart';
import '../../common/theme_model.dart';
import '../../common/transactions_notifier.dart';
import '../../data/config/config.dart';
import '../../screens/deposit/deposit_bottom_sheet.dart';
import '../../screens/explore/models/explore_provider.dart';
import '../../screens/explore/views/explore_screen.dart';
import '../../screens/explore/views/service_items_screen.dart';
import '../../screens/my_payment_methods/views/my_payment_methods.dart';
import '../../screens/my_profile/views/my_profile_screen.dart';
import '../../screens/scan/view/qr_scan_screen.dart';
import '../../utils/toast_utils.dart';
import '../../widgets/bounce.dart';
import '../../widgets/error_screen.dart';
import '../providers/basket_provider.dart';
import '../widgets/order_history_item.dart';
import 'orders_page.dart';

class WalletPage extends StatefulWidget {
  static const routeName = "wallet_page";

  const WalletPage();

  @override
  State<StatefulWidget> createState() => _WalletPageState();
}

class _WalletPageState extends State<WalletPage> {
  final _scrollController = ScrollController();
  final GlobalKey _one = GlobalKey();
  final GlobalKey _two = GlobalKey();
  final GlobalKey _three = GlobalKey();


  Future<void> _showShowcase() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool firstTime = prefs.getBool('first_time_wallet') ?? true;

    if (firstTime) {
      WidgetsBinding.instance.addPostFrameCallback(
            (_) => ShowCaseWidget.of(context).startShowCase([_one, _two,_three]),
      );
      await prefs.setBool('first_time_wallet', false);
    }
  }


  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<WalletNotifier>().getProducts("?categories=local_product");
      context.read<WalletNotifier>().getServices("?product_type=dish&side_origin=local-farm");
      context.read<BasketProvider>().getBasketHistory();
    });

    _showShowcase();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();
    final walletNotifier = context.watch<WalletNotifier>();

    return Scaffold(
      backgroundColor: themeModel.secondBackgroundColor,
      body: NotificationListener(
        onNotification: (ScrollNotification notification) {
          if (notification is ScrollEndNotification) {
            if (_scrollController.position.extentAfter < 100) {}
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
                      floating: false,
                      snap: false,
                      automaticallyImplyLeading: false,
                      surfaceTintColor: Colors.transparent,
                      backgroundColor: Colors.white,
                      centerTitle: true,
                      collapsedHeight: 240 + MediaQuery.of(context).padding.top,
                      expandedHeight: 240 + MediaQuery.of(context).padding.top,
                      flexibleSpace: FlexibleSpaceBar(
                        collapseMode: CollapseMode.parallax,
                        background: Stack(
                          fit: StackFit.expand,
                          children: [
                            Stack(
                              children: [
                                Image.asset(
                                  'assets/images/img_wallet.png', // Your image path
                                  fit: BoxFit.cover,
                                ),

                                Positioned.fill(
                                  child: Container(
                                    decoration:  BoxDecoration(
                                      image: DecorationImage(
                                        image: AssetImage("assets/images/pattern_white.png"),
                                        repeat: ImageRepeat.repeat,
                                        colorFilter: ColorFilter.mode(
                                          Colors.white.withOpacity(0.2), // adjust opacity here
                                          BlendMode.dstIn, // keeps original image with opacity
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            // Optional: Add a dark overlay for readability

                            Positioned.fill(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.end,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    height: 20,
                                  ),
                                  Text(
                                    "Total Balance . TSW",
                                    style: TextStyle(
                                        color: Constants.colorWalletPrimary),
                                  ),
                                  SizedBox(height: 10,),
                                  Text(
                                    "${formatter.format(balance)}",
                                    style: TextStyle(
                                        color: Constants.colorWalletPrimary,
                                        fontSize: 40,
                                        fontWeight: FontWeight.w700),
                                  ),
                                  SizedBox(height: 10,),
                                  Text(
                                    "${formatter.format(balance * config.conversionRate)} \$",
                                    style: TextStyle(
                                        color: Constants.colorWalletPrimary
                                            .withValues(alpha: 0.46),
                                        fontSize: 20,
                                        fontWeight: FontWeight.w500),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      Center(
                                        child: Align(
                                          alignment: Alignment.center,
                                          child: SvgPicture.asset(
                                            "assets/icons/img_btn_bg.svg",
                                          ),
                                        ),
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          SizedBox(
                                            width: 8,
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 4),
                                            child: Container(
                                              width: 48,
                                              height: 48,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: Constants.colorWhite,
                                              ),
                                              child: Center(
                                                child: SvgPicture.asset(
                                                    "assets/icons/ic_exchange.svg"),
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 8,),
                                          InkWell(
                                            onTap: () async {
                                              final data =
                                                  await DepositBottomSheet.show(
                                                      context);

                                              if (context.mounted &&
                                                  data != null) {
                                                final purchasesNotifier =
                                                    context.read<
                                                        PurchasesNotifier>();
                                                int txnId=await purchasesNotifier.purchase(
                                                  context,
                                                  amount: data.item2,
                                                  paymentMethodId:
                                                      data.item1.id,
                                                );

                                                if(txnId>0){
                                                  Navigator.of(context,rootNavigator: true).pushNamed(TransactionReceipt.routeName,arguments: {'txnId':txnId});
                                                }
                                              }
                                            },
                                            child: Padding(
                                              padding:
                                              EdgeInsets.symmetric(
                                                      horizontal: 4),
                                              child: Showcase.withWidget(
                                                key: _one,
                                                height: 120,
                                                width: 260,
                                                targetPadding: EdgeInsets.only(bottom: 4,top: 4,left: 4,right: 4),
                                                targetShapeBorder: const CircleBorder(
                                                ),
                                                container: Container(
                                                  decoration: BoxDecoration(
                                                      color: Constants.colorWhite,
                                                      borderRadius: BorderRadius.all(Radius.circular(10)),
                                                      border: Border.all(color: Constants.colorPrimary,width: 2)
                                                  ),
                                                  padding: EdgeInsets.symmetric(horizontal: 10,vertical: 8),
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: <Widget>[
                                                      const Text(
                                                        'Wallet',
                                                        style: TextStyle(
                                                          color: Colors.black,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: 16,
                                                        ),
                                                      ),
                                                      const SizedBox(height: 6),
                                                      const Text(
                                                        'Manage your funds, top up tokens, and make the most of our ecosystem',
                                                        style: TextStyle(
                                                            color: Colors.black87,
                                                            fontSize: 14,
                                                            fontWeight: FontWeight.w400
                                                        ),
                                                      ),
                                                      const SizedBox(height: 8),
                                                      Align(
                                                        alignment: Alignment.centerRight,
                                                        child: SizedBox(
                                                          height: 28,
                                                          child: ElevatedButton(
                                                            style: ElevatedButton.styleFrom(
                                                              backgroundColor: Colors.blue,
                                                              foregroundColor: Colors.white,
                                                            ),
                                                            onPressed: () {
                                                              ShowCaseWidget.of(context).next(); // move to next showcase
                                                            },
                                                            child: const Text('Next'),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),),
                                                child: Container(
                                                  width: 48,
                                                  height: 48,
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color: Constants.colorWhite,
                                                  ),
                                                  child: Center(
                                                    child: SvgPicture.asset(
                                                        "assets/icons/ic_add.svg"),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 8,),
                                          InkWell(
                                            onTap: () {
                                              Navigator.of(context,
                                                      rootNavigator: true)
                                                  .pushNamed(
                                                      OrdersPage.routeName);
                                            },
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 4),
                                              child: Showcase.withWidget(
                                                key: _two,
                                                height: 120,
                                                width: 260,
                                                targetPadding: EdgeInsets.only(bottom: 4,top: 4,left: 4,right: 4),
                                                targetShapeBorder: const CircleBorder(
                                                ),
                                                container: Container(
                                                  decoration: BoxDecoration(
                                                      color: Constants.colorWhite,
                                                      borderRadius: BorderRadius.all(Radius.circular(10)),
                                                      border: Border.all(color: Constants.colorPrimary,width: 2)
                                                  ),
                                                  padding: EdgeInsets.symmetric(horizontal: 10,vertical: 8),
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: <Widget>[
                                                      const Text(
                                                        'Wallet',
                                                        style: TextStyle(
                                                          color: Colors.black,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: 16,
                                                        ),
                                                      ),
                                                      const SizedBox(height: 6),
                                                      const Text(
                                                        'Manage your funds, top up tokens, and make the most of our ecosystem',
                                                        style: TextStyle(
                                                            color: Colors.black87,
                                                            fontSize: 14,
                                                            fontWeight: FontWeight.w400
                                                        ),
                                                      ),
                                                      const SizedBox(height: 8),
                                                      Align(
                                                        alignment: Alignment.centerRight,
                                                        child: SizedBox(
                                                          height: 28,
                                                          child: ElevatedButton(
                                                            style: ElevatedButton.styleFrom(
                                                              backgroundColor: Colors.blue,
                                                              foregroundColor: Colors.white,
                                                            ),
                                                            onPressed: () {
                                                              ShowCaseWidget.of(context).next(); // move to next showcase
                                                            },
                                                            child: const Text('Next'),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),),
                                                child: Container(
                                                  width: 48,
                                                  height: 48,
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color: Constants.colorWhite,
                                                  ),
                                                  child: Center(
                                                    child: SvgPicture.asset(
                                                        "assets/icons/ic_orders.svg"),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 8,),
                                          InkWell(
                                            onTapDown: (TapDownDetails details) {
                                              final RenderBox overlay = Overlay.of(context).context.findRenderObject() as RenderBox;

                                              showMenu(
                                                context: context,
                                                position: RelativeRect.fromRect(
                                                  details.globalPosition & const Size(30, 20),
                                                  Offset.zero & overlay.size, // screen size
                                                ),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius: BorderRadius.circular(16),
                                                ),
                                                items: [
                                                  const PopupMenuItem(
                                                    value: 'manage_cards',
                                                    child: Row(
                                                      children: [
                                                        Icon(Icons.credit_card_rounded,color: Constants.colorWalletPrimary,),
                                                        SizedBox(width: 10,),
                                                        Text('Manage Cards',style: TextStyle(color: Constants.colorWalletPrimary,fontSize: 16,fontWeight: FontWeight.w600),),
                                                      ],
                                                    ),
                                                  ),
                                                  const PopupMenuItem(
                                                    value: 'withdrawals',
                                                    child: Row(
                                                      children: [
                                                        Icon(Icons.currency_exchange_rounded,color: Constants.colorWalletPrimary,),
                                                        SizedBox(width: 10,),
                                                        Text('Withdrawals',style: TextStyle(color: Constants.colorWalletPrimary,fontSize: 16,fontWeight: FontWeight.w600),),
                                                      ],
                                                    )
                                                  ),
                                                ],
                                              ).then((value) {
                                                if (value != null) {
                                                  if (value == 'manage_cards') {
                                                    Navigator.of(context,rootNavigator: true).pushNamed(MyPaymentMethods.routeName);
                                                  } else if (value == 'withdrawals') {
                                                    ToastUtils.show(
                                                      color: Colors.green,"Coming Soon",
                                                    );
                                                  }
                                                }
                                              });
                                            },
                                            child: Padding(
                                              padding: const EdgeInsets.symmetric(
                                                  horizontal: 4),
                                              child: Showcase.withWidget(
                                                key: _three,
                                                height: 120,
                                                width: 260,
                                                targetPadding: EdgeInsets.only(bottom: 4,top: 4,left: 4,right: 4),
                                                targetShapeBorder: const CircleBorder(
                                                ),
                                                container: Container(
                                                  decoration: BoxDecoration(
                                                      color: Constants.colorWhite,
                                                      borderRadius: BorderRadius.all(Radius.circular(10)),
                                                      border: Border.all(color: Constants.colorPrimary,width: 2)
                                                  ),
                                                  padding: EdgeInsets.symmetric(horizontal: 10,vertical: 8),
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: <Widget>[
                                                      const Text(
                                                        'Wallet',
                                                        style: TextStyle(
                                                          color: Colors.black,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: 16,
                                                        ),
                                                      ),
                                                      const SizedBox(height: 6),
                                                      const Text(
                                                        'Manage your funds, top up tokens, and make the most of our ecosystem',
                                                        style: TextStyle(
                                                            color: Colors.black87,
                                                            fontSize: 14,
                                                            fontWeight: FontWeight.w400
                                                        ),
                                                      ),
                                                      const SizedBox(height: 8),
                                                      Align(
                                                        alignment: Alignment.centerRight,
                                                        child: SizedBox(
                                                          height: 28,
                                                          child: ElevatedButton(
                                                            style: ElevatedButton.styleFrom(
                                                              backgroundColor: Colors.blue,
                                                              foregroundColor: Colors.white,
                                                            ),
                                                            onPressed: () {
                                                              ShowCaseWidget.of(context).next(); // move to next showcase
                                                            },
                                                            child: const Text('Next'),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),),
                                                child: Container(
                                                  width: 48,
                                                  height: 48,
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color: Constants.colorWhite,
                                                  ),
                                                  child: Center(
                                                    child: SvgPicture.asset(
                                                        "assets/icons/ic_more.svg"),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: 8,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 10,
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  }),
              // SliverPersistentHeader(
              //   pinned: true,
              //   delegate: _Header(),
              // ),
              SliverList.list(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Constants.colorWalletBg,
                    ),
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Row(
                      children: [
                        Image.asset(
                          "assets/images/img_person.png",
                          width: MediaQuery.of(context).size.width * 0.4,
                        ),
                        SizedBox(
                          width: 20,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Try our trip\nplanner",
                              style: TextStyle(
                                  color: Constants.colorWalletPrimary,
                                  fontWeight: FontWeight.w700,
                                  height: 1.2,
                                  fontSize: 24),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Text(
                              "Get discounts on\nyour next flight",
                              style: TextStyle(
                                  color: Constants.colorWalletPrimary
                                      .withValues(alpha: 0.4),
                                  fontSize: 16,
                                  height: 1,
                                  fontWeight: FontWeight.w500),
                            ),
                            SizedBox(
                              height: 16,
                            ),
                            Row(
                              children: [
                                Text(
                                  "Try Now",
                                  style: TextStyle(
                                      color: Constants.colorBlack,
                                      fontSize: 14),
                                ),
                                SizedBox(
                                  width: 4,
                                ),
                                Icon(
                                  Icons.chevron_right,
                                  color: Constants.colorBlack,
                                  size: 16,
                                )
                              ],
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Services",
                              style: TextStyle(
                                  color: Constants.colorWalletPrimary,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600),
                            ),
                            InkWell(
                              onTap: () {
                                Navigator.of(context, rootNavigator: true)
                                    .pushNamed(ExploreScreen.routeName);
                              },
                              child: Row(
                                children: [
                                  Text(
                                    "Explore on map",
                                    style: TextStyle(
                                        color: Constants.colorWalletPrimary
                                            .withValues(alpha: 0.6),
                                        fontSize: 14),
                                  ),
                                  SizedBox(
                                    width: 4,
                                  ),
                                  Icon(
                                    Icons.chevron_right,
                                    color: Constants.colorWalletPrimary
                                        .withValues(alpha: 0.6),
                                    size: 16,
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        SizedBox(
                          height: 200,
                          child: GridView.count(
                            crossAxisCount: 3, // 3 columns
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                            childAspectRatio: 1.1,
                            physics: NeverScrollableScrollPhysics(),
                            padding: const EdgeInsets.all(8),
                            children: [
                              InkWell(
                                onTap: () {
                                  Navigator.of(context, rootNavigator: true)
                                      .pushNamed(ExploreScreen.routeName,arguments: {"source":"wallet-shop"});
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: Constants.colorGray3,
                                      shape: BoxShape.circle),
                                  child: Center(
                                      child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SvgPicture.asset(
                                          "assets/icons/ic_shops.svg",height: 20,width: 20,),
                                      SizedBox(
                                        height: 2,
                                      ),
                                      Text(
                                        "Shops",
                                        style: TextStyle(
                                            color: Constants.colorPrimary,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500),
                                      )
                                    ],
                                  )),
                                ),
                              ),
                              InkWell(
                                onTap: (){

                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: Constants.colorGray3,
                                      shape: BoxShape.circle),
                                  child: Center(
                                      child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SvgPicture.asset(
                                          "assets/icons/ic_hotels.svg",height: 20,width: 20,),
                                      SizedBox(
                                        height: 2,
                                      ),
                                      Text(
                                        "Hotels",
                                        style: TextStyle(
                                            color: Constants.colorPrimary,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500),
                                      )
                                    ],
                                  )),
                                ),
                              ),
                              InkWell(
                                onTap: (){
                                  Navigator.of(context, rootNavigator: true)
                                      .pushNamed(RestaurantServicePage.routeName);
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: Constants.colorGray3,
                                      shape: BoxShape.circle),
                                  child: Center(
                                      child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SvgPicture.asset(
                                          "assets/icons/ic_transport.svg",height: 20,width: 20,),
                                      SizedBox(
                                        height: 2,
                                      ),
                                      Text(
                                        "Transport",
                                        style: TextStyle(
                                            color: Constants.colorPrimary,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500),
                                      )
                                    ],
                                  )),
                                ),
                              ),
                              InkWell(
                                onTap: (){
                                  Navigator.of(context, rootNavigator: true)
                                      .pushNamed(ExploreScreen.routeName,arguments: {"source":"wallet-restaurant"});
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: Constants.colorGray3,
                                      shape: BoxShape.circle),
                                  child: Center(
                                      child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SvgPicture.asset(
                                          "assets/icons/ic_restaurants.svg",height: 20,width: 20,),
                                      SizedBox(
                                        height: 2,
                                      ),
                                      Text(
                                        "Restaurants",
                                        style: TextStyle(
                                            color: Constants.colorPrimary,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500),
                                      )
                                    ],
                                  )),
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                    color: Constants.colorGray3,
                                    shape: BoxShape.circle),
                                child: Center(
                                    child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(
                                        "assets/icons/ic_safari.svg",height: 20,width: 20,),
                                    SizedBox(
                                      height: 2,
                                    ),
                                    Text(
                                      "Safari",
                                      style: TextStyle(
                                          color: Constants.colorPrimary,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500),
                                    )
                                  ],
                                )),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                    color: Constants.colorGray3,
                                    shape: BoxShape.circle),
                                child: Center(
                                    child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(
                                        "assets/icons/ic_others.svg",height: 20,width: 20,),
                                    SizedBox(
                                      height: 2,
                                    ),
                                    Text(
                                      "Others",
                                      style: TextStyle(
                                          color: Constants.colorPrimary,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500),
                                    )
                                  ],
                                )),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      "Recent Orders",
                      style: TextStyle(
                        color: Constants.colorWalletPrimary,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: ListView.builder(
                        itemCount: min(2,context.watch<BasketProvider>().basketHistory.length),
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        padding: const EdgeInsets.only(top: 10),
                        itemBuilder: (context,index){
                          var basket = context.watch<BasketProvider>().basketHistory.elementAt(index);
                          return OrderHistoryItem(id: basket.id, image: basket.merchant.front_image, name: basket.merchant.first_name+" "+basket.merchant.last_name, totalItem: basket.items_count, totalPrice: formatter.format(basket.service_fees + basket.items
                              .map((item) => item.product!=null?((item.product!.pricing - calculateDiscount(item.product!.has_discount, item.product!.discount_type, item.product!.pricing, item.product!.discount_amount)) * item.quantity):(item.service!.base_price*item.quantity)) // get price for each
                              .fold<double>(0, (sum, price) => sum + price)),basketModel: basket,);
                        }),
                  ),

                  Container(
                    decoration: BoxDecoration(
                      color: Constants.colorWalletBg,
                    ),
                    width: double.infinity,
                    padding: EdgeInsets.only(
                        top: 16, bottom: 20, left: 20, right: 30),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset("assets/images/img_safari.png"),
                        SizedBox(
                          height: 20,
                        ),
                        Text(
                          "Botswana Africa’s Best\nKept Safari Secret",
                          style: TextStyle(
                              color: Constants.colorWalletPrimary,
                              fontWeight: FontWeight.w700,
                              height: 1.2,
                              fontSize: 24),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Text(
                          "Explore the safari magic now",
                          style: TextStyle(
                              color: Constants.colorWalletPrimary
                                  .withValues(alpha: 0.4),
                              fontSize: 16,
                              height: 1,
                              fontWeight: FontWeight.w500),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(
                          height: 30,
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "Read article",
                              style: TextStyle(
                                  color: Constants.colorBlack, fontSize: 14),
                            ),
                            SizedBox(
                              width: 4,
                            ),
                            Icon(
                              Icons.chevron_right,
                              color: Constants.colorBlack,
                              size: 16,
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),

                  walletNotifier.isLoading
                      ? SizedBox(
                      height: MediaQuery.of(context).size.height * 0.2,
                      child:Center(
                        child: SizedBox(
                            height: 100,
                            child: Lottie.asset("assets/images/progress.json")),
                      ))
                      : (walletNotifier.services.isNotEmpty)
                      ?
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Here for food?",
                          style: TextStyle(
                            color: Constants.colorWalletPrimary,
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          "Try the most famous traditional dishes",
                          style: TextStyle(
                            color: Constants.colorWalletPrimary
                                .withValues(alpha: 0.4),
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 10),
                        SizedBox(
                          height: 270,
                          child: ListView.builder(
                            itemCount: walletNotifier.services.length,
                            scrollDirection: Axis.horizontal,
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              RestaurantServiceModel service=walletNotifier.services.elementAt(index);

                              return Container(
                                decoration: BoxDecoration(
                                  color: Constants.colorWalletBg,
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)),
                                ),
                                margin: EdgeInsets.only(right: 10),
                                padding: EdgeInsets.all(8),
                                width: MediaQuery.of(context).size.width * 0.7,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ClipRRect(
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(10)),
                                      child: CachedNetworkImage(imageUrl: service.hero_image,
                                        width: double.infinity,
                                        height: 140,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    Text(
                                      service.public_name,
                                      style: TextStyle(
                                        color: Constants.colorWalletPrimary,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    SizedBox(
                                      height: 4,
                                    ),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            "${service.short_description}",
                                            style: TextStyle(
                                              color: Constants.colorWalletPrimary
                                                  .withValues(alpha: 0.4),
                                              fontWeight: FontWeight.w400,
                                              fontSize: 14,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        Text(
                                          " | ",
                                          style: TextStyle(
                                            color: Constants.colorPrimary,
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14,
                                          ),
                                        ),
                                        Icon(
                                          Icons.access_time_rounded,
                                          color: Constants.colorWalletPrimary
                                              .withValues(alpha: 0.4),
                                          size: 16,
                                        ),
                                        SizedBox(width: 2),
                                        Text(
                                          "${service.prep_time} min",
                                          style: TextStyle(
                                            color: Constants.colorWalletPrimary
                                                .withValues(alpha: 0.4),
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 12),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.star_rate_outlined,
                                              color:
                                                  Constants.colorWalletPrimary,
                                              size: 20,
                                            ),
                                            Text(
                                              "${service.rating}",
                                              style: TextStyle(
                                                color: Constants
                                                    .colorWalletPrimary,
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              "From ",
                                              style: TextStyle(
                                                color: Constants
                                                    .colorWalletPrimary
                                                    .withValues(alpha: 0.4),
                                                fontSize: 14,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                            Text(
                                              "${service.base_price} TSW",
                                              style: TextStyle(
                                                color: Constants.colorPrimary,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 16,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ):SizedBox(),
                  SizedBox(
                    height: 20,
                  ),

                  walletNotifier.isLoading
                      ? SizedBox(
                      height: MediaQuery.of(context).size.height * 0.2,
                      child:Center(
                        child: SizedBox(
                            height: 100,
                            child: Lottie.asset("assets/images/progress.json")),
                      ))
                      : (walletNotifier.products.isNotEmpty)
                      ?
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Explore Local Products",
                          style: TextStyle(
                              color: Constants.colorWalletPrimary,
                              fontSize: 20,
                              fontWeight: FontWeight.w600),
                        ),
                        SizedBox(
                          height: 2,
                        ),
                        Text(
                          "Find authentic Botswana products",
                          style: TextStyle(
                              color: Constants.colorWalletPrimary
                                  .withValues(alpha: 0.4),
                              fontWeight: FontWeight.w500,
                              fontSize: 16),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        GridView.builder(
                          itemCount: walletNotifier.products.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2, // 2 columns
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.58, // Adjust height vs width
                          ),
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          scrollDirection: Axis.vertical,
                          padding: EdgeInsets.all(8),
                          itemBuilder: (context, index) {
                            ProductModel product=walletNotifier.products.elementAt(index);

                            return Container(
                              decoration: BoxDecoration(
                                color: Constants.colorWalletBg,
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)),
                              ),
                              padding: EdgeInsets.all(8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ClipRRect(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                    child: product.images.isNotEmpty?CachedNetworkImage(imageUrl: product.images.first,
                                      width: double.infinity,
                                      height: 140,
                                      fit: BoxFit.cover,
                                    ):Image.asset("assets/images/sample_food.png",width: double.infinity,
                                      height: 140,
                                      fit: BoxFit.cover,),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    product.name,
                                    style: TextStyle(
                                      color: Constants.colorWalletPrimary,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    product.description,
                                    style: TextStyle(
                                      color: Constants.colorWalletPrimary
                                          .withValues(alpha: 0.4),
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  SizedBox(
                                    height: 4,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "${formatter.format(product.pricing)} TSW",
                                        style: TextStyle(
                                          color: Constants.colorPrimary,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16,
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.star_rate_outlined,
                                            color: Constants.colorWalletPrimary,
                                            size: 20,
                                          ),
                                          Text(
                                            "${product.rating}",
                                            style: TextStyle(
                                              color:
                                                  Constants.colorWalletPrimary,
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          )
                                        ],
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            );
                          },
                        )
                      ],
                    ),
                  ):SizedBox(),
                  SizedBox(
                    height: 40,
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
