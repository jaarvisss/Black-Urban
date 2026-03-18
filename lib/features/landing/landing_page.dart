import 'package:flutter/material.dart';
import 'widgets/hero_section.dart';
import 'widgets/welcome_section.dart';
import 'widgets/services_section.dart';
import 'widgets/safety_section.dart';
import 'widgets/experience_section.dart';
import 'widgets/why_choose_us_section.dart';
import 'widgets/cta_section.dart';
import 'widgets/footer_section.dart';
import '../../shared/widgets/navbar.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final ScrollController _scrollController = ScrollController();
  final List<GlobalKey> _sectionKeys = List.generate(8, (index) => GlobalKey());
  int _activeIndex = 0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    double offset = _scrollController.offset;
    int index = 0;
    // Basic heuristic for active section tracking
    if (offset < 600) {
      index = 0;
    } else if (offset < 1400) {
      index = 1;
    } else if (offset < 2200) {
      index = 2; // Services
    } else if (offset < 3000) {
      index = 3;
    } else if (offset < 3800) {
      index = 4;
    } else if (offset < 4600) {
      index = 5;
    } else if (offset < 5400) {
      index = 6;
    } else {
      index = 7;
    }

    if (index != _activeIndex) {
      setState(() {
        _activeIndex = index;
      });
    }
  }

  void _scrollToSection(int index) {
    Scrollable.ensureVisible(
      _sectionKeys[index].currentContext!,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                HeroSection(key: _sectionKeys[0]),
                WelcomeSection(key: _sectionKeys[1]),
                ServicesSection(key: _sectionKeys[2]),
                SafetySection(key: _sectionKeys[3]),
                ExperienceSection(key: _sectionKeys[4]),
                WhyChooseUsSection(key: _sectionKeys[5]),
                CTASection(key: _sectionKeys[6]),
                FooterSection(key: _sectionKeys[7]),
              ],
            ),
          ),
          // Sticky Navbar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Navbar(
              activeIndex: _activeIndex,
              onNavTap: _scrollToSection,
            ),
          ),
        ],
      ),
    );
  }
}
