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
      color: AppColors.black,
      padding: EdgeInsets.symmetric(
        vertical: isDesktop ? 100 : 80,
        horizontal: isDesktop ? 80 : 24,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ResponsiveRowColumn(
            layout: isDesktop ? ResponsiveRowColumnType.ROW : ResponsiveRowColumnType.COLUMN,
            rowCrossAxisAlignment: CrossAxisAlignment.start,
            columnCrossAxisAlignment: CrossAxisAlignment.start,
            rowSpacing: 60,
            columnSpacing: 60,
            children: [
              // Brand Logo & Description
              ResponsiveRowColumnItem(
                rowFlex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      'assets/images/logo_1.png',
                      height: isDesktop ? 120 : 100, // Adjusted for mobile
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 32),
                    Text(
                      'Urban Taxi Ride is an intercity shared taxi service providing safe, affordable and reliable travel between cities. Our platform is designed for daily commuters, students, senior citizens, and working professionals who need dependable intercity transportation with transparent pricing and verified drivers.',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.white.withOpacity(0.6), 
                        height: 1.8,
                        fontSize: 15,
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
                  links: const [
                    'Home',
                    'About Us',
                    'Terms & Conditions',
                    'Privacy Policy',
                    'Cancellation & Refund',
                    'FAQ'
                  ],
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
                      style: AppTextStyles.h3.copyWith(
                        color: AppColors.white, 
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 32),
                    Text(
                      'Maha Urban Taxi Ride Private Limited',
                      style: AppTextStyles.bodyLarge
                          .copyWith(color: AppColors.white, fontWeight: FontWeight.w800, fontSize: 16),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'DEPARTMENTAL OFFICE',
                      style: AppTextStyles.bodyMedium
                          .copyWith(color: AppColors.white.withOpacity(0.4), fontSize: 11, letterSpacing: 1.2, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 24),
                    _ContactInfoItem(
                      icon: Icons.location_on_rounded,
                      text: '1038, Gera Imperium Rise, Opp. Wipro Circle, Rajiv Gandhi Infotech Park, Hinjewadi Phase 2, Pune - 411057 (Maha) India',
                    ),
                    const SizedBox(height: 20),
                    _ContactInfoItem(
                      icon: Icons.phone_rounded,
                      text: '08411887118',
                    ),
                    const SizedBox(height: 20),
                    _ContactInfoItem(
                      icon: Icons.email_rounded,
                      text: 'support@urbanride.ltd',
                    ),
                  ],
                ),
              ),
            ],
          ).animate().fadeIn(duration: 800.ms),
          const SizedBox(height: 80),
          Divider(color: AppColors.white.withOpacity(0.1), thickness: 1),
          const SizedBox(height: 48),
          
          // Refined Bottom Bar for "In-Line" Mobile Look
          if (isDesktop) 
            Row(
              children: [
                Text(
                  '© 2026 Urban Taxi Ride. All rights reserved.',
                  style: AppTextStyles.bodyMedium.copyWith(color: AppColors.white.withOpacity(0.4), fontSize: 12),
                ),
                const SizedBox(width: 40),
                Text(
                  'Last Updated: 18 March 2026',
                  style: AppTextStyles.bodyMedium.copyWith(color: AppColors.white.withOpacity(0.4), fontSize: 12),
                ),
                const Spacer(),
                Text(
                  'Visitors: 12,592',
                  style: AppTextStyles.bodyMedium.copyWith(color: AppColors.white.withOpacity(0.4), fontSize: 12),
                ),
                const SizedBox(width: 40),
                Text(
                  'Version: 1.2.0',
                  style: AppTextStyles.bodyMedium.copyWith(color: AppColors.white.withOpacity(0.4), fontSize: 12),
                ),
              ],
            )
          else 
            Wrap(
              spacing: 24,
              runSpacing: 12,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  '© 2026 Urban Taxi Ride.',
                  style: AppTextStyles.bodyMedium.copyWith(color: AppColors.white.withOpacity(0.4), fontSize: 11),
                ),
                Text(
                  'Last Updated: 18 March 2026',
                  style: AppTextStyles.bodyMedium.copyWith(color: AppColors.white.withOpacity(0.4), fontSize: 11),
                ),
                Text(
                  'Visitors: 12,592',
                  style: AppTextStyles.bodyMedium.copyWith(color: AppColors.white.withOpacity(0.4), fontSize: 11),
                ),
                Text(
                  'Version: 1.2.0',
                  style: AppTextStyles.bodyMedium.copyWith(color: AppColors.white.withOpacity(0.4), fontSize: 11),
                ),
              ],
            ),
            
          const SizedBox(height: 100),
          Center(
            child: Column(
              children: [
                Image.asset(
                  'assets/images/logo_2.png',
                  height: isDesktop ? 240 : 180, // Slightly tuned for mobile
                  fit: BoxFit.contain,
                ).animate().fadeIn(delay: 500.ms).scale(begin: const Offset(0.9, 0.9)),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Powered by ThynkTech India',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.white.withOpacity(0.4),
                      fontSize: 11,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      )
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
          style: AppTextStyles.bodyLarge.copyWith(
            color: AppColors.white, 
            fontWeight: FontWeight.w800,
            fontSize: 18,
          ),
        ),
        const SizedBox(height: 32),
        ...links.map((link) => _FooterLink(
          text: link,
          onTap: () => _handleLinkTap(context, link),
        )),
      ],
    );
  }
}

class _FooterLink extends StatefulWidget {
  final String text;
  final VoidCallback onTap;

  const _FooterLink({required this.text, required this.onTap});

  @override
  State<_FooterLink> createState() => _FooterLinkState();
}

class _FooterLinkState extends State<_FooterLink> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: MouseRegion(
        onEnter: (_) => setState(() => isHovered = true),
        onExit: (_) => setState(() => isHovered = false),
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: widget.onTap,
          child: Text(
            widget.text,
            style: AppTextStyles.bodyMedium.copyWith(
              color: isHovered ? AppColors.white : AppColors.white.withOpacity(0.6),
              height: 1.4,
              fontSize: 14,
              decoration: isHovered ? TextDecoration.underline : TextDecoration.none,
            ),
          ),
        ),
      ),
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
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.white.withOpacity(0.05),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: AppColors.white.withOpacity(0.8), size: 16),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              text,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.white.withOpacity(0.6), 
                height: 1.6, 
                fontSize: 13,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
