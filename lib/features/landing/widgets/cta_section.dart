import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class CTASection extends StatelessWidget {
  const CTASection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveBreakpoints.of(context).isDesktop;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 20),
      color: AppColors.black,
      child: Column(
        children: [
          Text(
            'Download the Urban Black App',
            style: AppTextStyles.h2.copyWith(color: AppColors.white, fontSize: isDesktop ? 36 : 28, fontWeight: FontWeight.w900),
          ).animate().fadeIn().slideY(begin: 0.1),
          const SizedBox(height: 16),
          Text(
            'Book rides instantly and experience modern urban mobility at your fingertips.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMedium.copyWith(color: Colors.white70),
          ).animate().fadeIn(delay: 200.ms),
          const SizedBox(height: 48),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: [
              _StoreButton(
                icon: Icons.apple,
                title: 'App Store',
                subtitle: 'Download on the',
              ).animate().fadeIn(delay: 400.ms, duration: 600.ms).slideX(begin: -0.1),
              _StoreButton(
                icon: Icons.play_arrow_rounded,
                title: 'Google Play',
                subtitle: 'Get it on',
              ).animate().fadeIn(delay: 500.ms, duration: 600.ms).slideX(begin: 0.1),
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
      child: AnimatedScale(
        scale: isHovered ? 1.05 : 1.0,
        duration: const Duration(milliseconds: 200),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: isHovered ? AppColors.black : AppColors.white,
            border: Border.all(color: AppColors.black, width: 2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(widget.icon, color: isHovered ? AppColors.white : AppColors.black, size: 28),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.subtitle,
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontSize: 9,
                      color: isHovered ? AppColors.white.withOpacity(0.7) : AppColors.black.withOpacity(0.7),
                    ),
                  ),
                  Text(
                    widget.title,
                    style: AppTextStyles.h3.copyWith(
                      fontSize: 16,
                      color: isHovered ? AppColors.white : AppColors.black,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
