part of 'quiz_bloc.dart';

enum QuizStatus { initial, connecting, connected, quizStarted, inProgress, finished, error }

class QuizState extends Equatable {
  final QuizStatus status;
  final String? quizCode;
  final List<QuizQuestion> questions;
  final QuizQuestion? currentQuestion;
  final Map<String, int> selectedAnswers; // questionId -> optionIndex
  final String? errorMessage;
  final Map<String, dynamic>? result;

  const QuizState({
    this.status = QuizStatus.initial,
    this.quizCode,
    this.questions = const [],
    this.currentQuestion,
    this.selectedAnswers = const {},
    this.errorMessage,
    this.result,
  });

  QuizState copyWith({
    QuizStatus? status,
    String? quizCode,
    List<QuizQuestion>? questions,
    QuizQuestion? currentQuestion,
    Map<String, int>? selectedAnswers,
    String? errorMessage,
    Map<String, dynamic>? result,
  }) {
    return QuizState(
      status: status ?? this.status,
      quizCode: quizCode ?? this.quizCode,
      questions: questions ?? this.questions,
      currentQuestion: currentQuestion ?? this.currentQuestion,
      selectedAnswers: selectedAnswers ?? this.selectedAnswers,
      errorMessage: errorMessage ?? this.errorMessage,
      result: result ?? this.result,
    );
  }

  @override
  List<Object?> get props => [
        status,
        quizCode,
        questions,
        currentQuestion,
        selectedAnswers,
        errorMessage,
        result,
      ];
}
