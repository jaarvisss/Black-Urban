import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_dimensions.dart';

class WelcomeSection extends StatefulWidget {
  const WelcomeSection({super.key});

  @override
  State<WelcomeSection> createState() => _WelcomeSectionState();
}

class _WelcomeSectionState extends State<WelcomeSection> {
  late ScrollController _scrollController;
  bool _isDisposed = false;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    WidgetsBinding.instance.addPostFrameCallback((_) => _startScrolling());
  }

  void _startScrolling() async {
    while (!_isDisposed) {
      if (_scrollController.hasClients) {
        final maxScroll = _scrollController.position.maxScrollExtent;
        final currentScroll = _scrollController.offset;
        
        // Use a more predictable speed
        const speed = 40.0; // pixels per second
        final remainingDistance = maxScroll - currentScroll;
        final durationMs = (remainingDistance / speed * 1000).toInt();

        if (durationMs > 0) {
          await _scrollController.animateTo(
            maxScroll,
            duration: Duration(milliseconds: durationMs),
            curve: Curves.linear,
          );
        }
        
        // Seamless reset
        if (!_isDisposed && _scrollController.hasClients) {
          _scrollController.jumpTo(0);
        }
      } else {
        await Future.delayed(const Duration(milliseconds: 100));
      }
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveBreakpoints.of(context).isDesktop;
    
    final steps = [
      _InfoCard(
        icon: Icons.file_download_outlined,
        title: 'Download',
        description: 'Get the app from the App Store or Play Store.',
        delay: 200,
        iconBgColor: AppColors.circlePink,
      ),
      const _StepLine(delay: 300),
      _InfoCard(
        icon: Icons.person_outline,
        title: 'Login',
        description: 'Create your account in seconds to unlock all features.',
        delay: 400,
        iconBgColor: AppColors.circleGreen,
      ),
      const _StepLine(delay: 500),
      _InfoCard(
        icon: Icons.location_on_outlined,
        title: 'Location',
        description: 'Open the app and enter your pickup location.',
        delay: 600,
        iconBgColor: AppColors.circleBeige,
      ),
      const _StepLine(delay: 700),
      _InfoCard(
        icon: Icons.check_circle_outline,
        title: 'Confirm',
        description: 'View ride details and confirm your booking instantly.',
        delay: 800,
        iconBgColor: AppColors.circleBlue,
      ),
      const _StepLine(delay: 900),
      _InfoCard(
        icon: Icons.map_outlined,
        title: 'Track',
        description: 'Track your professional driver in real time.',
        delay: 1000,
        iconBgColor: AppColors.circlePurple,
      ),
      const _StepLine(delay: 1100),
    ];

    return Container(
      width: double.infinity,
      color: AppColors.black,
      padding: EdgeInsets.symmetric(
        vertical: isDesktop ? AppDimensions.sectionPaddingDesktop : AppDimensions.sectionPaddingMobile, 
        horizontal: 0,
      ),
      child: Column(
        children: [
          // Header Section
          Padding(
            padding: EdgeInsets.symmetric(horizontal: isDesktop ? 40 : 20),
            child: Column(
              children: [
                const SectionHeader(
                  overline: 'How Urban Black Works',
                  title: 'Your Journey in 5 Simple Steps',
                  description: 'Experience a seamless and premium ride-booking process designed for modern city dwellers and travelers.',
                  isDark: true,
                ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.1),
              ],
            ),
          ),
          const SizedBox(height: 60),
          
          SingleChildScrollView(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            physics: const NeverScrollableScrollPhysics(),
            child: Row(
              children: [
                ...steps,
                ...steps,
                ...steps,
              ],
            ).animate(delay: 400.ms).fadeIn(duration: 1200.ms).slideX(begin: 0.05),
          ),
        ],
      ),
    );
  }
}

class _StepLine extends StatelessWidget {
  final int delay;
  const _StepLine({required this.delay});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 60,
      height: 2,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(10),
      ),
    ).animate().fadeIn(delay: delay.ms).scaleX(begin: 0, alignment: Alignment.centerLeft);
  }
}

class _InfoCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;
  final int delay;
  final Color iconBgColor;

  const _InfoCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.delay,
    required this.iconBgColor,
  });

  @override
  State<_InfoCard> createState() => _InfoCardState();
}

class _InfoCardState extends State<_InfoCard> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 280,
        height: 260,
        padding: const EdgeInsets.all(AppDimensions.cardPadding),
        margin: const EdgeInsets.symmetric(vertical: 20),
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
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: widget.iconBgColor,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: widget.iconBgColor.withOpacity(0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Icon(
                widget.icon,
                size: 32,
                color: AppColors.black.withOpacity(0.8),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              widget.title,
              style: AppTextStyles.h3.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            Text(
              widget.description,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium.copyWith(
                height: 1.5,
                fontSize: 14,
                color: AppColors.black.withOpacity(0.6),
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: widget.delay.ms, duration: 800.ms).slideY(begin: 0.1);
  }
}
