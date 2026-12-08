import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';

class OnboardingService {
  static bool onboardingComplete = false;

  static Future<void> init() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      onboardingComplete =
          prefs.getBool(AppConstants.prefOnboardingComplete) ?? false;
    } catch (e) {
      debugPrint('Erreur initialisation onboarding: $e');
      onboardingComplete = false;
    }
  }

  static bool isOnboardingComplete() => onboardingComplete;

  static Future<void> setOnboardingComplete() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(AppConstants.prefOnboardingComplete, true);
      onboardingComplete = true;
    } catch (e) {
      debugPrint('Erreur sauvegarde onboarding: $e');
    }
  }
}
