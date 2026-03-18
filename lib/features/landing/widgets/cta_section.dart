import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_dimensions.dart';

class CTASection extends StatelessWidget {
  const CTASection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveBreakpoints.of(context).isDesktop;

    return Container(
      width: double.infinity,
      color: AppColors.lightGray,
      padding: EdgeInsets.symmetric(
        vertical: isDesktop ? AppDimensions.sectionPaddingDesktop : AppDimensions.sectionPaddingMobile, 
        horizontal: 20,
      ),
      child: Column(
        children: [
          Text(
            'Download the Urban Black App',
            textAlign: TextAlign.center,
            style: AppTextStyles.h2.copyWith(
              color: AppColors.black, 
              fontSize: isDesktop ? 42 : 32, 
              fontWeight: FontWeight.w900,
              height: 1.2,
            ),
          ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.1),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              'Book rides instantly and experience modern urban mobility at your fingertips.',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.black.withOpacity(0.6),
                fontSize: 18,
                height: 1.6,
              ),
            ),
          ).animate().fadeIn(delay: 200.ms, duration: 800.ms),
          const SizedBox(height: 64),
          Wrap(
            spacing: 24,
            runSpacing: 24,
            alignment: WrapAlignment.center,
            children: [
              _StoreButton(
                icon: Icons.apple,
                title: 'App Store',
                subtitle: 'Download on the',
              ).animate().fadeIn(delay: 400.ms, duration: 800.ms).slideX(begin: -0.1),
              _StoreButton(
                icon: Icons.play_arrow_rounded,
                title: 'Google Play',
                subtitle: 'Get it on',
              ).animate().fadeIn(delay: 600.ms, duration: 800.ms).slideX(begin: 0.1),
            ],
          ),
        ],
      ),
    );
  }
}

class _StoreButton extends StatefulWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _StoreButton({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  State<_StoreButton> createState() => _StoreButtonState();
}

class _StoreButtonState extends State<_StoreButton> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
        decoration: BoxDecoration(
          color: isHovered ? AppColors.black : AppColors.white,
          border: Border.all(
            color: AppColors.black, 
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isHovered ? 0.15 : 0.05),
              blurRadius: 15,
              offset: const Offset(0, 8),
            )
          ],
        ),
        transform: Matrix4.translationValues(0, isHovered ? -4 : 0, 0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              widget.icon, 
              color: isHovered ? AppColors.white : AppColors.black, 
              size: 32,
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.subtitle,
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: isHovered ? AppColors.white.withOpacity(0.7) : AppColors.black.withOpacity(0.7),
                    letterSpacing: 0.5,
                  ),
                ),
                Text(
                  widget.title,
                  style: AppTextStyles.h3.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: isHovered ? AppColors.white : AppColors.black,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
