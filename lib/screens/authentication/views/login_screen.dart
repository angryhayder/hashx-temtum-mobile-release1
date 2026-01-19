import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/screens/authentication/providers/login_notifier.dart';
import 'package:tourist/screens/authentication/views/forgot_password_screen.dart';
import 'package:tourist/screens/authentication/views/register_screen.dart';
import 'package:tourist/utils/validators.dart';
import 'package:tourist/widgets/buttons/default_button.dart';
import 'package:tourist/widgets/loading_indicator.dart';
import 'package:tourist/widgets/text_fields/default_text_field.dart';

class LoginScreen extends StatelessWidget {
  static const routeName = "/login";

  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
        create: (context) => LoginNotifier(),
        child: const _LoginScreen(),
      );
}

class _LoginScreen extends StatefulWidget {
  const _LoginScreen();

  @override
  State<_LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<_LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final emailFocus = FocusNode();
  final passwordFocus = FocusNode();

  bool isPasswordVisible = false;

  @override
  void initState() {
    emailFocus.addListener(() => setState(() {}));
    passwordFocus.addListener(() => setState(() {}));
    super.initState();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    emailFocus.dispose();
    passwordFocus.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    if (_formKey.currentState!.validate()) {
      final loginNotifier = context.read<LoginNotifier>();

      await loginNotifier.login(
        context,
        email: emailController.text,
        password: passwordController.text,
      );
    }
  }

  void _showSpaceWarning() {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Spaces removed automatically!"),
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();

    final loginNotifier = context.watch<LoginNotifier>();

    final bool isLoading = loginNotifier.isLoading;

    final bool hasFocus = emailFocus.hasFocus || passwordFocus.hasFocus;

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
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Text(
                    "Welcome Back!",
                    style: themeModel.theme.textTheme.displayLarge?.copyWith(
                      color: themeModel.accentColor,
                    ),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 10),
                      AnimatedSize(
                        duration: const Duration(milliseconds: 300),
                        child: hasFocus
                            ? const SizedBox()
                            : SizedBox(
                                height:
                                    MediaQuery.of(context).size.height * 0.4,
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
                                        "assets/images/login.png",
                                        fit: BoxFit.cover,
                                        height:
                                            MediaQuery.of(context).size.height *
                                                    0.45 +
                                                1, // add 1px
                                      ),
                                    ),
                                  ],
                                ),
                              ),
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
                                  enabled: !isLoading,
                                  focusNode: emailFocus,
                                  controller: emailController,
                                  textCapitalization: TextCapitalization.none,
                                  textInputAction: TextInputAction.next,
                                  keyboardType: TextInputType.emailAddress,
                                  labelText: "Email address",
                                  inputFormatters: [
                                    TextInputFormatter.withFunction(
                                        (oldValue, newValue) {
                                      if (newValue.text.contains(' ') &&
                                          !oldValue.text.contains(' ')) {
                                        _showSpaceWarning();
                                      }
                                      final cleanedText =
                                          newValue.text.replaceAll(' ', '');
                                      return TextEditingValue(
                                        text: cleanedText,
                                        selection: TextSelection.collapsed(
                                            offset: cleanedText.length),
                                      );
                                    }),
                                  ],
                                  validator: (email) {
                                    if (Validators.isValidEmail(email)) {
                                      return null;
                                    }

                                    return "Please enter a valid email.";
                                  },
                                ),
                                const SizedBox(height: 20),
                                DefaultTextField(
                                  enabled: !isLoading,
                                  focusNode: passwordFocus,
                                  controller: passwordController,
                                  textCapitalization: TextCapitalization.none,
                                  textInputAction: TextInputAction.done,
                                  keyboardType: TextInputType.text,
                                  obscureText: !isPasswordVisible,
                                  labelText: "Password",
                                  suffixIcon: IconButton(
                                    onPressed: () => setState(
                                      () => isPasswordVisible =
                                          !isPasswordVisible,
                                    ),
                                    icon: Icon(
                                      isPasswordVisible
                                          ? Icons.visibility_outlined
                                          : Icons.visibility_off,
                                      color: isPasswordVisible
                                          ? themeModel.accentColor
                                          : themeModel.secondTextColor,
                                    ),
                                  ),
                                  validator: (password) {
                                    if (Validators.isValidPassword(password)) {
                                      return null;
                                    }

                                    return "Password must be more than 7 characters long.";
                                  },
                                ),
                                const SizedBox(height: 10),
                                GestureDetector(
                                  onTap: isLoading
                                      ? null
                                      : () => Navigator.of(
                                            context,
                                            rootNavigator: true,
                                          ).pushNamed(
                                            ForgotPasswordScreen.routeName,
                                          ),
                                  behavior: HitTestBehavior.translucent,
                                  child: Align(
                                    alignment: Alignment.centerRight,
                                    child: Text(
                                      "Forgot your password?",
                                      style: themeModel
                                          .theme.textTheme.headlineSmall
                                          ?.copyWith(
                                        color: themeModel.accentColor,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: hasFocus ? 30 : 100),
                                DefaultButton(
                                  width: 250,
                                  height: 45,
                                  onPressed: isLoading ? null : submit,
                                  child: isLoading
                                      ? const LoadingIndicator()
                                      : const Text("Login"),
                                ),
                                const SizedBox(height: 10),
                                RichText(
                                  text: TextSpan(
                                    text: 'Don\'t have an account?',
                                    style:
                                        themeModel.theme.textTheme.bodyMedium,
                                    children: <TextSpan>[
                                      TextSpan(
                                        text: ' Sign up',
                                        style: TextStyle(
                                          color: themeModel.accentColor,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = isLoading
                                              ? null
                                              : () => Navigator.of(
                                                    context,
                                                    rootNavigator: true,
                                                  ).pushReplacementNamed(
                                                    RegisterScreen.routeName,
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
