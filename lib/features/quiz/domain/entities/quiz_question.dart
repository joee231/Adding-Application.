import 'package:equatable/equatable.dart';

class QuizQuestion extends Equatable {
  final String id;
  final String text;
  final List<String> options;
  final int? correctAnswerIndex;
  final int durationSeconds;

  const QuizQuestion({
    required this.id,
    required this.text,
    required this.options,
    this.correctAnswerIndex,
    required this.durationSeconds,
  });

  @override
  List<Object?> get props => [id, text, options, correctAnswerIndex, durationSeconds];
}
