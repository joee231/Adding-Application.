import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/quiz_question.dart';
import '../../domain/repositories/quiz_repository.dart';

part 'quiz_event.dart';
part 'quiz_state.dart';

@injectable
class QuizBloc extends Bloc<QuizEvent, QuizState> {
  final QuizRepository _repository;
  StreamSubscription? _eventSubscription;

  QuizBloc(this._repository) : super(const QuizState()) {
    on<ConnectToRoomRequested>(_onConnectToRoomRequested);
    on<RequestQuizDataRequested>(_onRequestQuizDataRequested);
    on<AnswerSelected>(_onAnswerSelected);
    on<SubmitQuizRequested>(_onSubmitQuizRequested);
    on<QuizEventReceived>(_onQuizEventReceived);
    on<StartQuizRequested>(_onStartQuizRequested);
  }

  Future<void> _onConnectToRoomRequested(
    ConnectToRoomRequested event,
    Emitter<QuizState> emit,
  ) async {
    emit(state.copyWith(status: QuizStatus.connecting, quizCode: event.quizCode));
    
    final result = await _repository.connect(event.quizCode);
    
    result.fold(
      (failure) => emit(state.copyWith(status: QuizStatus.error, errorMessage: failure.message)),
      (_) {
        _eventSubscription?.cancel();
        _eventSubscription = _repository.quizEvents.listen((event) {
          add(QuizEventReceived(event));
        });
      },
    );
  }

  void _onStartQuizRequested(
    StartQuizRequested event,
    Emitter<QuizState> emit,
  ) {
    _repository.emit('startQuiz', {'quizCode': state.quizCode});
  }

  void _onRequestQuizDataRequested(
    RequestQuizDataRequested event,
    Emitter<QuizState> emit,
  ) {
    _repository.emit('request-quiz', {'quizCode': state.quizCode});
  }

  void _onAnswerSelected(
    AnswerSelected event,
    Emitter<QuizState> emit,
  ) {
    final updatedAnswers = Map<String, int>.from(state.selectedAnswers);
    updatedAnswers[event.questionId] = event.optionIndex;
    emit(state.copyWith(selectedAnswers: updatedAnswers));
  }

  Future<void> _onSubmitQuizRequested(
    SubmitQuizRequested event,
    Emitter<QuizState> emit,
  ) async {
    final answers = state.selectedAnswers.entries.map((e) => {
      'questionId': e.key,
      'selectedOptionIndex': e.value,
    }).toList();

    await _repository.submitAnswers(state.quizCode!, answers);
  }

  void _onQuizEventReceived(
    QuizEventReceived event,
    Emitter<QuizState> emit,
  ) {
    final eventName = event.event['event'] as String;
    final data = event.event['data'];

    switch (eventName) {
      case 'joined-quiz':
        emit(state.copyWith(status: QuizStatus.connected));
        break;
      case 'quizStarted':
        emit(state.copyWith(status: QuizStatus.quizStarted));
        break;
      case 'quiz-data':
        final questionsData = data['questions'] as List;
        final questions = questionsData.map((q) => QuizQuestion(
          id: q['id'].toString(),
          text: q['content'],
          options: (q['options'] as List).map((o) => o['text'] as String).toList(),
          durationSeconds: 30,
        )).toList();
        
        emit(state.copyWith(
          status: QuizStatus.inProgress,
          questions: questions,
          currentQuestion: questions.isNotEmpty ? questions.first : null,
        ));
        break;
      case 'quiz-score':
        emit(state.copyWith(status: QuizStatus.finished, result: data));
        break;
      case 'quiz-error':
      case 'error-message':
        final message = data is String ? data : data['message'];
        emit(state.copyWith(status: QuizStatus.error, errorMessage: message ?? 'Unknown error'));
        break;
      default:
        break;
    }
  }

  @override
  Future<void> close() {
    _eventSubscription?.cancel();
    _repository.disconnect();
    return super.close();
  }
}
