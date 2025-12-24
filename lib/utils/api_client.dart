import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:logging/logging.dart';

class ApiClient {
  static final _logger = Logger("Api Client");
  static final apiBaseUrl = dotenv.env['API_BASE_URL']!;

  ApiClient._();

  static Future<http.Response> get(
    String endpoint, {
    required bool isAuthRequired,
    Map<String, String>? headers,
    Map<String, String>? queryParams,
  }) async {
    final uri = Uri.parse(
      apiBaseUrl + endpoint,
    ).replace(queryParameters: queryParams);
    _logger.info("GET: $uri");

    return http.get(
      uri,
      headers: {
        ...headers ?? {},
        ...await _headers(isAuthRequired: isAuthRequired),
      },
    );
  }

  static Future<http.Response> post(
    String endpoint, {
    required bool isAuthRequired,
    Map<String, String>? headers,
    Map<String, dynamic>? body,
  }) async {
    final url = apiBaseUrl + endpoint;
    _logger.info("POST: $url");
    return http.post(
      Uri.parse(url),
      headers: {
        ...headers ?? {},
        ...await _headers(isAuthRequired: isAuthRequired),
      },
      body: json.encode(body),
    );
  }

  static Future<http.Response> put(
    String endpoint, {
    required bool isAuthRequired,
    Map<String, String>? headers,
    Map<String, dynamic>? body,
  }) async {
    final url = apiBaseUrl + endpoint;
    _logger.info("PUT: $url");
    return http.put(
      Uri.parse(url),
      headers: {
        ...headers ?? {},
        ...await _headers(isAuthRequired: isAuthRequired),
      },
      body: json.encode(body),
    );
  }

  static Future<http.Response> delete(
    String endpoint, {
    required bool isAuthRequired,
    Map<String, String>? headers,
  }) async {
    final url = apiBaseUrl + endpoint;
    _logger.info("DELETE: $url");
    return http.delete(
      Uri.parse(url),
      headers: {
        ...headers ?? {},
        ...await _headers(isAuthRequired: isAuthRequired),
      },
    );
  }

  static Future<Map<String, String>> _headers({
    required bool isAuthRequired,
  }) async {
    const defaultHeaders = {"Content-Type": "application/json"};

    if (isAuthRequired) {
      final accessToken = await GetIt.I.get<FlutterSecureStorage>().read(
        key: "access_token",
      );

      return {...defaultHeaders, 'Authorization': 'Bearer $accessToken'};
    }

    return defaultHeaders;
  }
}
