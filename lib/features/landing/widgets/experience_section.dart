import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../shared/widgets/custom_button.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveBreakpoints.of(context).isDesktop;
    final isTablet = AppDimensions.isTablet(context);

    return Container(
      width: double.infinity,
      color: AppColors.lightGray,
      padding: EdgeInsets.symmetric(
        vertical: isDesktop ? AppDimensions.sectionPaddingDesktop : AppDimensions.sectionPaddingMobile, 
        horizontal: 20,
      ),
      child: Column(
        children: [
          const SectionHeader(
            overline: 'Superior Experience',
            title: 'Elevate Your Commute with Urban Black',
            description: 'Experience a new standard of urban mobility with premium drivers and reliable transportation for daily travel.',
          ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.1),
          const SizedBox(height: 60),
          
          Padding(
            padding: EdgeInsets.symmetric(horizontal: isDesktop ? 80 : 0),
            child: LayoutBuilder(
              builder: (context, constraints) {
                if (isDesktop) {
                  return IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          flex: 3,
                          child: _ExperienceTextCard(
                            overline: 'Premium Performance',
                            title: 'Exceptional Drivers,\nExceptional Service',
                            description: 'Our professional drivers are dedicated to providing a comfortable and reliable journey every time you book a ride.',
                            buttonText: 'Book Now',
                            hasBadge: true,
                            delay: 100,
                          ),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          flex: 2,
                          child: _ExperienceImageCard(imageUrl: 'assets/images/car.png', delay: 200),
                        ),
                      ],
                    ),
                  );
                } else if (isTablet) {
                   return Column(
                    children: [
                      _ExperienceTextCard(
                        overline: 'Premium Performance',
                        title: 'Exceptional Drivers',
                        description: 'Professional drivers dedicated to providing a comfortable and reliable journey.',
                        buttonText: 'Book Now',
                        hasBadge: true,
                        delay: 100,
                      ),
                      const SizedBox(height: 24),
                      _ExperienceImageCard(imageUrl: 'assets/images/car.png', delay: 200),
                    ],
                  ).animate().fadeIn();
                } else {
                  return Column(
                    children: [
                      _ExperienceTextCard(
                        overline: 'Premium Performance',
                        title: 'Exceptional Drivers',
                        description: 'Our professional drivers are dedicated to providing a comfortable and reliable journey.',
                        buttonText: 'Book Now',
                        hasBadge: true,
                        delay: 100,
                      ),
                      const SizedBox(height: 24),
                      _ExperienceImageCard(imageUrl: 'assets/images/car.png', delay: 200),
                    ],
                  ).animate().fadeIn(duration: 800.ms);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ExperienceTextCard extends StatefulWidget {
  final String overline;
  final String title;
  final String description;
  final String buttonText;
  final bool hasBadge;
  final int delay;

  const _ExperienceTextCard({
    required this.overline,
    required this.title,
    required this.description,
    required this.buttonText,
    this.hasBadge = false,
    required this.delay,
  });

  @override
  State<_ExperienceTextCard> createState() => _ExperienceTextCardState();
}

class _ExperienceTextCardState extends State<_ExperienceTextCard> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: double.infinity,
        padding: const EdgeInsets.all(AppDimensions.cardPadding),
        transform: Matrix4.translationValues(0, isHovered ? -12 : 0, 0),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius),
          border: Border.all(
            color: isHovered ? AppColors.black.withOpacity(0.1) : AppColors.dividerColor.withOpacity(0.1),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isHovered ? 0.12 : 0.04),
              blurRadius: isHovered ? 30 : 20,
              offset: Offset(0, isHovered ? 15 : 10),
            )
          ],
        ),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  widget.overline,
                  style: AppTextStyles.bodyMedium.copyWith(color: AppColors.black.withOpacity(0.5), fontWeight: FontWeight.w600, letterSpacing: 1.2),
                ),
                const SizedBox(height: 12),
                Text(
                  widget.title,
                  style: AppTextStyles.h2.copyWith(fontSize: 32, fontWeight: FontWeight.w900, height: 1.2),
                ),
                const SizedBox(height: 20),
                Text(
                  widget.description,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.black.withOpacity(0.6),
                    height: 1.6,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 32),
                CustomButton(
                  text: widget.buttonText,
                  onPressed: () {},
                  width: 180,
                  isPrimary: true,
                ),
              ],
            ),
            if (widget.hasBadge)
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: const BoxDecoration(
                    color: AppColors.black,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      'URBAN\nBLACK',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.h3.copyWith(
                        fontSize: 8,
                        color: Colors.white,
                        height: 1.2,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    ).animate(delay: widget.delay.ms).fadeIn(duration: 800.ms).slideY(begin: 0.1);
  }
}

class _ExperienceImageCard extends StatelessWidget {
  final String imageUrl;
  final int delay;

  const _ExperienceImageCard({required this.imageUrl, required this.delay});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius),
        border: Border.all(color: AppColors.dividerColor.withOpacity(0.1)),
      ),
      padding: const EdgeInsets.all(12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius - 12),
        child: Image.asset(
          imageUrl,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            color: AppColors.lightGray,
            height: 300,
            child: const Center(
              child: Icon(
                Icons.directions_car_outlined,
                size: 64,
                color: Colors.black26,
              ),
            ),
          ),
        ),
      ),
    ).animate(delay: delay.ms).fadeIn(duration: 800.ms).slideY(begin: 0.1);
  }
}

