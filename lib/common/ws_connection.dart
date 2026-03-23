import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:tourist/models/ws_response/ws_response.dart';
import 'package:web_socket_channel/io.dart';

class WsConnection {
  final void Function(EventType) onEventReceived;

  WsConnection(this.onEventReceived);

  final wsUrl = dotenv.env['WS_URL']!;
  IOWebSocketChannel? _channel;

  String? _accessToken;

  bool get isInitialized => _accessToken != null;

  Future<void> disconnect() async {
    try {
      _accessToken = null;

      if (_channel != null) {
        try {
          await _channel!.sink.close().timeout(
            const Duration(seconds: 1),
            onTimeout: () {
              debugPrint('Close handshake timed out');
            },
          );
        } catch (e) {
          debugPrint('Error closing WebSocket sink: $e');
        } finally {
          _channel = null; // ensure it won't be reused
        }
      } else {
        debugPrint('No active WebSocket channel to close');
      }
    } catch (e, s) {
      debugPrint('Disconnect error: $e');
      debugPrint('$s');
    }
  }

  Future<void> connect(String accessToken) async {
    await disconnect();

    _accessToken = accessToken;

    // Fix WebSocket URL: remove trailing # and ensure ws:// or wss:// protocol
    String fixedUrl = wsUrl.trim();
    // Remove trailing # if present
    if (fixedUrl.endsWith('#')) {
      fixedUrl = fixedUrl.substring(0, fixedUrl.length - 1);
    }
    // Convert http:// to ws:// and https:// to wss://
    if (fixedUrl.startsWith('http://')) {
      fixedUrl = fixedUrl.replaceFirst('http://', 'ws://');
    } else if (fixedUrl.startsWith('https://')) {
      fixedUrl = fixedUrl.replaceFirst('https://', 'wss://');
    }
    // Ensure it starts with ws:// or wss://
    if (!fixedUrl.startsWith('ws://') && !fixedUrl.startsWith('wss://')) {
      fixedUrl = 'ws://$fixedUrl';
    }

    debugPrint('Connecting to WebSocket: $fixedUrl');

    try {
      _channel = IOWebSocketChannel.connect(
        fixedUrl,
        headers: {
          'Content-type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $_accessToken',
        },
      );

      _channel?.stream.listen(
        (dynamic raw) {
          try {
            final data = json.decode(raw);
            final event = WsResponse.fromJson(data);
            onEventReceived(event.event);
          } catch (e) {
            debugPrint('Error parsing WebSocket message: $e');
          }
        },
        onDone: () {
          debugPrint('WebSocket connection closed');
        },
        onError: (error) {
          debugPrint('WebSocket error: $error');
          // Only retry if we still have an access token
          if (_accessToken != null) {
            Future.delayed(const Duration(seconds: 4), () {
              if (_accessToken != null) {
                connect(_accessToken!);
              }
            });
          }
        },
        cancelOnError: false,
      );
    } catch (e) {
      debugPrint('Failed to connect WebSocket: $e');
      // Don't retry on connection failure, let the error handler manage retries
    }
  }
}