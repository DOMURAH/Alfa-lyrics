import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_premium_app/core/constants/app_colors.dart';
import 'package:flutter_premium_app/presentation/providers/chapter_provider.dart';
import 'package:flutter_premium_app/domain/models/chapter.dart';
import 'dart:convert';

class ChapterDetailPage extends ConsumerWidget {
  final int chapterId;
  final int subjectId;

  const ChapterDetailPage({
    super.key,
    required this.chapterId,
    required this.subjectId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chapters = ref.watch(chaptersProvider(subjectId));
    final chapter = chapters.where((c) => c.id == chapterId).isNotEmpty
        ? chapters.firstWhere((c) => c.id == chapterId)
        : null;

    if (chapter == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Chapitre')),
        body: const Center(
          child: Text('Chapitre introuvable',
              style: TextStyle(color: Colors.white70)),
        ),
      );
    }

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Text(chapter.title),
          actions: [
            IconButton(
              tooltip: chapter.status == ChapterStatus.completed
                  ? 'Marquer comme non terminé'
                  : 'Marquer comme terminé',
              icon: Icon(
                chapter.status == ChapterStatus.completed
                    ? Icons.check_circle
                    : Icons.radio_button_unchecked,
              ),
              onPressed: () async {
                final updated = chapter.copyWith(
                  status: chapter.status == ChapterStatus.completed
                      ? ChapterStatus.inProgress
                      : ChapterStatus.completed,
                  modifiedAt: DateTime.now(),
                );
                await ref
                    .read(chaptersProvider(subjectId).notifier)
                    .updateChapter(updated);
              },
            ),
          ],
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Général', icon: Icon(Icons.info)),
              Tab(text: 'Contenu', icon: Icon(Icons.article)),
              Tab(text: 'Apprentissage', icon: Icon(Icons.school)),
              Tab(text: 'Médias', icon: Icon(Icons.perm_media)),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _GeneralView(chapter: chapter),
            _ContentView(chapter: chapter),
            _LearningView(chapter: chapter),
            _MediaView(chapter: chapter),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.iceCyan),
      ),
    );
  }
}

class _TextContent extends StatelessWidget {
  final String? text;
  const _TextContent(this.text);

  @override
  Widget build(BuildContext context) {
    if (text == null || text!.isEmpty) {
      return const Text('Non spécifié',
          style: TextStyle(color: Colors.white38, fontStyle: FontStyle.italic));
    }
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white12),
      ),
      child: Text(
        text!,
        style: TextStyle(
            fontSize: 14, color: Colors.white.withOpacity(0.85), height: 1.5),
      ),
    );
  }
}

class _GeneralView extends StatelessWidget {
  final dynamic chapter;
  const _GeneralView({required this.chapter});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (chapter.subtitle != null && chapter.subtitle!.isNotEmpty) ...[
          const _SectionTitle('Sous-titre'),
          _TextContent(chapter.subtitle),
        ],
        const _SectionTitle('Description'),
        _TextContent(chapter.description),
        const _SectionTitle('Résumé'),
        _TextContent(chapter.summary),
        const SizedBox(height: 24),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _buildChip(
                'Difficulté: ${chapter.difficulty.toString().split('.').last}',
                Icons.trending_up),
            _buildChip('Statut: ${chapter.status.toString().split('.').last}',
                Icons.flag),
            _buildChip(
                'Temps estimé: ${chapter.estimatedMinutes} min', Icons.timer),
            if (chapter.version != null && chapter.version!.isNotEmpty)
              _buildChip('Version: ${chapter.version}', Icons.history),
          ],
        ),
      ],
    );
  }

  Widget _buildChip(String label, IconData icon) {
    return Chip(
      avatar: Icon(icon, size: 16, color: AppColors.iceCyan),
      label: Text(label),
      backgroundColor: AppColors.surfaceGray,
      side: const BorderSide(color: Colors.white12),
    );
  }
}

class _ContentView extends StatelessWidget {
  final dynamic chapter;
  const _ContentView({required this.chapter});

