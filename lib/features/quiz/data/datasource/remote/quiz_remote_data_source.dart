import 'package:injectable/injectable.dart';
import '../../../../../core/network/api_client.dart';
import '../../../../../core/network/api_endpoints.dart';
import '../../models/quiz_question_model.dart';

abstract class QuizRemoteDataSource {
  Future<void> createQuestion({
    required String quizCode,
    required String content,
    required List<QuizOptionModel> options,
    required String userId,
  });
  Future<List<QuizQuestionModel>> getQuestions(String quizCode);
}

@LazySingleton(as: QuizRemoteDataSource)
class QuizRemoteDataSourceImpl implements QuizRemoteDataSource {
  final ApiClient _apiClient;

  QuizRemoteDataSourceImpl(this._apiClient);

  @override
  Future<void> createQuestion({
    required String quizCode,
    required String content,
    required List<QuizOptionModel> options,
    required String userId,
  }) async {
    await _apiClient.post(
      ApiEndpoints.createQuestion(quizCode),
      data: {
        'content': content,
        'userId': userId,
        'user': userId, // Common alias
        'uid': userId, // Common alias
        'createdBy': userId,
        'creator': userId,
        'author': userId,
        'owner': userId,
        'creatorId': userId,
        'options': options.map((o) => {
          'text': o.text,
          'isCorrect': o.isCorrect,
        }).toList(),
      },
      queryParameters: {
        'userId': userId,
      },
    );
  }

  @override
  Future<List<QuizQuestionModel>> getQuestions(String quizCode) async {
    final response = await _apiClient.get(ApiEndpoints.getQuestions(quizCode));
    return (response.data['questions'] as List)
        .map((q) => QuizQuestionModel.fromJson(q))
        .toList();
  }
}
