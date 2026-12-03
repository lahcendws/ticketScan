import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ticketscan_new/l10n/app_localizations_en.dart';
import 'package:ticketscan_new/l10n/app_localizations_fr.dart';
import 'package:ticketscan_new/core/services/ocr_service.dart';

void main() {
  group('Scan error localization', () {
    final french = AppLocalizationsFr();
    final english = AppLocalizationsEn();

    test('provides French and English scan error messages', () {
      expect(french.scanErrorTitle, 'Erreur de scan');
      expect(english.scanErrorTitle, 'Scan Error');

      expect(
        french.scanNotAReceipt,
        "Ce n'est pas un ticket de caisse valide.",
      );
      expect(english.scanNotAReceipt, 'This is not a valid receipt.');

      expect(french.scanAccessDenied, 'Accès refusé.');
      expect(english.scanAccessDenied, 'Access denied.');

      expect(french.scanInvalidRequest, 'Requête invalide.');
      expect(english.scanInvalidRequest, 'Invalid request.');

      expect(french.scanServiceUnavailable, 'Service indisponible.');
      expect(english.scanServiceUnavailable, 'Service unavailable.');

      expect(french.scanServerError, 'Erreur serveur.');
      expect(english.scanServerError, 'Server error.');

      expect(
        french.scanMultiImageError,
        "Erreur lors de l'analyse multi-images.",
      );
      expect(english.scanMultiImageError, 'Error during multi-image analysis.');

      expect(french.scanTechnicalError, 'Erreur technique lors du scan.');
      expect(english.scanTechnicalError, 'Technical error during scan.');

      expect(french.scanUnexpectedError, 'Erreur inattendue.');
      expect(english.scanUnexpectedError, 'Unexpected error.');

      expect(french.scanSaveError, 'Erreur lors de la sauvegarde.');
      expect(english.scanSaveError, 'Error saving scan.');

      expect(french.scanQuotaExceeded, 'Limite de scans atteinte.');
      expect(english.scanQuotaExceeded, 'Scan quota exceeded.');
    });

    test('OCR exceptions expose stable localization keys', () {
      expect(
        NotAReceiptException('invalid image').messageKey,
        'scan_not_a_receipt',
      );
      expect(QuotaExceededException().messageKey, 'scan_quota_exceeded');
      expect(
        ScanTechnicalException(
          'access_denied',
          messageKey: 'scan_access_denied',
        ).messageKey,
        'scan_access_denied',
      );
    });
  });
}
