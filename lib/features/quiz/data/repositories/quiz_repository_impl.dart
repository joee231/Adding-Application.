import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/services/token_manager.dart';
import '../../../../core/websocket/socket_manager.dart';
import '../../domain/entities/quiz_question.dart';
import '../../domain/repositories/quiz_repository.dart';
import '../datasource/remote/quiz_remote_data_source.dart';
import '../models/quiz_question_model.dart';

@LazySingleton(as: QuizRepository)
class QuizRepositoryImpl implements QuizRepository {
  final QuizRemoteDataSource _remoteDataSource;
  final SocketManager _socketManager;
  final TokenManager _tokenManager;

  QuizRepositoryImpl(this._remoteDataSource, this._socketManager, this._tokenManager);

  @override
  Future<Either<Failure, Unit>> createQuestion(String quizCode, String content, List<Map<String, dynamic>> options) async {
    try {
      final userId = await _tokenManager.getUserId();
      if (userId == null) {
        print('DEBUG: QuizRepositoryImpl -> userId is NULL');
        return Left(AuthFailure('User ID not found. Please log in again.'));
      }
      print('DEBUG: QuizRepositoryImpl -> using userId: $userId');

      final optionModels = options.map((o) => QuizOptionModel(
        text: o['text'],
        isCorrect: o['isCorrect'] ?? false,
      )).toList();

      await _remoteDataSource.createQuestion(
        quizCode: quizCode,
        content: content,
        options: optionModels,
        userId: userId,
      );
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> connect(String quizCode) async {
    try {
      await _socketManager.connect();
      _socketManager.emit('join-quiz', {'quizCode': quizCode});
      return const Right(unit);
    } catch (e) {
      return Left(SocketFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> disconnect() async {
    _socketManager.disconnect();
    return const Right(unit);
  }

  @override
  Stream<Map<String, dynamic>> get quizEvents => _socketManager.eventStream;

  @override
  Future<Either<Failure, Unit>> submitAnswers(String quizCode, List<Map<String, dynamic>> answers) async {
    try {
      _socketManager.emit('submit-quiz', {
        'quizCode': quizCode,
        'answers': answers,
      });
      return const Right(unit);
    } catch (e) {
      return Left(SocketFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<QuizQuestion>>> getQuestions(String quizCode) async {
    try {
      final models = await _remoteDataSource.getQuestions(quizCode);
      return Right(models.map((m) => m.toEntity()).toList());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  void emit(String event, dynamic data) {
    _socketManager.emit(event, data);
  }
}
