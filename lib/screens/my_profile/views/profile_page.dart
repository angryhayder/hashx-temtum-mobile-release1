


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tourist/screens/basket_history/views/orders_screen.dart';
import 'package:tourist/utils/constants.dart';
import 'package:tourist/screens/my_profile/views/personal_information_screen.dart';
import 'package:tourist/screens/my_profile/views/reservation_history_screen.dart';

import '../../authentication/providers/auth_notifier.dart';
import '../../../utils/toast_utils.dart';
import '../../authentication/views/login_screen.dart';
import '../../my_payment_methods/views/my_payment_methods.dart';

class ProfilePage extends StatefulWidget{
  static const routeName="profile_page";

  const ProfilePage();

  @override
  State<StatefulWidget> createState() =>_ProfilePageState();
}
class _ProfilePageState extends State<ProfilePage> {
  String initial = "",username="",email="";
  int _pressedIndex = -1; // Track pressed item for animation

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final auth = context.read<Auth>();
      final user = auth.user!;
      setState(() {
        initial = ((user.firstname!=null && user.firstname!.isNotEmpty?user.firstname!.characters.first:"") + (user.lastname!=null && user.lastname!.isNotEmpty?user.lastname!.characters.first:"")).toUpperCase();
        username=(user.firstname??"") +" "+(user.lastname??"");
        email=user.email;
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
                          borderRadius: BorderRadius.all(Radius.circular(20))
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text("Account",style: TextStyle(color: Constants.colorGray,fontSize: 16,fontWeight: FontWeight.w800),),
                            const SizedBox(height: 10,),
                            Row(
                              children: [
                                Container(
                                  decoration: const BoxDecoration(
                                    color: Constants.colorPrimary,
                                    shape: BoxShape.circle
                                  ),
                                  width: 60,
                                  height: 60,
                                  child: Center(
                                    child: Text(initial,style: const TextStyle(color: Constants.colorWhite,fontSize: 24,fontWeight: FontWeight.w700),),
                                  ),
                                ),
                                const SizedBox(width: 10,),
                                Expanded(child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(username,style: const TextStyle(color: Constants.colorBlack,fontSize: 16,fontWeight: FontWeight.w600),),
                                    Text(email,style: const TextStyle(color: Constants.colorGray,fontSize: 14,fontWeight: FontWeight.w400),)
                                  ],
                                ))
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16,),
                      Container(
                        decoration: const BoxDecoration(
                            color: Constants.colorGray4,
                            borderRadius: BorderRadius.all(Radius.circular(20))
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text("Preferences",style: TextStyle(color: Constants.colorGray,fontSize: 16,fontWeight: FontWeight.w800),),
                            const SizedBox(height: 10,),
                            _listOptions("assets/images/profile.png","Personal information", 0, () {
                              Navigator.of(context, rootNavigator: true)
                                  .pushNamed(PersonalInformationScreen.routeName);
                            }),

                            _listOptions("assets/images/credit-card.png","My cards", 1, () {
                              Navigator.of(context, rootNavigator: true)
                                  .pushNamed(MyPaymentMethods.routeName);
                            }),
                            _listOptions("assets/images/shopping-bag.png","Order history", 2, () {
                              Navigator.of(context, rootNavigator: true)
                                  .pushNamed(OrdersScreen.routeName);
                            }),
                            _listOptions("assets/images/choose.png","Reservation history", 3, () {
                              Navigator.of(context, rootNavigator: true)
                                  .pushNamed(ReservationHistoryScreen.routeName);
                            }),
                            _listOptions("assets/images/logout.png","Logout", 4, () async {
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
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        decoration: const BoxDecoration(
                            color: Constants.colorGray4,
                            borderRadius: BorderRadius.all(Radius.circular(20))
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text("Privacy & Security",style: TextStyle(color: Constants.colorGray,fontSize: 16,fontWeight: FontWeight.w800),),
                            const SizedBox(height: 10,),
                            _listOptions("assets/images/insurance.png","Security", 5, () {
                              ToastUtils.show(
                                color: Colors.green,"Feature is not implemented yet.",
                              );
                            }),
                            _listOptions("assets/images/user.png","Help & Support", 6, () {
                              ToastUtils.show(
                                color: Colors.green,"Feature is not implemented yet.",
                              );
                            }),
                            _listOptions("assets/images/compliant.png","Legal", 7, () {
                              ToastUtils.show(
                                color: Colors.green,"Feature is not implemented yet.",
                              );
                            }),
                          ],
                        ),
                      ),
                      const SizedBox(height: 40,)
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _listOptions(String icon,String title, int index, Function() onClicked) {
    return GestureDetector(
      onTapDown: (_) {
        setState(() => _pressedIndex = index);
      },
      onTapUp: (_) async {
        await Future.delayed(const Duration(milliseconds: 100)); // smooth bounce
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
                  Image.asset(icon,height: 24,width: 24,),
                  const SizedBox(width: 12,),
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
