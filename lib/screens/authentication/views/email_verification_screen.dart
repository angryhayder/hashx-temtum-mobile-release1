import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/screens/kyc/views/kyc_screen.dart';
import 'package:tourist/widgets/buttons/default_button.dart';

class EmailVerificationScreen extends StatelessWidget {
  static const routeName = "/email-verification";
  const EmailVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();

    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Text(
                "Verify Your Email",
                style: themeModel.theme.textTheme.displayLarge?.copyWith(color: themeModel.accentColor),
                textAlign: TextAlign.center,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                "We have just sent you a message to your email address. Please check your inbox.",
                style: themeModel.theme.textTheme.bodyMedium?.copyWith(color: const Color(0xFF485068)),
                textAlign: TextAlign.center,
              ),
            ),
            Expanded(
              child: Center(
                child: Container(
                  margin: const EdgeInsets.all(20),
                  height: height / 4,
                  child: SvgPicture.asset(
                    "assets/images/email_sent.svg",
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.fitHeight,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(40),
              child: DefaultButton(
                width: 250,
                height: 45,
                onPressed: () => Navigator.of(context,rootNavigator: true).pushReplacementNamed(KycScreen.routeName),
                child: const Text("Done"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
