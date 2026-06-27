import '../constants/app_constants.dart';

/// Lightweight event view used by pure logic helpers and tests.
class LinkedEventView {
  const LinkedEventView({
    required this.eventId,
    required this.createdTs,
    this.eventType,
  });

  final String eventId;
  final int createdTs;
  final EventType? eventType;
}

/// Result of last-date computation for an asset detail header.
class LastDateResult {
  const LastDateResult({
    required this.label,
    required this.timestamp,
  });

  final String label;
  final DateTime timestamp;
}

/// Returns last service date from linked events, or last activity if none typed.
LastDateResult? computeLastDate(List<LinkedEventView> events) {
  if (events.isEmpty) return null;

  final sorted = [...events]..sort((a, b) => b.createdTs.compareTo(a.createdTs));

  final serviceEvents = sorted
      .where((e) => e.eventType == EventType.service)
      .toList();
  if (serviceEvents.isNotEmpty) {
    return LastDateResult(
      label: 'Last service',
      timestamp: DateTime.fromMillisecondsSinceEpoch(serviceEvents.first.createdTs),
    );
  }

  return LastDateResult(
    label: 'Last activity',
    timestamp: DateTime.fromMillisecondsSinceEpoch(sorted.first.createdTs),
  );
}

/// Whether linking [eventId] to [assetId] is valid (no duplicate link).
bool canLinkEvent({
  required String eventId,
  required String assetId,
  required Set<String> existingLinksForEvent,
}) {
  if (eventId.isEmpty || assetId.isEmpty) return false;
  final key = '$assetId|$eventId';
  return !existingLinksForEvent.contains(key);
}

String linkKey(String assetId, String eventId) => '$assetId|$eventId';
