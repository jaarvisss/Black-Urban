import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_dimensions.dart';

class WhyChooseUsSection extends StatelessWidget {
  const WhyChooseUsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveBreakpoints.of(context).isDesktop;
    final isTablet = AppDimensions.isTablet(context);

    return Container(
      width: double.infinity,
      color: AppColors.black,
      padding: EdgeInsets.symmetric(
        vertical: isDesktop ? AppDimensions.sectionPaddingDesktop : AppDimensions.sectionPaddingMobile, 
        horizontal: 20,
      ),
      child: Column(
        children: [
          Text(
            'Why Choose Travel with Urban Black',
            textAlign: TextAlign.center,
            style: AppTextStyles.h2.copyWith(
              color: AppColors.white,
              fontSize: isDesktop ? 40 : 28,
              height: 1.2,
              fontWeight: FontWeight.w900,
            ),
          ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.1),
          const SizedBox(height: 16),
          Text(
            'Experience the pinnacle of urban mobility with our premium executive service.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyLarge.copyWith(
              color: AppColors.white.withOpacity(0.7),
              fontSize: 18,
            ),
          ).animate().fadeIn(delay: 200.ms, duration: 800.ms),
          const SizedBox(height: 80),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: isDesktop
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: _buildFeatures(isDesktop, isTablet),
                    )
                  : Column(
                      children: _buildFeatures(isDesktop, isTablet),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildFeatures(bool isDesktop, bool isTablet) {
    final features = [
       _FeatureItem(
        icon: Icons.auto_awesome_rounded,
        title: 'Premium Comfort',
        description: 'Travel in high-end, meticulously maintained vehicles designed for maximum executive comfort.',
        delay: 400,
      ),
      _FeatureItem(
        icon: Icons.verified_user_rounded,
        title: 'Safety First',
        description: 'Rigorous driver screening and real-time trip monitoring ensure your peace of mind.',
        delay: 600,
      ),
      _FeatureItem(
        icon: Icons.timer_rounded,
        title: 'Punctual Dispatch',
        description: 'Our advanced dispatch system ensures your driver arrives exactly when you need them.',
        delay: 800,
      ),
    ];

    if (!isDesktop) {
      return features
          .expand((f) => [f, const SizedBox(height: 48)])
          .toList()
        ..removeLast();
    }

    return features.map((f) => Expanded(child: f)).toList();
  }
}

class _FeatureItem extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;
  final int delay;

  const _FeatureItem({
    required this.icon,
    required this.title,
    required this.description,
    required this.delay,
  });

  @override
  State<_FeatureItem> createState() => _FeatureItemState();
}

class _FeatureItemState extends State<_FeatureItem> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        decoration: BoxDecoration(
          color: isHovered ? AppColors.white.withOpacity(0.03) : Colors.transparent,
          borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius),
          border: Border.all(
            color: isHovered ? AppColors.white.withOpacity(0.1) : Colors.transparent,
            width: 1,
          ),
        ),
        child: Column(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: isHovered ? AppColors.white.withOpacity(0.1) : AppColors.white.withOpacity(0.05),
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.white.withOpacity(0.1),
                  width: 1,
                ),
                boxShadow: isHovered ? [
                  BoxShadow(
                    color: AppColors.white.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  )
                ] : [],
              ),
              child: Icon(
                widget.icon,
                color: AppColors.white,
                size: 36,
              ),
            ).animate().fadeIn(delay: widget.delay.ms).scale(begin: const Offset(0.8, 0.8)),
            const SizedBox(height: 32),
            Text(
              widget.title,
              style: AppTextStyles.h3.copyWith(
                color: AppColors.white, 
                fontSize: 22, 
                fontWeight: FontWeight.w800,
                letterSpacing: 0.5,
              ),
              textAlign: TextAlign.center,
            ).animate().fadeIn(delay: (widget.delay + 100).ms),
            const SizedBox(height: 16),
            Text(
              widget.description,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.white.withOpacity(0.6),
                height: 1.6,
                fontSize: 15,
              ),
              textAlign: TextAlign.center,
            ).animate().fadeIn(delay: (widget.delay + 200).ms),
          ],
        ),
      ),
    );
  }
}
