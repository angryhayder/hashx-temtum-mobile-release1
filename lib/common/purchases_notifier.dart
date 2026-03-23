import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get_it/get_it.dart';
import 'package:tourist/models/app_exception.dart';
import 'package:tourist/services/tx_service.dart';
import 'package:tourist/utils/toast_utils.dart';
import 'package:tourist/widgets/dialogs/loading_dialog.dart';

class PurchasesNotifier with ChangeNotifier {
  final _txService = GetIt.I.get<TxService>();
  final _stripe = Stripe.instance;

  Future<int> purchase(
    BuildContext context, {
    required String amount,
    required String paymentMethodId,
  }) async {
    try {
      LoadingDialog.create(context);

      print("Before stripe");
      print(amount);
      print(paymentMethodId);

      final clientSecret = await _txService.purchase(amount: double.parse(amount), paymentMethodId: paymentMethodId);

      print("After purchase");
      print(clientSecret);
      await _stripe.confirmPayment(paymentIntentClientSecret: clientSecret['client_secret']);
      print("After confirmation");

      ToastUtils.show("Payment made successfully!");
      return clientSecret['tx_id'];
    } on StripeException catch (e) {
      if (e.error.code == FailureCode.Failed) {
        ToastUtils.show("Card not accepted. Please verify your card!");
      } else if (e.error.code == FailureCode.Timeout) {
        ToastUtils.show("Timeout while trying to pay!");
      }
      return -1;
    } catch (e) {

      print(e);

      ToastUtils.show(
        e is SocketException
            ? "Unable to reach the server. Check your internet connection!"
            : e is AppException
                ? e.message
                : "Unknown error!",
      );
      if (context.mounted) Navigator.of(context,rootNavigator: true).pop();
      return -1;
    }
  }
}
