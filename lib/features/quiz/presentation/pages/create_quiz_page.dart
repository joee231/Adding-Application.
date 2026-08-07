import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../domain/repositories/quiz_repository.dart';
import '../../../../injection/injection.dart';

class CreateQuizPage extends StatefulWidget {
  const CreateQuizPage({super.key});

  @override
  State<CreateQuizPage> createState() => _CreateQuizPageState();
}

class _CreateQuizPageState extends State<CreateQuizPage> {
  final _quizCodeController = TextEditingController();
  final _questionController = TextEditingController();
  final List<TextEditingController> _optionControllers = [
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
  ];
  int _correctIndex = 0;
  bool _isLoading = false;
  int _questionCount = 0;

  Future<void> _addQuestion() async {
    if (_quizCodeController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Enter Quiz Code first')));
      return;
    }
    if (_questionController.text.isEmpty || _optionControllers.any((c) => c.text.isEmpty)) {
      return;
    }

    setState(() => _isLoading = true);
    
    final options = List.generate(4, (index) => {
      'text': _optionControllers[index].text,
      'isCorrect': index == _correctIndex,
    });

    final result = await getIt<QuizRepository>().createQuestion(
      _quizCodeController.text,
      _questionController.text,
      options,
    );

    setState(() => _isLoading = false);

    result.fold(
      (failure) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(failure.message))),
      (_) {
        setState(() => _questionCount++);
        _questionController.clear();
        for (var c in _optionControllers) {
          c.clear();
        }
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Question added!')));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Quiz')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTextField(
              label: 'Quiz Code',
              hintText: 'Enter unique code (e.g. MYQUIZ123)',
              controller: _quizCodeController,
            ),
            const Divider(height: AppSpacing.xxl),
            Text('Add Question #${_questionCount + 1}', style: AppTextStyles.h2),
            const SizedBox(height: AppSpacing.md),
            CustomTextField(
              hintText: 'Enter question text',
              controller: _questionController,
            ),
            const SizedBox(height: AppSpacing.lg),
            ...List.generate(4, (index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: Row(
                  children: [
                    Radio<int>(
                      value: index,
                      groupValue: _correctIndex,
                      onChanged: (val) => setState(() => _correctIndex = val!),
                    ),
                    Expanded(
                      child: CustomTextField(
                        hintText: 'Option ${String.fromCharCode(65 + index)}',
                        controller: _optionControllers[index],
                      ),
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: AppSpacing.lg),
            PrimaryButton(
              text: 'Save Question',
              backgroundColor: AppColors.secondary,
              isLoading: _isLoading,
              onPressed: _addQuestion,
            ),
            const SizedBox(height: AppSpacing.xl),
            if (_questionCount > 0)
              PrimaryButton(
                text: 'Finish and Launch Room',
                onPressed: () => context.push('/quiz/${_quizCodeController.text}'),
              ),
          ],
        ),
      ),
    );
  }
}
