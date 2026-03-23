import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:provider/provider.dart';

import 'package:tourist/screens/authentication/providers/auth_notifier.dart';
import 'package:tourist/common/config_notifier.dart';
import 'package:tourist/common/payment_methods_notifier.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/common/transactions_notifier.dart';
import 'package:tourist/common/ws_connection.dart';
import 'package:tourist/models/ws_response/ws_response.dart';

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
import 'package:tourist/utils/constants.dart';

import '../../main_container/views/main_container.dart';
import 'welcome_screen.dart';

class SplashScreen extends StatefulWidget {
  static const routeName = "/";
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  // Main timeline (logo + text entrance)
  late AnimationController _controller;

  // Typewriter controller (drives char count)
  late AnimationController _typeController;

  // Logo animations
  late Animation<double> _logoScale;
  late Animation<double> _logoFade;

  // Text entrance (fade/slide)
  late Animation<double> _textFade;
  late Animation<Offset> _textSlide;

  // Shorter tagline text
  static const String _tagline =
      "One stop for restaurants, shops, hotels & transport.";

  @override
  void initState() {
    super.initState();

    // ---------- UI Animations ----------
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    );

    _logoFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.45, curve: Curves.easeIn),
    );

    _logoScale = Tween<double>(begin: 0.75, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.65, curve: Curves.easeOutBack),
      ),
    );

    _textFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.30, 1.0, curve: Curves.easeIn),
    );

    _textSlide = Tween<Offset>(begin: const Offset(0, 0.00), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.36, 1.0, curve: Curves.easeOut),
          ),
        );

    _controller.forward();

    // Typewriter: speed scales a bit with length
    _typeController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1200 + (_tagline.length * 16)),
    );

    // Start typing shortly after logo starts
    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) _typeController.forward();
    });

    // ---------- App Init / DI / Navigation ----------
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // Register services/singletons (only if not already registered)
    try {
      if (!GetIt.I.isRegistered<FlutterSecureStorage>()) {
        GetIt.I.registerSingleton(const FlutterSecureStorage());
      }
      if (!GetIt.I.isRegistered<AuthService>()) {
        GetIt.I.registerSingleton(AuthService());
      }
      if (!GetIt.I.isRegistered<HomeService>()) {
        GetIt.I.registerSingleton(HomeService());
      }
      if (!GetIt.I.isRegistered<RestaurantService>()) {
        GetIt.I.registerSingleton(RestaurantService());
      }
      if (!GetIt.I.isRegistered<PaymentMethodsService>()) {
        GetIt.I.registerSingleton(PaymentMethodsService());
      }
      if (!GetIt.I.isRegistered<TxService>()) {
        GetIt.I.registerSingleton(TxService());
      }
      if (!GetIt.I.isRegistered<ConfigService>()) {
        GetIt.I.registerSingleton(ConfigService());
      }
      if (!GetIt.I.isRegistered<TransactionsService>()) {
        GetIt.I.registerSingleton(TransactionsService());
      }
      if (!GetIt.I.isRegistered<ProductService>()) {
        GetIt.I.registerSingleton(ProductService());
      }
      if (!GetIt.I.isRegistered<OrdersService>()) {
        GetIt.I.registerSingleton(OrdersService());
      }
      if (!GetIt.I.isRegistered<ExploreService>()) {
        GetIt.I.registerLazySingleton(() => ExploreService());
      }
      if (!GetIt.I.isRegistered<BasketService>()) {
        GetIt.I.registerSingleton(BasketService());
      }
      if (!GetIt.I.isRegistered<WalletService>()) {
        GetIt.I.registerSingleton(WalletService());
      }
    } catch (e) {
      print("Error registering services: $e");
      // Continue anyway, services might already be registered
    }

    final auth = context.read<Auth>();
    final transactionsNotifier = context.read<TransactionsNotifier>();
    final paymentMethodsNotifier = context.read<PaymentMethodsNotifier>();
    final configNotifier = context.read<ConfigNotifier>();

    try {
      if (!GetIt.I.isRegistered<WsConnection>()) {
        GetIt.I.registerSingleton(
          WsConnection((EventType event) {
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
          }),
        );
      }
    } catch (e) {
      print("Error registering WsConnection: $e");
      // Continue anyway
    }

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      try {
        // Add timeout to prevent hanging
        await Future.any([
          _initializeAuthAndNavigate(auth, configNotifier),
          Future.delayed(const Duration(seconds: 10), () {
            print("Splash screen timeout - forcing navigation");
            if (mounted) {
              Navigator.of(context).pushReplacementNamed(WelcomeScreen.routeName);
            }
          }),
        ]);
      } catch (e, stackTrace) {
        print("Splash screen initialization error: $e");
        print("Stack trace: $stackTrace");
        // Fallback: navigate to welcome screen on error
        if (mounted) {
          try {
            Navigator.of(context).pushReplacementNamed(WelcomeScreen.routeName);
          } catch (e2) {
            print("Fallback navigation also failed: $e2");
          }
        }
      }
    });
  }

  Future<void> _initializeAuthAndNavigate(Auth auth, ConfigNotifier configNotifier) async {
    await auth.init();
    if (!mounted) return;

    if (auth.isConnected) {
      try {
        await configNotifier.load();
        await configNotifier.getConversionRates();
      } catch (e) {
        print("Error loading config: $e");
        // Continue even if config loading fails
      }
      
      if (!mounted) return;
      
      try {
        Navigator.of(
          context,
          rootNavigator: true,
        ).pushReplacementNamed(MainContainer.routeName);
      } catch (e, stackTrace) {
        print("Navigation error in splash: $e");
        print("Stack trace: $stackTrace");
        // Fallback navigation
        if (mounted) {
          Navigator.of(context).pushReplacementNamed(MainContainer.routeName);
        }
      }
    } else {
      if (!mounted) return;
      Navigator.of(
        context,
        rootNavigator: true,
      ).pushReplacementNamed(WelcomeScreen.routeName);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _typeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();
    final textStyle = Theme.of(context).textTheme.bodyLarge?.copyWith(
      fontWeight: FontWeight.w600,
      color: Constants.colorBlack,
      height: 1,
    );

    // Characters typed so far
    final typedChars = IntTween(
      begin: 0,
      end: _tagline.length,
    ).animate(CurvedAnimation(parent: _typeController, curve: Curves.easeOut));

    return Scaffold(
      backgroundColor: themeModel.secondBackgroundColor,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // LOGO
            FadeTransition(
              opacity: _logoFade,
              child: ScaleTransition(
                scale: _logoScale,
                child: Image.asset(
                  "assets/images/logo_primary.png",
                  width: 150,
                  fit: BoxFit.fitWidth,
                  semanticLabel: "Temtum Tswana Logo",
                ),
              ),
            ),

            // Tight spacing
            // TAGLINE: subtle fade+slide, then typewriter
            Transform.translate(
              offset: const Offset(0, 20), // pull text up ~6px
              child: FadeTransition(
                opacity: _textFade,
                child: SlideTransition(
                  position: _textSlide,
                  child: AnimatedBuilder(
                    animation: typedChars,
                    builder: (_, __) {
                      final n = typedChars.value.clamp(0, _tagline.length);
                      final visible = _tagline.substring(0, n);

                      // Optional blinking caret while typing
                      final ms =
                          _typeController.lastElapsedDuration?.inMilliseconds ??
                          0;
                      final showCaret = n < _tagline.length && (ms % 500) < 250;

                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Text(
                          showCaret ? "$visible|" : visible,
                          textAlign: TextAlign.center,
                          style: textStyle,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
