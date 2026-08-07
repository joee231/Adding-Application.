import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/quiz_question.dart';

part 'quiz_question_model.freezed.dart';
part 'quiz_question_model.g.dart';

@freezed
class QuizOptionModel with _$QuizOptionModel {
  const factory QuizOptionModel({
    String? id,
    required String text,
    @Default(false) bool isCorrect,
  }) = _QuizOptionModel;

  factory QuizOptionModel.fromJson(Map<String, dynamic> json) =>
      _$QuizOptionModelFromJson(json);
}

@freezed
class QuizQuestionModel with _$QuizQuestionModel {
  const factory QuizQuestionModel({
    int? questionNumber,
    required String content,
    required List<QuizOptionModel> options,
    String? quizCode,
    String? userId,
  }) = _QuizQuestionModel;

  factory QuizQuestionModel.fromJson(Map<String, dynamic> json) =>
      _$QuizQuestionModelFromJson(json);

  const QuizQuestionModel._();

  QuizQuestion toEntity() => QuizQuestion(
    id: questionNumber?.toString() ?? '',
    text: content,
    options: options.map((e) => e.text).toList(),
    durationSeconds: 30, // Default duration
  );
}
