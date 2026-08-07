import 'dart:async';
import 'package:injectable/injectable.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;
import '../network/api_endpoints.dart';
import '../services/token_manager.dart';

enum SocketStatus { initial, connecting, connected, disconnected, error }

@lazySingleton
class SocketManager {
  final TokenManager _tokenManager;
  io.Socket? _socket;
  
  final _statusController = StreamController<SocketStatus>.broadcast();
  Stream<SocketStatus> get statusStream => _statusController.stream;
  
  final _eventController = StreamController<Map<String, dynamic>>.broadcast();
  Stream<Map<String, dynamic>> get eventStream => _eventController.stream;

  SocketManager(this._tokenManager);

  Future<void> connect() async {
    final token = await _tokenManager.getAccessToken();
    
    _socket = io.io(ApiEndpoints.socketUrl, io.OptionBuilder()
      .setTransports(['websocket'])
      .setAuth({'authorization': 'bearer $token'}) // Match doc requirement
      .enableAutoConnect()
      .build());

    _socket!.onConnect((_) {
      _statusController.add(SocketStatus.connected);
    });

    _socket!.onDisconnect((_) {
      _statusController.add(SocketStatus.disconnected);
    });

    _socket!.onConnectError((data) {
      _statusController.add(SocketStatus.error);
    });

    // Listen to all documented events
    final events = [
      'joined-quiz',
      'player-joined',
      'quizStarted',
      'quiz-data',
      'quiz-score',
      'quiz-error',
      'error-message',
      'player-submitted'
    ];

    for (var event in events) {
      _socket!.on(event, (data) {
        _eventController.add({'event': event, 'data': data});
      });
    }
  }

  void emit(String event, dynamic data) {
    _socket?.emit(event, data);
  }

  void disconnect() {
    _socket?.disconnect();
    _statusController.add(SocketStatus.disconnected);
  }

  void dispose() {
    disconnect();
    _statusController.close();
    _eventController.close();
  }
}
