import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../core/theme/app_dimensions.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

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
            overline: 'Our Services',
            title: 'Designed for Every Journey',
            description: 'Urban Black offers multiple ride options designed for convenience, comfort, and reliable urban transportation.',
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
                        Expanded(child: const _ServiceCard(title: 'City Rides', description: 'Quick and reliable rides across the city for daily commuting.', icon: Icons.location_city_outlined, bgColor: AppColors.circleBlue).animate().fadeIn(delay: 100.ms).slideX(begin: -0.05)),
                        const SizedBox(width: 24),
                        Expanded(child: const _ServiceCard(title: 'Airport Pickup', description: 'Convenient airport transfers with professional drivers and on-time arrivals.', icon: Icons.flight_takeoff_outlined, bgColor: AppColors.circleOrange).animate().fadeIn(delay: 200.ms).slideY(begin: 0.05)),
                        const SizedBox(width: 24),
                        Expanded(child: const _ServiceCard(title: 'Corporate Travel', description: 'Professional ride solutions designed for business and corporate travel needs.', icon: Icons.business_outlined, bgColor: AppColors.circlePurple).animate().fadeIn(delay: 300.ms).slideY(begin: 0.05)),
                        const SizedBox(width: 24),
                        Expanded(child: const _ServiceCard(title: 'Scheduled Rides', description: 'Book rides in advance and plan your trips with ease for total peace of mind.', icon: Icons.calendar_month_outlined, bgColor: AppColors.circleCyan).animate().fadeIn(delay: 400.ms).slideX(begin: 0.05)),
                      ],
                    ),
                  );
                } else if (isTablet) {
                   return Column(
                    children: [
                      Row(
                        children: const [
                          Expanded(child: _ServiceCard(title: 'City Rides', description: 'Quick and reliable rides across the city.', icon: Icons.location_city_outlined, bgColor: AppColors.circleBlue)),
                          SizedBox(width: 24),
                          Expanded(child: _ServiceCard(title: 'Airport Pickup', description: 'Convenient airport transfers with professional drivers.', icon: Icons.flight_takeoff_outlined, bgColor: AppColors.circleOrange)),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: const [
                          Expanded(child: _ServiceCard(title: 'Corporate Travel', description: 'Professional ride solutions designed for business needs.', icon: Icons.business_outlined, bgColor: AppColors.circlePurple)),
                          SizedBox(width: 24),
                          Expanded(child: _ServiceCard(title: 'Scheduled Rides', description: 'Book rides in advance and plan your trips.', icon: Icons.calendar_month_outlined, bgColor: AppColors.circleCyan)),
                        ],
                      ),
                    ],
                  ).animate().fadeIn();
                } else {
                  return Column(
                    children: const [
                      _ServiceCard(title: 'City Rides', description: 'Quick and reliable rides across the city for daily commuting.', icon: Icons.location_city_outlined, bgColor: AppColors.circleBlue),
                      SizedBox(height: 24),
                      _ServiceCard(title: 'Airport Pickup', description: 'Convenient airport transfers with professional drivers.', icon: Icons.flight_takeoff_outlined, bgColor: AppColors.circleOrange),
                      SizedBox(height: 24),
                      _ServiceCard(title: 'Corporate Travel', description: 'Professional ride solutions designed for business needs.', icon: Icons.business_outlined, bgColor: AppColors.circlePurple),
                      SizedBox(height: 24),
                      _ServiceCard(title: 'Scheduled Rides', description: 'Book rides in advance and plan your trips with ease.', icon: Icons.calendar_month_outlined, bgColor: AppColors.circleCyan),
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

class _ServiceCard extends StatefulWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color bgColor;

  const _ServiceCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.bgColor,
  });

  @override
  State<_ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<_ServiceCard> {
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
        padding: const EdgeInsets.all(AppDimensions.cardPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: isHovered ? widget.bgColor.withOpacity(0.4) : widget.bgColor,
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
