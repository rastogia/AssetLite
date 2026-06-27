import 'package:assetlite/core/constants/app_constants.dart';
import 'package:assetlite/core/domain/event_logic.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('computeLastDate', () {
    test('returns last service when SERVICE events exist', () {
      final result = computeLastDate([
        const LinkedEventView(
          eventId: '1',
          createdTs: 1000,
          eventType: EventType.purchase,
        ),
        const LinkedEventView(
          eventId: '2',
          createdTs: 3000,
          eventType: EventType.service,
        ),
        const LinkedEventView(
          eventId: '3',
          createdTs: 2000,
          eventType: EventType.service,
        ),
      ]);

      expect(result, isNotNull);
      expect(result!.label, 'Last service');
      expect(result.timestamp.millisecondsSinceEpoch, 3000);
    });

    test('falls back to last activity when no SERVICE events', () {
      final result = computeLastDate([
        const LinkedEventView(
          eventId: '1',
          createdTs: 1000,
          eventType: EventType.issue,
        ),
        const LinkedEventView(
          eventId: '2',
          createdTs: 5000,
          eventType: EventType.repair,
        ),
      ]);

      expect(result, isNotNull);
      expect(result!.label, 'Last activity');
      expect(result.timestamp.millisecondsSinceEpoch, 5000);
    });

    test('returns null for empty list', () {
      expect(computeLastDate([]), isNull);
    });
  });

  group('canLinkEvent', () {
    test('allows new link', () {
      expect(
        canLinkEvent(
          eventId: 'e1',
          assetId: 'a1',
          existingLinksForEvent: {},
        ),
        isTrue,
      );
    });

    test('rejects duplicate link', () {
      expect(
        canLinkEvent(
          eventId: 'e1',
          assetId: 'a1',
          existingLinksForEvent: {linkKey('a1', 'e1')},
        ),
        isFalse,
      );
    });

    test('rejects empty ids', () {
      expect(
        canLinkEvent(
          eventId: '',
          assetId: 'a1',
          existingLinksForEvent: {},
        ),
        isFalse,
      );
    });
  });
}
