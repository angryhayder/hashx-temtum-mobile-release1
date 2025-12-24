import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/screens/authentication/views/login_screen.dart';
import 'package:tourist/widgets/buttons/default_button.dart';

class KycSuccessScreen extends StatelessWidget {
  static const routeName = "/kyc-success";
  const KycSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();

    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Text(
                "Well Done!",
                style: themeModel.theme.textTheme.displayLarge?.copyWith(
                  color: themeModel.accentColor,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Text(
                  "Your profile is now being reviewed. You can expect it to finish in the next 24 hours.",
                  style: themeModel.theme.textTheme.bodyMedium?.copyWith(
                    color: themeModel.thirdTextColor,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              Expanded(
                child: Center(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 40),
                    height: height / 3,
                    child: SvgPicture.asset(
                      "assets/images/kyc_success.svg",
                      height: double.infinity,
                      width: double.infinity,
                      fit: BoxFit.fitWidth,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(40),
                child: DefaultButton(
                  width: 250,
                  height: 45,
                  onPressed: () => Navigator.of(
                    context,
                    rootNavigator: true,
                  ).pushReplacementNamed(LoginScreen.routeName),
                  child: const Text("Go Back"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
