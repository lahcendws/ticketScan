import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:ticketscan_new/l10n/app_localizations.dart';
import 'package:ticketscan_new/presentation/widgets/bottom_navigation.dart';
import 'package:ticketscan_new/core/services/onboarding_service.dart';
import 'package:ticketscan_new/core/services/notification_service.dart';
import 'package:ticketscan_new/core/services/theme_service.dart';
import 'package:ticketscan_new/core/services/language_service.dart';
import 'package:ticketscan_new/presentation/pages/splash_page.dart';
import 'package:provider/provider.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> with TickerProviderStateMixin {
  late PageController _pageController;
  late AnimationController _logoController;
  late Animation<double> _logoAnimation;
  int _currentPage = 0;

  static const _totalPages = 4;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _logoController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _logoAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.elasticOut),
    );
    _logoController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _logoController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _totalPages - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
      setState(() => _currentPage++);
    } else {
      _finishOnboarding();
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
      setState(() => _currentPage--);
    }
  }

  void _finishOnboarding() async {
    await OnboardingService.setOnboardingComplete();
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const SplashPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // PageView with onboarding slides
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) => setState(() => _currentPage = index),
                children: [
                  // Slide 1: Scan receipts
                  _buildSlide(
                    title: locale.onboardingTitle1,
                    description: locale.onboardingDesc1,
                    icon: Icons.camera_alt,
                    svgPath: 'assets/icons/app_icon.png',
                  ),
                  // Slide 2: Auto warranty tracking
                  _buildSlide(
                    title: locale.onboardingTitle2,
                    description: locale.onboardingDesc2,
                    icon: Icons.calendar_today,
                    svgPath: 'assets/icons/app_icon.png',
                  ),
                  // Slide 3: Free tier limit
                  _buildSlide(
                    title: locale.onboardingTitle3,
                    description: locale.onboardingDesc3,
                    icon: Icons.lock_outline,
                    svgPath: 'assets/icons/app_icon.png',
                  ),
                  // Slide 4: Get started / skip
                  _buildFinalSlide(context, locale),
                ],
              ),
            ),

            // Navigation controls
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Skip button (visible on all slides except the last)
                  if (_currentPage < _totalPages - 1)
                    TextButton(
                      onPressed: _finishOnboarding,
                      child: Text(locale.onboardingSkip),
                    ),
                  // Nav buttons
                  Row(
                    children: [
                      if (_currentPage > 0)
                        IconButton(
                          icon: const Icon(Icons.arrow_back_ios),
                          onPressed: _previousPage,
                        ),
                      if (_currentPage < _totalPages - 1)
                        ElevatedButton(
                          onPressed: _nextPage,
                          child: Text(_currentPage == _totalPages - 2
                              ? locale.onboardingNext
                              : locale.onboardingGetStarted),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSlide({
    required String title,
    required String description,
    required IconData icon,
    required String svgPath,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon with animation
            AnimatedBuilder(
              animation: _logoAnimation,
              builder: (context, child) => Transform.scale(
                scale: _logoAnimation.value,
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: icon == Icons.camera_alt
                        ? SvgPicture.asset(
                            svgPath,
                            width: 40,
                            height: 40,
                            colorFilter: ColorFilter.mode(
                              Theme.of(context).colorScheme.primary,
                              BlendMode.srcIn,
                            ),
                          )
                        : Icon(
                            icon,
                            size: 40,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),

            // Title
            Text(
              title,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 16),

            // Description
            Text(
              description,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFinalSlide(BuildContext context, AppLocalizations locale) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: SvgPicture.asset(
                  'assets/icons/app_icon.png',
                  width: 40,
                  height: 40,
                  colorFilter: ColorFilter.mode(
                    Theme.of(context).colorScheme.primary,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),

            Text(
              'TicketScan',
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),

            // Brief description
            Text(
              'L\'application ultime pour scanner et suivre vos garanties',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 48),

            // Get Started button (full width)
            ElevatedButton(
              onPressed: _finishOnboarding,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              child: Text(locale.onboardingGetStarted),
            ),
          ],
        ),
      ),
    );
  }
}
