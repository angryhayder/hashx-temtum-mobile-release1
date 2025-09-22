import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart' hide PaymentMethod;
import 'package:get_it/get_it.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/config_notifier.dart';
import 'package:tourist/models/payment_method/payment_method.dart';
import 'package:tourist/services/payment_methods_service.dart';
import 'package:tourist/utils/toast_utils.dart';
import 'package:tourist/widgets/dialogs/loading_dialog.dart';
import 'package:tourist/models/app_exception.dart';

class PaymentMethodsNotifier with ChangeNotifier {
  final _paymentMethodsService = GetIt.I.get<PaymentMethodsService>();

  final _stripe = Stripe.instance;

  bool _hasError = false;
  bool _isLoading = false;
  List<PaymentMethod> _paymentMethods = [];

  bool get hasError => _hasError;
  bool get isLoading => _isLoading;
  List<PaymentMethod> get paymentMethods => _paymentMethods;

  int? _userId;

  Future<void> load([int? userId]) async {
    if (userId != null) {
      if (_userId == userId) return;
      _userId = userId;
    }

    try {
      _hasError = false;
      _isLoading = true;
      notifyListeners();
      _paymentMethods = await _paymentMethodsService.getPaymentMethods();
    } catch (e) {
      _hasError = true;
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

  Future<void> reset() async {
    _isLoading = false;
    _hasError = false;
    _paymentMethods = [];
    _userId = null;
  }

  Future<void> addCard(BuildContext context) async {
    try {
      LoadingDialog.create(context);

      final configNotifier = context.read<ConfigNotifier>();

      final clientSecret = await _paymentMethodsService.addPaymentMethod();

      print("Client secret");
      print(clientSecret);
      var ss=await _stripe.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          setupIntentClientSecret: clientSecret,
          merchantDisplayName: configNotifier.config!.tokenName,
        ),
      );

      print("SSSSS");
      print(ss);

      var se =await _stripe.presentPaymentSheet();

      print("SERRRR");
      print(se);

      ToastUtils.show("Card added successfully!");
    } on StripeException catch (e) {
      if (e.error.code == FailureCode.Failed) {
        ToastUtils.show("Card not accepted. Please verify your card!");
      } else if (e.error.code == FailureCode.Timeout) {
        ToastUtils.show("Timeout while trying to save the card!");
      }
    } catch (e) {
      ToastUtils.show(
        e is SocketException
            ? "Unable to reach the server. Check your internet connection!"
            : e is AppException
                ? e.message
                : "Unknown error!",
      );
    } finally {
      if (context.mounted) Navigator.pop(context);
    }
  }
}
