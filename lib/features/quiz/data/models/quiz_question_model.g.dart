// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_question_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$QuizOptionModelImpl _$$QuizOptionModelImplFromJson(
  Map<String, dynamic> json,
) => _$QuizOptionModelImpl(
  id: json['id'] as String?,
  text: json['text'] as String,
  isCorrect: json['isCorrect'] as bool? ?? false,
);

Map<String, dynamic> _$$QuizOptionModelImplToJson(
  _$QuizOptionModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'text': instance.text,
  'isCorrect': instance.isCorrect,
};

_$QuizQuestionModelImpl _$$QuizQuestionModelImplFromJson(
  Map<String, dynamic> json,
) => _$QuizQuestionModelImpl(
  questionNumber: (json['questionNumber'] as num?)?.toInt(),
  content: json['content'] as String,
  options: (json['options'] as List<dynamic>)
      .map((e) => QuizOptionModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  quizCode: json['quizCode'] as String?,
  userId: json['userId'] as String?,
);

Map<String, dynamic> _$$QuizQuestionModelImplToJson(
  _$QuizQuestionModelImpl instance,
) => <String, dynamic>{
  'questionNumber': instance.questionNumber,
  'content': instance.content,
  'options': instance.options,
  'quizCode': instance.quizCode,
  'userId': instance.userId,
};
