import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:animate_do/animate_do.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_premium_app/core/constants/app_colors.dart';
import 'package:flutter_premium_app/domain/models/chapter.dart';
import 'package:flutter_premium_app/domain/models/subject.dart';
import 'package:flutter_premium_app/presentation/providers/chapter_provider.dart';
import 'package:flutter_premium_app/presentation/providers/subjects_provider.dart';
import 'package:flutter_premium_app/presentation/widgets/premium_glass_card.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pdf/widgets.dart' as pw;

String buildExportContent(
  String format,
  List<Subject> subjects,
  Map<int, List<Chapter>> chaptersBySubjectId,
) {
  final exportDate = DateTime.now().toIso8601String();
  final body = <String>[];

  body.add('EXPORT DE L’APPLICATION');
  body.add('');
  body.add('Date d’export : $exportDate');
  body.add('');

  if (subjects.isEmpty) {
    body.add('Aucun sujet enregistré.');
    return _renderExportContent(
        format, body.join('\n'), subjects, chaptersBySubjectId);
  }

  for (final subject in subjects) {
    final chapters = _getChaptersForSubject(subject, chaptersBySubjectId);
    final chapterCount = chapters.length;

    body.add('SUJET : ${subject.title.toUpperCase()}');
    body.add('');
    body.add('Thème : ${subject.theme}');
    body.add('Type : ${subject.type}');
    body.add(
        "Description : ${_cleanText(subject.description ?? 'Aucune description fournie.')}");
    body.add('Créé le : ${subject.createdAt.toIso8601String()}');
    body.add('Nombre de chapitres : $chapterCount');
    body.add('');

    if (chapters.isEmpty) {
      body.add('Aucun chapitre pour ce sujet.');
    } else {
      body.add('CHAPITRES');
      body.add('');
      for (final chapter in chapters) {
        body.add('Chapitre : ${chapter.title}');
        body.add('');
        body.add('Statut : ${chapter.status.name}');
        body.add('Difficulté : ${chapter.difficulty.name}');
        body.add(
            "Résumé : ${_cleanText(chapter.summary ?? 'Aucun résumé disponible.')}");
        body.add(
            "Contenu : ${_cleanText(chapter.content.isEmpty ? 'Aucun contenu disponible.' : chapter.content)}");
        body.add('');
      }
    }
    body.add('');
  }

  return _renderExportContent(
      format, body.join('\n'), subjects, chaptersBySubjectId);
}

String _cleanText(String input) {
  final normalized = input
      .replaceAll(RegExp(r'\s+'), ' ')
      .replaceAll(RegExp(r'\{[^{}]*\}'), '')
      .replaceAll(RegExp(r'\[[^\]]*\]'), '')
      .replaceAll(RegExp(r'[^\x20-\x7E\u00C0-\u024F\u1E00-\u1EFF]'), '')
      .trim();

  return normalized.isEmpty ? 'Aucune information disponible.' : normalized;
}

String _renderExportContent(
  String format,
  String content,
  List<Subject> subjects,
  Map<int, List<Chapter>> chaptersBySubjectId,
) {
  final normalizedFormat = format.toLowerCase();
  switch (normalizedFormat) {
    case 'json':
      return jsonEncode({
        'exportedAt': DateTime.now().toIso8601String(),
        'subjects': subjects.map((subject) {
          return {
            'id': subject.id,
            'title': subject.title,
            'theme': subject.theme,
            'type': subject.type,
            'description': subject.description,
            'chapterCount': subject.chapterCount,
            'createdAt': subject.createdAt.toIso8601String(),
            'chapters': (chaptersBySubjectId[subject.id] ?? const <Chapter>[])
                .map((chapter) => chapter.toJson())
                .toList(),
          };
        }).toList(),
      });
    case 'markdown':
      return content;
    case 'txt':
      return content
          .replaceAll('EXPORT DE L’APPLICATION', 'EXPORT DE L’APPLICATION')
          .replaceAll('SUJET : ', 'SUJET : ')
          .replaceAll('CHAPITRES', 'CHAPITRES');
    case 'html':
      final escaped = const HtmlEscape().convert(content);
      return '<!DOCTYPE html><html><body><pre>$escaped</pre></body></html>';
    default:
      return content;
  }
}

