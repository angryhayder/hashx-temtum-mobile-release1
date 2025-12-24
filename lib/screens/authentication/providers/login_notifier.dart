import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tourist/screens/authentication/providers/auth_notifier.dart';
import 'package:tourist/common/config_notifier.dart';
import 'package:tourist/models/app_exception.dart';
import 'package:tourist/utils/toast_utils.dart';

import '../../main_container/views/main_container.dart';

class LoginNotifier with ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> login(
    BuildContext context, {
    required String email,
    required String password,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();

      final auth = context.read<Auth>();
      final configNotifier = context.read<ConfigNotifier>();

      await auth.login(email: email, password: password);

      await configNotifier.load();
      await configNotifier.getConversionRates();

      ToastUtils.show("User login successfully!");
      if (context.mounted) {
        Navigator.of(
          context,
          rootNavigator: true,
        ).pushReplacementNamed(MainContainer.routeName);
      }
    } catch (e) {
      print(e);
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
