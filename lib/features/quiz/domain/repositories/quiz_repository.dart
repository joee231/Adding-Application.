import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/quiz_question.dart';

abstract class QuizRepository {
  Future<Either<Failure, Unit>> createQuestion(String quizCode, String content, List<Map<String, dynamic>> options);
  Future<Either<Failure, Unit>> connect(String quizCode);
  Future<Either<Failure, Unit>> disconnect();
  Stream<Map<String, dynamic>> get quizEvents;
  Future<Either<Failure, Unit>> submitAnswers(String quizCode, List<Map<String, dynamic>> answers);
  Future<Either<Failure, List<QuizQuestion>>> getQuestions(String quizCode);
  void emit(String event, dynamic data);
}
