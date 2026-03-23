import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tourist/models/app_exception.dart';
import 'package:tourist/screens/basket_history/views/orders_screen.dart';
import 'package:tourist/screens/my_profile/views/communication_preferences_screen.dart';
import 'package:tourist/screens/my_profile/views/legal_privacy_screen.dart';
import 'package:tourist/screens/my_profile/views/legal_terms_screen.dart';
import 'package:tourist/screens/my_profile/views/legal_wallet_terms_screen.dart';
import 'package:tourist/utils/constants.dart';
import 'package:tourist/screens/my_profile/views/personal_information_screen.dart';
import 'package:tourist/screens/my_profile/views/reservation_history_screen.dart';

import '../../authentication/providers/auth_notifier.dart';
import '../../authentication/views/login_screen.dart';
import '../../my_payment_methods/views/my_payment_methods.dart';

class ProfilePage extends StatefulWidget {
  static const routeName = "profile_page";

  const ProfilePage();

  @override
  State<StatefulWidget> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String initial = "", username = "", email = "";
  int _pressedIndex = -1; // Track pressed item for animation

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final auth = context.read<Auth>();
      final user = auth.user!;
      setState(() {
        initial =
            ((user.firstname != null && user.firstname!.isNotEmpty
                        ? user.firstname!.characters.first
                        : "") +
                    (user.lastname != null && user.lastname!.isNotEmpty
                        ? user.lastname!.characters.first
                        : ""))
                .toUpperCase();
        username = (user.firstname ?? "") + " " + (user.lastname ?? "");
        email = user.email;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Constants.colorWhite,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Text(
                "My Profile",
                style: TextStyle(
                  color: Constants.colorBlack,
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: const BoxDecoration(
                          color: Constants.colorGray4,
                          borderRadius: BorderRadius.all(Radius.circular(20)),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 12,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Account",
                              style: TextStyle(
                                color: Constants.colorGray,
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Container(
                                  decoration: const BoxDecoration(
                                    color: Constants.colorPrimary,
                                    shape: BoxShape.circle,
                                  ),
                                  width: 60,
                                  height: 60,
                                  child: Center(
                                    child: Text(
                                      initial,
                                      style: const TextStyle(
                                        color: Constants.colorWhite,
                                        fontSize: 24,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        username,
                                        style: const TextStyle(
                                          color: Constants.colorBlack,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      Text(
                                        email,
                                        style: const TextStyle(
                                          color: Constants.colorGray,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        decoration: const BoxDecoration(
                          color: Constants.colorGray4,
                          borderRadius: BorderRadius.all(Radius.circular(20)),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 12,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Preferences",
                              style: TextStyle(
                                color: Constants.colorGray,
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 10),
                            _listOptions(
                              "assets/images/profile.png",
                              "Personal information",
                              0,
                              () {
                                Navigator.of(
                                  context,
                                  rootNavigator: true,
                                ).pushNamed(
                                  PersonalInformationScreen.routeName,
                                );
                              },
                            ),
                            _listOptions(
                              "assets/images/credit-card.png",
                              "My cards",
                              1,
                              () {
                                Navigator.of(
                                  context,
                                  rootNavigator: true,
                                ).pushNamed(MyPaymentMethods.routeName);
                              },
                            ),
                            _listOptions(
                              "assets/images/shopping-bag.png",
                              "Order history",
                              2,
                              () {
                                Navigator.of(
                                  context,
                                  rootNavigator: true,
                                ).pushNamed(OrdersScreen.routeName);
                              },
                            ),
                            _listOptions(
                              "assets/images/choose.png",
                              "Reservation history",
                              3,
                              () {
                                Navigator.of(
                                  context,
                                  rootNavigator: true,
                                ).pushNamed(ReservationHistoryScreen.routeName);
                              },
                            ),
                            _listOptions(
                              "assets/images/logout.png",
                              "Delete account",
                              10,
                              () async {
                                showDialog(
                                  context: context,
                                  builder: (BuildContext dialogContext) {
                                    return AlertDialog(
                                      title: const Text('Delete account'),
                                      content: const Text(
                                        'Are you sure you want to delete your account? '
                                        'This action cannot be undone and all your data will be permanently removed.',
                                      ),
                                      actions: [
                                        TextButton(
                                          child: const Text('Cancel'),
                                          onPressed: () =>
                                              Navigator.of(dialogContext).pop(),
                                        ),
                                        TextButton(
                                          child: const Text('Delete', style: TextStyle(color: Colors.red)),
                                          onPressed: () async {
                                            Navigator.of(dialogContext).pop();
                                            final auth = context.read<Auth>();
                                            try {
                                              await auth.deleteAccount();
                                              if (!context.mounted) return;
                                              Navigator.of(
                                                context,
                                                rootNavigator: true,
                                              ).pushReplacementNamed(
                                                LoginScreen.routeName,
                                              );
                                            } catch (e, s) {
                                              print('Delete account failed: $e');
                                              print('$s');
                                              if (!context.mounted) return;
                                              final message = e is AppException
                                                  ? e.message
                                                  : e.toString().replaceFirst('Exception: ', '');
                                              ScaffoldMessenger.of(context).showSnackBar(
                                                SnackBar(
                                                  content: Text(message),
                                                  backgroundColor: Colors.red,
                                                  behavior: SnackBarBehavior.floating,
                                                ),
                                              );
                                            }
                                          },
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                            ),
                            _listOptions(
                              "assets/images/logout.png",
                              "Logout",
                              4,
                              () async {
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return AlertDialog(
                                      title: const Text('Confirm Logout'),
                                      content: const Text(
                                        'Are you sure you want to log out?',
                                      ),
                                      actions: [
                                        TextButton(
                                          child: const Text('Cancel'),
                                          onPressed: () {
                                            Navigator.of(
                                              context,
                                            ).pop(); // close dialog
                                          },
                                        ),
                                        TextButton(
                                          child: const Text('OK'),
                                          onPressed: () async {
                                            Navigator.of(
                                              context,
                                            ).pop(); // close dialog first
                                            final auth = context.read<Auth>();
                                            try {
                                              await auth.logout();
                                            } catch (e, s) {
                                              print('Logout failed: $e');
                                              print('$s');
                                            }
                                            Navigator.of(
                                              context,
                                              rootNavigator: true,
                                            ).pushReplacementNamed(
                                              LoginScreen.routeName,
                                            );
                                          },
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        decoration: const BoxDecoration(
                          color: Constants.colorGray4,
                          borderRadius: BorderRadius.all(Radius.circular(20)),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 12,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Privacy & Security",
                              style: TextStyle(
                                color: Constants.colorGray,
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 10),
                            _listOptions(
                              "assets/images/insurance.png",
                              "Privacy",
                              5,
                              () {
                                Navigator.of(
                                  context,
                                  rootNavigator: true,
                                ).pushNamed(LegalPrivacyScreen.routeName);
                              },
                            ),
                            _listOptions(
                              "assets/images/user.png",
                              "Communication preferences",
                              8,
                              () {
                                Navigator.of(
                                  context,
                                  rootNavigator: true,
                                ).pushNamed(CommunicationPreferencesScreen.routeName);
                              },
                            ),
                            _listOptions(
                              "assets/images/user.png",
                              "Wallet Terms",
                              6,
                              () {
                                Navigator.of(
                                  context,
                                  rootNavigator: true,
                                ).pushNamed(LegalWalletTermsScreen.routeName);
                              },
                            ),
                            _listOptions(
                              "assets/images/compliant.png",
                              "Legal",
                              7,
                              () {
                                // terms of use
                                Navigator.of(
                                  context,
                                  rootNavigator: true,
                                ).pushNamed(TermsScreen.routeName);
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _listOptions(
    String icon,
    String title,
    int index,
    Function() onClicked,
  ) {
    return GestureDetector(
      onTapDown: (_) {
        setState(() => _pressedIndex = index);
      },
      onTapUp: (_) async {
        await Future.delayed(
          const Duration(milliseconds: 100),
        ); // smooth bounce
        setState(() => _pressedIndex = -1);
        onClicked();
      },
      onTapCancel: () {
        setState(() => _pressedIndex = -1);
      },
      child: AnimatedScale(
        scale: _pressedIndex == index ? 0.95 : 1.0,
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOut,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Image.asset(icon, height: 24, width: 24),
                  const SizedBox(width: 12),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Constants.colorBlack,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const Icon(Icons.arrow_right, color: Constants.colorBlack),
            ],
          ),
        ),
      ),
    );
  }
}
