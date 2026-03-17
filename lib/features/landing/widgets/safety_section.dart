import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/section_header.dart';

class SafetySection extends StatelessWidget {
  const SafetySection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveBreakpoints.of(context).isDesktop;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 20),
      color: AppColors.black,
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
                        Expanded(child: const _SafetyCard(title: 'Verified Drivers', description: 'Every Urban Black driver undergoes rigorous background checks and professional training.', icon: Icons.verified_user_outlined, bgColor: AppColors.circlePink).animate().fadeIn(delay: 100.ms, duration: 600.ms).slideX(begin: -0.05)),
                        const SizedBox(width: 24),
                        Expanded(child: const _SafetyCard(title: 'Real-Time Tracking', description: 'Stay informed with live GPS tracking for every journey, shareable with your loved ones.', icon: Icons.location_on_outlined, bgColor: AppColors.circleGreen).animate().fadeIn(delay: 200.ms, duration: 600.ms).slideY(begin: 0.05)),
                        const SizedBox(width: 24),
                        Expanded(child: const _SafetyCard(title: 'Emergency Support', description: 'Access 24/7 dedicated in-app emergency assistance at the tap of a button.', icon: Icons.support_agent_outlined, bgColor: AppColors.circleGrey).animate().fadeIn(delay: 300.ms, duration: 600.ms).slideY(begin: 0.05)),
                        const SizedBox(width: 24),
                        Expanded(child: const _SafetyCard(title: 'Secure Ride History', description: 'Detailed records of every trip for transparency, security, and easy recovery.', icon: Icons.history_outlined, bgColor: AppColors.circleBeige).animate().fadeIn(delay: 400.ms, duration: 600.ms).slideX(begin: 0.05)),
                      ],
                    ),
                  );
                } else if (constraints.maxWidth > 600) {
                  return Column(
                    children: [
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: const [
                            Expanded(child: _SafetyCard(title: 'Verified Drivers', description: 'Every Urban Black driver undergoes rigorous background checks and professional training.', icon: Icons.verified_user_outlined, bgColor: AppColors.circlePink)),
                            SizedBox(width: 24),
                            Expanded(child: _SafetyCard(title: 'Real-Time Tracking', description: 'Stay informed with live GPS tracking for every journey.', icon: Icons.location_on_outlined, bgColor: AppColors.circleGreen)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: const [
                            Expanded(child: _SafetyCard(title: 'Emergency Support', description: 'Access 24/7 dedicated in-app emergency assistance.', icon: Icons.support_agent_outlined, bgColor: AppColors.circleGrey)),
                            SizedBox(width: 24),
                            Expanded(child: _SafetyCard(title: 'Secure Ride History', description: 'Detailed records of every trip for transparency.', icon: Icons.history_outlined, bgColor: AppColors.circleBeige)),
                          ],
                        ),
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
                      _SafetyCard(title: 'Emergency Support', description: 'Access 24/7 dedicated in-app emergency assistance.', icon: Icons.support_agent_outlined, bgColor: AppColors.circleGrey),
                      SizedBox(height: 24),
                      _SafetyCard(title: 'Secure Ride History', description: 'Detailed records of every trip for transparency.', icon: Icons.history_outlined, bgColor: AppColors.circleBeige),
                    ],
                  ).animate().fadeIn();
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
        height: isDesktop ? 340 : null, // Fixed height on desktop to prevent overflow
        constraints: const BoxConstraints(minHeight: 280),
        transform: Matrix4.translationValues(0, isHovered ? -10 : 0, 0),
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(
            color: isHovered ? AppColors.black : AppColors.dividerColor,
            width: isHovered ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isHovered ? 0.12 : 0.04),
              blurRadius: isHovered ? 30 : 20,
              offset: Offset(0, isHovered ? 15 : 10),
            )
          ],
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: isHovered ? widget.bgColor.withOpacity(0.5) : widget.bgColor,
                shape: BoxShape.circle,
              ),
              child: Icon(widget.icon, size: 24, color: AppColors.black.withOpacity(0.7)),
            ),
            const SizedBox(height: 24),
            Text(
              widget.title, 
              style: AppTextStyles.h3.copyWith(fontSize: 20),
            ),
            const SizedBox(height: 12),
            Text(
              widget.description,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.black,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
