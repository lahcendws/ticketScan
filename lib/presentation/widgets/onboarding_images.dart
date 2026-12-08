// Centralisation des chemins d'images et données des slides d'onboarding.
// Ne contient AUCUNE logique de rendu — seulement des constantes et un modèle de données.

class OnboardingImages {
  OnboardingImages._();

  static const String slide1 = 'assets/onboarding/phone_scann_receipt.webp';
  static const String slide2 = 'assets/onboarding/warrantees_protection.webp';
  static const String slide3 = 'assets/onboarding/all_in_one.webp';
  static const String slide4 = 'assets/onboarding/3tickets_to_premium.webp';
}

/// Modèle de données pour un slide d'onboarding.
class OnboardingSlideData {
  const OnboardingSlideData({
    required this.titleKey,
    required this.descKey,
    required this.imagePath,
  });

  final String
  titleKey; // Clé de localisation pour le titre (ex: 'onboardingTitle1')
  final String descKey; // Clé de localisation pour la description
  final String imagePath; // Chemin vers l'image WebP

  /// Liste ordonnée des 4 slides d'onboarding.
  static const List<OnboardingSlideData> slides = [
    OnboardingSlideData(
      titleKey: 'onboardingTitle1',
      descKey: 'onboardingDesc1',
      imagePath: OnboardingImages.slide1,
    ),
    OnboardingSlideData(
      titleKey: 'onboardingTitle2',
      descKey: 'onboardingDesc2',
      imagePath: OnboardingImages.slide2,
    ),
    OnboardingSlideData(
      titleKey: 'onboardingTitle3',
      descKey: 'onboardingDesc3',
      imagePath: OnboardingImages.slide3,
    ),
    OnboardingSlideData(
      titleKey: 'onboardingTitle4',
      descKey: 'onboardingDesc4',
      imagePath: OnboardingImages.slide4,
    ),
  ];
}
