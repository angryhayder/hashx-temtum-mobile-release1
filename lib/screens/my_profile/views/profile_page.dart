


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tourist/new_layout/utils/constants.dart';
import 'package:tourist/screens/my_profile/views/personal_information_screen.dart';
import 'package:tourist/screens/my_profile/views/reservation_history_screen.dart';

import '../../../common/auth.dart';
import '../../authentication/views/login_screen.dart';
import '../../my_payment_methods/views/my_payment_methods.dart';
import 'order_history_screen.dart';

class ProfilePage extends StatefulWidget{
  static const routeName="profile_page";

  const ProfilePage();

  @override
  State<StatefulWidget> createState() =>_ProfilePageState();
}
class _ProfilePageState extends State<ProfilePage> {
  String username = "";
  int _pressedIndex = -1; // Track pressed item for animation

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final auth = context.read<Auth>();
      final user = auth.user!;
      setState(() {
        username = user.firstname ?? "";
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
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Text(
                "Hi $username!",
                style: TextStyle(
                  color: Constants.colorBlack,
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20),
                    _listOptions("Personal information", 0, () {
                      Navigator.of(context, rootNavigator: true)
                          .pushNamed(PersonalInformationScreen.routeName);
                    }),
                    _listOptions("My cards", 1, () {
                      Navigator.of(context, rootNavigator: true)
                          .pushNamed(MyPaymentMethods.routeName);
                    }),
                    _listOptions("Order history", 2, () {
                      Navigator.of(context, rootNavigator: true)
                          .pushNamed(OrderHistoryScreen.routeName);
                    }),
                    _listOptions("Reservation history", 3, () {
                      Navigator.of(context, rootNavigator: true)
                          .pushNamed(ReservationHistoryScreen.routeName);
                    }),
                    _listOptions("Logout", 4, () async {
                      final auth = context.read<Auth>();
                      try {
                        await auth.logout();
                      } catch (e, s) {
                        print('Logout failed: $e');
                        print('$s');
                      }
                      Navigator.of(context, rootNavigator: true)
                          .pushNamed(LoginScreen.routeName);
                    }),
                    SizedBox(height: 30),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Container(
                            height: 1,
                            width: double.infinity,
                            color: Constants.colorGray2,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          child: Text(
                            "Settings",
                            style: TextStyle(
                              color: Constants.colorBlack,
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            height: 1,
                            width: double.infinity,
                            color: Constants.colorGray2,
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: 10),
                    _listOptions("Security", 5, () {}),
                    _listOptions("Help & Support", 6, () {}),
                    _listOptions("Legal", 7, () {}),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _listOptions(String title, int index, Function() onClicked) {
    return GestureDetector(
      onTapDown: (_) {
        setState(() => _pressedIndex = index);
      },
      onTapUp: (_) async {
        await Future.delayed(Duration(milliseconds: 100)); // smooth bounce
        setState(() => _pressedIndex = -1);
        onClicked();
      },
      onTapCancel: () {
        setState(() => _pressedIndex = -1);
      },
      child: AnimatedScale(
        scale: _pressedIndex == index ? 0.95 : 1.0,
        duration: Duration(milliseconds: 150),
        curve: Curves.easeOut,
        child: Container(
          decoration: BoxDecoration(
            color: Constants.colorWhite,
          ),
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: Constants.colorBlack,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Icon(Icons.arrow_right, color: Constants.colorBlack),
            ],
          ),
        ),
      ),
    );
  }
}
