import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:logging/logging.dart';
import 'package:provider/provider.dart';
import 'package:showcaseview/showcaseview.dart';
import 'package:tourist/common/auth.dart';
import 'package:tourist/common/config_notifer.dart';
import 'package:tourist/common/home_notifier.dart';
import 'package:tourist/common/purchases_notifier.dart';
import 'package:tourist/common/restaurant_notifier.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/common/transactions_notifier.dart';
import 'package:tourist/common/wallet_notifier.dart';
import 'package:tourist/data/explore/restaurant/service_model.dart';
import 'package:tourist/data/explore/shop/product_model.dart';
import 'package:tourist/new_layout/providers/basket_provider.dart';
import 'package:tourist/new_layout/providers/merchant_products_provider.dart';
import 'package:tourist/new_layout/providers/product_detail_provider.dart';
import 'package:tourist/new_layout/screens/basket_detail_page.dart';
import 'package:tourist/new_layout/screens/basket_page.dart';
import 'package:tourist/new_layout/screens/category_product_page.dart';
import 'package:tourist/new_layout/screens/favourites.dart';
import 'package:tourist/new_layout/screens/make_reservation_page.dart';
import 'package:tourist/new_layout/screens/order_detail_page.dart';
import 'package:tourist/new_layout/screens/order_status.dart';
import 'package:tourist/new_layout/screens/orders_page.dart';
import 'package:tourist/new_layout/screens/product_one/product_one_page.dart';
import 'package:tourist/new_layout/screens/main_container/main_container.dart';
import 'package:tourist/new_layout/screens/product_one_configure_page.dart';
import 'package:tourist/new_layout/screens/product_place_order_page/product_place_order_page.dart';
import 'package:tourist/new_layout/screens/product_two_detail_page.dart';
import 'package:tourist/new_layout/screens/product_two_page.dart';
import 'package:tourist/new_layout/screens/receipt_page.dart';
import 'package:tourist/new_layout/screens/restaurant_service_page.dart';
import 'package:tourist/new_layout/screens/shop_product_details.dart';
import 'package:tourist/new_layout/screens/shops_page.dart';
import 'package:tourist/new_layout/screens/test_page.dart';
import 'package:tourist/new_layout/screens/transaction_receipt.dart';
import 'package:tourist/new_layout/screens/wallet_page.dart';
import 'package:tourist/new_layout/screens/welcome_page.dart';
import 'package:tourist/screens/authentication/views/email_verification_screen.dart';
import 'package:tourist/screens/authentication/views/forgot_password_screen.dart';
import 'package:tourist/screens/authentication/views/login_screen.dart';
import 'package:tourist/screens/authentication/views/register_screen.dart';
import 'package:tourist/screens/authentication/views/reset_password_email_sent_screen.dart';
import 'package:tourist/screens/explore/models/cart_provider.dart';
import 'package:tourist/screens/explore/models/explore_provider.dart';
import 'package:tourist/screens/explore/models/service_items_provider.dart';
import 'package:tourist/screens/explore/views/cart_screen.dart';
import 'package:tourist/screens/explore/views/checkout/checkout_screen.dart';
import 'package:tourist/screens/explore/views/checkout/transaction_screen.dart';
import 'package:tourist/screens/explore/views/explore_screen.dart';
import 'package:tourist/screens/explore/views/restaurant/service_details_screen.dart';
import 'package:tourist/screens/explore/views/shops/product_details_screen.dart';
import 'package:tourist/screens/explore/views/service_items_screen.dart';
import 'package:tourist/screens/home/views/home_screen.dart';
import 'package:tourist/screens/kyc/views/document_scan_screen.dart';
import 'package:tourist/screens/kyc/views/kyc_screen.dart';
import 'package:tourist/screens/kyc/views/kyc_success_screen.dart';
import 'package:tourist/common/payment_methods_notifer.dart';
import 'package:tourist/screens/my_payment_methods/views/my_payment_methods.dart';
import 'package:tourist/screens/my_profile/models/history_provider.dart';
import 'package:tourist/screens/my_profile/views/my_profile_screen.dart';
import 'package:tourist/screens/my_profile/views/order_history_screen.dart';
import 'package:tourist/screens/my_profile/views/personal_information_screen.dart';
import 'package:tourist/screens/my_profile/views/profile_page.dart';
import 'package:tourist/screens/my_profile/views/reservation_history_screen.dart';
import 'package:tourist/screens/scan/model/scan_provider.dart';
import 'package:tourist/screens/scan/view/qr_scan_screen.dart';
import 'package:tourist/screens/splash_screen/views/splash_screen.dart';
import 'package:tuple/tuple.dart';

