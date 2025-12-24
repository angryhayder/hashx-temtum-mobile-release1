import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/screens/authentication/views/reset_password_email_sent_screen.dart';
import 'package:tourist/utils/validators.dart';
import 'package:tourist/widgets/buttons/default_button.dart';
import 'package:tourist/widgets/text_fields/default_text_field.dart';

class ForgotPasswordScreen extends StatefulWidget {
  static const routeName = "/forgot-password";
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();

  final emailFocus = FocusNode();

  bool isPasswordVisible = false;

  @override
  void initState() {
    emailFocus.addListener(() => setState(() {}));
    super.initState();
  }

  @override
  void dispose() {
    emailController.dispose();
    emailFocus.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    if (_formKey.currentState!.validate()) {
      Navigator.of(
        context,
        rootNavigator: true,
      ).pushReplacementNamed(ResetPasswordEmailSentScreen.routeName);
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();

    final bool hasFocus = emailFocus.hasFocus;

    final height = MediaQuery.of(context).size.height;
    return Form(
      key: _formKey,
      child: GestureDetector(
        onTap: FocusScope.of(context).unfocus,
        child: Scaffold(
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
                          "Forgot Password?",
                          style: themeModel.theme.textTheme.displayLarge
                              ?.copyWith(color: themeModel.accentColor),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    const SizedBox(width: 50),
                  ],
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40),
                        child: Text(
                          "Enter your registrated email address to receive password reset instruction.",
                          style: themeModel.theme.textTheme.bodyMedium
                              ?.copyWith(color: const Color(0xFF485068)),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      AnimatedContainer(
                        height: hasFocus ? 20 : height / 4,
                        duration: const Duration(milliseconds: 300),
                      ),
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: themeModel.secondBackgroundColor,
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(20),
                            ),
                          ),
                          child: SingleChildScrollView(
                            physics: const BouncingScrollPhysics(),
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              children: [
                                DefaultTextField(
                                  autoFocus: true,
                                  focusNode: emailFocus,
                                  controller: emailController,
                                  textCapitalization: TextCapitalization.none,
                                  textInputAction: TextInputAction.next,
                                  keyboardType: TextInputType.emailAddress,
                                  labelText: "Email address",
                                  validator: (email) {
                                    if (Validators.isValidEmail(email)) {
                                      return null;
                                    }

                                    return "Please enter a valid email.";
                                  },
                                ),
                                const SizedBox(height: 50),
                                DefaultButton(
                                  width: 250,
                                  height: 45,
                                  onPressed: submit,
                                  child: const Text("Reset Password"),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
