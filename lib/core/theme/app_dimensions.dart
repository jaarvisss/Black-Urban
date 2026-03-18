import 'package:flutter/material.dart';

class AppDimensions {
  // Section Spacing
  static const double sectionPaddingDesktop = 120.0;
  static const double sectionPaddingMobile = 80.0;
  
  // Card Styles
  static const double cardBorderRadius = 24.0;
  static const double cardPadding = 24.0;
  
  // Content Max Width
  static const double maxContentWidth = 1200.0;
  
  // Responsive Breakpoints (internal shortcuts)
  static bool isTablet(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return width >= 600 && width < 1100;
  }
}
