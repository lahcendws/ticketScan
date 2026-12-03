import 'package:flutter_test/flutter_test.dart';
import 'package:ticketscan_new/l10n/app_localizations_en.dart';
import 'package:ticketscan_new/l10n/app_localizations_fr.dart';

void main() {
  test('PDF labels are available in French and English', () {
    final french = AppLocalizationsFr();
    final english = AppLocalizationsEn();

    expect(french.pdfWarrantyCertificate, 'Certificat de garantie');
    expect(english.pdfWarrantyCertificate, 'PDF Warranty Certificate');
    expect(french.pdfPurchaseProof, "Preuve d'achat");
    expect(english.pdfPurchaseProof, 'Purchase Proof');
    expect(french.pdfWarrantied, 'Garanti');
    expect(english.pdfWarrantied, 'Warrantied');
  });
}
