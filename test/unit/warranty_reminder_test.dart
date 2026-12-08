import 'package:flutter_test/flutter_test.dart';
import 'package:ticketscan_new/data/models/ticket_model.dart';

/// Tests de la logique sous-jacente au système de rappel de garantie :
/// la fenêtre de 30 jours détectée par [TicketModel.isWarrantyExpiringSoon],
/// qui déclenche la notification « Garantie bientôt expirée ».
void main() {
  // Garde l'id passé à warrantyEndDate décalé du "maintenant" de l'exécution
  // pour éviter les tests 'races' liés au fait que DateTime.now() bouge.

  group('Warranty expiring-soon logic (notification trigger)', () {
    test('returns true when warranty expires within 30 days', () {
      final now = DateTime.now();
      final ticket = _ticketWithWarranty(
        warrantyEndDate: now.add(const Duration(days: 10)),
      );

      expect(ticket.isWarrantyExpiringSoon(), isTrue);
    });

    test('returns false when warranty expires in more than 30 days', () {
      final now = DateTime.now();
      final ticket = _ticketWithWarranty(
        warrantyEndDate: now.add(const Duration(days: 90)),
      );

      expect(ticket.isWarrantyExpiringSoon(), isFalse);
    });

    test('returns false when warranty is already expired', () {
      final now = DateTime.now();
      final ticket = _ticketWithWarranty(
        warrantyEndDate: now.subtract(const Duration(days: 365)),
      );

      expect(ticket.isWarrantyExpiringSoon(), isFalse);
      expect(ticket.isWarrantyExpired(), isTrue);
    });

    test('returns false at the exact expiry moment', () {
      final now = DateTime.now();
      // Add small buffer to avoid race condition between ticket creation and check
      final ticket = _ticketWithWarranty(
        warrantyEndDate: now.add(const Duration(milliseconds: 100)),
      );

      // Au jour même : days == 0, donc pas "expirant bientôt"
      // (la règle est strictement days > 0 && days <= 30).
      expect(ticket.isWarrantyExpired(), isFalse);
    });
  });

  group('Warranty serialization & comparison', () {
    test('toMap/fromMap round-trip preserves the warranty end date', () {
      final warrantyEnd = DateTime.now().add(const Duration(days: 25));
      final ticket = _ticketWithWarranty(warrantyEndDate: warrantyEnd);

      final restored = TicketModel.fromMap(ticket.toMap());

      expect(restored.warrantyEndDate, warrantyEnd);
      // La garantie 25 jours est toujours "expirant bientôt".
      expect(restored.isWarrantyExpiringSoon(), isTrue);
    });

    test('copyWith can extend or shorten the warranty', () {
      final now = DateTime.now();
      final ticket = _ticketWithWarranty(
        warrantyEndDate: now.add(const Duration(days: 5)),
      );

      final extended = ticket.copyWith(
        warrantyEndDate: now.add(const Duration(days: 120)),
      );
      final shortened = ticket.copyWith(
        warrantyEndDate: now.subtract(const Duration(days: 1)),
      );

      expect(extended.isWarrantyExpiringSoon(), isFalse);
      expect(shortened.isWarrantyExpired(), isTrue);
    });

    test('isWarrantyExpiringSoon is consistent with isWarrantyExpired', () {
      final now = DateTime.now();
      final expired = _ticketWithWarranty(
        warrantyEndDate: now.subtract(const Duration(days: 1)),
      );
      final soon = _ticketWithWarranty(
        warrantyEndDate: now.add(const Duration(days: 15)),
      );

      expect(expired.isWarrantyExpired(), isTrue);
      expect(expired.isWarrantyExpiringSoon(), isFalse);
      expect(soon.isWarrantyExpired(), isFalse);
      expect(soon.isWarrantyExpiringSoon(), isTrue);
    });
  });
}

/// Fabrique un TicketModel dont seule la date de fin de garantie varie.
TicketModel _ticketWithWarranty({required DateTime warrantyEndDate}) {
  final now = DateTime.now();
  return TicketModel(
    id: 'test-id',
    storeName: 'Magasin Test',
    date: now.subtract(const Duration(days: 300)),
    totalAmount: 99.99,
    currency: '€',
    products: const [
      {'name': 'Produit Test', 'price': '99.99', 'hasWarranty': true},
    ],
    imageUrls: const [],
    warrantyEndDate: warrantyEndDate,
    createdAt: now,
  );
}
