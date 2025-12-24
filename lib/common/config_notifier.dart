import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:tourist/models/config/config.dart';
import 'package:tourist/models/conversion_rates/conversion_rates.dart';
import 'package:tourist/services/config_service.dart';

class ConfigNotifier with ChangeNotifier {
  final _configService = GetIt.I.get<ConfigService>();
  Config? config;

  List<ConversionRates> _conversionRates = [];

  double getConversionRate(String currency) {
    for (int i = 0; i < _conversionRates.length; i++) {
      if (_conversionRates.elementAt(i).currency == currency) {
        return _conversionRates.elementAt(i).rate;
      }
    }
    return 1;
  }

  Future<void> getConversionRates() async {
    _conversionRates = await _configService.getConversionRates();
    notifyListeners();
  }

  Future<void> load() async {
    config = await _configService.getConfig();
    notifyListeners();
  }
}
