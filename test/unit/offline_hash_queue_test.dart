import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:ticketscan_new/core/services/offline_hash_queue.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const String testFilePath = '/tmp/test_file.png';
  const String testHash =
      'a1b2c3d4e5f6789012345678901234567890abcdef1234567890abcdef123456';

  // Simple test - just run one test without setup/teardown
  test('enqueueHash adds item to queue', () async {
    // Use unique dir and initialize
    final uniqueDir = 'test_hive_dir_${DateTime.now().millisecondsSinceEpoch}';
    Hive.init(uniqueDir);
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(HashQueueItemAdapter());
    }
    await Hive.openBox<HashQueueItem>('hashQueue');

    await enqueueHash(testFilePath, testHash);
    final box = Hive.box<HashQueueItem>('hashQueue');
    expect(box.length, 1);
    final item = box.getAt(0);
    expect(item?.filePath, testFilePath);
    expect(item?.hashHex, testHash);

    // Cleanup
    await box.close();
    await Hive.deleteFromDisk();
  });
}
