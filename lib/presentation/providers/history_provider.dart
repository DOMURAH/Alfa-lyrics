import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_premium_app/data/services/history_service.dart';

class HistoryNotifier extends StateNotifier<List<HistoryEntry>> {
  HistoryNotifier() : super([]) {
    _load();
  }

  Future<void> _load() async {
    state = await HistoryService.instance.getEntries();
  }

  Future<void> addEntry(HistoryEntry entry) async {
    await HistoryService.instance.addEntry(entry);
    state = [entry, ...state];
  }

  Future<void> clearAll() async {
    await HistoryService.instance.clearAll();
    state = [];
  }

  Future<void> refresh() async => _load();
}

final historyProvider =
    StateNotifierProvider<HistoryNotifier, List<HistoryEntry>>(
  (ref) => HistoryNotifier(),
);
