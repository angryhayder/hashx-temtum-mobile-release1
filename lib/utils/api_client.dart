import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:logging/logging.dart';

class ApiClient {
  static final _logger = Logger("Api Client");
  static final apiBaseUrl = dotenv.env['API_BASE_URL']!;

  ApiClient._();

  static void _logApiCall(String method, Uri url,
      {Map<String, String>? requestHeaders,
      Object? requestBody,
      http.Response? response}) {
    if (!kDebugMode) return;

    final buffer = StringBuffer();
    buffer.writeln('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    buffer.writeln('API Call: $method $url');
    buffer.writeln('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');

    if (requestHeaders != null && requestHeaders.isNotEmpty) {
      final safeHeaders = Map<String, String>.from(requestHeaders);
      if (safeHeaders.containsKey('Authorization')) {
        safeHeaders['Authorization'] = 'Bearer ***REDACTED***';
      }
      buffer.writeln('Headers: ${json.encode(safeHeaders)}');
    }

    if (requestBody != null) {
      final bodyStr =
          requestBody is String ? requestBody : json.encode(requestBody);
      buffer.writeln('Request Body: $bodyStr');
    }

    if (response != null) {
      buffer.writeln('Response Status: ${response.statusCode}');
      buffer.writeln('Response Headers: ${response.headers}');

      final body = response.body;
      if (body.isNotEmpty) {
        final contentType = response.headers['content-type'] ?? '';
        if (contentType.contains('json') ||
            (body.trim().startsWith('{') || body.trim().startsWith('['))) {
          try {
            final decoded = json.decode(body);
            buffer.writeln('Response Body (JSON):');
            buffer.writeln(const JsonEncoder.withIndent('  ').convert(decoded));
          } catch (_) {
            buffer.writeln('Response Body (raw): $body');
          }
        } else if (body.trim().toLowerCase().startsWith('<!')) {
          buffer.writeln('Response Body (HTML):');
          buffer.writeln(body.length > 2000 ? '${body.substring(0, 2000)}...[truncated ${body.length} chars]' : body);
        } else {
          buffer.writeln('Response Body: $body');
        }
      } else {
        buffer.writeln('Response Body: (empty)');
      }
    }
    buffer.writeln('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');

    _logger.info(buffer.toString());
    debugPrint(buffer.toString());
  }

  static Future<http.Response> get(
    String endpoint, {
    required bool isAuthRequired,
    Map<String, String>? headers,
    Map<String, String>? queryParams,
  }) async {
    final uri = Uri.parse(apiBaseUrl + endpoint)
        .replace(queryParameters: queryParams);
    final requestHeaders = {
      ...headers ?? {},
      ...await _headers(isAuthRequired: isAuthRequired),
    };

    final response = await http.get(uri, headers: requestHeaders);
    _logApiCall('GET', uri, requestHeaders: requestHeaders, response: response);
    return response;
  }

  static Future<http.Response> post(
    String endpoint, {
    required bool isAuthRequired,
    Map<String, String>? headers,
    Map<String, dynamic>? body,
  }) async {
    final url = apiBaseUrl + endpoint;
    final uri = Uri.parse(url);
    final requestHeaders = {
      ...headers ?? {},
      ...await _headers(isAuthRequired: isAuthRequired),
    };
    final encodedBody = body != null ? json.encode(body) : null;

    final response = await http.post(
      uri,
      headers: requestHeaders,
      body: encodedBody,
    );
    _logApiCall('POST', uri,
        requestHeaders: requestHeaders,
        requestBody: encodedBody,
        response: response);
    return response;
  }

  static Future<http.Response> put(
    String endpoint, {
    required bool isAuthRequired,
    Map<String, String>? headers,
    Map<String, dynamic>? body,
  }) async {
    final url = apiBaseUrl + endpoint;
    final uri = Uri.parse(url);
    final requestHeaders = {
      ...headers ?? {},
      ...await _headers(isAuthRequired: isAuthRequired),
    };
    final encodedBody = body != null ? json.encode(body) : null;

    final response = await http.put(
      uri,
      headers: requestHeaders,
      body: encodedBody,
    );
    _logApiCall('PUT', uri,
        requestHeaders: requestHeaders,
        requestBody: encodedBody,
        response: response);
    return response;
  }

  static Future<http.Response> delete(
    String endpoint, {
    required bool isAuthRequired,
    Map<String, String>? headers,
  }) async {
    final url = apiBaseUrl + endpoint;
    final uri = Uri.parse(url);
    final requestHeaders = {
      ...headers ?? {},
      ...await _headers(isAuthRequired: isAuthRequired),
    };

    final response = await http.delete(uri, headers: requestHeaders);
    _logApiCall('DELETE', uri,
        requestHeaders: requestHeaders, response: response);
    return response;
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
