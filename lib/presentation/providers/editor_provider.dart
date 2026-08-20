import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_premium_app/data/services/settings_service.dart';

enum EditorMode { markdown, wysiwyg }

class EditorModeNotifier extends StateNotifier<EditorMode?> {
  EditorModeNotifier() : super(_initialState());

  static EditorMode? _initialState() {
    final s = SettingsService.getEditorMode();
    if (s == null) return null;
    return s == 'wysiwyg' ? EditorMode.wysiwyg : EditorMode.markdown;
  }

  Future<void> setMode(EditorMode? mode, {bool persist = true}) async {
    state = mode;
    if (persist) {
      final value = mode == null
          ? null
          : (mode == EditorMode.wysiwyg ? 'wysiwyg' : 'markdown');
      await SettingsService.saveEditorMode(value);
    }
  }
}

final editorModeProvider =
    StateNotifierProvider<EditorModeNotifier, EditorMode?>((ref) {
  return EditorModeNotifier();
});

class AskEditorEachTimeNotifier extends StateNotifier<bool> {
  AskEditorEachTimeNotifier()
      : super(SettingsService.shouldAskEditorEachTime());

  Future<void> setAskEachTime(bool value) async {
    state = value;
    await SettingsService.saveAskEditorEachTime(value);
  }
}

final askEditorEachTimeProvider =
    StateNotifierProvider<AskEditorEachTimeNotifier, bool>((ref) {
  return AskEditorEachTimeNotifier();
});
