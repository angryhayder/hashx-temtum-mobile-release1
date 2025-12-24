import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tourist/screens/authentication/providers/auth_notifier.dart';
import 'package:tourist/models/app_exception.dart';
import 'package:tourist/screens/kyc/views/kyc_screen.dart';
import 'package:tourist/utils/toast_utils.dart';

class RegisterNotifier with ChangeNotifier {
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  Future<void> register(
    BuildContext context, {
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();

      final auth = context.read<Auth>();

      await auth.register(email: email, phone: phone, password: password);
      ToastUtils.show("User registered successfully!");
      if (context.mounted) {
        Navigator.of(
          context,
          rootNavigator: true,
        ).pushReplacementNamed(KycScreen.routeName);
      }
    } catch (e) {
      print(e.toString());
      ToastUtils.show(
        e is SocketException
            ? "Unable to reach the server. Check your internet connection!"
            : e is AppException
            ? e.message
            : "Unknown error!",
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
