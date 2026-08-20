import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart' as quill;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_premium_app/core/constants/app_colors.dart';
import 'package:flutter_premium_app/domain/models/chapter.dart';
import 'package:flutter_premium_app/presentation/providers/chapter_provider.dart';
import 'package:flutter_premium_app/presentation/providers/editor_provider.dart';

class EditChapterPage extends ConsumerStatefulWidget {
  final int chapterId;
  final int subjectId;

  const EditChapterPage({
    super.key,
    required this.chapterId,
    required this.subjectId,
  });

  @override
  ConsumerState<EditChapterPage> createState() => _EditChapterPageState();
}

class _EditChapterPageState extends ConsumerState<EditChapterPage> {
  EditorMode? _mode;
  bool _initializing = true;
  bool _saving = false;
  Chapter? _existingChapter;

  final _formKey = GlobalKey<FormState>();

  // Controllers Général
  final _titleController = TextEditingController();
  final _subtitleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _summaryController = TextEditingController();
  final _versionController = TextEditingController();
  DifficultyLevel _difficulty = DifficultyLevel.medium;
  ChapterStatus _status = ChapterStatus.draft;

  // Controllers Contenu
  final _markdownController = TextEditingController();
  quill.QuillController? _quillController;
  final _editorFocusNode = FocusNode();
  final _editorScrollController = ScrollController();
  final _codeSnippetsController = TextEditingController();
  final _quotesController = TextEditingController();
  final _conclusionController = TextEditingController();

  // Controllers Apprentissage
  final _objectivesController = TextEditingController();
  final _exercisesController = TextEditingController();
  final _questionsController = TextEditingController();
  final _answersController = TextEditingController();

  // Controllers Médias
  final _imagesController = TextEditingController();
  final _linksController = TextEditingController();
  final _videosController = TextEditingController();

