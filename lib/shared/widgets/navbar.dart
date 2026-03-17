import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import 'package:responsive_framework/responsive_framework.dart';

class Navbar extends StatefulWidget {
  final Function(int) onNavTap;
  final int activeIndex;

  const Navbar({
    super.key,
    required this.onNavTap,
    required this.activeIndex,
  });

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveBreakpoints.of(context).isDesktop;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 100 : 20,
        vertical: 20,
      ),
      decoration: BoxDecoration(
        color: AppColors.lightGray.withOpacity(0.98),
        border: Border(
          bottom: BorderSide(color: AppColors.dividerColor.withOpacity(0.1)),
        ),
      ),
      child: Row(
        children: [
          // Logo
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () => widget.onNavTap(0),
              child: Image.asset(
                'assets/images/logo_1.png',
                height: 80,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Row(
                    children: [
                      const Icon(Icons.grid_view_rounded, color: AppColors.black, size: 24),
                      const SizedBox(width: 10),
                      Text(
                        'Urban Black',
                        style: AppTextStyles.h3.copyWith(fontSize: 20, fontWeight: FontWeight.w800),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
          const Spacer(),
          // Links
          if (isDesktop) ...[
            _NavLink(
              title: 'Home',
              isActive: widget.activeIndex == 0,
              onTap: () => widget.onNavTap(0),
            ),
            _NavLink(
              title: 'Services',
              isActive: widget.activeIndex == 1,
              onTap: () => widget.onNavTap(1),
            ),
            _NavLink(
              title: 'Drivers',
              isActive: widget.activeIndex == 4, 
              onTap: () => widget.onNavTap(4),
            ),
            _NavLink(
              title: 'Safety',
              isActive: widget.activeIndex == 2, // Assuming Safety mapping
              onTap: () => widget.onNavTap(2),
            ),
            _NavLink(
              title: 'Contact',
              isActive: widget.activeIndex >= 6,
              onTap: () => widget.onNavTap(6),
            ),
            const SizedBox(width: 20),
            // Book Now Pill Button
            _NavButton(
              text: 'Book Now',
              onPressed: () => widget.onNavTap(5),
            ),
          ]
 else
            IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () {
                // Mobile drawer placeholder
              },
            ),
        ],
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  final String title;
  final bool isActive;
  final VoidCallback onTap;

  const _NavLink({
    required this.title,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            widget.title,
            style: AppTextStyles.navLink.copyWith(
              color: (isHovered || widget.isActive) ? AppColors.black : AppColors.black,
              fontWeight: widget.isActive ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

class _NavButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;

  const _NavButton({required this.text, required this.onPressed});

  @override
  State<_NavButton> createState() => _NavButtonState();
}

class _NavButtonState extends State<_NavButton> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: OutlinedButton(
        onPressed: widget.onPressed,
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: isHovered ? AppColors.black : AppColors.dividerColor),
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
          backgroundColor: isHovered ? AppColors.black : Colors.transparent,
          foregroundColor: isHovered ? AppColors.white : AppColors.black,
        ),
        child: Text(
          widget.text,
          style: AppTextStyles.button.copyWith(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
