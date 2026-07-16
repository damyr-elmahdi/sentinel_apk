import 'dart:async';

import 'package:stomp_dart_client/stomp_dart_client.dart';

import '../config/app_config.dart';
import '../storage/token_storage.dart';

/// Thin wrapper around STOMP-over-WebSocket used for live telemetry,
/// alerts and presence updates pushed by the backend.
class WsClient {
  WsClient(this._tokenStorage);

  final TokenStorage _tokenStorage;
  StompClient? _client;

  Future<void> connect() async {
    final token = await _tokenStorage.read();
    final completer = Completer<void>();

    _client = StompClient(
      config: StompConfig(
        url: AppConfig.wsUrl,
        stompConnectHeaders: {if (token != null) 'Authorization': 'Bearer $token'},
        onConnect: (_) => completer.complete(),
        onWebSocketError: (error) {
          if (!completer.isCompleted) completer.completeError(error);
        },
      ),
    );
    _client!.activate();
    return completer.future;
  }

  /// Subscribes to a STOMP destination, e.g. `/topic/zones/{zoneId}/telemetry`
  /// or `/topic/alerts`. Returns an unsubscribe callback.
  StompUnsubscribe? subscribe(String destination, void Function(StompFrame) onFrame) {
    return _client?.subscribe(destination: destination, callback: onFrame);
  }

  void disconnect() => _client?.deactivate();
}
