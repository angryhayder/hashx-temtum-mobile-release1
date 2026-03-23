import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:logging/logging.dart';
import 'package:provider/provider.dart';
import 'package:showcaseview/showcaseview.dart';
import 'package:tourist/common/navigation_notifier.dart';
import 'package:tourist/screens/authentication/providers/auth_notifier.dart';
import 'package:tourist/common/config_notifier.dart';
import 'package:tourist/common/home_notifier.dart';
import 'package:tourist/common/purchases_notifier.dart';
import 'package:tourist/common/restaurant_notifier.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/common/transactions_notifier.dart';
import 'package:tourist/common/wallet_notifier.dart';
import 'package:tourist/models/explore/shop/product_model.dart';
import 'package:tourist/common/basket_notifier.dart';
import 'package:tourist/common/merchant_products_notifier.dart';
import 'package:tourist/screens/basket/views/basket_detail_screen.dart';
import 'package:tourist/screens/basket/views/basket_screen.dart';
import 'package:tourist/screens/checkout/views/checkout_screen.dart';
import 'package:tourist/screens/checkout/views/order_status_screen.dart';
import 'package:tourist/screens/basket_history/views/order_detail_screen.dart';
import 'package:tourist/screens/basket_history/views/orders_screen.dart';
import 'package:tourist/screens/explore/views/explore_screen.dart';
import 'package:tourist/screens/favourites/views/favourites_screen.dart';
import 'package:tourist/screens/home/widgets/category_product_screen.dart';
import 'package:tourist/screens/home/views/home_screen.dart';
import 'package:tourist/screens/main_container/views/main_container.dart';
import 'package:tourist/screens/my_profile/providers/history_provider.dart';
import 'package:tourist/screens/my_profile/views/legal_wallet_terms_screen.dart';
import 'package:tourist/screens/restaurant/views/restaurant_detail_screen.dart';
import 'package:tourist/screens/restaurant/views/make_reservation_screen.dart';
import 'package:tourist/screens/restaurant/views/restaurant_service_configure_screen.dart';
import 'package:tourist/screens/restaurant/views/restaurant_service_screen.dart';
import 'package:tourist/screens/authentication/views/forgot_password_screen.dart';
import 'package:tourist/screens/authentication/views/login_screen.dart';
import 'package:tourist/screens/authentication/views/register_screen.dart';
import 'package:tourist/screens/authentication/views/reset_password_email_sent_screen.dart';
import 'package:tourist/screens/explore/providers/explore_provider.dart';
import 'package:tourist/screens/shop/providers/products_provider.dart';
import 'package:tourist/screens/shop/views/product_details_screen.dart';
import 'package:tourist/screens/shop/views/products_screen.dart';
import 'package:tourist/screens/kyc/views/document_scan_screen.dart';
import 'package:tourist/screens/kyc/views/kyc_screen.dart';
import 'package:tourist/screens/kyc/views/kyc_success_screen.dart';
import 'package:tourist/common/payment_methods_notifier.dart';
import 'package:tourist/screens/my_payment_methods/views/my_payment_methods.dart';
import 'package:tourist/screens/my_profile/views/my_profile_screen.dart';
import 'package:tourist/screens/my_profile/views/personal_information_screen.dart';
import 'package:tourist/screens/my_profile/views/profile_page.dart';
import 'package:tourist/screens/my_profile/views/reservation_history_screen.dart';
import 'package:tourist/screens/scan/providers/scan_provider.dart';
import 'package:tourist/screens/scan/view/qr_scan_screen.dart';
import 'package:tourist/screens/splash_screen/views/splash_screen.dart';
import 'package:tourist/screens/wallet/views/transaction_receipt_screen.dart';
import 'package:tourist/screens/wallet/views/wallet_screen.dart';
import 'package:tourist/screens/splash_screen/views/welcome_screen.dart';
import 'package:tuple/tuple.dart';

