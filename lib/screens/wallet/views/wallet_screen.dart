import 'dart:math';
import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:showcaseview/showcaseview.dart';
import 'package:tourist/common/wallet_notifier.dart';
import 'package:tourist/models/product/product_model.dart';
import 'package:tourist/models/restaurant_service_model/restaurant_service_model.dart';
// import 'package:tourist/utils/num_extensions.dart';
import 'package:tourist/screens/wallet/views/transaction_receipt_screen.dart';
import 'package:tourist/utils/constants.dart';
import 'package:tuple/tuple.dart';
import 'package:tourist/screens/main_container/views/main_container.dart';

import '../../authentication/providers/auth_notifier.dart';
import '../../../../common/config_notifier.dart';
import '../../../../common/purchases_notifier.dart';
import '../../../../common/theme_model.dart';
import '../../../../common/transactions_notifier.dart';
import '../../../../models/config/config.dart';
import '../sheets/deposit_bottom_sheet.dart';
import '../../../../screens/explore/providers/explore_provider.dart';
import '../../shop/views/products_screen.dart';
import '../../../../screens/my_payment_methods/views/my_payment_methods.dart';
import '../../../../screens/my_profile/views/my_profile_screen.dart';
import '../../../../screens/scan/view/qr_scan_screen.dart';
import '../../../../utils/toast_utils.dart';
import '../../../../widgets/bounce.dart';
import '../../../../widgets/error_screen.dart';
import '../../../../common/basket_notifier.dart';
import '../../basket_history/widgets/order_history_item.dart';
import '../../basket_history/views/orders_screen.dart';
import '../../explore/views/explore_screen.dart';
import '../../shop/views/product_details_screen.dart';
import '../../restaurant/views/restaurant_service_screen.dart';

class WalletScreen extends StatefulWidget {
  static const routeName = "wallet_page";

  const WalletScreen();

  @override
  State<StatefulWidget> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  final _scrollController = ScrollController();
  final GlobalKey _one = GlobalKey();
  final GlobalKey _two = GlobalKey();
  final GlobalKey _three = GlobalKey();

  Future<void> _showShowcase() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool firstTime = prefs.getBool('first_time_wallet') ?? true;

