import 'package:flutter_test/flutter_test.dart';
import 'dart:convert';
import 'dart:io';

void main() {
  test('ARB files have consistent key counts', () {
    // Load French ARB from file
    final frFile = File('lib/l10n/app_fr.arb');
    final frContent = frFile.readAsStringSync();
    final frJson = jsonDecode(frContent) as Map<String, dynamic>;
    final frMap = <String, String>{};
    frJson.forEach((key, value) {
      if (value is String) {
        frMap[key] = value;
      }
    });

    // Load English ARB from file
    final enFile = File('lib/l10n/app_en.arb');
    final enContent = enFile.readAsStringSync();
    final enJson = jsonDecode(enContent) as Map<String, dynamic>;
    final enMap = <String, String>{};
    enJson.forEach((key, value) {
      if (value is String) {
        enMap[key] = value;
      }
    });

    final frKeys = frMap.keys.where((k) => !k.startsWith('@')).toSet();
    final enKeys = enMap.keys.where((k) => !k.startsWith('@')).toSet();

    // Both ARB files should have the same number of keys
    expect(
      frKeys.length,
      equals(enKeys.length),
      reason:
          'French ARB (${frKeys.length}) and English ARB (${enKeys.length}) have different key counts',
    );

    // French must have all English keys
    expect(
      frKeys.containsAll(enKeys),
      true,
      reason:
          'French ARB is missing some English keys: ${enKeys.difference(frKeys)}',
    );

    // English must have all French keys
    expect(
      enKeys.containsAll(frKeys),
      true,
      reason:
          'English ARB is missing some French keys: ${frKeys.difference(enKeys)}',
    );
  });
}
