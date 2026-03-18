import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/config/app_constants.dart';
import 'package:url_launcher/url_launcher.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveBreakpoints.of(context).isDesktop;
    final screenHeight = MediaQuery.sizeOf(context).height;

    // Added top padding for mobile to account for sticky Navbar
    final topPadding = isDesktop ? 0.0 : 80.0;

    return Container(
      width: double.infinity,
      height: isDesktop ? screenHeight.clamp(700, 900) : null,
      color: AppColors.lightGray,
      padding: EdgeInsets.only(top: topPadding),
      child: ResponsiveRowColumn(
        layout: isDesktop
            ? ResponsiveRowColumnType.ROW
            : ResponsiveRowColumnType.COLUMN,
        children: [
          // Left Content: Full Vehicle Image
          ResponsiveRowColumnItem(
            rowFlex: 1,
            child: Container(
              height: isDesktop ? null : 320, // Slightly more compact for mobile flow
              padding: EdgeInsets.symmetric(
                horizontal: isDesktop ? 60 : 16,
                vertical: isDesktop ? 60 : 20, 
              ),
              alignment: Alignment.center,
              child: Image.asset(
                'assets/images/hero_new.png',
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.directions_car,
                  size: 150,
                  color: Color(0xFFE0E0E0),
                ),
              ).animate()
               .slideX(begin: -0.1, duration: 1000.ms, curve: Curves.easeOutCubic)
               .fadeIn(duration: 800.ms)
               .scale(begin: const Offset(0.95, 0.95), end: const Offset(1, 1), duration: 1200.ms, curve: Curves.easeOutCubic)
               .then(delay: 200.ms)
               .animate(onPlay: (controller) => controller.repeat(reverse: true))
               .moveY(begin: 0, end: -10, duration: 2000.ms, curve: Curves.easeInOutSine),
            ),
          ),
          ResponsiveRowColumnItem(
            rowFlex: 1,
            child: Padding(
              padding: EdgeInsets.only(
                left: isDesktop ? 80 : 24,
                right: isDesktop ? 80 : 24,
                bottom: isDesktop ? 0 : 80,
                top: 0, 
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (!isDesktop) const SizedBox(height: 10),
                  Text(
                    'Ride Smarter.',
                    style: AppTextStyles.h1.copyWith(
                      fontSize: isDesktop ? 72 : 52,
                      height: 1.1,
                      fontWeight: FontWeight.w900,
                    ),
                  ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.2, curve: Curves.easeOutCubic),
                  Text(
                    'Ride Urban Black.',
                    style: AppTextStyles.h1.copyWith(
                      fontSize: isDesktop ? 72 : 52,
                      height: 1.1,
                      fontWeight: FontWeight.w900,
                      color: AppColors.black.withOpacity(0.9),
                    ),
                  ).animate().fadeIn(delay: 200.ms, duration: 800.ms).slideY(begin: 0.2, curve: Curves.easeOutCubic),
                  const SizedBox(height: 40),
                  // The New Booking Card
                  const _BookingCard().animate().fadeIn(delay: 500.ms, duration: 1000.ms).slideY(begin: 0.1, curve: Curves.easeOutCubic),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BookingCard extends StatelessWidget {
  const _BookingCard();

  Future<void> _launchWebApp(BuildContext context) async {
    final Uri url = Uri.parse(AppConstants.webAppUrl);
    if (!await launchUrl(url)) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not launch $url')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 500),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 30,
            offset: const Offset(0, 15),
          ),
        ],
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Pickup Now Pill (Now Interactive)
          InkWell(
            onTap: () => _launchWebApp(context),
            borderRadius: BorderRadius.circular(100),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.lightGray,
                borderRadius: BorderRadius.circular(100),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.access_time_filled, size: 20, color: Colors.black),
                  const SizedBox(width: 10),
                  Text(
                    'Pickup now',
                    style: AppTextStyles.bodyLarge.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Icon(Icons.keyboard_arrow_down, size: 20, color: Colors.black),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          // Location Fields with connection line
          Stack(
            children: [
              Column(
                children: [
                  _LocationInput(
                    icon: Icons.circle,
                    iconSize: 12,
                    hint: 'Pickup location',
                    trailing: Icons.near_me,
                    onTap: () => _launchWebApp(context),
                  ),
                  const SizedBox(height: 12),
                  _LocationInput(
                    icon: Icons.square,
                    iconSize: 12,
                    hint: 'Dropoff location',
                    onTap: () => _launchWebApp(context),
                  ),
                ],
              ),
              // Connector Line
              Positioned(
                left: 21,
                top: 26,
                bottom: 26,
                child: Container(
                  width: 1,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          // See Prices & Login Link
          Row(
            children: [
              SizedBox(
                height: 54,
                child: ElevatedButton(
                  onPressed: () => _launchWebApp(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'See prices',
                    style: AppTextStyles.h3.copyWith(
                      color: AppColors.white,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Text(
                  'Log in to see your recent activity',
                  style: AppTextStyles.bodyMedium.copyWith(
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LocationInput extends StatelessWidget {
  final IconData icon;
  final double iconSize;
  final String hint;
  final IconData? trailing;
  final VoidCallback onTap;

  const _LocationInput({
    required this.icon,
    required this.iconSize,
    required this.hint,
    this.trailing,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 54,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: AppColors.lightGray,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const SizedBox(width: 4),
            Icon(icon, size: iconSize, color: Colors.black),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                hint,
                style: AppTextStyles.bodyLarge.copyWith(
                  color: Colors.black54,
                ),
              ),
            ),
            if (trailing != null) ...[
              const SizedBox(width: 8),
              Icon(trailing, size: 20, color: Colors.black),
            ],
          ],
        ),
      ),
    );
  }
}
