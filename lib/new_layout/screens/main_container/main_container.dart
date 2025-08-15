


import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import 'package:tourist/new_layout/screens/home/home_page.dart';
import 'package:tourist/new_layout/screens/wallet_page.dart';
import 'package:tourist/new_layout/utils/constants.dart';
import 'package:tourist/screens/explore/views/explore_screen.dart';
import 'package:tourist/screens/home/views/home_screen.dart';
import 'package:tourist/screens/my_profile/views/my_profile_screen.dart';
import 'package:tourist/screens/scan/view/qr_scan_screen.dart';

class MainContainer extends StatefulWidget{
  static const routeName="main_container";

  const MainContainer({super.key});
  @override
  State<StatefulWidget> createState() =>_MainContainerState();
}

class _MainContainerState extends State<MainContainer>{
  final PersistentTabController _controller = PersistentTabController(initialIndex: 0);

  List<Widget> _buildScreens() {
    return [
      const HomePage(),
      const ExploreScreen(),
      Container(),
      const WalletPage(),
      const MyProfileScreen(),
    ];
  }

  List<PersistentBottomNavBarItem> _navBarsItems() => [
    PersistentBottomNavBarItem(
      icon: const Icon(LucideIcons.house,size: 24,),
      title: ("Home"),
      iconSize: 24,
      activeColorPrimary: Constants.colorPrimary,
      inactiveColorPrimary: Colors.grey,
    ),
    PersistentBottomNavBarItem(
      icon: const Icon(LucideIcons.map,size: 24,),
      title: ("Explore"),
      iconSize: 24,
      activeColorPrimary: Colors.blue,
      inactiveColorPrimary: Colors.grey,
    ),
    PersistentBottomNavBarItem(
      icon: SvgPicture.asset("assets/icons/ic_scan.svg",height: 48,width: 48,),
      onPressed: (cxt) {
        Navigator.of(context,rootNavigator: true).pushNamed(QRScanScreen.routeName);
      },
      activeColorPrimary: Colors.blue,
      inactiveColorPrimary: Colors.grey,
    ),
    PersistentBottomNavBarItem(
      icon: const Icon(LucideIcons.creditCard,size: 24,),
      title: ("Wallet"),
      iconSize: 24,
      activeColorPrimary: Colors.blue,
      inactiveColorPrimary: Colors.grey,
    ),
    PersistentBottomNavBarItem(
      icon: const Icon(LucideIcons.user,size: 24,),
      title: ("Profile"),
      iconSize: 24,
      activeColorPrimary: Colors.blue,
      inactiveColorPrimary: Colors.grey,
    ),
  ];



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