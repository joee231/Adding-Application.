import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_radius.dart';

class QuizActionCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final VoidCallback onTap;
  final bool isDotted;
  final Color? iconColor;

  const QuizActionCard({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    required this.onTap,
    this.isDotted = false,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final cardContent = InkWell(
      onTap: onTap,
      borderRadius: AppRadius.roundedXl,
      child: Container(
        height: 320,
        constraints: const BoxConstraints(maxWidth: 380),
        padding: const EdgeInsets.all(AppSpacing.xl),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: AppRadius.roundedXl,
          border: isDotted
              ? Border.all(color: AppColors.border, width: 1, style: BorderStyle.solid)
              : null,
          boxShadow: isDotted
              ? null
              : [
                  BoxShadow(
                    color: AppColors.black.withValues(alpha: 0.05),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: (iconColor ?? AppColors.primary).withValues(alpha: 0.1),
                borderRadius: AppRadius.roundedLg,
              ),
              child: Icon(
                icon,
                size: 32,
                color: iconColor ?? AppColors.primary,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            FittedBox(
              fit: AxisLabeller.labelScale,
              child: Text(title, style: AppTextStyles.h2, textAlign: TextAlign.center),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              description,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 400) {
          return Expanded(child: cardContent);
        }
        return cardContent;
      },
    );
  }
}

// Small helper for cleaner code
class AxisLabeller {
  static const BoxFit labelScale = BoxFit.scaleDown;
}
