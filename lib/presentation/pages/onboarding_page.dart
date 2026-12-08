import 'package:flutter/material.dart';
import 'package:ticketscan_new/l10n/app_localizations.dart';
import 'package:ticketscan_new/core/services/onboarding_service.dart';
import 'package:ticketscan_new/presentation/pages/auth_page.dart';
import 'package:ticketscan_new/presentation/widgets/onboarding_images.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage>
    with TickerProviderStateMixin {
  late PageController _pageController;
  int _currentPage = 0;

  // 4 slides: scan, warranties, everything in place, freemium
  static const _totalPages = 4;

  // Animation controllers par slide pour relancer l'entrée à chaque page
  late final List<AnimationController> _slideControllers;
  late final List<Animation<double>> _slideAnimations;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();

    // Initialiser les contrôleurs d'animation par slide
    _slideControllers = List.generate(
      _totalPages,
      (_) => AnimationController(
        duration: const Duration(milliseconds: 700),
        vsync: this,
      ),
    );
    _slideAnimations = _slideControllers
        .map(
          (c) => Tween<double>(
            begin: 0.0,
            end: 1.0,
          ).animate(CurvedAnimation(parent: c, curve: Curves.easeOutCubic)),
        )
        .toList();

    // Démarrer l'animation de la première slide
    _slideControllers[0].forward();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Précharger les 4 images WebP pour éviter tout clignotement au swipe
    final imagePaths = OnboardingSlideData.slides
        .map((s) => s.imagePath)
        .toList();
    for (final path in imagePaths) {
      precacheImage(AssetImage(path), context);
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    for (final controller in _slideControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _totalPages - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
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
    }
  }

  void _onPageChanged(int index) {
    setState(() => _currentPage = index);
    // Relancer l'animation de la nouvelle slide
    _slideControllers[index].forward(from: 0.0);
  }

  void _finishOnboarding() async {
    await OnboardingService.setOnboardingComplete();
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const AuthPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isSmallScreen = MediaQuery.of(context).size.width < 360;
    final slides = OnboardingSlideData.slides;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // PageView with onboarding slides
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: _onPageChanged,
                children: List.generate(_totalPages, (index) {
                  final slide = slides[index];
                  // Utiliser un switch pour mapper les clés aux getters AppLocalizations
                  String title;
                  String description;
                  String semanticLabel;
                  switch (slide.titleKey) {
                    case 'onboardingTitle1':
                      title = locale.onboardingTitle1;
                      description = locale.onboardingDesc1;
                      semanticLabel = locale.onboardingTitle1;
                      break;
                    case 'onboardingTitle2':
                      title = locale.onboardingTitle2;
                      description = locale.onboardingDesc2;
                      semanticLabel = locale.onboardingTitle2;
                      break;
                    case 'onboardingTitle3':
                      title = locale.onboardingTitle3;
                      description = locale.onboardingDesc3;
                      semanticLabel = locale.onboardingTitle3;
                      break;
                    case 'onboardingTitle4':
                      title = locale.onboardingTitle4;
                      description = locale.onboardingDesc4;
                      semanticLabel = locale.onboardingTitle4;
                      break;
                    default:
                      title = '';
                      description = '';
                      semanticLabel = '';
                  }
                  return _buildSlide(
                    title: title,
                    description: description,
                    semanticLabel: semanticLabel,
                    locale: locale,
                    imagePath: slide.imagePath,
                    animation: _slideAnimations[index],
                    isLastSlide: index == _totalPages - 1,
                    onGetStarted: index == _totalPages - 1
                        ? _finishOnboarding
                        : null,
                  );
                }),
              ),
            ),

            // Progress indicator (dots)
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Padding(
                key: ValueKey(_totalPages),
                padding: const EdgeInsets.only(bottom: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(_totalPages, (index) {
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: _currentPage == index ? 24 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _currentPage == index
                            ? theme.colorScheme.primary
                            : theme.colorScheme.primary.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    );
                  }),
                ),
              ),
            ),

            // Navigation controls
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isSmallScreen ? 16 : 24,
                vertical: 16,
              ),
              child: Row(
                children: [
                  // Back button (visible on slides 2-4)
                  if (_currentPage > 0)
                    Semantics(
                      label: locale.onboardingSkip,
                      button: true,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back_ios),
                        onPressed: _previousPage,
                        tooltip: 'Retour',
                      ),
                    )
                  else
                    const SizedBox(width: 48), // Placeholder for alignment
                  // Navigation buttons: Skip on left, Next/Get Started on right
                  Expanded(
                    child: Row(
                      children: [
                        // Skip button (visible on slides 1-3)
                        if (_currentPage < _totalPages - 1)
                          Expanded(
                            child: Semantics(
                              label: locale.onboardingSkip,
                              button: true,
                              child: TextButton(
                                onPressed: _finishOnboarding,
                                child: Text(
                                  locale.onboardingSkip,
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 14 : 16,
                                  ),
                                ),
                              ),
                            ),
                          )
                        else
                          const Expanded(child: SizedBox()), // Placeholder
                        // Next/Get Started button
                        if (_currentPage < _totalPages - 1)
                          Expanded(
                            child: Semantics(
                              label: locale.onboardingNext,
                              button: true,
                              child: ElevatedButton(
                                onPressed: _nextPage,
                                style: ElevatedButton.styleFrom(
                                  minimumSize: Size(
                                    _currentPage == _totalPages - 2
                                        ? double.infinity
                                        : 100,
                                    50,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(25),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                    vertical: isSmallScreen ? 12 : 16,
                                    horizontal: _currentPage == _totalPages - 2
                                        ? 0
                                        : 24,
                                  ),
                                ),
                                child: Text(
                                  _currentPage == _totalPages - 2
                                      ? locale.onboardingGetStarted
                                      : locale.onboardingNext,
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 16 : 18,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          )
                        else
                          Expanded(
                            child: Semantics(
                              label: locale.onboardingGetStarted,
                              button: true,
                              child: ElevatedButton(
                                onPressed: _finishOnboarding,
                                style: ElevatedButton.styleFrom(
                                  minimumSize: const Size(double.infinity, 50),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(25),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                    vertical: isSmallScreen ? 12 : 16,
                                  ),
                                ),
                                child: Text(
                                  locale.onboardingGetStarted,
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 16 : 18,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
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
    required String semanticLabel,
    required AppLocalizations locale,
    required String imagePath,
    required Animation<double> animation,
    bool isLastSlide = false,
    VoidCallback? onGetStarted,
  }) {
    return Semantics(
      label: semanticLabel,
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width < 360 ? 20 : 32,
            vertical: 24,
          ),
          child: LayoutBuilder(
            builder: (ctx, constraints) {
              final illustrationHeight = constraints.maxHeight * 0.5;
              final screenWidth = MediaQuery.of(context).size.width;
              final cacheWidth =
                  (screenWidth * MediaQuery.of(context).devicePixelRatio)
                      .round();
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Illustration WebP avec animation d'entrée fade/slide + dégradé overlay
                  SizedBox(
                    width: constraints.maxWidth,
                    height: illustrationHeight,
                    child: AnimatedBuilder(
                      animation: animation,
                      builder: (_, _) {
                        final slideProgress = animation.value.clamp(0.0, 1.0);
                        final fadeOpacity = slideProgress;
                        final slideOffset = (1.0 - slideProgress) * 30.0;
                        return Transform.translate(
                          offset: Offset(0, slideOffset),
                          child: Opacity(
                            opacity: fadeOpacity,
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                // Image WebP
                                Image.asset(
                                  imagePath,
                                  fit: BoxFit.cover,
                                  cacheWidth: cacheWidth,
                                  excludeFromSemantics:
                                      true, // Image décorative
                                  errorBuilder: (context, error, stackTrace) =>
                                      Container(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.primaryContainer,
                                        child: const Center(
                                          child: Icon(
                                            Icons.image_not_supported,
                                            size: 48,
                                          ),
                                        ),
                                      ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Title
                  Flexible(
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                      textAlign: TextAlign.center,
                      softWrap: true,
                      overflow: TextOverflow.visible,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Description
                  Flexible(
                    child: Text(
                      description,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                        height: 1.4,
                      ),
                      textAlign: TextAlign.center,
                      softWrap: true,
                      overflow: TextOverflow.visible,
                    ),
                  ),

                  // Get Started button on last slide (inline, below description)
                  if (isLastSlide && onGetStarted != null) ...[
                    const SizedBox(height: 32),
                    Semantics(
                      label: locale.onboardingGetStarted,
                      button: true,
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: onGetStarted,
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(double.infinity, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: Text(
                            locale.onboardingGetStarted,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