  // Controllers Paramètres
  final _estimatedMinutesController = TextEditingController(text: '10');
  final _colorController = TextEditingController();
  final _iconController = TextEditingController();
  final _emojiController = TextEditingController();
  final _tagsController = TextEditingController();
  final _notesController = TextEditingController();
  final _personalCommentsController = TextEditingController();
  bool _isFavorite = false;
  bool _isLocked = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _initData());
  }

  Future<void> _initData() async {
    final saved = ref.read(editorModeProvider);
    final m = saved ?? EditorMode.markdown;

    final chapters = ref.read(chaptersProvider(widget.subjectId));
    final chapter = chapters.where((c) => c.id == widget.chapterId).isNotEmpty
        ? chapters.firstWhere((c) => c.id == widget.chapterId)
        : null;

    if (chapter == null) {
      if (mounted) setState(() => _initializing = false);
      return;
    }

    _existingChapter = chapter;
    _mode = m;

    // Populer Général
    _titleController.text = chapter.title;
    _subtitleController.text = chapter.subtitle ?? '';
    _descriptionController.text = chapter.description ?? '';
    _summaryController.text = chapter.summary ?? '';
    _versionController.text = chapter.version ?? '';
    _difficulty = chapter.difficulty;
    _status = chapter.status;

    // Populer Contenu
    if (m == EditorMode.markdown) {
      _markdownController.text = chapter.markdownContent ?? chapter.content;
    } else {
      try {
        final decoded = jsonDecode(chapter.content);
        final doc = quill.Document.fromJson(decoded as List);
        _quillController = quill.QuillController(
            document: doc, selection: const TextSelection.collapsed(offset: 0));
      } catch (_) {
        _quillController = quill.QuillController.basic();
        _quillController!.document = quill.Document()
          ..insert(0, chapter.content);
      }
    }
    _codeSnippetsController.text = chapter.codeSnippets ?? '';
    _quotesController.text = chapter.quotes ?? '';
    _conclusionController.text = chapter.conclusion ?? '';

    // Populer Apprentissage
    _objectivesController.text = chapter.objectives ?? '';
    _exercisesController.text = chapter.exercises ?? '';
    _questionsController.text = chapter.questions ?? '';
    _answersController.text = chapter.answers ?? '';

    // Populer Médias
    _imagesController.text = chapter.images.join(', ');
    _linksController.text = chapter.links.join(', ');
    _videosController.text = chapter.videos.join(', ');

    // Populer Paramètres
    _estimatedMinutesController.text = chapter.estimatedMinutes.toString();
    _colorController.text = chapter.color ?? '';
    _iconController.text = chapter.icon ?? '';
    _emojiController.text = chapter.emoji ?? '';
    _tagsController.text = chapter.tags.join(', ');
    _notesController.text = chapter.notes ?? '';
    _personalCommentsController.text = chapter.personalComments ?? '';
    _isFavorite = chapter.isFavorite;
    _isLocked = chapter.isLocked;

    if (mounted) setState(() => _initializing = false);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _subtitleController.dispose();
    _descriptionController.dispose();
    _summaryController.dispose();
    _versionController.dispose();
    _markdownController.dispose();
    _quillController?.dispose();
    _editorFocusNode.dispose();
    _editorScrollController.dispose();
    _codeSnippetsController.dispose();
    _quotesController.dispose();
    _conclusionController.dispose();
    _objectivesController.dispose();
    _exercisesController.dispose();
    _questionsController.dispose();
    _answersController.dispose();
    _imagesController.dispose();
    _linksController.dispose();
    _videosController.dispose();
    _estimatedMinutesController.dispose();
    _colorController.dispose();
    _iconController.dispose();
    _emojiController.dispose();
    _tagsController.dispose();
    _notesController.dispose();
    _personalCommentsController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Veuillez remplir les champs obligatoires.')));
      return;
    }

    if (_existingChapter == null) return;

    String finalContent = '';
    String? markdownContent;

    if (_mode == EditorMode.markdown) {
      finalContent = _markdownController.text.trim();
      markdownContent = _markdownController.text.trim();
    } else {
      if (_quillController != null) {
        finalContent =
            jsonEncode(_quillController!.document.toDelta().toJson());
        if (_quillController!.document.toPlainText().trim().isEmpty) {
          finalContent = '';
        }
      }
    }

    if (finalContent.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Le contenu du chapitre est requis.')));
      return;
    }

    setState(() => _saving = true);

    final updatedChapter = _existingChapter!.copyWith(
      title: _titleController.text.trim(),
      subtitle: _subtitleController.text.trim().isEmpty
          ? null
          : _subtitleController.text.trim(),
      description: _descriptionController.text.trim().isEmpty
          ? null
          : _descriptionController.text.trim(),
      summary: _summaryController.text.trim().isEmpty
          ? null
          : _summaryController.text.trim(),
      version: _versionController.text.trim().isEmpty
          ? null
          : _versionController.text.trim(),
      difficulty: _difficulty,
      status: _status,
      content: finalContent,
      markdownContent: markdownContent,
      codeSnippets: _codeSnippetsController.text.trim().isEmpty
          ? null
          : _codeSnippetsController.text.trim(),
      quotes: _quotesController.text.trim().isEmpty
          ? null
          : _quotesController.text.trim(),
      conclusion: _conclusionController.text.trim().isEmpty
          ? null
          : _conclusionController.text.trim(),
      objectives: _objectivesController.text.trim().isEmpty
          ? null
          : _objectivesController.text.trim(),
      exercises: _exercisesController.text.trim().isEmpty
          ? null
          : _exercisesController.text.trim(),
      questions: _questionsController.text.trim().isEmpty
          ? null
          : _questionsController.text.trim(),
      answers: _answersController.text.trim().isEmpty
          ? null
          : _answersController.text.trim(),
      images: _imagesController.text
          .split(',')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList(),
      links: _linksController.text
          .split(',')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList(),
      videos: _videosController.text
          .split(',')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList(),
      estimatedMinutes: int.tryParse(_estimatedMinutesController.text) ?? 10,
      color: _colorController.text.trim().isEmpty
          ? null
          : _colorController.text.trim(),
      icon: _iconController.text.trim().isEmpty
          ? null
          : _iconController.text.trim(),
      emoji: _emojiController.text.trim().isEmpty
          ? null
          : _emojiController.text.trim(),
      tags: _tagsController.text
          .split(',')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList(),
      notes: _notesController.text.trim().isEmpty
          ? null
          : _notesController.text.trim(),
      personalComments: _personalCommentsController.text.trim().isEmpty
          ? null
          : _personalCommentsController.text.trim(),
      isFavorite: _isFavorite,
      isLocked: _isLocked,
      modifiedAt: DateTime.now(),
    );

    try {
      await ref
          .read(chaptersProvider(widget.subjectId).notifier)
          .updateChapter(updatedChapter);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Chapitre mis à jour avec succès.')));
        Navigator.of(context).pop();
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Erreur lors de la mise à jour.')));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_initializing) {
      return Scaffold(
        appBar: AppBar(title: const Text('Modifier le chapitre')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (_existingChapter == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Erreur')),
        body: const Center(child: Text('Chapitre introuvable')),
      );
    }

    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Modifier le chapitre'),
          actions: [
            IconButton(
              icon: _saving
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2))
                  : const Icon(Icons.save),
              onPressed: _saving ? null : _save,
            ),
          ],
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Général', icon: Icon(Icons.info)),
              Tab(text: 'Contenu', icon: Icon(Icons.article)),
              Tab(text: 'Apprentissage', icon: Icon(Icons.school)),
              Tab(text: 'Médias', icon: Icon(Icons.perm_media)),
              Tab(text: 'Paramètres', icon: Icon(Icons.settings)),
            ],
          ),
        ),
        body: Form(
          key: _formKey,
          child: TabBarView(
            children: [
              _buildGeneralTab(),
              _buildContentTab(),
              _buildLearningTab(),
              _buildMediaTab(),
              _buildSettingsTab(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label,
      {int maxLines = 1, bool isRequired = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        validator: isRequired
            ? (val) => (val == null || val.isEmpty) ? 'Requis' : null
            : null,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  Widget _buildGeneralTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildTextField(_titleController, 'Titre *', isRequired: true),
        _buildTextField(_subtitleController, 'Sous-titre'),
        _buildTextField(_descriptionController, 'Description', maxLines: 3),
        _buildTextField(_summaryController, 'Résumé', maxLines: 3),
        _buildTextField(_versionController, 'Version (ex: 1.0)'),
        DropdownButtonFormField<DifficultyLevel>(
          initialValue: _difficulty,
          decoration: const InputDecoration(
              labelText: 'Difficulté', border: OutlineInputBorder()),
          items: DifficultyLevel.values
              .map((d) => DropdownMenuItem(value: d, child: Text(d.name)))
              .toList(),
          onChanged: (val) => setState(() => _difficulty = val!),
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<ChapterStatus>(
          initialValue: _status,
          decoration: const InputDecoration(
              labelText: 'Statut', border: OutlineInputBorder()),
          items: ChapterStatus.values
              .map((s) => DropdownMenuItem(value: s, child: Text(s.name)))
              .toList(),
          onChanged: (val) => setState(() => _status = val!),
        ),
      ],
    );
  }

  Widget _buildContentTab() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Expanded(
            flex: 2,
            child: _mode == EditorMode.markdown
                ? TextFormField(
                    controller: _markdownController,
                    maxLines: null,
                    expands: true,
                    textAlignVertical: TextAlignVertical.top,
                    decoration: const InputDecoration(
                      labelText: 'Contenu (Markdown) *',
                      border: OutlineInputBorder(),
                      alignLabelWithHint: true,
                    ),
                  )
                : Container(
                    decoration: BoxDecoration(
                        border: Border.all(color: Colors.white24),
                        borderRadius: BorderRadius.circular(8)),
                    child: _quillController == null
                        ? const Center(child: CircularProgressIndicator())
                        : Column(
                            children: [
                              quill.QuillSimpleToolbar(
                                controller: _quillController!,
                                config: const quill.QuillSimpleToolbarConfig(
                                    showSearchButton: false,
                                    showFontFamily: false,
                                    showFontSize: false),
                              ),
                              Expanded(
                                child: quill.QuillEditor(
                                  controller: _quillController!,
                                  focusNode: _editorFocusNode,
                                  scrollController: _editorScrollController,
                                  config: const quill.QuillEditorConfig(
                                      padding: EdgeInsets.all(8),
                                      expands: true),
                                ),
                              ),
                            ],
                          ),
                  ),
          ),
          const SizedBox(height: 16),
          Expanded(
            flex: 1,
            child: ListView(
              children: [
                _buildTextField(
                    _codeSnippetsController, 'Code Snippets supplémentaires',
                    maxLines: 3),
                _buildTextField(_quotesController, 'Citations', maxLines: 2),
                _buildTextField(_conclusionController, 'Conclusion',
                    maxLines: 3),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLearningTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildTextField(_objectivesController, 'Objectifs', maxLines: 3),
        _buildTextField(_exercisesController, 'Exercices', maxLines: 4),
        _buildTextField(_questionsController, 'Questions', maxLines: 3),
        _buildTextField(_answersController, 'Réponses (cachées)', maxLines: 3),
      ],
    );
  }

  Widget _buildMediaTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Séparez les liens par des virgules (,)',
            style: TextStyle(color: Colors.white54)),
        const SizedBox(height: 16),
        _buildTextField(_imagesController, 'Images (URLs)'),
        _buildTextField(_videosController, 'Vidéos (URLs)'),
        _buildTextField(_linksController, 'Liens externes (URLs)'),
      ],
    );
  }

  Widget _buildSettingsTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildTextField(_estimatedMinutesController, 'Temps estimé (minutes)'),
        _buildTextField(_tagsController, 'Tags (séparés par des virgules)'),
        _buildTextField(_emojiController, 'Emoji (\u{1F4D6})'),
        _buildTextField(_colorController, 'Couleur (Hex)'),
        _buildTextField(_notesController, 'Notes', maxLines: 3),
        _buildTextField(_personalCommentsController, 'Commentaires personnels',
            maxLines: 3),
        SwitchListTile(
          title: const Text('Favori'),
          value: _isFavorite,
          onChanged: (val) => setState(() => _isFavorite = val),
        ),
        SwitchListTile(
          title: const Text('Verrouillé (Lecture seule)'),
          value: _isLocked,
          onChanged: (val) => setState(() => _isLocked = val),
        ),
      ],
    );
  }
}