List<Chapter> _getChaptersForSubject(
  Subject subject,
  Map<int, List<Chapter>> chaptersBySubjectId,
) {
  final chapters = chaptersBySubjectId[subject.id];
  if (chapters == null || chapters.isEmpty) {
    return const <Chapter>[];
  }

  return chapters
      .where((chapter) => chapter.subjectId == subject.id)
      .toList(growable: false);
}

List<pw.Widget> _buildChapterWidgets(List<Chapter> chapters) {
  final widgets = <pw.Widget>[];

  if (chapters.isEmpty) {
    widgets.add(pw.Text('Aucun chapitre pour ce sujet.'));
    return widgets;
  }

  widgets.add(
    pw.Text(
      'CHAPITRES',
      style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
    ),
  );
  widgets.add(pw.SizedBox(height: 6));

  for (final chapter in chapters) {
    widgets.add(
      pw.Container(
        padding: const pw.EdgeInsets.all(8),
        margin: const pw.EdgeInsets.only(bottom: 6),
        decoration: const pw.BoxDecoration(
          borderRadius: pw.BorderRadius.all(
            pw.Radius.circular(4),
          ),
        ),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              chapter.title,
              style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 4),
            pw.Text('Statut : ${chapter.status.name}'),
            pw.Text('Difficulté : ${chapter.difficulty.name}'),
            pw.Text(
              "Résumé : ${_cleanText(chapter.summary ?? 'Aucun résumé disponible.')}",
            ),
            pw.Text(
              "Contenu : ${_cleanText(chapter.content.isEmpty ? 'Aucun contenu disponible.' : chapter.content)}",
            ),
          ],
        ),
      ),
    );
  }

  return widgets;
}

String _fileExtensionForFormat(String format) {
  switch (format.toLowerCase()) {
    case 'pdf':
      return 'pdf';
    case 'markdown':
      return 'md';
    case 'json':
      return 'json';
    case 'txt':
      return 'txt';
    case 'docx':
      return 'docx';
    case 'html':
      return 'html';
    default:
      return 'txt';
  }
}

String _fileNameForFormat(String format) {
  final safeFormat = format.toLowerCase();
  return 'export_$safeFormat';
}

Future<Uint8List> buildBinaryExportContent(
  String format,
  List<Subject> subjects,
  Map<int, List<Chapter>> chaptersBySubjectId,
) async {
  final normalizedFormat = format.toLowerCase();
  if (normalizedFormat == 'pdf') {
    final pdf = pw.Document();
    final contentBlocks = <pw.Widget>[];

    contentBlocks.add(
      pw.Text(
        'EXPORT DE L’APPLICATION',
        style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
      ),
    );
    contentBlocks.add(pw.SizedBox(height: 6));
    contentBlocks.add(
      pw.Text(
        'Rapport généré automatiquement',
        style: const pw.TextStyle(fontSize: 10),
      ),
    );
    contentBlocks.add(pw.SizedBox(height: 12));

    for (final subject in subjects) {
      final chapters = _getChaptersForSubject(subject, chaptersBySubjectId);

      contentBlocks.add(
        pw.Container(
          padding: const pw.EdgeInsets.all(10),
          decoration: pw.BoxDecoration(
            border: pw.Border.all(width: 0.8),
            borderRadius: const pw.BorderRadius.all(pw.Radius.circular(6)),
          ),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                subject.title.toUpperCase(),
                style:
                    pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold),
              ),
              pw.SizedBox(height: 6),
              pw.Text('Thème : ${subject.theme}'),
              pw.Text('Type : ${subject.type}'),
              pw.Text(
                "Description : ${_cleanText(subject.description ?? 'Aucune description fournie.')}",
              ),
              pw.Text('Nombre de chapitres : ${chapters.length}'),
              pw.SizedBox(height: 8),
              pw.Divider(thickness: 0.6),
              pw.SizedBox(height: 8),
              ..._buildChapterWidgets(chapters),
            ],
          ),
        ),
      );
      contentBlocks.add(pw.SizedBox(height: 12));
    }

    pdf.addPage(
      pw.MultiPage(
        margin: const pw.EdgeInsets.all(28),
        build: (context) => contentBlocks,
      ),
    );
    return await pdf.save();
  }

  if (normalizedFormat == 'docx') {
    final xml = '''<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main">
  <w:body>
    <w:p><w:r><w:t>${_escapeXml(buildExportContent('txt', subjects, chaptersBySubjectId))}</w:t></w:r></w:p>
    <w:sectPr/>
  </w:body>
</w:document>''';

    final archive = Archive();
    final xmlBytes = utf8.encode(xml);
    final contentTypesBytes = utf8.encode(_contentTypesXml());
    final rootRelsBytes = utf8.encode(_rootRelsXml());

    archive
        .addFile(ArchiveFile('word/document.xml', xmlBytes.length, xmlBytes));
    archive.addFile(ArchiveFile(
        '[Content_Types].xml', contentTypesBytes.length, contentTypesBytes));
    archive.addFile(
        ArchiveFile('_rels/.rels', rootRelsBytes.length, rootRelsBytes));

    return Uint8List.fromList(ZipEncoder().encode(archive));
  }

  return Uint8List(0);
}

