import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tourist/utils/constants.dart';
import 'package:tourist/screens/authentication/views/login_screen.dart';
import 'package:tourist/widgets/custome_message.dart';
import 'package:upgrader/upgrader.dart';

import '../../../../screens/authentication/views/register_screen.dart';

class WelcomeScreen extends StatefulWidget {
  static const routeName = "welcome_page";
  const WelcomeScreen({super.key});

  @override
  State<StatefulWidget> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Constants.colorWhite,
      body: MyForcedUpdateAlert(
        upgrader: Upgrader(
          durationUntilAlertAgain: Duration.zero,
          messages: CustomMessages(),
        ),
        child: SafeArea(
          child: Column(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.6,
                child: Stack(
                  children: [
                    Positioned.fill(
                      // fills entire parent SizedBox
                      child: Container(
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                              "assets/images/pattern_lagoon_blue.png",
                            ),
                            repeat: ImageRepeat.repeat,
                          ),
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.center,
                      child: Image.asset(
                        "assets/images/welcome.png",
                        fit: BoxFit.cover,
                        height: MediaQuery.of(context).size.height * 0.45 +
                            1, // add 1px
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Image.asset("assets/images/logoa.png", width: 40),
                          const SizedBox(width: 4),
                          const Text(
                            "Welcome to the Temtum Tswana",
                            style: TextStyle(
                              color: Constants.colorGray,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "Explore the nearby restaurant, shop, hotels, transport and more, pay with one tap and get discounted offer.",
                        style: TextStyle(
                          color: Constants.colorBlack,
                          fontSize: 18,
                        ),
                      ),
                      const Spacer(),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Constants.colorPrimary,
                            shape: const RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(40)),
                            ),
                          ),
                          onPressed: () {
                            Navigator.of(
                              context,
                              rootNavigator: true,
                            ).pushReplacementNamed(RegisterScreen.routeName);
                          },
                          child: const Text(
                            "Continue",
                            style: TextStyle(color: Constants.colorWhite),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Already have an account? ",
                            style: TextStyle(
                              color: Constants.colorBlack,
                              fontSize: 16,
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              Navigator.of(
                                context,
                                rootNavigator: true,
                              ).pushReplacementNamed(LoginScreen.routeName);
                            },
                            child: const Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 4,
                              ),
                              child: Text(
                                "Login",
                                style: TextStyle(
                                  color: Constants.colorPrimary,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
