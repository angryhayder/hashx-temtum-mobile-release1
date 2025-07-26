import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:tourist/data/config/config.dart';
import 'package:tourist/services/config_service.dart';

class ConfigNotifier with ChangeNotifier {
  final _configService = GetIt.I.get<ConfigService>();
  Config? config;

  Future<void> load() async {
    config = await _configService.getConfig();
    notifyListeners();
  }
}
