import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/screens/authentication/providers/register_notifier.dart';
import 'package:tourist/screens/authentication/views/login_screen.dart';
import 'package:tourist/utils/validators.dart';
import 'package:tourist/widgets/buttons/default_button.dart';
import 'package:tourist/widgets/loading_indicator.dart';
import 'package:tourist/widgets/text_fields/default_text_field.dart';

class RegisterScreen extends StatelessWidget {
  static const routeName = "/register";

  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
        create: (context) => RegisterNotifier(),
        child: const _RegisterScreen(),
      );
}

class _RegisterScreen extends StatefulWidget {
  const _RegisterScreen();

  @override
  State<_RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<_RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final phoneFocus = FocusNode();
  final emailFocus = FocusNode();
  final passwordFocus = FocusNode();

  bool isPasswordVisible = false;

  @override
  void initState() {
    phoneFocus.addListener(() => setState(() {}));
    emailFocus.addListener(() => setState(() {}));
    passwordFocus.addListener(() => setState(() {}));
    super.initState();
  }

  @override
  void dispose() {
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    emailFocus.dispose();
    phoneFocus.dispose();
    passwordFocus.dispose();
    super.dispose();
  }

  void _showSpaceWarning() {
    ScaffoldMessenger.of(context).hideCurrentSnackBar(); // Clear old ones
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Spaces are not allowed. We'll format it automatically!"),
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> submit() async {
    final cleanEmail = emailController.text.trim();
    final cleanPhone = phoneController.text.replaceAll(' ', '');

    if (_formKey.currentState!.validate()) {
      final registerNotifier = context.read<RegisterNotifier>();

      await registerNotifier.register(
        context,
        email: cleanEmail,
        phone: cleanPhone,
        password: passwordController.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();

    final registerNotifier = context.watch<RegisterNotifier>();

    final bool isLoading = registerNotifier.isLoading;

    final bool hasFocus =
        phoneFocus.hasFocus || emailFocus.hasFocus || passwordFocus.hasFocus;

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
                    "Create Account!",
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
                                        "assets/images/register.png",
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
                                  focusNode: phoneFocus,
                                  controller: phoneController,
                                  textCapitalization: TextCapitalization.words,
                                  textInputAction: TextInputAction.next,
                                  keyboardType:
                                      const TextInputType.numberWithOptions(),
                                  labelText: "Phone number",
                                  inputFormatters: [
                                    TextInputFormatter.withFunction(
                                        (oldValue, newValue) {
                                      if (newValue.text.contains(' ') &&
                                          !oldValue.text.contains(' ')) {
                                        _showSpaceWarning();
                                      }
                                      // 1. Remove all spaces and any non-digit characters (except the + sign)
                                      // This allows users to paste "+1 234-567" and it becomes "+1234567"
                                      String newText = newValue.text
                                          .replaceAll(RegExp(r'[^\d+]'), '');

                                      // 2. Automatically prepend '+' if they start with a number
                                      if (newText.isNotEmpty &&
                                          !newText.startsWith('+')) {
                                        newText = '+$newText';
                                      }

                                      // 3. Ensure the '+' can't be added twice (e.g., ++44)
                                      if (newText.startsWith('++')) {
                                        newText =
                                            newText.replaceFirst('++', '+');
                                      }

                                      return TextEditingValue(
                                        text: newText,
                                        // This keeps the cursor at the end of the text so typing feels natural
                                        selection: TextSelection.collapsed(
                                            offset: newText.length),
                                      );
                                    }),
                                  ],
                                  validator: (val) {
                                    if (val == null || val.isEmpty) {
                                      return "Phone number is required";
                                    }
                                    if (!val.startsWith('+')) {
                                      return "Please include the country code starting with +";
                                    }
                                    if (val.length < 9) {
                                      return "The phone number is too short";
                                    }
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 20),
                                DefaultTextField(
                                  enabled: !isLoading,
                                  focusNode: emailFocus,
                                  controller: emailController,
                                  textCapitalization: TextCapitalization.none,
                                  textInputAction: TextInputAction.next,
                                  keyboardType: TextInputType.emailAddress,
                                  labelText: "Email address",
                                  inputFormatters: [
                                    // Automatically remove spaces from email as they type
                                    TextInputFormatter.withFunction(
                                        (oldValue, newValue) {
                                      if (newValue.text.contains(' ') &&
                                          !oldValue.text.contains(' ')) {
                                        _showSpaceWarning(); // Use the same warning you made for phone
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
                                SizedBox(height: hasFocus ? 30 : 50),
                                DefaultButton(
                                  width: 250,
                                  height: 45,
                                  onPressed: isLoading ? null : submit,
                                  child: isLoading
                                      ? const LoadingIndicator()
                                      : const Text("Let’s Get Started"),
                                ),
                                const SizedBox(height: 10),
                                RichText(
                                  text: TextSpan(
                                    text: 'Already have an account?',
                                    style:
                                        themeModel.theme.textTheme.bodyMedium,
                                    children: <TextSpan>[
                                      TextSpan(
                                        text: ' Login',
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
                                                    LoginScreen.routeName,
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
