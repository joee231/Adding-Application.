import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/custom_text_field.dart';

class EnterTokenPage extends StatefulWidget {
  const EnterTokenPage({super.key});

  @override
  State<EnterTokenPage> createState() => _EnterTokenPageState();
}

class _EnterTokenPageState extends State<EnterTokenPage> {
  final _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 450),
            padding: const EdgeInsets.all(AppSpacing.xl),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: AppRadius.roundedXl,
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withValues(alpha: 0.05),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Enter Access Token', style: AppTextStyles.h2),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Provide password configuration mapping keys provided by host.',
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.xl),
              CustomTextField(
                hintText: 'E.G., QZ-XXXXXX',
                controller: _controller,
              ),
              const SizedBox(height: AppSpacing.lg),
              PrimaryButton(
                text: 'Authenticate Room Instance',
                backgroundColor: AppColors.secondary,
                onPressed: () {
                  print('DEBUG: Join button pressed. Token: ${_controller.text}');
                  if (_controller.text.isNotEmpty) {
                    context.push('/quiz/${_controller.text}');
                  }
                },
              ),
            ],
          ),
        ),
      ),
      )
    );
  }
}
