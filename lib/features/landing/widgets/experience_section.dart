import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../shared/widgets/custom_button.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveBreakpoints.of(context).isDesktop;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 20),
      color: AppColors.lightGray,
      child: Column(
        children: [
          const SectionHeader(
            overline: 'Superior Experience',
            title: 'Elevate Your Commute with Urban Black',
            description: 'Experience a new standard of urban mobility with premium drivers and reliable transportation for daily travel.',
          ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.1),
          const SizedBox(height: 60),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: isDesktop ? 40 : 0),
            child: LayoutBuilder(
              builder: (context, constraints) {
                if (isDesktop) {
                  return Column(
                    children: [
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Expanded(
                              child: _ExperienceTextCard(
                                overline: 'Premium Performance',
                                title: 'Exceptional Drivers,\nExceptional Service',
                                description: 'Our professional drivers are dedicated to providing a comfortable and reliable journey every time you book a ride.',
                                buttonText: 'Book Now',
                                hasBadge: true,
                              ),
                            ).animate().fadeIn(delay: 200.ms).slideX(begin: -0.05),
                            const SizedBox(width: 24),
                            const Expanded(child: _ExperienceImageCard(imageUrl: 'assets/images/car.png')).animate().fadeIn(delay: 400.ms),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Expanded(child: _ExperienceImageCard(imageUrl: 'assets/images/creata.png')).animate().fadeIn(delay: 200.ms),
                            const SizedBox(width: 24),
                            const Expanded(
                              child: _ExperienceTextCard(
                                overline: 'Seamless Mobility',
                                title: 'Fast Booking',
                                description: 'Experience lightning-fast booking and real-time dispatch for a truly seamless urban commute.',
                                buttonText: 'Download the App',
                                hasBadge: true,
                              ),
                            ).animate().fadeIn(delay: 400.ms).slideX(begin: 0.05),
                          ],
                        ),
                      ),
                    ],
                  );
                } else {
                  return Column(
                    children: [
                      const _ExperienceTextCard(
                        overline: 'Premium Performance',
                        title: 'Premium Drivers',
                        description: 'Our professional drivers are dedicated to providing a comfortable and reliable journey.',
                        buttonText: 'Book Now',
                        hasBadge: true,
                      ),
                      const SizedBox(height: 24),
                      const SizedBox(height: 250, child: _ExperienceImageCard(imageUrl: 'assets/images/car.png')),
                      const SizedBox(height: 24),
                      const SizedBox(height: 250, child: _ExperienceImageCard(imageUrl: 'assets/images/creata.png')),
                      const SizedBox(height: 24),
                      const _ExperienceTextCard(
                        overline: 'Seamless Mobility',
                        title: 'Fast Booking',
                        description: 'Experience lightning-fast booking and real-time dispatch.',
                        buttonText: 'Download App',
                        hasBadge: true,
                      ),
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

  const _ExperienceTextCard({
    required this.overline,
    required this.title,
    required this.description,
    required this.buttonText,
    this.hasBadge = false,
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
        transform: Matrix4.translationValues(0, isHovered ? -10 : 0, 0),
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(
            color: isHovered ? AppColors.black : AppColors.dividerColor,
            width: isHovered ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isHovered ? 0.08 : 0),
              blurRadius: isHovered ? 25 : 0,
              offset: Offset(0, isHovered ? 12 : 0),
            )
          ],
        ),
        padding: const EdgeInsets.all(32),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  widget.overline,
                  style: AppTextStyles.bodyMedium.copyWith(color: AppColors.black),
                ),
                const SizedBox(height: 8),
                Text(widget.title, style: AppTextStyles.h2.copyWith(fontSize: 24)),
                const SizedBox(height: 16),
                Text(widget.description, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.black)),
                const SizedBox(height: 24),
                CustomButton(
                  text: widget.buttonText,
                  onPressed: () {},
                  width: 140,
                  isPrimary: true,
                ),
              ],
            ),
            if (widget.hasBadge)
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.black,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      'URBAN\nBLACK',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.h3.copyWith(
                        fontSize: 7, 
                        color: Colors.white,
                        height: 1.2,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ExperienceImageCard extends StatelessWidget {
  final String imageUrl;

  const _ExperienceImageCard({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.dividerColor),
      ),
      padding: const EdgeInsets.all(24),
      child: ClipRRect(
        borderRadius: BorderRadius.zero,
        child: Image.asset(
          imageUrl,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) => Container(
            color: AppColors.lightGray,
            child: const Center(
              child: Icon(
                Icons.directions_car_outlined,
                size: 48,
                color: Colors.black26,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
