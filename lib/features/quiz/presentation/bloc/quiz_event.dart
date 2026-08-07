part of 'quiz_bloc.dart';

abstract class QuizEvent extends Equatable {
  const QuizEvent();

  @override
  List<Object?> get props => [];
}

class ConnectToRoomRequested extends QuizEvent {
  final String quizCode;
  const ConnectToRoomRequested(this.quizCode);

  @override
  List<Object?> get props => [quizCode];
}

class RequestQuizDataRequested extends QuizEvent {}

class SubmitQuizRequested extends QuizEvent {}

class AnswerSelected extends QuizEvent {
  final String questionId;
  final int optionIndex;
  const AnswerSelected(this.questionId, this.optionIndex);

  @override
  List<Object?> get props => [questionId, optionIndex];
}

class QuizEventReceived extends QuizEvent {
  final Map<String, dynamic> event;
  const QuizEventReceived(this.event);

  @override
  List<Object?> get props => [event];
}

class StartQuizRequested extends QuizEvent {}
