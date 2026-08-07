import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/constants/app_spacing.dart';
import '../widgets/quiz_action_card.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xl,
            vertical: AppSpacing.xxl,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1000),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      'LiveQuiz Arena',
                      style: AppTextStyles.h1.copyWith(fontSize: 48),
                    ),
                  ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Create instances instantly or challenge yourself in an active exam room.',
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyLarge,
              ),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      if (constraints.maxWidth > 800) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            QuizActionCard(
                              title: 'Create Quiz',
                              description: 'Draft your custom questions, lock it down with a secure password, and invite your peers.',
                              icon: Icons.add,
                              onTap: () => context.push('/create'),
                              isDotted: true,
                            ),
                            const SizedBox(width: AppSpacing.xl),
                            QuizActionCard(
                              title: 'Enter a Quiz',
                              description: 'Have an entry token ready? Punch it in to initialize your live session instantly.',
                              icon: Icons.play_circle_outline,
                              onTap: () => context.push('/join'),
                              iconColor: AppColors.secondary,
                            ),
                          ],
                        );
                      } else {
                        return Column(
                          children: [
                            QuizActionCard(
                              title: 'Create Quiz',
                              description: 'Draft your custom questions, lock it down with a secure password, and invite your peers.',
                              icon: Icons.add,
                              onTap: () => context.push('/create'),
                              isDotted: true,
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            QuizActionCard(
                              title: 'Enter a Quiz',
                              description: 'Have an entry token ready? Punch it in to initialize your live session instantly.',
                              icon: Icons.play_circle_outline,
                              onTap: () => context.push('/join'),
                              iconColor: AppColors.secondary,
                            ),
                          ],
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