String _escapeXml(String value) {
  return value
      .replaceAll('&', '&amp;')
      .replaceAll('<', '&lt;')
      .replaceAll('>', '&gt;')
      .replaceAll('"', '&quot;')
      .replaceAll("'", '&apos;');
}

String _contentTypesXml() {
  return '''<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
  <Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>
  <Default Extension="xml" ContentType="application/xml"/>
  <Override PartName="/word/document.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.document.main+xml"/>
</Types>''';
}

String _rootRelsXml() {
  return '''<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
  <Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="word/document.xml"/>
</Relationships>''';
}

class ExportPage extends ConsumerWidget {
  const ExportPage({super.key});

  Future<void> _export(
      BuildContext context, WidgetRef ref, String format) async {
    final subjects = ref.read(subjectsProvider);
    final chaptersBySubjectId = <int, List<Chapter>>{};

    for (final subject in subjects) {
      if (subject.id != null) {
        final chapters = ref.read(chaptersProvider(subject.id!));
        chaptersBySubjectId[subject.id!] = chapters;
      }
    }

    final isBinary =
        format.toLowerCase() == 'pdf' || format.toLowerCase() == 'docx';
    final extension = _fileExtensionForFormat(format);

    final Uint8List bytes = isBinary
        ? await buildBinaryExportContent(format, subjects, chaptersBySubjectId)
        : Uint8List.fromList(utf8
            .encode(buildExportContent(format, subjects, chaptersBySubjectId)));

    if (bytes.isEmpty) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Aucun contenu à exporter.')),
      );
      return;
    }

    try {
      final result = await FilePicker.platform.saveFile(
        dialogTitle: 'Enregistrer l’export $format',
        fileName: '${_fileNameForFormat(format)}.$extension',
        type: FileType.custom,
        allowedExtensions: [extension],
        bytes: bytes,
      );

      if (result == null) {
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Export annulé.')),
        );
        return;
      }

      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Export enregistré : $result')),
      );
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur lors de l’export : $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final exportFormats = [
      {
        'format': 'PDF',
        'icon': Icons.picture_as_pdf,
        'desc': 'Document portable'
      },
      {'format': 'Markdown', 'icon': Icons.code, 'desc': 'Format texte riche'},
      {'format': 'JSON', 'icon': Icons.data_object, 'desc': 'Format structuré'},
      {'format': 'TXT', 'icon': Icons.description, 'desc': 'Texte brut'},
      {'format': 'DOCX', 'icon': Icons.article, 'desc': 'Word compatible'},
      {'format': 'HTML', 'icon': Icons.language, 'desc': 'Format web'},
    ];

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.deepBlack, AppColors.nightGray],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FadeInDown(
                child: const Text('Export',
                    style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white)),
              ),
              const SizedBox(height: 14),
              FadeIn(
                child: const Text(
                  'Exportez vos sujets en différents formats',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: GridView.builder(
                  physics: const BouncingScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.9,
                  ),
                  itemCount: exportFormats.length,
                  itemBuilder: (context, index) {
                    final format = exportFormats[index];
                    return GestureDetector(
                      onTap: () =>
                          _export(context, ref, format['format'] as String),
                      child: PremiumGlassCard(
                        borderRadius: BorderRadius.circular(24),
                        blur: 18,
                        padding: const EdgeInsets.all(13),
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: AppColors.electricViolet
                                        .withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Icon(format['icon'] as IconData,
                                      color: AppColors.electricViolet,
                                      size: 24),
                                ),
                                const SizedBox(height: 8),
                                SizedBox(
                                  width: constraints.maxWidth,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        format['format'] as String,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 15,
                                            fontWeight: FontWeight.w700),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        format['desc'] as String,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                            color: Colors.white54,
                                            fontSize: 11),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
