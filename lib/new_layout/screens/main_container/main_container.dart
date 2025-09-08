


import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:showcaseview/showcaseview.dart';
import 'package:tourist/new_layout/screens/home/home_page.dart';
import 'package:tourist/new_layout/screens/wallet_page.dart';
import 'package:tourist/new_layout/utils/constants.dart';
import 'package:tourist/screens/explore/views/explore_screen.dart';
import 'package:tourist/screens/home/views/home_screen.dart';
import 'package:tourist/screens/my_profile/views/my_profile_screen.dart';
import 'package:tourist/screens/my_profile/views/profile_page.dart';
import 'package:tourist/screens/scan/view/qr_scan_screen.dart';

class MainContainer extends StatefulWidget{
  static const routeName="main_container";

  const MainContainer({super.key});
  @override
  State<StatefulWidget> createState() =>_MainContainerState();
}

class _MainContainerState extends State<MainContainer>{
  final PersistentTabController _controller = PersistentTabController(initialIndex: 0);
  final GlobalKey _one = GlobalKey();
  final GlobalKey _two = GlobalKey();
  final GlobalKey _three = GlobalKey();
  final GlobalKey _four = GlobalKey();

  List<Widget> _buildScreens() {
    return [
      const HomePage(),
      const ExploreScreen(),
      Container(),
      const WalletPage(),
      const ProfilePage(),
    ];
  }


  List<PersistentBottomNavBarItem> _navBarsItems() => [
    PersistentBottomNavBarItem(
      icon: Showcase.withWidget(key: _one,
          height: 120,
          width: 260,
          targetPadding: EdgeInsets.only(bottom: 42,top: 4,left: 12,right: 16),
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
                  'Home',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Explore shops and opportunities near you, order and make reservations!',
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
                        backgroundColor: Constants.colorPrimary,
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
            ),
          ),
      child: const Icon(LucideIcons.house,size: 24,)),
      title: ("Home"),
      iconSize: 24,
      activeColorPrimary: Constants.colorPrimary,
      inactiveColorPrimary: Colors.grey,
    ),
    PersistentBottomNavBarItem(
      icon: Showcase.withWidget(
        key: _two,
          height: 120,
          width: 260,
          targetPadding: EdgeInsets.only(bottom: 42,top: 4,left: 12,right: 16),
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
                  'Explore',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Discover limitless shops and restaurants depending on your current location',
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
                        backgroundColor: Constants.colorPrimary,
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
            ),
          ),
          child: const Icon(LucideIcons.map,size: 24,)),
      title: ("Explore"),
      iconSize: 24,
      activeColorPrimary: Constants.colorPrimary,
      inactiveColorPrimary: Colors.grey,
    ),
    PersistentBottomNavBarItem(
      icon: Showcase.withWidget(
        key: _three,
          height: 120,
          width: 260,
          targetPadding: EdgeInsets.only(bottom: 42,top: 4,left: 12,right: 16),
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
                  'QR',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Go to any shop of your choice, scan the product qr code and pay with your phone on the go!',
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
                        backgroundColor: Constants.colorPrimary,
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
            ),
          ),
          child: SvgPicture.asset("assets/icons/ic_scan.svg",height: 48,width: 48,)),
      onPressed: (cxt) {
        Navigator.of(context,rootNavigator: true).pushNamed(QRScanScreen.routeName);
      },
      activeColorPrimary: Constants.colorPrimary,
      inactiveColorPrimary: Colors.grey,
    ),
    PersistentBottomNavBarItem(
      icon: Showcase.withWidget(
          key: _four,
          height: 120,
          width: 260,
          targetPadding: EdgeInsets.only(bottom: 42,top: 4,left: 12,right: 16),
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
                        backgroundColor: Constants.colorPrimary,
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
            ),
          ),child: const Icon(LucideIcons.creditCard,size: 24,)),
      title: ("Wallet"),
      iconSize: 24,
      activeColorPrimary: Constants.colorPrimary,
      inactiveColorPrimary: Colors.grey,
    ),
    PersistentBottomNavBarItem(
      icon: const Icon(LucideIcons.user,size: 24,),
      title: ("Profile"),
      iconSize: 24,
      activeColorPrimary: Constants.colorPrimary,
      inactiveColorPrimary: Colors.grey,
    ),
  ];


  Future<void> _showShowcase() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool firstTime = prefs.getBool('first_time_home') ?? true;

    if (firstTime) {
      WidgetsBinding.instance.addPostFrameCallback(
            (_) => ShowCaseWidget.of(context).startShowCase([_one, _two,_three,_four]),
      );
      await prefs.setBool('first_time_home', false);
    }
  }

  @override
  void initState() {
    super.initState();
    _showShowcase();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 8),
      color: Constants.colorWhite,
      child: PersistentTabView(
        context,
        controller: _controller,
        screens: _buildScreens(),
        items: _navBarsItems(),
        handleAndroidBackButtonPress: true,
        resizeToAvoidBottomInset: true,
        stateManagement: true,
        hideNavigationBarWhenKeyboardAppears: true,
        padding: const EdgeInsets.only(top: 8,bottom: 4),
        backgroundColor: Constants.colorWhite,
        isVisible: true,
        animationSettings: const NavBarAnimationSettings(
          navBarItemAnimation: ItemAnimationSettings(
            duration: Duration(milliseconds: 400),
            curve: Curves.ease,
          ),
          screenTransitionAnimation: ScreenTransitionAnimationSettings(
            animateTabTransition: true,
            duration: Duration(milliseconds: 200),
            screenTransitionAnimationType: ScreenTransitionAnimationType.fadeIn,
          ),
        ),
        confineToSafeArea: true,
        navBarHeight: kBottomNavigationBarHeight,
        navBarStyle: NavBarStyle.style6,
      ),
    );
  }
}