import 'common/product_detail_notifier.dart';
import 'screens/basket_history/views/receipt_screen.dart';
import 'screens/my_profile/views/legal_terms_screen.dart';
import 'package:tourist/screens/my_profile/views/legal_privacy_screen.dart';
import 'package:tourist/screens/my_profile/views/communication_preferences_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(); // Load environment variables
  //Show all log types only in debug and profile mode
  Logger.root.level = Level.ALL;
  Logger.root.onRecord.listen((record) {
    if (!kReleaseMode) {
      debugPrint(
          '[${record.loggerName}] ${record.level.name}: ${record.time}\n${record.message} '
          '${record.object != null ? "\n${record.object}" : ""}'
          '${record.error != null ? "\n${record.error}" : ""}'
          '${record.stackTrace != null ? "\n${record.stackTrace}" : ""}');
    }
  });

  Stripe.publishableKey = dotenv.env['STRIPE_PUBLISHABLE_KEY']!;

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // ChangeNotifierProvider(create: (context) => ThemeModel()),
        Provider(create: (context) => ThemeModel()),
        ChangeNotifierProvider(create: (_) => ScanProvider()),
        ChangeNotifierProvider(create: (_) => ExploreProvider()),
        ChangeNotifierProvider(create: (_) => ProductsProvider()),
        ChangeNotifierProvider(create: (_) => HistoryProvider()),
        ChangeNotifierProvider(create: (_) => NavigationNotifier()),
        ChangeNotifierProvider(create: (context) => Auth()),
        ChangeNotifierProvider(create: (context) => HomeNotifier()),
        ChangeNotifierProxyProvider<Auth, PaymentMethodsNotifier>(
          create: (context) => PaymentMethodsNotifier(),
          update: (context, auth, paymentMethodsNotifier) {
            if (auth.isConnected) {
              if (auth.user != null) {
                final user = auth.user!;
                paymentMethodsNotifier!.load(user.id);
              }
            } else {
              paymentMethodsNotifier!.reset();
            }

            return paymentMethodsNotifier!;
          },
        ),
        ChangeNotifierProxyProvider<Auth, TransactionsNotifier>(
          create: (context) => TransactionsNotifier(),
          update: (context, auth, transactionsNotifier) {
            if (auth.isConnected) {
              if (auth.user != null) {
                final user = auth.user!;
                transactionsNotifier!.load(user.id);
              }
            } else {
              transactionsNotifier!.reset();
            }

            return transactionsNotifier!;
          },
        ),
        ChangeNotifierProvider(create: (context) => PurchasesNotifier()),
        ChangeNotifierProvider(create: (context) => ConfigNotifier()),
        ChangeNotifierProvider(create: (context) => MerchantProductsNotifier()),
        ChangeNotifierProvider(create: (context) => ProductDetailNotifier()),
        ChangeNotifierProvider(create: (context) => BasketNotifier()),
        ChangeNotifierProvider(create: (context) => RestaurantNotifier()),
        ChangeNotifierProvider(create: (context) => WalletNotifier()),
      ],
      child: Consumer<ThemeModel>(builder: (context, model, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Temtum Tswana',
          theme: model.theme.copyWith(
            pageTransitionsTheme: const PageTransitionsTheme(
              builders: <TargetPlatform, PageTransitionsBuilder>{
                TargetPlatform.android: SlideFadePageTransitionsBuilder(),
                TargetPlatform.iOS: SlideFadePageTransitionsBuilder(),
                TargetPlatform.macOS: SlideFadePageTransitionsBuilder(),
                TargetPlatform.linux: SlideFadePageTransitionsBuilder(),
                TargetPlatform.windows: SlideFadePageTransitionsBuilder(),
                TargetPlatform.fuchsia: SlideFadePageTransitionsBuilder(),
              },
            ),
          ),
          routes: {
            ReservationHistoryScreen.routeName: (context) =>
                const ReservationHistoryScreen(),
            QRScanScreen.routeName: (context) => const QRScanScreen(),
            ExploreScreen.routeName: (context) => const ExploreScreen(),
            LoginScreen.routeName: (context) => const LoginScreen(),
            RegisterScreen.routeName: (context) => const RegisterScreen(),
            ForgotPasswordScreen.routeName: (context) =>
                const ForgotPasswordScreen(),
            ResetPasswordEmailSentScreen.routeName: (context) =>
                const ResetPasswordEmailSentScreen(),
            KycScreen.routeName: (context) => const KycScreen(),
            DocumentScanScreen.routeName: (context) =>
                const DocumentScanScreen(),
            KycSuccessScreen.routeName: (context) => const KycSuccessScreen(),
            MyPaymentMethods.routeName: (context) {
              final data = ModalRoute.of(context)!.settings.arguments
                  as Tuple2<String?, MyPaymentMethodsAction?>?;

              return MyPaymentMethods(
                amount: data?.item1,
                action: data?.item2 ?? MyPaymentMethodsAction.select,
              );
            },
            MyProfileScreen.routeName: (context) => const MyProfileScreen(),
            PersonalInformationScreen.routeName: (context) =>
                const PersonalInformationScreen(),
            RestaurantDetailScreen.routeName: (context) =>
                const RestaurantDetailScreen(),
            RestaurantServiceConfigureScreen.routeName: (context) =>
                const RestaurantServiceConfigureScreen(),
            MakeReservationScreen.routeName: (context) =>
                const MakeReservationScreen(),
            BasketScreen.routeName: (context) => const BasketScreen(),
            BasketDetailScreen.routeName: (context) =>
                const BasketDetailScreen(),
            TransactionReceiptScreen.routeName: (context) =>
                const TransactionReceiptScreen(),
            CheckoutScreen.routeName: (context) => const CheckoutScreen(),
            OrderStatusScreen.routeName: (context) => const OrderStatusScreen(),
            OrdersScreen.routeName: (context) => const OrdersScreen(),
            OrderDetailScreen.routeName: (context) => const OrderDetailScreen(),
            HomeScreen.routeName: (context) => const HomeScreen(),
            CategoryProductPage.routeName: (context) =>
                const CategoryProductPage(),
            MainContainer.routeName: (context) {
              final args = ModalRoute.of(context)?.settings.arguments
                  as Map<String, dynamic>?;
              final initialTab = args?['initialTab'] as int?;
              return ShowCaseWidget(
                  builder: (context) => MainContainer(initialTab: initialTab));
            },
            FavouritesScreen.routeName: (context) => const FavouritesScreen(),
            ProfilePage.routeName: (context) => const ProfilePage(),
            WalletScreen.routeName: (context) =>
                ShowCaseWidget(builder: (context) => const WalletScreen()),
            WelcomeScreen.routeName: (context) => const WelcomeScreen(),
            RestaurantServiceScreen.routeName: (context) =>
                const RestaurantServiceScreen(),
            ReceiptScreen.routeName: (context) => const ReceiptScreen(),
            SplashScreen.routeName: (context) => const SplashScreen(),
            TermsScreen.routeName: (context) => const TermsScreen(),
            LegalPrivacyScreen.routeName: (context) =>
                const LegalPrivacyScreen(),
            CommunicationPreferencesScreen.routeName: (context) =>
                const CommunicationPreferencesScreen(),
            LegalWalletTermsScreen.routeName: (context) =>
                const LegalWalletTermsScreen(),
          },
          onGenerateRoute: (settings) {
            if (settings.name == ProductDetailsScreen.routeName) {
              final args = settings.arguments as Map<String, dynamic>;
              final product = args['product'] as ProductModel;
              final fromScan = args['fromScan'] as bool? ?? false;

              return MaterialPageRoute(
                builder: (context) => ProductDetailsScreen(
                  product: product,
                  fromScan: fromScan,
                ),
              );
            }
            // if (settings.name == ServiceDetailsScreen.routeName) {
            //   final args = settings.arguments as Map<String, dynamic>;
            //   final serviceModel = args['serviceModel'] as ServiceModel;
            //   return MaterialPageRoute(
            //     builder: (context) => ServiceDetailsScreen(
            //       serviceModel: serviceModel,
            //     ),
            //   );
            // }
            if (settings.name == ProductsScreen.routeName) {
              final args = settings.arguments as Map<String, dynamic>;
              final serviceId = args['serviceId'] as int;
              final shopName = args['shopName'] as String;
              return MaterialPageRoute(
                builder: (context) => ProductsScreen(
                  serviceId: serviceId,
                  serviceName: shopName,
                ),
              );
            }

            if (settings.name == HomeScreen.routeName) {
              return createRoute(HomeScreen());
            }

            return null;
          },
          initialRoute: SplashScreen.routeName,
        );
      }),
    );
  }

  Route createRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1, 0), // slide from right
            end: Offset.zero,
          ).animate(animation),
          child: child,
        );
      },
    );
  }
}

// put this anywhere (e.g., under MyApp)
class SlideFadePageTransitionsBuilder extends PageTransitionsBuilder {
  const SlideFadePageTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    // iOS back-swipe should remain native on Cupertino routes
    if (route is PageRoute && route.fullscreenDialog) return child;

    final offsetTween =
        Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
            .chain(CurveTween(curve: Curves.easeInOut));

    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: animation.drive(offsetTween),
        child: child,
      ),
    );
  }
}
