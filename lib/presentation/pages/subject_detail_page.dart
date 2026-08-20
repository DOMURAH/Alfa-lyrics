import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_quill/flutter_quill.dart' as quill;
import 'package:flutter_premium_app/core/constants/app_colors.dart';
import 'package:flutter_premium_app/domain/models/chapter.dart';

import 'package:flutter_premium_app/presentation/providers/chapter_provider.dart';
import 'package:flutter_premium_app/presentation/providers/subjects_provider.dart';
import 'package:flutter_premium_app/presentation/widgets/premium_glass_card.dart';
import 'dart:convert';

/// Convertit le contenu d'un chapitre (Delta JSON riche OU texte brut/legacy)
/// en un texte simple lisible pour les aperçus (cartes, listes, etc.)
String extractPlainTextPreview(String content) {
  try {
    final decoded = jsonDecode(content);
    // Un Delta JSON valide est toujours une List de Map
    if (decoded is List) {
      final doc = quill.Document.fromJson(decoded);
      final plain = doc.toPlainText();
      // On remplace les retours à la ligne par des espaces pour un aperçu propre
      return plain.replaceAll('\n', ' ').trim();
    }
  } catch (_) {
    // Ce n'est pas du Delta JSON -> contenu legacy (texte brut / markdown)
  }
  return content.replaceAll('\n', ' ').trim();
}

class SubjectDetailPage extends ConsumerWidget {
  Color _parseDominant(String dominantColor) {
    try {
      final normalized =
          dominantColor.startsWith('0x') ? dominantColor : '0x$dominantColor';
      return Color(int.parse(normalized));
    } catch (_) {
      return AppColors.iceCyan;
    }
  }

  final int subjectId;

