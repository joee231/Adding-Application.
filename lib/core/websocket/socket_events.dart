enum SocketEventType {
  connected,
  disconnected,
  reconnecting,
  newQuestion,
  timerUpdate,
  playerAnswer,
  answerResult,
  nextQuestion,
  quizFinished,
  error
}

class SocketEvent {
  final SocketEventType type;
  final dynamic data;

  SocketEvent({required this.type, this.data});
}
