import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/auth.dart';
import 'package:tourist/common/config_notifer.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/common/transactions_notifier.dart';
import 'package:tourist/common/ws_connection.dart';
import 'package:tourist/data/ws_response/ws_response.dart';
import 'package:tourist/common/payment_methods_notifer.dart';
import 'package:tourist/new_layout/screens/home/home_page.dart';
import 'package:tourist/new_layout/screens/main_container/main_container.dart';
import 'package:tourist/new_layout/screens/wallet_page.dart';
import 'package:tourist/new_layout/screens/welcome_page.dart';
import 'package:tourist/screens/authentication/views/login_screen.dart';
import 'package:tourist/services/auth_service.dart';
import 'package:tourist/services/basket_service.dart';
import 'package:tourist/services/config_service.dart';
import 'package:tourist/services/explore_service.dart';
import 'package:tourist/services/home_service.dart';
import 'package:tourist/services/orders_service.dart';
import 'package:tourist/services/payment_methods_service.dart';
import 'package:tourist/services/product_service.dart';
import 'package:tourist/services/restaurant_service.dart';
import 'package:tourist/services/transactions_service.dart';
import 'package:tourist/services/tx_service.dart';
import 'package:tourist/services/wallet_service.dart';
import 'package:transparent_image/transparent_image.dart';

class SplashScreen extends StatefulWidget {
  static const routeName = "/";
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    GetIt.I.registerSingleton(const FlutterSecureStorage());
    GetIt.I.registerSingleton(AuthService());
    GetIt.I.registerSingleton(HomeService());
    GetIt.I.registerSingleton(RestaurantService());
    GetIt.I.registerSingleton(PaymentMethodsService());
    GetIt.I.registerSingleton(TxService());
    GetIt.I.registerSingleton(ConfigService());
    GetIt.I.registerSingleton(TransactionsService());
    GetIt.I.registerSingleton(ProductService());
    GetIt.I.registerSingleton(OrdersService());
    GetIt.I.registerLazySingleton(() => ExploreService(),);
    GetIt.I.registerSingleton(BasketService());
    GetIt.I.registerSingleton(WalletService());
    final auth = context.read<Auth>();
    final transactionsNotifier = context.read<TransactionsNotifier>();
    final paymentMethodsNotifier = context.read<PaymentMethodsNotifier>();
    final configNotifier = context.read<ConfigNotifier>();

    GetIt.I.registerSingleton(WsConnection((EventType event) {
      if (event == EventType.paymentTransactionSuccess ||
          event == EventType.airdropTransactionSuccess) {
        auth.refresh();
        transactionsNotifier.load();
      } else if (event == EventType.paymentMethodAdded) {
        paymentMethodsNotifier.load();
      } else if (event == EventType.conversionRateUpdated) {
        configNotifier.load();
        configNotifier.getConversionRates();
      }
    }));

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      final auth = context.read<Auth>();

      await auth.init();

      if (!mounted) return;

      if (auth.isConnected) {
        final configNotifier = context.read<ConfigNotifier>();

        await configNotifier.load();
        await configNotifier.getConversionRates();

        if (!mounted) return;

        Navigator.of(context,rootNavigator: true).pushReplacementNamed(MainContainer.routeName);
      } else {
        Navigator.of(context,rootNavigator: true).pushReplacementNamed(WelcomePage.routeName);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();
    return Scaffold(
      backgroundColor: themeModel.secondBackgroundColor,
      body: Stack(
        children: [
          Center(
            child: FadeInImage(
                width: 150,
                height: 150,
                fit: BoxFit.contain,
                placeholder: MemoryImage(kTransparentImage),
                image: const AssetImage("assets/images/logo.png")),
          ),
        ],
      ),
    );
  }
}
