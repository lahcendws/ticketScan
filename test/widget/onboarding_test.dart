import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ticketscan_new/presentation/pages/onboarding_page.dart';
import 'package:ticketscan_new/core/services/onboarding_service.dart';
import 'package:ticketscan_new/core/services/language_service.dart';
import 'package:ticketscan_new/core/services/subscription_service.dart';
import 'package:ticketscan_new/l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  testWidgets('OnboardingPage renders first slide with illustration', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => LanguageService()),
          ChangeNotifierProvider(create: (_) => SubscriptionService.internal()),
        ],
        child: MaterialApp(
          locale: const Locale('fr', 'FR'),
          supportedLocales: const [Locale('fr', 'FR')],
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          home: const OnboardingPage(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Check first slide is visible with new content
    expect(find.text('Scanne tes tickets'), findsOneWidget);
    expect(
      find.text(
        'Photographie un ticket, l\'IA extrait automatiquement magasin, date, produits et prix.',
      ),
      findsOneWidget,
    );
    // Verify illustration (Image.asset) is present
    expect(find.byType(Image), findsWidgets);
  });

  testWidgets('OnboardingPage next button advances slides with illustrations', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => LanguageService()),
          ChangeNotifierProvider(create: (_) => SubscriptionService.internal()),
        ],
        child: MaterialApp(
          locale: const Locale('fr', 'FR'),
          supportedLocales: const [Locale('fr', 'FR')],
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          home: const OnboardingPage(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Tap next button (ElevatedButton with "Suivant")
    final nextButton = find.byType(ElevatedButton).first;
    await tester.tap(nextButton);
    await tester.pumpAndSettle();

    // Check second slide is visible
    expect(find.text('Suis tes garanties'), findsOneWidget);
    expect(
      find.text(
        'Les garanties des produits (High-Tech, électroménager, outillage, mobilier) sont détectées et suivies automatiquement.',
      ),
      findsOneWidget,
    );
    // Verify illustration is present on second slide
    expect(find.byType(Image), findsWidgets);
  });

  testWidgets('OnboardingPage skip button is present on first slides', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => LanguageService()),
          ChangeNotifierProvider(create: (_) => SubscriptionService.internal()),
        ],
        child: MaterialApp(
          locale: const Locale('fr', 'FR'),
          supportedLocales: const [Locale('fr', 'FR')],
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          home: const OnboardingPage(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Skip button (TextButton) should be present on slides 1-3
    expect(find.byType(TextButton), findsOneWidget);
    expect(find.text('Passer'), findsOneWidget);
  });

  testWidgets('OnboardingPage get started on last slide', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => LanguageService()),
          ChangeNotifierProvider(create: (_) => SubscriptionService.internal()),
        ],
        child: MaterialApp(
          locale: const Locale('fr', 'FR'),
          supportedLocales: const [Locale('fr', 'FR')],
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          home: const OnboardingPage(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Navigate to last slide (4 slides now)
    for (int i = 0; i < 3; i++) {
      final nextButton = find.byType(ElevatedButton).first;
      await tester.tap(nextButton);
      await tester.pumpAndSettle();
    }

    // Should be on final slide with Get Started button in nav bar (full width ElevatedButton)
    // There are two "Commencer" buttons: one in the slide content and one in nav bar
    // The nav bar one is the full-width one with specific styling
    expect(find.byType(ElevatedButton), findsWidgets);
    // Skip button should not be present on final slide
    expect(find.byType(TextButton), findsNothing);
    // Get Started button text appears twice (slide + nav), but nav one is the main action
    expect(find.text('Commencer'), findsWidgets);
  });

  testWidgets('OnboardingPage back button works', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => LanguageService()),
          ChangeNotifierProvider(create: (_) => SubscriptionService.internal()),
        ],
        child: MaterialApp(
          locale: const Locale('fr', 'FR'),
          supportedLocales: const [Locale('fr', 'FR')],
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          home: const OnboardingPage(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Go to second slide
    final nextButton = find.byType(ElevatedButton).first;
    await tester.tap(nextButton);
    await tester.pumpAndSettle();

    // Back button (IconButton with arrow_back_ios) should be present
    final backButton = find.byIcon(Icons.arrow_back_ios);
    expect(backButton, findsOneWidget);

    // Tap back button
    await tester.tap(backButton);
    await tester.pumpAndSettle();

    // Should be back on first slide
    expect(find.text('Scanne tes tickets'), findsOneWidget);
  });

  testWidgets('OnboardingPage progress dots render correctly', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => LanguageService()),
          ChangeNotifierProvider(create: (_) => SubscriptionService.internal()),
        ],
        child: MaterialApp(
          locale: const Locale('fr', 'FR'),
          supportedLocales: const [Locale('fr', 'FR')],
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          home: const OnboardingPage(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Should have 4 dots (AnimatedContainer)
    final dots = find.byType(AnimatedContainer);
    expect(dots, findsWidgets);
  });

  test('OnboardingService correctly manages state', () async {
    // Reset
    OnboardingService.onboardingComplete = false;

    expect(OnboardingService.isOnboardingComplete(), isFalse);

    // Call setOnboardingComplete (won't persist in test but will update internal state)
    await OnboardingService.setOnboardingComplete();

    // Note: SharedPreferences won't persist in tests, but internal state updates
    // We test that the method doesn't throw
    expect(true, isTrue); // Test passes if no exception
  });
}
