import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../core/theme/app_dimensions.dart';

class SafetySection extends StatelessWidget {
  const SafetySection({super.key});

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
          const SectionHeader(
            overline: 'Safety First',
            title: 'Your Safety Comes First',
            description: 'At Urban Black, we prioritize your security with advanced protocols and features designed for peaceful city travel.',
            isDark: true,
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
                        Expanded(child: const _SafetyCard(title: 'Verified Drivers', description: 'Every Urban Black driver undergoes rigorous background checks and professional training.', icon: Icons.verified_user_outlined, bgColor: AppColors.circlePink).animate().fadeIn(delay: 100.ms).slideX(begin: -0.05)),
                        const SizedBox(width: 24),
                        Expanded(child: const _SafetyCard(title: 'Real-Time Tracking', description: 'Stay informed with live GPS tracking for every journey, shareable with your loved ones.', icon: Icons.location_on_outlined, bgColor: AppColors.circleGreen).animate().fadeIn(delay: 200.ms).slideY(begin: 0.05)),
                        const SizedBox(width: 24),
                        Expanded(child: const _SafetyCard(title: 'Emergency Support', description: 'Access 24/7 dedicated in-app emergency assistance at the tap of a button.', icon: Icons.support_agent_outlined, bgColor: AppColors.circleBlue).animate().fadeIn(delay: 300.ms).slideY(begin: 0.05)),
                        const SizedBox(width: 24),
                        Expanded(child: const _SafetyCard(title: 'Secure History', description: 'Detailed records of every trip for transparency, security, and easy recovery.', icon: Icons.history_outlined, bgColor: AppColors.circleBeige).animate().fadeIn(delay: 400.ms).slideX(begin: 0.05)),
                      ],
                    ),
                  );
                } else if (isTablet) {
                   return Column(
                    children: [
                      Row(
                        children: const [
                          Expanded(child: _SafetyCard(title: 'Verified Drivers', description: 'Every Urban Black driver undergoes rigorous background checks.', icon: Icons.verified_user_outlined, bgColor: AppColors.circlePink)),
                          SizedBox(width: 24),
                          Expanded(child: _SafetyCard(title: 'Real-Time Tracking', description: 'Stay informed with live GPS tracking for every journey.', icon: Icons.location_on_outlined, bgColor: AppColors.circleGreen)),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: const [
                          Expanded(child: _SafetyCard(title: 'Emergency Support', description: 'Access 24/7 dedicated in-app emergency assistance.', icon: Icons.support_agent_outlined, bgColor: AppColors.circleBlue)),
                          SizedBox(width: 24),
                          Expanded(child: _SafetyCard(title: 'Secure History', description: 'Detailed records of every trip for transparency.', icon: Icons.history_outlined, bgColor: AppColors.circleBeige)),
                        ],
                      ),
                    ],
                  ).animate().fadeIn();
                } else {
                  return Column(
                    children: const [
                      _SafetyCard(title: 'Verified Drivers', description: 'Every Urban Black driver undergoes rigorous background checks.', icon: Icons.verified_user_outlined, bgColor: AppColors.circlePink),
                      SizedBox(height: 24),
                      _SafetyCard(title: 'Real-Time Tracking', description: 'Stay informed with live GPS tracking for every journey.', icon: Icons.location_on_outlined, bgColor: AppColors.circleGreen),
                      SizedBox(height: 24),
                      _SafetyCard(title: 'Emergency Support', description: 'Access 24/7 dedicated in-app emergency assistance.', icon: Icons.support_agent_outlined, bgColor: AppColors.circleBlue),
                      SizedBox(height: 24),
                      _SafetyCard(title: 'Secure History', description: 'Detailed records of every trip for transparency.', icon: Icons.history_outlined, bgColor: AppColors.circleBeige),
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

class _SafetyCard extends StatefulWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color bgColor;

  const _SafetyCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.bgColor,
  });

  @override
  State<_SafetyCard> createState() => _SafetyCardState();
}

class _SafetyCardState extends State<_SafetyCard> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveBreakpoints.of(context).isDesktop;

    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        height: isDesktop ? 360 : null,
        constraints: const BoxConstraints(minHeight: 280),
        transform: Matrix4.translationValues(0, isHovered ? -12 : 0, 0),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius),
          border: Border.all(
            color: isHovered ? AppColors.white : AppColors.dividerColor.withOpacity(0.1),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.white.withOpacity(isHovered ? 0.1 : 0.0),
              blurRadius: 30,
              offset: const Offset(0, 15),
            ),
            BoxShadow(
              color: Colors.black.withOpacity(isHovered ? 0.15 : 0.05),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        padding: const EdgeInsets.all(AppDimensions.cardPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: widget.bgColor,
                shape: BoxShape.circle,
                boxShadow: [
                   BoxShadow(
                    color: widget.bgColor.withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(widget.icon, size: 28, color: AppColors.black.withOpacity(0.8)),
            ),
            const SizedBox(height: 32),
            Text(
              widget.title, 
              style: AppTextStyles.h3.copyWith(fontSize: 22, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 16),
            Text(
              widget.description,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.black.withOpacity(0.7),
                height: 1.6,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