import 'new_layout/screens/checkout_page.dart';
import 'new_layout/screens/home/home_page.dart';
import 'new_layout/screens/product_detail/product_one_detail_page.dart';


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
        Provider(create: (context) => ThemeModel()),
        ChangeNotifierProvider(create: (_) => ScanProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => ExploreProvider()),
        ChangeNotifierProvider(create: (_) => ServiceItemsProvider()),
        ChangeNotifierProvider(create: (_) => HistoryProvider()),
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
        ChangeNotifierProvider(create: (context) => MerchantProductsProvider()),
        ChangeNotifierProvider(create: (context) => ProductDetailProvider()),
        ChangeNotifierProvider(create: (context) => BasketProvider()),
        ChangeNotifierProvider(create: (context) => RestaurantNotifier()),
        ChangeNotifierProvider(create: (context) => WalletNotifier()),
      ],
      child: Consumer<ThemeModel>(builder: (context, model, _) {
        return MaterialApp(
          title: 'Temtum',
          theme: model.theme,
          routes: {
            OrderHistoryScreen.routeName: (context) => const OrderHistoryScreen(),
            ReservationHistoryScreen.routeName: (context) => const ReservationHistoryScreen(),
            QRScanScreen.routeName: (context) => const QRScanScreen(),
            TransactionScreen.routeName: (context) => const TransactionScreen(),
            CheckoutScreen.routeName: (context) => const CheckoutScreen(),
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
            HomeScreen.routeName: (context) => const HomeScreen(),
            EmailVerificationScreen.routeName: (context) =>
                const EmailVerificationScreen(),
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
            CartScreen.routeName: (context) => const CartScreen(),
            ProductOnePage.routeName: (context) => const ProductOnePage(),
            ProductOneDetailPage.routeName: (context) => const ProductOneDetailPage(),
            ProductPlaceOrderPage.routeName: (context) => const ProductPlaceOrderPage(),
            ProductTwoPage.routeName: (context) => const ProductTwoPage(),
            ProductTwoDetailPage.routeName: (context) => const ProductTwoDetailPage(),
            ProductOneConfigurePage.routeName: (context) => const ProductOneConfigurePage(),
            MakeReservationPage.routeName: (context) => const MakeReservationPage(),
            BasketPage.routeName: (context) => const BasketPage(),
            BasketDetailPage.routeName: (context) => const BasketDetailPage(),
            TransactionReceipt.routeName: (context) => const TransactionReceipt(),
            CheckoutPage.routeName: (context) => const CheckoutPage(),
            OrderStatus.routeName: (context) => const OrderStatus(),
            OrdersPage.routeName: (context) => const OrdersPage(),
            OrderDetailPage.routeName: (context) => const OrderDetailPage(),
            HomePage.routeName: (context) => const HomePage(),
            CategoryProductPage.routeName: (context) => const CategoryProductPage(),
            MainContainer.routeName: (context) => ShowCaseWidget(builder: (context)=> const MainContainer()),
            TestPage.routeName: (context) => const TestPage(),
            Favourites.routeName: (context) => const Favourites() ,
            ProfilePage.routeName: (context) => const ProfilePage() ,
            WalletPage.routeName: (context) => ShowCaseWidget(builder: (context)=> const WalletPage()) ,
            ShopsPage.routeName: (context) => const ShopsPage() ,
            ShopProductDetails.routeName: (context) => const ShopProductDetails() ,
            WelcomePage.routeName: (context) => const WelcomePage() ,
            RestaurantServicePage.routeName: (context) => const RestaurantServicePage() ,
            ReceiptPage.routeName: (context) => const ReceiptPage() ,
            SplashScreen.routeName: (context) => const SplashScreen(),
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
            if (settings.name == ServiceDetailsScreen.routeName) {
              final args = settings.arguments as Map<String, dynamic>;
              final serviceModel = args['serviceModel'] as ServiceModel;
              return MaterialPageRoute(
                builder: (context) => ServiceDetailsScreen(
                  serviceModel: serviceModel,
                ),
              );
            }
            if (settings.name == ServiceItemsScreen.routeName) {
              final args = settings.arguments as Map<String, dynamic>;
              final serviceId = args['serviceId'] as int;
              final shopName = args['shopName'] as String;
              return MaterialPageRoute(
                builder: (context) => ServiceItemsScreen(
                  serviceId: serviceId,
                  serviceName: shopName,
                ),
              );
            }


            if(settings.name==HomePage.routeName){
              return createRoute(HomePage());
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
