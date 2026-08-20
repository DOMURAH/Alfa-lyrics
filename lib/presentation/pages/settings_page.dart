import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_premium_app/presentation/providers/editor_provider.dart';

class SettingsPage extends ConsumerStatefulWidget {
  const SettingsPage({super.key});

  @override
  ConsumerState<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends ConsumerState<SettingsPage> {
  EditorMode? _mode;
  bool _askEach = false;

  @override
  void initState() {
    super.initState();
    _mode = ref.read(editorModeProvider);
    _askEach = ref.read(askEditorEachTimeProvider);
  }

  Future<void> _save() async {
    await ref.read(askEditorEachTimeProvider.notifier).setAskEachTime(_askEach);
    await ref.read(editorModeProvider.notifier).setMode(_mode, persist: true);
    if (GoRouter.of(context).canPop()) {
      GoRouter.of(context).pop();
    } else {
      context.go('/dashboard');
    }
  }

  void _cancel() {
    if (GoRouter.of(context).canPop()) {
      GoRouter.of(context).pop();
    } else {
      context.go('/dashboard');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Paramètres')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Éditeur par défaut',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            RadioListTile<EditorMode?>(
              title: const Text('Demander à chaque fois'),
              value: null,
              groupValue: _mode,
              onChanged: (v) => setState(() => _mode = v),
            ),
            RadioListTile<EditorMode>(
              title: const Text('Markdown (léger)'),
              value: EditorMode.markdown,
              groupValue: _mode,
              onChanged: (v) => setState(() => _mode = v),
            ),
            RadioListTile<EditorMode>(
              title: const Text('WYSIWYG (riche)'),
              value: EditorMode.wysiwyg,
              groupValue: _mode,
              onChanged: (v) => setState(() => _mode = v),
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title:
                  const Text('Demander le type d\'éditeur à chaque création'),
              value: _askEach,
              onChanged: (v) => setState(() => _askEach = v),
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _cancel,
                    child: const Text('Annuler'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _save,
                    child: const Text('Appliquer'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
