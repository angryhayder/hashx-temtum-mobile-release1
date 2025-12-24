import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/widgets/buttons/default_button.dart';

class ResetPasswordEmailSentScreen extends StatelessWidget {
  static const routeName = "/reset-password-email-sent";
  const ResetPasswordEmailSentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();

    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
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
                      "Check Your Email",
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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                "Follow a password recovery instructions we have just sent to your email address ",
                style: themeModel.theme.textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF485068),
                ),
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
                onPressed: Navigator.of(context).pop,
                child: const Text("Back to Login"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
