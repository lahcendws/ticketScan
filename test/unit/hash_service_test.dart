import 'dart:io';
import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import '../../lib/core/services/hash_service.dart';

void main() {
  group('HashService', () {
    late File testFile;
    const String testContent = 'Hello, World!';
    const String expectedHash =
        'dffd6021bb2bd5b0af676290809ec3a53191dd81c7f70a4b28688a362182986f'; // SHA-256 of "Hello, World!"

    setUp(() async {
      // Create a temporary file for testing
      final dir = await Directory.systemTemp.createTemp();
      testFile = File('${dir.path}/test_file.txt');
      await testFile.writeAsString(testContent);
    });

    tearDown(() async {
      await testFile.delete();
      await testFile.parent.delete();
    });

    test('computeSha256 returns correct hash for a file', () async {
      final hash = await HashService.computeSha256(testFile);
      expect(hash, expectedHash);
    });

    test('computeSha256 works with empty file', () async {
      final emptyFile = File('${testFile.parent.path}/empty.txt');
      await emptyFile.writeAsString('');
      const String emptyHash =
          'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855'; // SHA-256 of empty string

      final hash = await HashService.computeSha256(emptyFile);
      expect(hash, emptyHash);

      await emptyFile.delete();
    });
  });
}
