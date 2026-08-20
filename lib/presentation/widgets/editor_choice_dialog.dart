import 'package:flutter/material.dart';
import 'package:flutter_premium_app/presentation/providers/editor_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<EditorMode?> showEditorChoiceDialog(BuildContext context) async {
  return showDialog<EditorMode>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: Colors.black87,
      title: const Text('Choisissez le type d\'éditeur',
          style: TextStyle(color: Colors.white)),
      contentPadding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420, maxHeight: 320),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.code, color: Colors.white70),
                title: const Text('Markdown (éditeur léger)',
                    style: TextStyle(color: Colors.white)),
                subtitle: const Text(
                    'Idéal pour écrire rapidement avec formatage simple.',
                    style: TextStyle(color: Colors.white60)),
                onTap: () => Navigator.of(ctx).pop(EditorMode.markdown),
              ),
              const SizedBox(height: 8),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.text_fields, color: Colors.white70),
                title: const Text('WYSIWYG (éditeur riche)',
                    style: TextStyle(color: Colors.white)),
                subtitle: const Text(
                    'Éditeur visuel avec styles, images et blocs enrichis.',
                    style: TextStyle(color: Colors.white60)),
                onTap: () => Navigator.of(ctx).pop(EditorMode.wysiwyg),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(null),
          child: const Text('Annuler', style: TextStyle(color: Colors.white70)),
        ),
      ],
    ),
  );
}

/// Convenience helper to ask and persist the user's choice using Riverpod
Future<EditorMode?> askAndStoreEditorChoice(
    BuildContext context, WidgetRef ref) async {
  final choice = await showEditorChoiceDialog(context);
  if (choice != null) {
    await ref.read(editorModeProvider.notifier).setMode(choice);
  }
  return choice;
}
