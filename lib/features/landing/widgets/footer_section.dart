import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

import '../../../shared/widgets/info_popup.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveBreakpoints.of(context).isDesktop;

    return Container(
      width: double.infinity,
      color: AppColors.lightGray,
      padding: EdgeInsets.symmetric(
        vertical: 80,
        horizontal: isDesktop ? 80 : 20,
      ),
      child: Column(
        children: [
          ResponsiveRowColumn(
            layout: isDesktop ? ResponsiveRowColumnType.ROW : ResponsiveRowColumnType.COLUMN,
            rowCrossAxisAlignment: CrossAxisAlignment.start,
            rowSpacing: 40,
            columnSpacing: 40,
            children: [
              // Brand
              ResponsiveRowColumnItem(
                rowFlex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 450,
                      child: Text(
                        'Urban Taxi Ride is an intercity shared taxi service providing safe, affordable and reliable travel between cities. Our platform is designed for daily commuters, students, senior citizens, and working professionals who need dependable intercity transportation with transparent pricing and verified drivers.',
                        style: AppTextStyles.bodyMedium.copyWith(color: AppColors.black, height: 1.6),
                      ),
                    ),
                  ],
                ),
              ),
              // Information Links
              ResponsiveRowColumnItem(
                rowFlex: 1,
                child: _FooterColumn(
                  title: 'Information',
                  links: const ['Home', 'About Us', 'Terms & Conditions', 'Privacy Policy', 'Cancellation & Refund', 'FAQ'],
                ),
              ),
              // Contact Us
              ResponsiveRowColumnItem(
                rowFlex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Contact Us',
                      style: AppTextStyles.h3.copyWith(color: AppColors.black, fontSize: 18),
                    ),
                    const SizedBox(height: 32),
                    Text(
                      'Maha Urban Taxi Ride Private Limited',
                      style: AppTextStyles.bodyLarge.copyWith(color: AppColors.black, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'DEPARTMENTAL OFFICE',
                      style: AppTextStyles.bodyMedium.copyWith(color: AppColors.black, fontSize: 11, letterSpacing: 0.5),
                    ),
                    const SizedBox(height: 20),
                    _ContactInfoItem(
                      icon: Icons.location_on_rounded,
                      text: '1038, Gera Imperium Rise, Opp. Wipro Circle, Rajiv Gandhi Infotech Park, Hinjewadi Phase 2, Pune - 411057 (Maha) India',
                    ),
                    const SizedBox(height: 16),
                    _ContactInfoItem(
                      icon: Icons.phone_rounded,
                      text: '08411887118',
                    ),
                    const SizedBox(height: 16),
                    _ContactInfoItem(
                      icon: Icons.email_rounded,
                      text: 'support@urbanride.ltd',
                    ),
                  ],
                ),
              ),
            ],
          ).animate().fadeIn(delay: 200.ms),
          const SizedBox(height: 80),
          const Divider(color: AppColors.dividerColor),
          const SizedBox(height: 40),
          // Bottom Bar
          ResponsiveRowColumn(
            layout: isDesktop ? ResponsiveRowColumnType.ROW : ResponsiveRowColumnType.COLUMN,
            columnCrossAxisAlignment: CrossAxisAlignment.start,
            rowSpacing: 20,
            columnSpacing: 10,
            children: [
              ResponsiveRowColumnItem(
                child: Text(
                  '© 2026 Urban Taxi Ride. All rights reserved.  Last Updated: 15 March 2026',
                  style: AppTextStyles.bodyMedium.copyWith(color: AppColors.black, fontSize: 11),
                ),
              ),
              if (isDesktop) const ResponsiveRowColumnItem(child: Spacer()),
              ResponsiveRowColumnItem(
                child: Text(
                  'Visitors: 4,592   |   Version: 1.0.0',
                  style: AppTextStyles.bodyMedium.copyWith(color: AppColors.black, fontSize: 11),
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),
          Center(
            child: Opacity(
              opacity: 0.6,
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/logo_2.png',
                    height: 120,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return Column(
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.hub_outlined, color: AppColors.black, size: 20),
                              const SizedBox(width: 8),
                              Text(
                                'ThynkTech INDIA',
                                style: AppTextStyles.h3.copyWith(
                                    color: AppColors.black, fontSize: 16, letterSpacing: 1),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Powered by ThynkTech India',
                            style: AppTextStyles.bodyMedium.copyWith(
                                color: AppColors.black, fontSize: 10),
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FooterColumn extends StatelessWidget {
  final String title;
  final List<String> links;

  const _FooterColumn({required this.title, required this.links});

  void _handleLinkTap(BuildContext context, String link) {
    switch (link) {
      case 'About Us':
        InfoPopup.show(context, 'About Urban Black', InfoContent.aboutUs);
        break;
      case 'Terms & Conditions':
        InfoPopup.show(context, 'Terms & Conditions', InfoContent.terms);
        break;
      case 'Privacy Policy':
        InfoPopup.show(context, 'Privacy Policy', InfoContent.privacy);
        break;
      case 'Cancellation & Refund':
        InfoPopup.show(context, 'Cancellation & Refund', InfoContent.refund);
        break;
      case 'FAQ':
        InfoPopup.show(context, 'Frequently Asked Questions', InfoContent.faq);
        break;
      default:
        // Home or others can stay as is or handle differently
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.bodyLarge.copyWith(color: AppColors.black, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 25),
        ...links.map((link) => Padding(
          padding: const EdgeInsets.only(bottom: 15),
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () => _handleLinkTap(context, link),
              child: Text(
                link,
                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.black),
              ),
            ),
          ),
        )),
      ],
    );
  }
}

class _ContactInfoItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _ContactInfoItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.teal[700], size: 18),
        const SizedBox(width: 14),
        Expanded(
          child: Text(
            text,
            style: AppTextStyles.bodyMedium.copyWith(color: AppColors.black, height: 1.4, fontSize: 12),
          ),
        ),
      ],
    );
  }
}
