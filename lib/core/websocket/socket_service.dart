import 'dart:async';
import 'package:injectable/injectable.dart';
import 'socket_events.dart';

abstract class SocketService {
  Stream<SocketEvent> get eventStream;
  void connect(String url);
  void disconnect();
  void send(String event, dynamic data);
}

@LazySingleton(as: SocketService)
class MockSocketServiceImpl implements SocketService {
  final _eventController = StreamController<SocketEvent>.broadcast();
  Timer? _mockTimer;

  @override
  Stream<SocketEvent> get eventStream => _eventController.stream;

  @override
  void connect(String url) {
    // TODO(Backend): Replace mock websocket with production websocket endpoint.
    _eventController.add(SocketEvent(type: SocketEventType.connected));
    _simulateEvents();
  }

  @override
  void disconnect() {
    _mockTimer?.cancel();
    _eventController.add(SocketEvent(type: SocketEventType.disconnected));
  }

  @override
  void send(String event, dynamic data) {
    print('Mock Socket Send: \$event with data: \$data');
  }

  void _simulateEvents() {
    // Mocking real-time behavior for development
    _mockTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timer.tick % 30 == 0) {
        _eventController.add(SocketEvent(type: SocketEventType.newQuestion, data: {
          'id': 'q_\${timer.tick}',
          'text': 'Sample Question from Mock Server?',
          'options': ['A', 'B', 'C'],
          'timer': 30,
        }));
      } else {
        _eventController.add(SocketEvent(type: SocketEventType.timerUpdate, data: 30 - (timer.tick % 30)));
      }
    });
  }
}
