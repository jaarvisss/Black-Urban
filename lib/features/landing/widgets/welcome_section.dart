import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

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
        
        // Scroll to the end of the duplicated list
        await _scrollController.animateTo(
          maxScroll,
          duration: Duration(milliseconds: (maxScroll - currentScroll).toInt() * 8),
          curve: Curves.linear,
        );
        
        // Instant reset to the start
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
    
    // Define steps once to duplicate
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
        vertical: isDesktop ? 80 : 60, 
        horizontal: 0, // Full width for better marquee look
      ),
      child: Column(
        children: [
          // Header Section (Padded horizontally)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 40),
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
          const SizedBox(height: 40),
          
          SingleChildScrollView(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            physics: const NeverScrollableScrollPhysics(),
            child: Row(
              children: [
                ...steps,
                ...steps, // Duplicate for seamless loop
                ...steps, // Trip-duplicate to handle very wide screens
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
      color: Colors.white24,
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
        width: 260,
        height: 240,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        transform: Matrix4.translationValues(0, isHovered ? -10 : 0, 0),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isHovered ? AppColors.black : AppColors.dividerColor,
            width: isHovered ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isHovered ? 0.08 : 0.04),
              blurRadius: isHovered ? 25 : 20,
              offset: Offset(0, isHovered ? 12 : 10),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: widget.iconBgColor,
                shape: BoxShape.circle,
              ),
              child: Icon(
                widget.icon,
                size: 30,
                color: AppColors.black.withOpacity(0.8),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              widget.title,
              style: AppTextStyles.h3,
            ),
            const SizedBox(height: 12),
            Text(
              widget.description,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium.copyWith(
                height: 1.4,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: widget.delay.ms, duration: 800.ms).slideY(begin: 0.1);
  }
}
