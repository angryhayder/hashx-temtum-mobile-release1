import 'dart:convert';
import 'package:tourist/models/app_exception.dart';
import 'package:tourist/models/config/config.dart';
import 'package:tourist/models/conversion_rates/conversion_rates.dart';
import 'package:tourist/utils/api_client.dart';
import 'package:tourist/utils/endpoints.dart';

class ConfigService {
  Future<Config> getConfig() async {
    final result = await ApiClient.get(Endpoints.config, isAuthRequired: false);

    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return Config.fromJson(data['result']);
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }

  Future<List<ConversionRates>> getConversionRates() async {
    final result = await ApiClient.get(
      Endpoints.conversionRates,
      isAuthRequired: false,
    );

    final data = json.decode(result.body);

    if (result.statusCode == 200) {
      return (data['result'] as List)
          .map((conversion) => ConversionRates.fromJson(conversion))
          .toList();
    } else {
      throw AppException(
        errorCode: result.statusCode,
        message: data['error'] ?? "Unknown Error!",
      );
    }
  }
}
