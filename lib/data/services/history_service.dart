import 'package:hive_flutter/hive_flutter.dart';

enum HistoryActionType {
  subjectCreated,
  subjectUpdated,
  subjectDeleted,
  subjectFavorited,
  subjectUnfavorited,
  chapterCreated,
  chapterUpdated,
  chapterDeleted,
  notificationScheduled,
  notificationCanceled,
  settingsChanged,
}

class HistoryEntry {
  final String id;
  final HistoryActionType actionType;
  final String title;
  final String? subtitle;
  final DateTime timestamp;

  HistoryEntry({
    required this.id,
    required this.actionType,
    required this.title,
    this.subtitle,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'id': id,
        'actionType': actionType.name,
        'title': title,
        'subtitle': subtitle,
        'timestamp': timestamp.toIso8601String(),
      };

  factory HistoryEntry.fromJson(Map<String, dynamic> json) {
    return HistoryEntry(
      id: json['id'] as String? ?? '',
      actionType: HistoryActionType.values.firstWhere(
        (e) => e.name == json['actionType'],
        orElse: () => HistoryActionType.subjectUpdated,
      ),
      title: json['title'] as String? ?? '',
      subtitle: json['subtitle'] as String?,
      timestamp: DateTime.tryParse(json['timestamp'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}

class HistoryService {
  HistoryService._();
  static final HistoryService instance = HistoryService._();

  static const String _boxName = 'history';

  Future<Box<Map>> _openBox() async {
    return await Hive.openBox<Map>(_boxName);
  }

  Future<void> addEntry(HistoryEntry entry) async {
    final box = await _openBox();
    await box.add(entry.toJson());
  }

  Future<List<HistoryEntry>> getEntries() async {
    final box = await _openBox();
    final entries = box.values.map((map) {
      return HistoryEntry.fromJson(Map<String, dynamic>.from(map));
    }).toList();
    // Most recent first
    entries.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return entries;
  }

  Future<void> clearAll() async {
    final box = await _openBox();
    await box.clear();
  }
}