  const SubjectDetailPage({super.key, required this.subjectId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final subjects = ref.watch(subjectsProvider);
    final subject = subjects.where((item) => item.id == subjectId).isNotEmpty
        ? subjects.firstWhere((item) => item.id == subjectId)
        : null;
    final chapters = ref.watch(chaptersProvider(subjectId))
      ..sort((a, b) => a.order.compareTo(b.order));

    return Scaffold(
      appBar: AppBar(
        title: Text(subject?.title ?? 'Sujet'),
        actions: [
          if (subject != null)
            IconButton(
              tooltip: 'Nouveau chapitre',
              icon: const Icon(Icons.add_circle_outline),
              onPressed: () =>
                  context.push('/create-chapter?subjectId=$subjectId'),
            ),
        ],
      ),
      body: subject == null
          ? _buildEmptyState(context)
          : SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    PremiumGlassCard(
                      borderRadius: BorderRadius.circular(24),
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            subject.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          if (subject.description != null &&
                              subject.description!.isNotEmpty)
                            Text(
                              subject.description!,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                                height: 1.45,
                              ),
                            ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              _InfoChip(
                                  label: subject.theme,
                                  color: _parseDominant(subject.dominantColor)),
                              _InfoChip(
                                  label: subject.type,
                                  color: AppColors.iceCyan),
                              _InfoChip(
                                  label: '${subject.chapterCount} chap.',
                                  color: Colors.white24),
                            ],
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: () => context
                                  .push('/create-chapter?subjectId=$subjectId'),
                              icon: const Icon(Icons.add),
                              label: const Text('Créer un chapitre'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.iceCyan,
                                foregroundColor: Colors.black,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Contenu du sujet',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (chapters.isEmpty)
                      PremiumGlassCard(
                        borderRadius: BorderRadius.circular(20),
                        padding: const EdgeInsets.all(16),
                        child: const Text(
                          'Aucun chapitre pour ce sujet pour l’instant. Créez-en un pour commencer.',
                          style: TextStyle(color: Colors.white70),
                        ),
                      )
                    else
                      ReorderableListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: chapters.length,
                        onReorder: (oldIndex, newIndex) async {
                          // ReorderableListView reports the target index in a way
                          // that depends on whether the item moved down/up.
                          if (oldIndex < newIndex) newIndex -= 1;

                          final updatedList = [...chapters];
                          final moved = updatedList.removeAt(oldIndex);
                          updatedList.insert(newIndex, moved);

                          // Persist new order and update state immediately.
                          ref
                              .read(chaptersProvider(subjectId).notifier)
                              .reorderChapters(updatedList);
                        },
                        itemBuilder: (context, index) {
                          final chapter = chapters[index];
                          return _ChapterTile(
                            key: ValueKey(chapter.id ?? index),
                            chapter: chapter,
                            index: index,
                            onTap: () => context.push(
                              '/chapter-detail?chapterId=${chapter.id}&subjectId=$subjectId',
                            ),
                            onEdit: () => context.push(
                              '/edit-chapter?chapterId=${chapter.id}&subjectId=$subjectId',
                            ),
                            onDelete: () async {
                              if (chapter.id == null) return;
                              final confirmed = await showDialog<bool>(
                                    context: context,
                                    builder: (context) {
                                      return AlertDialog(
                                        title: const Text('Supprimer ?'),
                                        content: Text(
                                          'Supprimer "${chapter.title}" ?',
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.of(context)
                                                    .pop(false),
                                            child: const Text('Annuler'),
                                          ),
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.of(context).pop(true),
                                            child: const Text(
                                              'Supprimer',
                                              style: TextStyle(
                                                  color: Colors.redAccent),
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  ) ??
                                  false;

                              if (!confirmed) return;
                              await ref
                                  .read(chaptersProvider(subjectId).notifier)
                                  .deleteChapter(chapter.id!);
                            },
                          );
                        },
                      ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.folder_open, size: 56, color: Colors.white54),
            const SizedBox(height: 12),
            const Text(
              'Sujet introuvable',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            const Text(
              'Ce sujet n’existe plus ou n’a pas encore été chargé.',
              style: TextStyle(color: Colors.white60),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.pop(),
              child: const Text('Retour'),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final String label;
  final Color color;

  const _InfoChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: const TextStyle(
            color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _ChapterTile extends StatelessWidget {
  final Chapter chapter;
  final int index;
  final VoidCallback? onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const _ChapterTile({
    required this.chapter,
    required this.index,
    this.onTap,
    this.onEdit,
    this.onDelete,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final previewSummary =
        chapter.summary != null && chapter.summary!.isNotEmpty
            ? extractPlainTextPreview(chapter.summary!)
            : null;
    final previewContent = chapter.content.isNotEmpty
        ? extractPlainTextPreview(chapter.content)
        : null;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: PremiumGlassCard(
          borderRadius: BorderRadius.circular(20),
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      chapter.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  if (onEdit != null || onDelete != null)
                    Wrap(
                      spacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        if (onEdit != null)
                          IconButton(
                            tooltip: 'Modifier',
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            icon: const Icon(Icons.edit, size: 18),
                            color: AppColors.iceCyan,
                            onPressed: () {
                              onEdit?.call();
                            },
                          ),
                        if (onDelete != null)
                          IconButton(
                            tooltip: 'Supprimer',
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            icon: const Icon(Icons.delete_outline, size: 18),
                            color: Colors.redAccent,
                            onPressed: () {
                              onDelete?.call();
                            },
                          ),
                        const SizedBox(width: 4),
                        ReorderableDragStartListener(
                          index: index,
                          child: const Icon(Icons.drag_indicator,
                              color: Colors.white54, size: 20),
                        )
                      ],
                    ),
                ],
              ),
              const SizedBox(height: 6),
              if (previewSummary != null && previewSummary.isNotEmpty)
                Text(
                  previewSummary,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                    height: 1.4,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                )
              else if (previewContent != null && previewContent.isNotEmpty)
                Text(
                  previewContent,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                    height: 1.4,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
