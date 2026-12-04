import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:ticketscan_new/core/services/offline_hash_queue.dart';
import 'package:ticketscan_new/core/services/supabase_service.dart';

import 'offline_hash_queue_test.mocks.dart';

// Generate mocks for SupabaseService
@GenerateMocks([SupabaseService])
void main() {
  late MockSupabaseService mockSupabaseService;
  const String testFilePath = '/tmp/test_file.png';
  const String testHash =
      'a1b2c3d4e5f6789012345678901234567890abcdef1234567890abcdef123456';

  setUp(() async {
    // Initialize Hive for testing
    await Hive.initFlutter();
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(HashQueueItemAdapter());
    }
    // Use a temporary directory for Hive boxes in tests
    await Hive.openBox<HashQueueItem>('hashQueue');

    // Create mock SupabaseService
    mockSupabaseService = MockSupabaseService();
  });

  tearDown(() async {
    // Clean up Hive boxes
    if (Hive.isBoxOpen('hashQueue')) {
      await Hive.box('hashQueue').deleteAllFromBox();
      await Hive.box('hashQueue').close();
    }
  });

  group('OfflineHashQueue', () {
    test('initHashQueue initializes Hive correctly', () async {
      await initHashQueue();
      expect(Hive.isBoxOpen('hashQueue'), isTrue);
    });

    test('enqueueHash adds item to queue', () async {
      await enqueueHash(testFilePath, testHash);
      final box = Hive.box<HashQueueItem>('hashQueue');
      expect(box.length, 1);
      final item = box.getAt(0);
      expect(item?.filePath, testFilePath);
      expect(item?.hashHex, testHash);
    });

    test(
      'processHashQueue calls SupabaseService.storeHash and removes item on success',
      () async {
        // Arrange: enqueue an item
        await enqueueHash(testFilePath, testHash);

        // Mock SupabaseService.storeHash to succeed
        when(mockSupabaseService.storeHash(any)).thenAnswer(
          (_) async => {
            'id': 1,
            'created_at': DateTime.now().toIso8601String(),
            'user_id': 'test_user',
          },
        );

        // Act: process the queue
        await processHashQueue();

        // Assert: item should be removed from queue
        final box = Hive.box<HashQueueItem>('hashQueue');
        expect(box.length, 0);

        // Verify that storeHash was called with the correct hash
        verify(mockSupabaseService.storeHash(testHash)).called(1);
      },
    );

    test('processHashQueue keeps item in queue on failure', () async {
      // Arrange: enqueue an item
      await enqueueHash(testFilePath, testHash);

      // Mock SupabaseService.storeHash to throw an exception
      when(
        mockSupabaseService.storeHash(any),
      ).thenThrow(Exception('Network error'));

      // Act: process the queue
      await processHashQueue();

      // Assert: item should still be in queue
      final box = Hive.box<HashQueueItem>('hashQueue');
      expect(box.length, 1);

      // Verify that storeHash was called
      verify(mockSupabaseService.storeHash(testHash)).called(1);
    });
  });
}