  String _renderChapterMainContent(String content, String? markdownContent) {
    // Si un éditeur Markdown a été utilisé, `markdownContent` est préférable.
    if (markdownContent != null && markdownContent.isNotEmpty) {
      return markdownContent;
    }

    // Pour le WYSIWYG (quill), `chapter.content` est un JSON Delta.
    // Quill encode parfois les inserts comme "{insert: ...}" ou une map imbriquée.
    // Objectif : extraire uniquement le texte, sans afficher les clés (insert, ops, etc.).
    try {
      final raw = content.trim();
      if (raw.isEmpty) return '';

      final decoded = jsonDecode(raw);

      // Cas le plus courant: {"ops": [{"insert": "..."}, ...]}
      if (decoded is Map<String, dynamic>) {
        final ops = decoded['ops'] as List<dynamic>?;
        if (ops != null) {
          return _extractTextFromDeltaOps(ops);
        }
      }

      // Autre cas: un objet contenant directement une liste d’ops
      if (decoded is List<dynamic>) {
        return _extractTextFromDeltaOps(decoded);
      }

      // Fallback : tenter une extraction regex sur JSON stringify
      return raw
          .replaceAll(RegExp(r'"insert"\s*:\s*"'), '')
          .replaceAll(RegExp(r'\\n'), '\n')
          .replaceAll(RegExp(r'"\s*,?'), '')
          .trim();
    } catch (_) {
      return content;
    }
  }

  String _extractTextFromDeltaOps(List<dynamic> ops) {
    final buffer = StringBuffer();

    for (final op in ops) {
      // op attendu: { "insert": ... }
      if (op is Map<String, dynamic>) {
        final insert = op['insert'];

        if (insert is String) {
          buffer.write(insert);
        } else if (insert is Map<String, dynamic>) {
          // Exemple: {"insert": {"image": "url"}} => on n’affiche rien
          // Exemple: certaines formes peuvent contenir "text"
          final maybeText = insert['text'];
          if (maybeText is String) {
            buffer.write(maybeText);
          }
        }
      }
    }

    return buffer.toString().replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const _SectionTitle('Contenu Principal'),
        // Si le chapitre a été créé en WYSIWYG, `chapter.content` contient un JSON Delta.
        // On essaye de l’extraire proprement en texte.
        _TextContent(_renderChapterMainContent(
            chapter.content, chapter.markdownContent)),

        if (chapter.codeSnippets != null &&
            chapter.codeSnippets!.isNotEmpty) ...[
          const _SectionTitle('Code Snippets'),
          _TextContent(chapter.codeSnippets),
        ],
        if (chapter.quotes != null && chapter.quotes!.isNotEmpty) ...[
          const _SectionTitle('Citations'),
          _TextContent(chapter.quotes),
        ],
        if (chapter.conclusion != null && chapter.conclusion!.isNotEmpty) ...[
          const _SectionTitle('Conclusion'),
          _TextContent(chapter.conclusion),
        ],
      ],
    );
  }
}

class _LearningView extends StatelessWidget {
  final dynamic chapter;
  const _LearningView({required this.chapter});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const _SectionTitle('Objectifs'),
        _TextContent(chapter.objectives),
        const _SectionTitle('Exercices'),
        _TextContent(chapter.exercises),
        const _SectionTitle('Questions de révision'),
        _TextContent(chapter.questions),
        const _SectionTitle('Réponses / Corrigé'),
        _TextContent(chapter.answers),
      ],
    );
  }
}

class _MediaView extends StatelessWidget {
  final dynamic chapter;
  const _MediaView({required this.chapter});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const _SectionTitle('Images'),
        _buildList(chapter.images),
        const _SectionTitle('Vidéos'),
        _buildList(chapter.videos),
        const _SectionTitle('Liens externes'),
        _buildList(chapter.links),
      ],
    );
  }

  Widget _buildList(List<String> items) {
    if (items.isEmpty) {
      return const Text('Aucun',
          style: TextStyle(color: Colors.white38, fontStyle: FontStyle.italic));
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items
          .map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Row(
                  children: [
                    const Icon(Icons.link, color: AppColors.iceCyan, size: 16),
                    const SizedBox(width: 8),
                    Expanded(
                        child: Text(item,
                            style: const TextStyle(color: Colors.blueAccent))),
                  ],
                ),
              ))
          .toList(),
    );
  }
}
