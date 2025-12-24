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

    _channel = IOWebSocketChannel.connect(
      wsUrl,
      headers: {
        'Content-type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $_accessToken',
      },
    );

    _channel?.stream.listen(
      (dynamic raw) {
        final data = json.decode(raw);

        final event = WsResponse.fromJson(data);

        onEventReceived(event.event);
      },
      onDone: () async {},
      onError: (error) async {
        await Future.delayed(const Duration(seconds: 4));
        connect(accessToken);
      },
    );
  }
}