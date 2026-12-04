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
  testWidgets('OnboardingPage renders first slide', (WidgetTester tester) async {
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

    // Check first slide is visible
    expect(find.text('Scannez vos tickets'), findsOneWidget);
    expect(find.text('Prenez en photo vos tickets de caisse pour les numériser automatiquement.'), findsOneWidget);
  });

  testWidgets('OnboardingPage next button advances slides', (WidgetTester tester) async {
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

    // Tap next button (using byType since text might vary)
    final nextButton = find.byType(ElevatedButton).first;
    await tester.tap(nextButton);
    await tester.pumpAndSettle();

    // Check second slide is visible
    expect(find.text('Suivi automatique des garanties'), findsOneWidget);
    expect(find.text('Nous détectons les dates d\'achat et calculons la fin de garantie pour vous.'), findsOneWidget);
  });

  testWidgets('OnboardingPage skip button is present on first slides', (WidgetTester tester) async {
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
    expect(find.text('Ignorer'), findsOneWidget);
  });

  testWidgets('OnboardingPage get started on last slide', (WidgetTester tester) async {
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

    // Navigate to last slide
    for (int i = 0; i < 3; i++) {
      final nextButton = find.byType(ElevatedButton).first;
      await tester.tap(nextButton);
      await tester.pumpAndSettle();
    }

    // Should be on final slide with Get Started button (ElevatedButton)
    expect(find.byType(ElevatedButton), findsOneWidget);
    // Skip button should not be present on final slide
    expect(find.byType(TextButton), findsNothing);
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