    if (firstTime) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => ShowCaseWidget.of(context).startShowCase([_one, _two, _three]),
      );
      await prefs.setBool('first_time_wallet', false);
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<WalletNotifier>().getProducts("?categories=local_product");
      context
          .read<WalletNotifier>()
          .getServices("?product_type=dish&side_origin=local-farm");
      context.read<BasketNotifier>().getBasketHistory();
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
                      backgroundColor: Colors.white,
                      centerTitle: true,

                      // Let Flutter compute collapsed height; only set expandedHeight
                      expandedHeight: 240 + MediaQuery.of(context).padding.top,

                      // Leave `title` null; we’ll render collapsed content inside flexibleSpace
                      title: null,

                      flexibleSpace: Builder(
                        builder: (context) {
                          // This settings object is the MOST reliable way to know collapse state.
                          final settings =
                              context.dependOnInheritedWidgetOfExactType<
                                  FlexibleSpaceBarSettings>();
                          final double min = settings?.minExtent ??
                              kToolbarHeight +
                                  MediaQuery.of(context).padding.top;
                          final double max = settings?.maxExtent ??
                              (240 + MediaQuery.of(context).padding.top);
                          final double cur = settings?.currentExtent ?? max;

                          // Collapse factor: 1.0 when fully expanded, 0.0 when fully collapsed
                          final double t =
                              ((cur - min) / (max - min)).clamp(0.0, 1.0);
                          final canTap = t > 0.35;
                          return Stack(
                            fit: StackFit.expand,
                            children: [
                              // ===== Background image + subtle pattern (full width) =====
                              Stack(
                                children: [
                                  Image.asset('assets/images/img_wallet.png',
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                      height: double.infinity),
                                  Positioned.fill(
                                    child: DecoratedBox(
                                      decoration: BoxDecoration(
                                        image: DecorationImage(
                                          image: const AssetImage(
                                              "assets/images/pattern_white.png"),
                                          repeat: ImageRepeat.repeat,
                                          colorFilter: ColorFilter.mode(
                                              Colors.white.withOpacity(0.2),
                                              BlendMode.dstIn),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              // ===== Expanded content: big balance + buttons =====
                              // Fades out as we collapse (using t)
                              Positioned.fill(
                                child: ClipRect(
                                  // never paint outside flexible space
                                  child: IgnorePointer(
                                    ignoring: t <
                                        0.35, // disable taps when mostly collapsed
                                    child: Opacity(
                                      opacity: Curves.easeOut.transform(
                                          t), // fade out while collapsing
                                      child: Align(
                                        alignment: Alignment.bottomCenter,
                                        child: Transform.scale(
                                          // shrink a bit as we collapse to avoid bottom overflow
                                          scale: 0.88 +
                                              (0.12 *
                                                  t), // 1.0 when expanded, ~0.88 when collapsed
                                          alignment: Alignment.bottomCenter,
                                          child: Padding(
                                            // keep it lifted above the toolbar area while collapsing
                                            padding: EdgeInsets.only(
                                              bottom: lerpDouble(
                                                  kToolbarHeight - 4, 8, t)!,
                                            ),
                                            child: Column(
                                              mainAxisSize: MainAxisSize
                                                  .min, // <- important to avoid taking full height
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                const SizedBox(height: 12),
                                                Text(
                                                  "Total Balance . TSW",
                                                  style: const TextStyle(
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.w500)
                                                      .copyWith(
                                                    color: Constants
                                                        .colorWalletPrimary,
                                                  ),
                                                ),
                                                const SizedBox(height: 8),
                                                Text(
                                                  formatter.format(balance),
                                                  style: const TextStyle(
                                                          fontSize: 40,
                                                          fontWeight:
                                                              FontWeight.w700)
                                                      .copyWith(
                                                    color: Constants
                                                        .colorWalletPrimary,
                                                  ),
                                                ),
                                                const SizedBox(height: 8),
                                                Text(
                                                  "${formatter.format(balance * config.conversionRate)} \$",
                                                  style: const TextStyle(
                                                          fontSize: 20,
                                                          fontWeight:
                                                              FontWeight.w500)
                                                      .copyWith(
                                                    color: Constants
                                                        .colorWalletPrimary
                                                        .withOpacity(0.46),
                                                  ),
                                                ),
                                                const SizedBox(height: 10),

                                                // --- Buttons row (unchanged) ---
                                                Stack(
                                                  alignment: Alignment.center,
                                                  children: [
                                                    Align(
                                                      alignment:
                                                          Alignment.center,
                                                      child: SvgPicture.asset(
                                                          "assets/icons/img_btn_bg.svg",
                                                          width: 260,
                                                          height: 74),
                                                    ),
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        const SizedBox(
                                                            width: 8),

                                                        // Exchange
                                                        GestureDetector(
                                                          onTap: () {
                                                            if (!canTap) return;
                                                            ToastUtils.show(
                                                              color:
                                                                  Colors.green,
                                                              "Feature is not implemented yet",
                                                            );
                                                          },
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        4),
                                                            child: Container(
                                                              width: 42,
                                                              height: 42,
                                                              decoration:
                                                                  const BoxDecoration(
                                                                shape: BoxShape
                                                                    .circle,
                                                                color: Constants
                                                                    .colorWhite,
                                                              ),
                                                              child: Center(
                                                                child: SvgPicture
                                                                    .asset(
                                                                        "assets/icons/ic_exchange.svg"),
                                                              ),
                                                            ),
                                                          ),
                                                        ),

                                                        // Add (Showcase preserved)
                                                        InkWell(
                                                          onTap: () async {
                                                            if (!canTap) return;
                                                            final data =
                                                                await DepositBottomSheet
                                                                    .show(
                                                                        context);
                                                            if (context
                                                                    .mounted &&
                                                                data != null) {
                                                              final purchasesNotifier =
                                                                  context.read<
                                                                      PurchasesNotifier>();
                                                              int txnId =
                                                                  await purchasesNotifier
                                                                      .purchase(
                                                                context,
                                                                amount:
                                                                    data.item2,
                                                                paymentMethodId:
                                                                    data.item1
                                                                        .id,
                                                              );
                                                              if (txnId > 0) {
                                                                Navigator.of(
                                                                        context,
                                                                        rootNavigator:
                                                                            true)
                                                                    .pushNamed(
                                                                  TransactionReceiptScreen
                                                                      .routeName,
                                                                  arguments: {
                                                                    'txnId':
                                                                        txnId
                                                                  },
                                                                );
                                                              }
                                                            }
                                                          },
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        4),
                                                            child: Showcase
                                                                .withWidget(
                                                              key: _one,
                                                              height: 120,
                                                              width: 260,
                                                              targetPadding:
                                                                  const EdgeInsets
                                                                      .only(
                                                                      bottom: 4,
                                                                      top: 4,
                                                                      left: 4,
                                                                      right: 4),
                                                              targetShapeBorder:
                                                                  const CircleBorder(),
                                                              container:
                                                                  Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: Constants
                                                                      .colorWhite,
                                                                  borderRadius:
                                                                      const BorderRadius
                                                                          .all(
                                                                          Radius.circular(
                                                                              10)),
                                                                  border: Border.all(
                                                                      color: Constants
                                                                          .colorPrimary,
                                                                      width: 2),
                                                                ),
                                                                padding: const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        10,
                                                                    vertical:
                                                                        8),
                                                                child: Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: <Widget>[
                                                                    const Text(
                                                                      'Wallet',
                                                                      style:
                                                                          TextStyle(
                                                                        color: Colors
                                                                            .black,
                                                                        fontWeight:
                                                                            FontWeight.bold,
                                                                        fontSize:
                                                                            16,
                                                                      ),
                                                                    ),
                                                                    const SizedBox(
                                                                        height:
                                                                            6),
                                                                    const Text(
                                                                      'Manage your funds, top up tokens, and make the most of our ecosystem',
                                                                      style:
                                                                          TextStyle(
                                                                        color: Colors
                                                                            .black87,
                                                                        fontSize:
                                                                            14,
                                                                        fontWeight:
                                                                            FontWeight.w400,
                                                                      ),
                                                                    ),
                                                                    const SizedBox(
                                                                        height:
                                                                            8),
                                                                    Align(
                                                                      alignment:
                                                                          Alignment
                                                                              .centerRight,
                                                                      child:
                                                                          SizedBox(
                                                                        height:
                                                                            28,
                                                                        child:
                                                                            ElevatedButton(
                                                                          style:
                                                                              ElevatedButton.styleFrom(
                                                                            backgroundColor:
                                                                                Colors.blue,
                                                                            foregroundColor:
                                                                                Colors.white,
                                                                          ),
                                                                          onPressed:
                                                                              () {
                                                                            ShowCaseWidget.of(context).next();
                                                                          },
                                                                          child:
                                                                              const Text('Next'),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              child: Container(
                                                                width: 42,
                                                                height: 42,
                                                                decoration:
                                                                    const BoxDecoration(
                                                                  shape: BoxShape
                                                                      .circle,
                                                                  color: Constants
                                                                      .colorWhite,
                                                                ),
                                                                child: Center(
                                                                  child: SvgPicture
                                                                      .asset(
                                                                          "assets/icons/ic_add.svg"),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),

                                                        // Orders (Showcase preserved)
                                                        InkWell(
                                                          onTap: () {
                                                            if (!canTap) return;
                                                            Navigator.of(
                                                                    context,
                                                                    rootNavigator:
                                                                        true)
                                                                .pushNamed(
                                                                    OrdersScreen
                                                                        .routeName);
                                                          },
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        4),
                                                            child: Showcase
                                                                .withWidget(
                                                              key: _two,
                                                              height: 120,
                                                              width: 260,
                                                              targetPadding:
                                                                  const EdgeInsets
                                                                      .only(
                                                                      bottom: 4,
                                                                      top: 4,
                                                                      left: 4,
                                                                      right: 4),
                                                              targetShapeBorder:
                                                                  const CircleBorder(),
                                                              container:
                                                                  Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: Constants
                                                                      .colorWhite,
                                                                  borderRadius:
                                                                      const BorderRadius
                                                                          .all(
                                                                          Radius.circular(
                                                                              10)),
                                                                  border: Border.all(
                                                                      color: Constants
                                                                          .colorPrimary,
                                                                      width: 2),
                                                                ),
                                                                padding: const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        10,
                                                                    vertical:
                                                                        8),
                                                                child: Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: <Widget>[
                                                                    const Text(
                                                                      'Wallet',
                                                                      style:
                                                                          TextStyle(
                                                                        color: Colors
                                                                            .black,
                                                                        fontWeight:
                                                                            FontWeight.bold,
                                                                        fontSize:
                                                                            16,
                                                                      ),
                                                                    ),
                                                                    const SizedBox(
                                                                        height:
                                                                            6),
                                                                    const Text(
                                                                      'Manage your funds, top up tokens, and make the most of our ecosystem',
                                                                      style:
                                                                          TextStyle(
                                                                        color: Colors
                                                                            .black87,
                                                                        fontSize:
                                                                            14,
                                                                        fontWeight:
                                                                            FontWeight.w400,
                                                                      ),
                                                                    ),
                                                                    const SizedBox(
                                                                        height:
                                                                            8),
                                                                    Align(
                                                                      alignment:
                                                                          Alignment
                                                                              .centerRight,
                                                                      child:
                                                                          SizedBox(
                                                                        height:
                                                                            28,
                                                                        child:
                                                                            ElevatedButton(
                                                                          style:
                                                                              ElevatedButton.styleFrom(
                                                                            backgroundColor:
                                                                                Colors.blue,
                                                                            foregroundColor:
                                                                                Colors.white,
                                                                          ),
                                                                          onPressed:
                                                                              () {
                                                                            ShowCaseWidget.of(context).next();
                                                                          },
                                                                          child:
                                                                              const Text('Next'),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              child: Container(
                                                                width: 42,
                                                                height: 42,
                                                                decoration:
                                                                    const BoxDecoration(
                                                                  shape: BoxShape
                                                                      .circle,
                                                                  color: Constants
                                                                      .colorWhite,
                                                                ),
                                                                child: Center(
                                                                  child: SvgPicture
                                                                      .asset(
                                                                          "assets/icons/ic_orders.svg"),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),

                                                        // More (popup menu + Showcase preserved)
                                                        InkWell(
                                                          onTapDown:
                                                              (TapDownDetails
                                                                  details) {
                                                            if (!canTap) return;
                                                            final RenderBox
                                                                overlay =
                                                                Overlay.of(context)
                                                                        .context
                                                                        .findRenderObject()
                                                                    as RenderBox;
                                                            showMenu(
                                                              context: context,
                                                              position:
                                                                  RelativeRect
                                                                      .fromRect(
                                                                details.globalPosition &
                                                                    const Size(
                                                                        30, 20),
                                                                Offset.zero &
                                                                    overlay
                                                                        .size,
                                                              ),
                                                              shape:
                                                                  RoundedRectangleBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            16),
                                                              ),
                                                              items: const [
                                                                PopupMenuItem(
                                                                  value:
                                                                      'manage_cards',
                                                                  child: Row(
                                                                    children: [
                                                                      Icon(
                                                                          Icons
                                                                              .credit_card_rounded,
                                                                          color:
                                                                              Constants.colorWalletPrimary),
                                                                      SizedBox(
                                                                          width:
                                                                              10),
                                                                      Text(
                                                                        'Manage Cards',
                                                                        style:
                                                                            TextStyle(
                                                                          color:
                                                                              Constants.colorWalletPrimary,
                                                                          fontSize:
                                                                              16,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                                PopupMenuItem(
                                                                  value:
                                                                      'withdrawals',
                                                                  child: Row(
                                                                    children: [
                                                                      Icon(
                                                                          Icons
                                                                              .currency_exchange_rounded,
                                                                          color:
                                                                              Constants.colorWalletPrimary),
                                                                      SizedBox(
                                                                          width:
                                                                              10),
                                                                      Text(
                                                                        'Withdrawals',
                                                                        style:
                                                                            TextStyle(
                                                                          color:
                                                                              Constants.colorWalletPrimary,
                                                                          fontSize:
                                                                              16,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ],
                                                            ).then((value) {
                                                              if (value ==
                                                                  'manage_cards') {
                                                                Navigator.of(
                                                                        context,
                                                                        rootNavigator:
                                                                            true)
                                                                    .pushNamed(
                                                                        MyPaymentMethods
                                                                            .routeName);
                                                              } else if (value ==
                                                                  'withdrawals') {
                                                                ToastUtils.show(
                                                                  color: Colors
                                                                      .green,
                                                                  "Feature is not implemented yet",
                                                                );
                                                              }
                                                            });
                                                          },
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        4),
                                                            child: Showcase
                                                                .withWidget(
                                                              key: _three,
                                                              height: 120,
                                                              width: 260,
                                                              targetPadding:
                                                                  const EdgeInsets
                                                                      .only(
                                                                      bottom: 4,
                                                                      top: 4,
                                                                      left: 4,
                                                                      right: 4),
                                                              targetShapeBorder:
                                                                  const CircleBorder(),
                                                              container:
                                                                  Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: Constants
                                                                      .colorWhite,
                                                                  borderRadius:
                                                                      const BorderRadius
                                                                          .all(
                                                                          Radius.circular(
                                                                              10)),
                                                                  border: Border.all(
                                                                      color: Constants
                                                                          .colorPrimary,
                                                                      width: 2),
                                                                ),
                                                                padding: const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        10,
                                                                    vertical:
                                                                        8),
                                                                child: Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: <Widget>[
                                                                    const Text(
                                                                      'Wallet',
                                                                      style:
                                                                          TextStyle(
                                                                        color: Colors
                                                                            .black,
                                                                        fontWeight:
                                                                            FontWeight.bold,
                                                                        fontSize:
                                                                            16,
                                                                      ),
                                                                    ),
                                                                    const SizedBox(
                                                                        height:
                                                                            6),
                                                                    const Text(
                                                                      'Manage your funds, top up tokens, and make the most of our ecosystem',
                                                                      style:
                                                                          TextStyle(
                                                                        color: Colors
                                                                            .black87,
                                                                        fontSize:
                                                                            14,
                                                                        fontWeight:
                                                                            FontWeight.w400,
                                                                      ),
                                                                    ),
                                                                    const SizedBox(
                                                                        height:
                                                                            8),
                                                                    Align(
                                                                      alignment:
                                                                          Alignment
                                                                              .centerRight,
                                                                      child:
                                                                          SizedBox(
                                                                        height:
                                                                            28,
                                                                        child:
                                                                            ElevatedButton(
                                                                          style:
                                                                              ElevatedButton.styleFrom(
                                                                            backgroundColor:
                                                                                Colors.blue,
                                                                            foregroundColor:
                                                                                Colors.white,
                                                                          ),
                                                                          onPressed:
                                                                              () {
                                                                            ShowCaseWidget.of(context).next();
                                                                          },
                                                                          child:
                                                                              const Text('Next'),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              child: Container(
                                                                width: 42,
                                                                height: 42,
                                                                decoration:
                                                                    const BoxDecoration(
                                                                  shape: BoxShape
                                                                      .circle,
                                                                  color: Constants
                                                                      .colorWhite,
                                                                ),
                                                                child: Center(
                                                                  child: SvgPicture
                                                                      .asset(
                                                                          "assets/icons/ic_more.svg"),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),

                                                        const SizedBox(
                                                            width: 8),
                                                      ],
                                                    ),
                                                  ],
                                                ),

                                                const SizedBox(height: 8),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              // ===== Collapsed compact balance overlay (toolbar area only) =====
                              // Visible ONLY when collapsed (t ~ 0). Full-width; no side SafeArea insets.
                              Positioned(
                                top: 0,
                                left: 0,
                                right: 0,
                                child: Padding(
                                  padding: EdgeInsets.only(
                                      top: MediaQuery.of(context).padding.top),
                                  child: SizedBox(
                                    height: kToolbarHeight,
                                    child: ClipRect(
                                      child: IgnorePointer(
                                        ignoring: t >
                                            0.01, // allow taps only when collapsed
                                        child: AnimatedOpacity(
                                          opacity: 1.0 -
                                              t, // 1 when collapsed, 0 when expanded
                                          duration:
                                              const Duration(milliseconds: 120),
                                          child: Container(
                                            alignment: Alignment.center,
                                            width: double.infinity,
                                            height: kToolbarHeight,
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 12),
                                            child: FittedBox(
                                              fit: BoxFit.scaleDown,
                                              child: RichText(
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text: "Total Balance · ",
                                                      style: TextStyle(
                                                        color: Constants
                                                            .colorWalletPrimary
                                                            .withOpacity(0.75),
                                                        fontSize: 13,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text:
                                                          "${formatter.format(balance)} TSW",
                                                      style: TextStyle(
                                                        color: Constants
                                                            .colorWalletPrimary,
                                                        fontSize: 18,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text:
                                                          "   •   ${formatter.format(balance * config.conversionRate)} \$",
                                                      style: TextStyle(
                                                        color: Constants
                                                            .colorWalletPrimary
                                                            .withOpacity(0.55),
                                                        fontSize: 13,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    );

                    return SliverAppBar(
                      elevation: 0,
                      pinned: true,
                      floating: false,
                      snap: false,
                      automaticallyImplyLeading: false,
                      backgroundColor: Colors.white,
                      centerTitle: true,
                      expandedHeight: 240 + MediaQuery.of(context).padding.top,
                      flexibleSpace: LayoutBuilder(
                        builder: (context, constraints) {
                          final double top = MediaQuery.of(context).padding.top;
                          final double minH = kToolbarHeight + top;
                          final double maxH =
                              240 + top; // matches expandedHeight
                          final double h = constraints.biggest.height;
                          final double t = ((h - minH) / (maxH - minH))
                              .clamp(0.0, 1.0); // 1 expanded → 0 collapsed

                          return Stack(
                            fit: StackFit.expand,
                            children: [
                              // ===== Background image + pattern =====
                              Stack(
                                children: [
                                  Image.asset('assets/images/img_wallet.png',
                                      fit: BoxFit.cover),
                                  Positioned.fill(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        image: DecorationImage(
                                          image: const AssetImage(
                                              "assets/images/pattern_white.png"),
                                          repeat: ImageRepeat.repeat,
                                          colorFilter: ColorFilter.mode(
                                            Colors.white.withOpacity(0.2),
                                            BlendMode.dstIn,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              // ===== Expanded (big) content =====
                              Positioned.fill(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    const SizedBox(height: 20),
                                    Text(
                                      "Total Balance . TSW",
                                      style: TextStyle(
                                          color: Constants.colorWalletPrimary),
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      formatter.format(balance),
                                      style: TextStyle(
                                        color: Constants.colorWalletPrimary,
                                        fontSize: 40,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      "${formatter.format(balance * config.conversionRate)} \$",
                                      style: TextStyle(
                                        color: Constants.colorWalletPrimary
                                            .withOpacity(0.46),
                                        fontSize: 20,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    const SizedBox(height: 10),

                                    // --- Buttons row (unchanged) ---
                                    Stack(
                                      alignment: Alignment.center,
                                      children: [
                                        Align(
                                          alignment: Alignment.center,
                                          child: SvgPicture.asset(
                                            "assets/icons/img_btn_bg.svg",
                                            width: 260,
                                            height: 74,
                                          ),
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            const SizedBox(width: 8),

                                            // Exchange
                                            GestureDetector(
                                              onTap: () {
                                                ToastUtils.show(
                                                    color: Colors.green,
                                                    "Feature is not implemented yet");
                                              },
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 4),
                                                child: Container(
                                                  width: 42,
                                                  height: 42,
                                                  decoration:
                                                      const BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color: Constants.colorWhite,
                                                  ),
                                                  child: Center(
                                                    child: SvgPicture.asset(
                                                        "assets/icons/ic_exchange.svg"),
                                                  ),
                                                ),
                                              ),
                                            ),

                                            // Add
                                            InkWell(
                                              onTap: () async {
                                                final data =
                                                    await DepositBottomSheet
                                                        .show(context);
                                                if (context.mounted &&
                                                    data != null) {
                                                  final purchasesNotifier =
                                                      context.read<
                                                          PurchasesNotifier>();
                                                  final int txnId =
                                                      await purchasesNotifier
                                                          .purchase(
                                                    context,
                                                    amount: data.item2,
                                                    paymentMethodId:
                                                        data.item1.id,
                                                  );
                                                  if (txnId > 0) {
                                                    Navigator.of(context,
                                                            rootNavigator: true)
                                                        .pushNamed(
                                                      TransactionReceiptScreen
                                                          .routeName,
                                                      arguments: {
                                                        'txnId': txnId
                                                      },
                                                    );
                                                  }
                                                }
                                              },
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 4),
                                                child: Container(
                                                  width: 42,
                                                  height: 42,
                                                  decoration:
                                                      const BoxDecoration(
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

                                            // Orders
                                            InkWell(
                                              onTap: () {
                                                Navigator.of(context,
                                                        rootNavigator: true)
                                                    .pushNamed(
                                                        OrdersScreen.routeName);
                                              },
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 4),
                                                child: Container(
                                                  width: 42,
                                                  height: 42,
                                                  decoration:
                                                      const BoxDecoration(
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

                                            // More
                                            InkWell(
                                              onTapDown:
                                                  (TapDownDetails details) {
                                                final RenderBox overlay =
                                                    Overlay.of(context)
                                                            .context
                                                            .findRenderObject()
                                                        as RenderBox;
                                                showMenu(
                                                  context: context,
                                                  position:
                                                      RelativeRect.fromRect(
                                                    details.globalPosition &
                                                        const Size(30, 20),
                                                    Offset.zero & overlay.size,
                                                  ),
                                                  shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              16)),
                                                  items: const [
                                                    PopupMenuItem(
                                                      value: 'manage_cards',
                                                      child: Row(
                                                        children: [
                                                          Icon(
                                                              Icons
                                                                  .credit_card_rounded,
                                                              color: Constants
                                                                  .colorWalletPrimary),
                                                          SizedBox(width: 10),
                                                          Text(
                                                            'Manage Cards',
                                                            style: TextStyle(
                                                              color: Constants
                                                                  .colorWalletPrimary,
                                                              fontSize: 16,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    PopupMenuItem(
                                                      value: 'withdrawals',
                                                      child: Row(
                                                        children: [
                                                          Icon(
                                                              Icons
                                                                  .currency_exchange_rounded,
                                                              color: Constants
                                                                  .colorWalletPrimary),
                                                          SizedBox(width: 10),
                                                          Text(
                                                            'Withdrawals',
                                                            style: TextStyle(
                                                              color: Constants
                                                                  .colorWalletPrimary,
                                                              fontSize: 16,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                );
                                              },
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 4),
                                                child: Container(
                                                  width: 42,
                                                  height: 42,
                                                  decoration:
                                                      const BoxDecoration(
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

                                            const SizedBox(width: 8),
                                          ],
                                        ),
                                      ],
                                    ),

                                    const SizedBox(height: 10),
                                  ],
                                ),
                              ),

                              // ===== Collapsed compact balance OVERLAY (only visible when collapsed) =====
                              Positioned(
                                top: 0,
                                left: 0,
                                right: 0,
                                child: SafeArea(
                                  // full width: no side insets
                                  left: false,
                                  right: false,
                                  bottom: false,
                                  child: SizedBox(
                                    height: kToolbarHeight,
                                    child: ClipRect(
                                      // never paint outside the toolbar
                                      child: AnimatedOpacity(
                                        opacity: 1 -
                                            t, // 1 when collapsed, 0 when expanded
                                        duration:
                                            const Duration(milliseconds: 150),
                                        child: MediaQuery(
                                          // avoid OS text scaling pushing it out
                                          data: MediaQuery.of(context)
                                              .copyWith(textScaleFactor: 1.0),
                                          child: Container(
                                            width: double.infinity,
                                            height: kToolbarHeight,
                                            alignment: Alignment.center,
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 12),
                                            child: FittedBox(
                                              fit: BoxFit.scaleDown,
                                              child: RichText(
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text: "Total Balance · ",
                                                      style: TextStyle(
                                                        color: Constants
                                                            .colorWalletPrimary
                                                            .withOpacity(0.75),
                                                        fontSize: 13,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text:
                                                          "${formatter.format(balance)} TSW",
                                                      style: TextStyle(
                                                        color: Constants
                                                            .colorWalletPrimary,
                                                        fontSize: 18,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text:
                                                          "   •   ${formatter.format(balance * config.conversionRate)} \$",
                                                      style: TextStyle(
                                                        color: Constants
                                                            .colorWalletPrimary
                                                            .withOpacity(0.55),
                                                        fontSize: 13,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    );

                    return SliverAppBar(
                      elevation: 0,
                      pinned: true,
                      floating: false,
                      snap: false,
                      automaticallyImplyLeading: false,
                      surfaceTintColor: Colors.transparent,
                      backgroundColor: Colors.white,
                      centerTitle: true,

                      // Expanded vs collapsed heights
                      expandedHeight: 240 + MediaQuery.of(context).padding.top,
                      collapsedHeight:
                          kToolbarHeight + MediaQuery.of(context).padding.top,

                      // Compact title only when collapsed
                      title: LayoutBuilder(
                        builder: (context, constraints) {
                          final top = MediaQuery.of(context).padding.top;
                          final minH = kToolbarHeight + top;
                          final maxH = 240 + top;
                          final h = constraints.biggest.height;
                          final t = ((h - minH) / (maxH - minH))
                              .clamp(0.0, 1.0); // 1 expanded → 0 collapsed
                          return Opacity(
                            opacity: 1 - t,
                            child: const Text(
                              "Wallet",
                              style: TextStyle(
                                color: Constants.colorWalletPrimary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          );
                        },
                      ),

                      flexibleSpace: LayoutBuilder(
                        builder: (context, constraints) {
                          final top = MediaQuery.of(context).padding.top;
                          final minH = kToolbarHeight + top;
                          final maxH = 240 + top;
                          final h = constraints.biggest.height;
                          final t = ((h - minH) / (maxH - minH))
                              .clamp(0.0, 1.0); // 1 expanded, 0 collapsed

                          // Smoothen animation
                          final fade = Curves.easeOut.transform(t);
                          final slide = Tween<double>(begin: 20, end: 0)
                              .transform(fade); // y-offset
                          final canTap =
                              t > 0.35; // disable taps when mostly collapsed

                          return FlexibleSpaceBar(
                            collapseMode: CollapseMode.parallax,
                            background: Stack(
                              fit: StackFit.expand,
                              children: [
                                // Background image + subtle pattern overlay
                                Stack(
                                  children: [
                                    Image.asset(
                                      'assets/images/img_wallet.png',
                                      fit: BoxFit.cover,
                                    ),
                                    Positioned.fill(
                                      child: Container(
                                        decoration: BoxDecoration(
                                          image: DecorationImage(
                                            image: const AssetImage(
                                                "assets/images/pattern_white.png"),
                                            repeat: ImageRepeat.repeat,
                                            colorFilter: ColorFilter.mode(
                                              Colors.white.withOpacity(0.2),
                                              BlendMode.dstIn,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                // Foreground content that fades/slides out
                                Positioned.fill(
                                  child: IgnorePointer(
                                    ignoring:
                                        !canTap, // hide taps when collapsed
                                    child: Opacity(
                                      opacity: fade,
                                      child: Transform.translate(
                                        offset: Offset(0, slide),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            const SizedBox(height: 20),
                                            const Text(
                                              "Total Balance . TSW",
                                              style: TextStyle(
                                                  color: Constants
                                                      .colorWalletPrimary),
                                            ),
                                            const SizedBox(height: 10),
                                            Text(
                                              formatter.format(balance),
                                              style: const TextStyle(
                                                color: Constants
                                                    .colorWalletPrimary,
                                                fontSize: 40,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                            const SizedBox(height: 10),
                                            Text(
                                              "${formatter.format(balance * config.conversionRate)} \$",
                                              style: TextStyle(
                                                // keep consistent with your existing style API
                                                color: Constants
                                                    .colorWalletPrimary
                                                    .withValues(alpha: 0.46),
                                                fontSize: 20,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            const SizedBox(height: 10),

                                            // ===== Buttons row (your original three buttons preserved) =====
                                            Stack(
                                              alignment: Alignment.center,
                                              children: [
                                                Center(
                                                  child: Align(
                                                    alignment: Alignment.center,
                                                    child: SvgPicture.asset(
                                                      "assets/icons/img_btn_bg.svg",
                                                      width: 260,
                                                      height: 74,
                                                    ),
                                                  ),
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    const SizedBox(width: 8),

                                                    // Exchange
                                                    GestureDetector(
                                                      onTap: () {
                                                        if (!canTap) return;
                                                        ToastUtils.show(
                                                          color: Colors.green,
                                                          "Feature is not implemented yet",
                                                        );
                                                      },
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 4),
                                                        child: Container(
                                                          width: 42,
                                                          height: 42,
                                                          decoration:
                                                              const BoxDecoration(
                                                            shape:
                                                                BoxShape.circle,
                                                            color: Constants
                                                                .colorWhite,
                                                          ),
                                                          child: Center(
                                                            child: SvgPicture.asset(
                                                                "assets/icons/ic_exchange.svg"),
                                                          ),
                                                        ),
                                                      ),
                                                    ),

                                                    // Add (Showcase preserved)
                                                    InkWell(
                                                      onTap: () async {
                                                        if (!canTap) return;
                                                        final data =
                                                            await DepositBottomSheet
                                                                .show(context);
                                                        if (context.mounted &&
                                                            data != null) {
                                                          final purchasesNotifier =
                                                              context.read<
                                                                  PurchasesNotifier>();
                                                          int txnId =
                                                              await purchasesNotifier
                                                                  .purchase(
                                                            context,
                                                            amount: data.item2,
                                                            paymentMethodId:
                                                                data.item1.id,
                                                          );
                                                          if (txnId > 0) {
                                                            Navigator.of(
                                                                    context,
                                                                    rootNavigator:
                                                                        true)
                                                                .pushNamed(
                                                              TransactionReceiptScreen
                                                                  .routeName,
                                                              arguments: {
                                                                'txnId': txnId
                                                              },
                                                            );
                                                          }
                                                        }
                                                      },
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 4),
                                                        child:
                                                            Showcase.withWidget(
                                                          key: _one,
                                                          height: 120,
                                                          width: 260,
                                                          targetPadding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  bottom: 4,
                                                                  top: 4,
                                                                  left: 4,
                                                                  right: 4),
                                                          targetShapeBorder:
                                                              const CircleBorder(),
                                                          container: Container(
                                                            decoration:
                                                                BoxDecoration(
                                                              color: Constants
                                                                  .colorWhite,
                                                              borderRadius:
                                                                  const BorderRadius
                                                                      .all(
                                                                      Radius.circular(
                                                                          10)),
                                                              border: Border.all(
                                                                  color: Constants
                                                                      .colorPrimary,
                                                                  width: 2),
                                                            ),
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        10,
                                                                    vertical:
                                                                        8),
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: <Widget>[
                                                                const Text(
                                                                  'Wallet',
                                                                  style:
                                                                      TextStyle(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                    fontSize:
                                                                        16,
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                    height: 6),
                                                                const Text(
                                                                  'Manage your funds, top up tokens, and make the most of our ecosystem',
                                                                  style:
                                                                      TextStyle(
                                                                    color: Colors
                                                                        .black87,
                                                                    fontSize:
                                                                        14,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                    height: 8),
                                                                Align(
                                                                  alignment:
                                                                      Alignment
                                                                          .centerRight,
                                                                  child:
                                                                      SizedBox(
                                                                    height: 28,
                                                                    child:
                                                                        ElevatedButton(
                                                                      style: ElevatedButton
                                                                          .styleFrom(
                                                                        backgroundColor:
                                                                            Colors.blue,
                                                                        foregroundColor:
                                                                            Colors.white,
                                                                      ),
                                                                      onPressed:
                                                                          () {
                                                                        ShowCaseWidget.of(context)
                                                                            .next();
                                                                      },
                                                                      child: const Text(
                                                                          'Next'),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          child: Container(
                                                            width: 42,
                                                            height: 42,
                                                            decoration:
                                                                const BoxDecoration(
                                                              shape: BoxShape
                                                                  .circle,
                                                              color: Constants
                                                                  .colorWhite,
                                                            ),
                                                            child: Center(
                                                              child: SvgPicture
                                                                  .asset(
                                                                      "assets/icons/ic_add.svg"),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),

                                                    // Orders (Showcase preserved)
                                                    InkWell(
                                                      onTap: () {
                                                        if (!canTap) return;
                                                        Navigator.of(context,
                                                                rootNavigator:
                                                                    true)
                                                            .pushNamed(
                                                                OrdersScreen
                                                                    .routeName);
                                                      },
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 4),
                                                        child:
                                                            Showcase.withWidget(
                                                          key: _two,
                                                          height: 120,
                                                          width: 260,
                                                          targetPadding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  bottom: 4,
                                                                  top: 4,
                                                                  left: 4,
                                                                  right: 4),
                                                          targetShapeBorder:
                                                              const CircleBorder(),
                                                          container: Container(
                                                            decoration:
                                                                BoxDecoration(
                                                              color: Constants
                                                                  .colorWhite,
                                                              borderRadius:
                                                                  const BorderRadius
                                                                      .all(
                                                                      Radius.circular(
                                                                          10)),
                                                              border: Border.all(
                                                                  color: Constants
                                                                      .colorPrimary,
                                                                  width: 2),
                                                            ),
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        10,
                                                                    vertical:
                                                                        8),
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: <Widget>[
                                                                const Text(
                                                                  'Wallet',
                                                                  style:
                                                                      TextStyle(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                    fontSize:
                                                                        16,
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                    height: 6),
                                                                const Text(
                                                                  'Manage your funds, top up tokens, and make the most of our ecosystem',
                                                                  style:
                                                                      TextStyle(
                                                                    color: Colors
                                                                        .black87,
                                                                    fontSize:
                                                                        14,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                    height: 8),
                                                                Align(
                                                                  alignment:
                                                                      Alignment
                                                                          .centerRight,
                                                                  child:
                                                                      SizedBox(
                                                                    height: 28,
                                                                    child:
                                                                        ElevatedButton(
                                                                      style: ElevatedButton
                                                                          .styleFrom(
                                                                        backgroundColor:
                                                                            Colors.blue,
                                                                        foregroundColor:
                                                                            Colors.white,
                                                                      ),
                                                                      onPressed:
                                                                          () {
                                                                        ShowCaseWidget.of(context)
                                                                            .next();
                                                                      },
                                                                      child: const Text(
                                                                          'Next'),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          child: Container(
                                                            width: 42,
                                                            height: 42,
                                                            decoration:
                                                                const BoxDecoration(
                                                              shape: BoxShape
                                                                  .circle,
                                                              color: Constants
                                                                  .colorWhite,
                                                            ),
                                                            child: Center(
                                                              child: SvgPicture
                                                                  .asset(
                                                                      "assets/icons/ic_orders.svg"),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),

                                                    // More (popup menu + Showcase preserved)
                                                    InkWell(
                                                      onTapDown: (TapDownDetails
                                                          details) {
                                                        if (!canTap) return;
                                                        final RenderBox
                                                            overlay =
                                                            Overlay.of(context)
                                                                    .context
                                                                    .findRenderObject()
                                                                as RenderBox;
                                                        showMenu(
                                                          context: context,
                                                          position: RelativeRect
                                                              .fromRect(
                                                            details.globalPosition &
                                                                const Size(
                                                                    30, 20),
                                                            Offset.zero &
                                                                overlay.size,
                                                          ),
                                                          shape:
                                                              RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        16),
                                                          ),
                                                          items: const [
                                                            PopupMenuItem(
                                                              value:
                                                                  'manage_cards',
                                                              child: Row(
                                                                children: [
                                                                  Icon(
                                                                      Icons
                                                                          .credit_card_rounded,
                                                                      color: Constants
                                                                          .colorWalletPrimary),
                                                                  SizedBox(
                                                                      width:
                                                                          10),
                                                                  Text(
                                                                    'Manage Cards',
                                                                    style:
                                                                        TextStyle(
                                                                      color: Constants
                                                                          .colorWalletPrimary,
                                                                      fontSize:
                                                                          16,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            PopupMenuItem(
                                                              value:
                                                                  'withdrawals',
                                                              child: Row(
                                                                children: [
                                                                  Icon(
                                                                      Icons
                                                                          .currency_exchange_rounded,
                                                                      color: Constants
                                                                          .colorWalletPrimary),
                                                                  SizedBox(
                                                                      width:
                                                                          10),
                                                                  Text(
                                                                    'Withdrawals',
                                                                    style:
                                                                        TextStyle(
                                                                      color: Constants
                                                                          .colorWalletPrimary,
                                                                      fontSize:
                                                                          16,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ],
                                                        ).then((value) {
                                                          if (value ==
                                                              'manage_cards') {
                                                            Navigator.of(
                                                                    context,
                                                                    rootNavigator:
                                                                        true)
                                                                .pushNamed(
                                                                    MyPaymentMethods
                                                                        .routeName);
                                                          } else if (value ==
                                                              'withdrawals') {
                                                            ToastUtils.show(
                                                              color:
                                                                  Colors.green,
                                                              "Feature is not implemented yet",
                                                            );
                                                          }
                                                        });
                                                      },
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 4),
                                                        child:
                                                            Showcase.withWidget(
                                                          key: _three,
                                                          height: 120,
                                                          width: 260,
                                                          targetPadding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  bottom: 4,
                                                                  top: 4,
                                                                  left: 4,
                                                                  right: 4),
                                                          targetShapeBorder:
                                                              const CircleBorder(),
                                                          container: Container(
                                                            decoration:
                                                                BoxDecoration(
                                                              color: Constants
                                                                  .colorWhite,
                                                              borderRadius:
                                                                  const BorderRadius
                                                                      .all(
                                                                      Radius.circular(
                                                                          10)),
                                                              border: Border.all(
                                                                  color: Constants
                                                                      .colorPrimary,
                                                                  width: 2),
                                                            ),
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        10,
                                                                    vertical:
                                                                        8),
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: <Widget>[
                                                                const Text(
                                                                  'Wallet',
                                                                  style:
                                                                      TextStyle(
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                    fontSize:
                                                                        16,
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                    height: 6),
                                                                const Text(
                                                                  'Manage your funds, top up tokens, and make the most of our ecosystem',
                                                                  style:
                                                                      TextStyle(
                                                                    color: Colors
                                                                        .black87,
                                                                    fontSize:
                                                                        14,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                    height: 8),
                                                                Align(
                                                                  alignment:
                                                                      Alignment
                                                                          .centerRight,
                                                                  child:
                                                                      SizedBox(
                                                                    height: 28,
                                                                    child:
                                                                        ElevatedButton(
                                                                      style: ElevatedButton
                                                                          .styleFrom(
                                                                        backgroundColor:
                                                                            Colors.blue,
                                                                        foregroundColor:
                                                                            Colors.white,
                                                                      ),
                                                                      onPressed:
                                                                          () {
                                                                        ShowCaseWidget.of(context)
                                                                            .next();
                                                                      },
                                                                      child: const Text(
                                                                          'Next'),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          child: Container(
                                                            width: 42,
                                                            height: 42,
                                                            decoration:
                                                                const BoxDecoration(
                                                              shape: BoxShape
                                                                  .circle,
                                                              color: Constants
                                                                  .colorWhite,
                                                            ),
                                                            child: Center(
                                                              child: SvgPicture
                                                                  .asset(
                                                                      "assets/icons/ic_more.svg"),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),

                                                    const SizedBox(width: 8),
                                                  ],
                                                ),
                                              ],
                                            ),

                                            const SizedBox(height: 10),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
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
                    decoration: const BoxDecoration(
                      color: Constants.colorWalletBg,
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Row(
                      children: [
                        Image.asset(
                          "assets/images/img_person.png",
                          width: MediaQuery.of(context).size.width * 0.4,
                        ),
                        const SizedBox(
                          width: 20,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              "Try our trip\nplanner",
                              style: TextStyle(
                                  color: Constants.colorWalletPrimary,
                                  fontWeight: FontWeight.w700,
                                  height: 1.2,
                                  fontSize: 24),
                            ),
                            const SizedBox(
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
                            const SizedBox(
                              height: 16,
                            ),
                            GestureDetector(
                              onTap: () {
                                ToastUtils.show(
                                  color: Colors.green,
                                  "Feature is not implemented yet",
                                );
                              },
                              child: const Row(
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
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Services",
                              style: TextStyle(
                                  color: Constants.colorWalletPrimary,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600),
                            ),
                            // InkWell(
                            //   onTap: () {
                            //     // Navigate using the root navigator so the top-level route table is used
                            //     Navigator.of(context, rootNavigator: true)
                            //         .pushNamedAndRemoveUntil(
                            //       MainContainer.routeName,
                            //       (route) => false,
                            //       arguments: {'initialTab': 1},
                            //     );
                            //   },
                            //   child: Row(
                            //     children: [
                            //       Text(
                            //         "Explore on map",
                            //         style: TextStyle(
                            //             color: Constants.colorWalletPrimary
                            //                 .withValues(alpha: 0.6),
                            //             fontSize: 14),
                            //       ),
                            //       const SizedBox(
                            //         width: 4,
                            //       ),
                            //       Icon(
                            //         Icons.chevron_right,
                            //         color: Constants.colorWalletPrimary
                            //             .withValues(alpha: 0.6),
                            //         size: 16,
                            //       )
                            //     ],
                            //   ),
                            // )
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        SizedBox(
                          height: 222,
                          child: GridView.count(
                            crossAxisCount: 3,
                            crossAxisSpacing: 36,
                            mainAxisSpacing: 12,
                            childAspectRatio: 1.1,
                            physics: const NeverScrollableScrollPhysics(),
                            padding: const EdgeInsets.all(8),
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Navigator.of(context, rootNavigator: true)
                                      .pushNamed(ExploreScreen.routeName,
                                          arguments: {"source": "wallet-shop"});
                                },
                                child: Container(
                                  decoration: const BoxDecoration(
                                      color: Constants.colorGray3,
                                      shape: BoxShape.circle),
                                  child: Center(
                                      child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SvgPicture.asset(
                                        "assets/icons/ic_shops.svg",
                                        height: 16,
                                        width: 16,
                                      ),
                                      const SizedBox(
                                        height: 2,
                                      ),
                                      const Text(
                                        "Shops",
                                        style: TextStyle(
                                            color: Constants.colorPrimary,
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500),
                                      )
                                    ],
                                  )),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  ToastUtils.show(
                                    color: Colors.green,
                                    "Feature is not implemented yet",
                                  );
                                },
                                child: Container(
                                  decoration: const BoxDecoration(
                                      color: Constants.colorGray3,
                                      shape: BoxShape.circle),
                                  child: Center(
                                      child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SvgPicture.asset(
                                        "assets/icons/ic_hotels.svg",
                                        height: 16,
                                        width: 16,
                                      ),
                                      const SizedBox(
                                        height: 2,
                                      ),
                                      const Text(
                                        "Hotels",
                                        style: TextStyle(
                                            color: Constants.colorPrimary,
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500),
                                      )
                                    ],
                                  )),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  ToastUtils.show(
                                    color: Colors.green,
                                    "Feature is not implemented yet",
                                  );
                                },
                                child: Container(
                                  decoration: const BoxDecoration(
                                      color: Constants.colorGray3,
                                      shape: BoxShape.circle),
                                  child: Center(
                                      child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SvgPicture.asset(
                                        "assets/icons/ic_transport.svg",
                                        height: 16,
                                        width: 16,
                                      ),
                                      const SizedBox(
                                        height: 2,
                                      ),
                                      const Text(
                                        "Transport",
                                        style: TextStyle(
                                            color: Constants.colorPrimary,
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500),
                                      )
                                    ],
                                  )),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.of(context, rootNavigator: true)
                                      .pushNamed(ExploreScreen.routeName,
                                          arguments: {
                                        "source": "wallet-restaurant"
                                      });
                                },
                                child: Container(
                                  decoration: const BoxDecoration(
                                      color: Constants.colorGray3,
                                      shape: BoxShape.circle),
                                  child: Center(
                                      child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SvgPicture.asset(
                                        "assets/icons/ic_restaurants.svg",
                                        height: 16,
                                        width: 16,
                                      ),
                                      const SizedBox(
                                        height: 2,
                                      ),
                                      const Text(
                                        "Restaurants",
                                        style: TextStyle(
                                            color: Constants.colorPrimary,
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500),
                                      )
                                    ],
                                  )),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  ToastUtils.show(
                                    color: Colors.green,
                                    "Feature is not implemented yet",
                                  );
                                },
                                child: Container(
                                  decoration: const BoxDecoration(
                                      color: Constants.colorGray3,
                                      shape: BoxShape.circle),
                                  child: Center(
                                      child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SvgPicture.asset(
                                        "assets/icons/ic_safari.svg",
                                        height: 16,
                                        width: 16,
                                      ),
                                      const SizedBox(
                                        height: 2,
                                      ),
                                      const Text(
                                        "Safari",
                                        style: TextStyle(
                                            color: Constants.colorPrimary,
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500),
                                      )
                                    ],
                                  )),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  ToastUtils.show(
                                    color: Colors.green,
                                    "Feature is not implemented yet",
                                  );
                                },
                                child: Container(
                                  decoration: const BoxDecoration(
                                      color: Constants.colorGray3,
                                      shape: BoxShape.circle),
                                  child: Center(
                                      child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SvgPicture.asset(
                                        "assets/icons/ic_others.svg",
                                        height: 16,
                                        width: 16,
                                      ),
                                      const SizedBox(
                                        height: 2,
                                      ),
                                      const Text(
                                        "Others",
                                        style: TextStyle(
                                            color: Constants.colorPrimary,
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500),
                                      )
                                    ],
                                  )),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (context
                      .watch<BasketNotifier>()
                      .basketHistory
                      .isNotEmpty) ...[
                    const Padding(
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
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: ListView.builder(
                          itemCount: min(
                              2,
                              context
                                  .watch<BasketNotifier>()
                                  .basketHistory
                                  .length),
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          padding: const EdgeInsets.only(top: 10),
                          itemBuilder: (context, index) {
                            var basket = context
                                .watch<BasketNotifier>()
                                .basketHistory
                                .elementAt(index);
                            return OrderHistoryItem(
                              id: basket.id,
                              image: basket.merchant.front_image,
                              name: basket.merchant.first_name +
                                  " " +
                                  basket.merchant.last_name,
                              totalItem: basket.items_count,
                              totalPrice: formatter.format(basket.service_fees +
                                  basket.items
                                      .map((item) => item.product != null
                                          ? ((item.product!.pricing -
                                                  calculateDiscount(
                                                      item.product!
                                                          .has_discount,
                                                      item.product!
                                                          .discount_type,
                                                      item.product!.pricing,
                                                      item.product!
                                                          .discount_amount)) *
                                              item.quantity)
                                          : (item.service!.base_price *
                                              item
                                                  .quantity)) // get price for each
                                      .fold<double>(
                                          0, (sum, price) => sum + price)),
                              basketModel: basket,
                            );
                          }),
                    ),
                  ],
                  Container(
                    decoration: const BoxDecoration(
                      color: Constants.colorWalletBg,
                    ),
                    width: double.infinity,
                    padding: const EdgeInsets.only(
                        top: 16, bottom: 20, left: 20, right: 30),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset("assets/images/img_safari.png"),
                        const SizedBox(
                          height: 20,
                        ),
                        const Text(
                          "Botswana Africa’s Best\nKept Safari Secret",
                          style: TextStyle(
                              color: Constants.colorWalletPrimary,
                              fontWeight: FontWeight.w700,
                              height: 1.2,
                              fontSize: 24),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(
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
                        const SizedBox(
                          height: 30,
                        ),
                        GestureDetector(
                          onTap: () {
                            ToastUtils.show(
                              color: Colors.green,
                              "Feature is not implemented yet",
                            );
                          },
                          child: const Row(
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
                          ),
                        )
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  walletNotifier.isLoading
                      ? SizedBox(
                          height: MediaQuery.of(context).size.height * 0.2,
                          child: Center(
                            child: SizedBox(
                                height: 100,
                                child: Lottie.asset(
                                    "assets/images/progress.json")),
                          ))
                      : (walletNotifier.services.isNotEmpty)
                          ? Container(
                              padding: EdgeInsets.symmetric(horizontal: 16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Here for food?",
                                    style: TextStyle(
                                      color: Constants.colorWalletPrimary,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    "Try the most famous traditional dishes",
                                    style: TextStyle(
                                      color: Constants.colorWalletPrimary
                                          .withValues(alpha: 0.4),
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  SizedBox(
                                    height: 270,
                                    child: ListView.builder(
                                      itemCount: walletNotifier.services.length,
                                      scrollDirection: Axis.horizontal,
                                      shrinkWrap: true,
                                      itemBuilder: (context, index) {
                                        RestaurantServiceModel service =
                                            walletNotifier.services
                                                .elementAt(index);

                                        return GestureDetector(
                                          onTap: () {
                                            Navigator.of(context,
                                                    rootNavigator: true)
                                                .pushNamed(
                                              RestaurantServiceScreen.routeName,
                                              arguments: {
                                                'merchantId':
                                                    service.merchant_id,
                                                'merchantName':
                                                    service.public_name
                                              },
                                            );
                                          },
                                          child: Container(
                                            decoration: const BoxDecoration(
                                              color: Constants.colorWalletBg,
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(10)),
                                            ),
                                            margin: const EdgeInsets.only(
                                                right: 10),
                                            padding: const EdgeInsets.all(8),
                                            width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.7,
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                ClipRRect(
                                                  borderRadius:
                                                      const BorderRadius.all(
                                                          Radius.circular(10)),
                                                  child: CachedNetworkImage(
                                                    imageUrl:
                                                        service.hero_image,
                                                    width: double.infinity,
                                                    height: 140,
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                                Text(
                                                  service.public_name,
                                                  style: const TextStyle(
                                                    color: Constants
                                                        .colorWalletPrimary,
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                                const SizedBox(
                                                  height: 4,
                                                ),
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        service
                                                            .short_description,
                                                        style: TextStyle(
                                                          color: Constants
                                                              .colorWalletPrimary
                                                              .withValues(
                                                                  alpha: 0.4),
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontSize: 14,
                                                        ),
                                                        maxLines: 1,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                    ),
                                                    const Text(
                                                      " | ",
                                                      style: TextStyle(
                                                        color: Constants
                                                            .colorPrimary,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        fontSize: 14,
                                                      ),
                                                    ),
                                                    Icon(
                                                      Icons.access_time_rounded,
                                                      color: Constants
                                                          .colorWalletPrimary
                                                          .withValues(
                                                              alpha: 0.4),
                                                      size: 16,
                                                    ),
                                                    const SizedBox(width: 2),
                                                    Text(
                                                      "${service.prep_time} min",
                                                      style: TextStyle(
                                                        color: Constants
                                                            .colorWalletPrimary
                                                            .withValues(
                                                                alpha: 0.4),
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        fontSize: 14,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(height: 12),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Row(
                                                      children: [
                                                        const Icon(
                                                          Icons
                                                              .star_rate_outlined,
                                                          color: Constants
                                                              .colorWalletPrimary,
                                                          size: 20,
                                                        ),
                                                        Text(
                                                          "${service.rating}",
                                                          style:
                                                              const TextStyle(
                                                            color: Constants
                                                                .colorWalletPrimary,
                                                            fontSize: 16,
                                                            fontWeight:
                                                                FontWeight.w600,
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
                                                                .withValues(
                                                                    alpha: 0.4),
                                                            fontSize: 14,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                          ),
                                                        ),
                                                        Text(
                                                          "${service.base_price} TSW",
                                                          style:
                                                              const TextStyle(
                                                            color: Constants
                                                                .colorPrimary,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontSize: 16,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : const SizedBox(),
                  const SizedBox(
                    height: 20,
                  ),
                  walletNotifier.isLoading
                      ? SizedBox(
                          height: MediaQuery.of(context).size.height * 0.2,
                          child: Center(
                            child: SizedBox(
                                height: 100,
                                child: Lottie.asset(
                                    "assets/images/progress.json")),
                          ))
                      : (walletNotifier.products.isNotEmpty)
                          ? Container(
                              padding: EdgeInsets.symmetric(horizontal: 16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Explore Local Products",
                                    style: TextStyle(
                                        color: Constants.colorWalletPrimary,
                                        fontSize: 20,
                                        fontWeight: FontWeight.w600),
                                  ),
                                  const SizedBox(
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
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  GridView.builder(
                                    itemCount: walletNotifier.products.length,
                                    gridDelegate:
                                        const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2, // 2 columns
                                      crossAxisSpacing: 12,
                                      mainAxisSpacing: 12,
                                      childAspectRatio:
                                          0.58, // Adjust height vs width
                                    ),
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    scrollDirection: Axis.vertical,
                                    padding: const EdgeInsets.all(8),
                                    itemBuilder: (context, index) {
                                      ProductModel product = walletNotifier
                                          .products
                                          .elementAt(index);

                                      return GestureDetector(
                                        onTap: () {
                                          Navigator.of(context,
                                                  rootNavigator: true)
                                              .pushNamed(
                                                  ProductDetailsScreen
                                                      .routeName,
                                                  arguments: {
                                                'product': product,
                                              });
                                        },
                                        child: Container(
                                          decoration: const BoxDecoration(
                                            color: Constants.colorWalletBg,
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(10)),
                                          ),
                                          padding: const EdgeInsets.all(8),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              ClipRRect(
                                                borderRadius:
                                                    const BorderRadius.all(
                                                        Radius.circular(10)),
                                                child: product.images.isNotEmpty
                                                    ? CachedNetworkImage(
                                                        imageUrl: product
                                                            .images.first,
                                                        width: double.infinity,
                                                        height: 140,
                                                        fit: BoxFit.cover,
                                                      )
                                                    : Image.asset(
                                                        "assets/images/sample_food.png",
                                                        width: double.infinity,
                                                        height: 140,
                                                        fit: BoxFit.cover,
                                                      ),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                product.name,
                                                style: const TextStyle(
                                                  color: Constants
                                                      .colorWalletPrimary,
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              const SizedBox(height: 2),
                                              Text(
                                                product.description,
                                                style: TextStyle(
                                                  color: Constants
                                                      .colorWalletPrimary
                                                      .withValues(alpha: 0.4),
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 14,
                                                ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              const SizedBox(
                                                height: 4,
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    "${formatter.format(product.pricing)} TSW",
                                                    style: const TextStyle(
                                                      color: Constants
                                                          .colorPrimary,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 16,
                                                    ),
                                                  ),
                                                  Row(
                                                    children: [
                                                      const Icon(
                                                        Icons
                                                            .star_rate_outlined,
                                                        color: Constants
                                                            .colorWalletPrimary,
                                                        size: 20,
                                                      ),
                                                      Text(
                                                        "${product.rating}",
                                                        style: const TextStyle(
                                                          color: Constants
                                                              .colorWalletPrimary,
                                                          fontSize: 16,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  )
                                ],
                              ),
                            )
                          : const SizedBox(),
                  const SizedBox(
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

class _CircleIcon extends StatelessWidget {
  final String asset;
  const _CircleIcon({required this.asset});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Constants.colorWhite,
      ),
      child: Center(child: SvgPicture.asset(asset)),
    );
  }
}
