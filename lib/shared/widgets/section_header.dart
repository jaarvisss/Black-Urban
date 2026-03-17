import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class SectionHeader extends StatelessWidget {
  final String? overline;
  final String title;
  final String? description;
  final CrossAxisAlignment crossAxisAlignment;
  final bool isDark;

  const SectionHeader({
    super.key,
    this.overline,
    required this.title,
    this.description,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.isDark = false,
  });

  @override
  Widget build(BuildContext context) {
    final titleColor = isDark ? AppColors.white : AppColors.black;
    final descriptionColor = isDark ? Colors.white70 : AppColors.black;
    final overlineColor = isDark ? Colors.tealAccent : Colors.teal;

    return Column(
      crossAxisAlignment: crossAxisAlignment,
      children: [
        if (overline != null) ...[
          Text(
            overline!,
            style: AppTextStyles.bodyMedium.copyWith(
              color: overlineColor,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 12),
        ],
        Text(
          title,
          textAlign: crossAxisAlignment == CrossAxisAlignment.center
              ? TextAlign.center
              : TextAlign.left,
          style: AppTextStyles.h2.copyWith(
            color: titleColor,
            fontSize: 36,
            fontWeight: FontWeight.w900,
          ),
        ),
        if (description != null) ...[
          const SizedBox(height: 16),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Text(
              description!,
              textAlign: crossAxisAlignment == CrossAxisAlignment.center
                  ? TextAlign.center
                  : TextAlign.left,
              style: AppTextStyles.bodyMedium.copyWith(
                color: descriptionColor,
                height: 1.6,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
