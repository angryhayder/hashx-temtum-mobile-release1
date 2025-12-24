import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tourist/screens/authentication/providers/auth_notifier.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/screens/authentication/views/login_screen.dart';
import 'package:tourist/screens/my_payment_methods/views/my_payment_methods.dart';
import 'package:tourist/screens/my_profile/views/personal_information_screen.dart';
import 'package:tourist/screens/my_profile/views/reservation_history_screen.dart';
import 'package:tourist/widgets/bounce.dart';

import '../../basket_history/views/orders_screen.dart';

class MyProfileScreen extends StatelessWidget {
  static const routeName = "/my-profile";
  const MyProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();

    return Scaffold(
      body: Column(
        children: [
          // const _AppBar(),
          const SizedBox(height: 20),
          Expanded(
            child: GestureDetector(
              onTap: FocusScope.of(context).unfocus,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                  color: themeModel.secondBackgroundColor,
                ),
                child: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 30,
                  ),
                  child: SafeArea(
                    top: false,
                    child: Column(
                      children: [
                        _MyProfileCard(
                          title: "Personal information",
                          onPressed: () => Navigator.of(
                            context,
                            rootNavigator: true,
                          ).pushNamed(PersonalInformationScreen.routeName),
                        ),
                        _MyProfileCard(
                          title: "My cards",
                          onPressed: () => Navigator.of(
                            context,
                            rootNavigator: true,
                          ).pushNamed(MyPaymentMethods.routeName),
                        ),
                        _MyProfileCard(
                          title: "Order history",
                          onPressed: () => Navigator.of(
                            context,
                            rootNavigator: true,
                          ).pushNamed(OrdersScreen.routeName),
                        ),
                        _MyProfileCard(
                          title: "Reservation history",
                          onPressed: () => Navigator.of(
                            context,
                            rootNavigator: true,
                          ).pushNamed(ReservationHistoryScreen.routeName),
                        ),
                        _MyProfileCard(
                          title: "Logout",
                          onPressed: () async {
                            final auth = context.read<Auth>();
                            try {
                              await auth.logout();
                            } catch (e, s) {
                              print('Logout failed: $e');
                              print('$s');
                            }
                            // Navigator.pushReplacementNamed(context, LoginScreen.routeName);
                            Navigator.of(
                              context,
                              rootNavigator: true,
                            ).pushNamed(LoginScreen.routeName);
                          },
                          icon: const Icon(Icons.logout, color: Colors.red),
                        ),
                        Container(
                          padding: const EdgeInsets.only(top: 10, bottom: 20),
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Settings",
                            style: themeModel.theme.textTheme.bodyMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                        ),
                        _MyProfileCard(
                          title: "Privacy",
                          onPressed: () => Navigator.of(
                            context,
                            rootNavigator: true,
                          ).pushNamed(OrdersScreen.routeName),
                        ),
                        _MyProfileCard(
                          title: "Legal",
                          onPressed: () {},
                        ), // terms
                        _MyProfileCard(title: "Wallet Terms", onPressed: () {}),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AppBar extends StatelessWidget {
  const _AppBar();

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();

    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(
                width: 50,
                child: IconButton(
                  onPressed: Navigator.of(context).pop,
                  icon: Icon(
                    Icons.arrow_back_ios,
                    color: themeModel.accentColor,
                    size: 20,
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Text(
                    "My profile",
                    style: themeModel.theme.textTheme.displayLarge?.copyWith(
                      color: themeModel.accentColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              const SizedBox(width: 50),
            ],
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}

class _MyProfileCard extends StatelessWidget {
  final String title;
  final void Function() onPressed;
  final Icon? icon;
  const _MyProfileCard({
    required this.title,
    required this.onPressed,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();

    return Bounce(
      onPressed: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        margin: const EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          color: themeModel.backgroundColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: themeModel.theme.textTheme.displayMedium,
              ),
            ),
            const SizedBox(width: 10),
            icon ?? Icon(Icons.arrow_forward, color: themeModel.textColor),
          ],
        ),
      ),
    );
  }
}
