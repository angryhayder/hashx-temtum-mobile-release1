import 'dart:convert';
import 'package:tourist/data/app_exception.dart';
import 'package:tourist/data/config/config.dart';
import 'package:tourist/utils/api_client.dart';
import 'package:tourist/utils/endpoints.dart';

class ConfigService {
  Future<Config> getConfig() async {
    final result = await ApiClient.get(Endpoints.config, isAuthRequired: false);

    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return Config.fromJson(data['result']);
    } else {
      throw AppException(errorCode: result.statusCode, message: data['error'] ?? "Unknown Error!");
    }
  }
}
