import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../injection/injection.dart';
import '../bloc/quiz_bloc.dart';
import '../widgets/answer_tile.dart';

class QuizSessionPage extends StatelessWidget {
  final String roomToken;

  const QuizSessionPage({super.key, required this.roomToken});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<QuizBloc>()..add(ConnectToRoomRequested(roomToken)),
      child: Scaffold(
        body: Center(
          child: BlocBuilder<QuizBloc, QuizState>(
            builder: (context, state) {
              if (state.status == QuizStatus.connecting) {
                return const CircularProgressIndicator();
              }
              if (state.status == QuizStatus.error) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Error: ${state.errorMessage}', style: AppTextStyles.bodyLarge.copyWith(color: AppColors.error)),
                    const SizedBox(height: AppSpacing.lg),
                    PrimaryButton(text: 'Try Again', width: 200, onPressed: () => context.read<QuizBloc>().add(ConnectToRoomRequested(roomToken))),
                  ],
                );
              }
              
              if (state.status == QuizStatus.connected) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Room Code: ${state.quizCode}', style: AppTextStyles.h2),
                    const SizedBox(height: AppSpacing.md),
                    Text('Waiting for host to start...', style: AppTextStyles.bodyMedium),
                    const SizedBox(height: AppSpacing.xl),
                    // Host can start, candidate can request
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        PrimaryButton(
                          text: 'Start Quiz (Host)',
                          width: 180,
                          onPressed: () => context.read<QuizBloc>().add(StartQuizRequested()),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        PrimaryButton(
                          text: 'Enter Room (Candidate)',
                          width: 180,
                          backgroundColor: AppColors.secondary,
                          onPressed: () => context.read<QuizBloc>().add(RequestQuizDataRequested()),
                        ),
                      ],
                    ),
                  ],
                );
              }

              if (state.status == QuizStatus.finished) {
                final score = state.result?['score'] ?? 0;
                final total = state.result?['total'] ?? 0;
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Quiz Finished!', style: AppTextStyles.h1),
                    const SizedBox(height: AppSpacing.lg),
                    Text('Score: $score / $total', style: AppTextStyles.h2),
                    const SizedBox(height: AppSpacing.xl),
                    PrimaryButton(
                      text: 'Back to Home',
                      width: 200,
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                );
              }

              if (state.questions.isEmpty) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircularProgressIndicator(),
                    const SizedBox(height: AppSpacing.lg),
                    const Text('Loading questions...'),
                  ],
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(AppSpacing.lg),
                itemCount: state.questions.length + 1,
                itemBuilder: (context, index) {
                  if (index == state.questions.length) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
                      child: PrimaryButton(
                        text: 'Submit Quiz Answers',
                        onPressed: () => context.read<QuizBloc>().add(SubmitQuizRequested()),
                      ),
                    );
                  }

                  final question = state.questions[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: AppSpacing.xl),
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: AppRadius.roundedLg,
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Question ${index + 1}', style: AppTextStyles.label.copyWith(color: AppColors.primary)),
                        const SizedBox(height: AppSpacing.sm),
                        Text(question.text, style: AppTextStyles.h3),
                        const SizedBox(height: AppSpacing.lg),
                        ...List.generate(question.options.length, (optIndex) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                            child: AnswerTile(
                              letter: String.fromCharCode(65 + optIndex),
                              text: question.options[optIndex],
                              isSelected: state.selectedAnswers[question.id] == optIndex,
                              onTap: () => context.read<QuizBloc>().add(AnswerSelected(question.id, optIndex)),
                            ),
                          );
                        }),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
