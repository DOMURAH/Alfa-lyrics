import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart' as quill;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_premium_app/core/constants/app_colors.dart';
import 'package:flutter_premium_app/domain/models/chapter.dart';
import 'package:flutter_premium_app/presentation/providers/chapter_provider.dart';
import 'package:flutter_premium_app/presentation/providers/editor_provider.dart';
import 'package:flutter_premium_app/presentation/providers/subjects_provider.dart';
import 'package:flutter_premium_app/presentation/widgets/editor_choice_dialog.dart';
import 'dart:convert';

class CreateChapterPage extends ConsumerStatefulWidget {
  final int? subjectId;

  const CreateChapterPage({super.key, this.subjectId});

  @override
  ConsumerState<CreateChapterPage> createState() => _CreateChapterPageState();
}

class _CreateChapterPageState extends ConsumerState<CreateChapterPage> {
  EditorMode? _mode;

  @override
  void initState() {
    super.initState();
    // On attend que la page soit montée pour écouter la fin de la transition
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      final route = ModalRoute.of(context);
      if (route != null && route.animation != null) {
        // Si l'animation est déjà terminée, on lance directement
        if (route.animation!.isCompleted) {
          _initEditorChoice();
        } else {
          // Sinon, on attend sagement qu'elle se termine
          route.animation!.addStatusListener((status) {
            if (status == AnimationStatus.completed && mounted) {
              _initEditorChoice();
            }
          });
        }
      } else {
        // Cas de secours si aucune transition n'est détectée
        _initEditorChoice();
      }
    });
  }

  Future<void> _initEditorChoice() async {
    // Une sécurité supplémentaire pour s'assurer que le widget est toujours actif
    if (!mounted) return;

    final ask = ref.read(askEditorEachTimeProvider);
    final saved = ref.read(editorModeProvider);

    if (ask || saved == null) {
      final choice = await askAndStoreEditorChoice(context, ref);
      if (mounted) {
        setState(() => _mode = choice);
      }
    } else {
      if (mounted) {
        setState(() => _mode = saved);
      }
      await ref
          .read(editorModeProvider.notifier)
          .setMode(_mode, persist: false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_mode == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Créer un chapitre')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return ChapterFormPage(subjectId: widget.subjectId, mode: _mode!);
  }
}

class ChapterFormPage extends ConsumerStatefulWidget {
  final int? subjectId;
  final EditorMode mode;

  const ChapterFormPage({super.key, this.subjectId, required this.mode});

  @override
  ConsumerState<ChapterFormPage> createState() => _ChapterFormPageState();
}

class _ChapterFormPageState extends ConsumerState<ChapterFormPage> {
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
  late final quill.QuillController _quillController;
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

  bool _saving = false;

  @override
  void initState() {
    super.initState();
    if (widget.mode == EditorMode.wysiwyg) {
      _quillController = quill.QuillController.basic();
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _subtitleController.dispose();
    _descriptionController.dispose();
    _summaryController.dispose();
    _versionController.dispose();
    _markdownController.dispose();
    if (widget.mode == EditorMode.wysiwyg) {
      _quillController.dispose();
    }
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
        content: Text('Veuillez remplir les champs obligatoires.'),
      ));
      return;
    }

    String finalContent = '';
    String? markdownContent;

    if (widget.mode == EditorMode.markdown) {
      finalContent = _markdownController.text.trim();
      markdownContent = _markdownController.text.trim();
    } else {
      finalContent = jsonEncode(_quillController.document.toDelta().toJson());
      if (_quillController.document.toPlainText().trim().isEmpty) {
        finalContent = '';
      }
    }

    if (finalContent.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Le contenu du chapitre est requis.')),
      );
      return;
    }

    setState(() => _saving = true);

    final chapter = Chapter(
      subjectId: widget.subjectId ?? 0,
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
    );

    try {
      await ref
          .read(chaptersProvider(widget.subjectId ?? 0).notifier)
          .createChapter(chapter);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Chapitre créé avec succès.')),
        );
        Navigator.of(context).pop();
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Erreur lors de la création.')),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        // Cette propriété évite que le clavier vienne compresser les onglets de manière agressive
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          title: const Text('Nouveau Chapitre'),
          actions: [
            IconButton(
              icon: _saving
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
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
            // Le physics permet de glisser de manière fluide
            physics: const BouncingScrollPhysics(),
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

  Widget _buildTextField(
    TextEditingController controller,
    String label, {
    int maxLines = 1,
    bool isRequired = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      // Remplacement du TextFormField brut par une version robuste
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        validator: isRequired
            ? (val) => (val == null || val.isEmpty) ? 'Requis' : null
            : null,
        decoration: InputDecoration(
          labelText: label,
          alignLabelWithHint: maxLines > 1,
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
          value: _difficulty,
          decoration: const InputDecoration(
              labelText: 'Difficulté', border: OutlineInputBorder()),
          items: DifficultyLevel.values
              .map((d) => DropdownMenuItem(value: d, child: Text(d.name)))
              .toList(),
          onChanged: (val) => setState(() => _difficulty = val!),
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<ChapterStatus>(
          value: _status,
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
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Bloc principal de l'Éditeur
          const Text(
            'Contenu Principal *',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 8),

          if (widget.mode == EditorMode.markdown)
            Container(
              constraints: const BoxConstraints(minHeight: 250, maxHeight: 400),
              child: TextFormField(
                controller: _markdownController,
                maxLines: null,
                expands:
                    true, // Permet de s'étendre sur toute la hauteur du conteneur parent
                textAlignVertical: TextAlignVertical.top,
                decoration: const InputDecoration(
                  labelText: 'Contenu (Markdown)',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
              ),
            )
          else
            Container(
              height: 350, // Hauteur fixe sécurisée pour le WYSIWYG
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white24),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  quill.QuillSimpleToolbar(
                    controller: _quillController,
                    config: const quill.QuillSimpleToolbarConfig(
                      showSearchButton: false,
                      showFontFamily: false,
                      showFontSize: false,
                    ),
                  ),
                  const Divider(height: 1, color: Colors.white24),
                  Expanded(
                    child: quill.QuillEditor(
                      controller: _quillController,
                      focusNode: _editorFocusNode,
                      scrollController: _editorScrollController,
                      config: const quill.QuillEditorConfig(
                        padding: EdgeInsets.all(8),
                        expands: true,
                      ),
                    ),
                  ),
                ],
              ),
            ),

          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 12),

          // Champs de contenu secondaires
          _buildTextField(
            _codeSnippetsController,
            'Code Snippets supplémentaires',
            maxLines: 4,
          ),
          _buildTextField(
            _quotesController,
            'Citations',
            maxLines: 3,
          ),
          _buildTextField(
            _conclusionController,
            'Conclusion',
            maxLines: 4,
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
        const Text(
          'Séparez les liens par des virgules (,)',
          style: TextStyle(color: Colors.white54, fontSize: 13),
        ),
        const SizedBox(height: 16),
        _buildTextField(_imagesController, 'Images (URLs)', maxLines: 2),
        _buildTextField(_videosController, 'Vidéos (URLs)', maxLines: 2),
        _buildTextField(_linksController, 'Liens externes (URLs)', maxLines: 2),
      ],
    );
  }

  Widget _buildSettingsTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildTextField(
          _estimatedMinutesController,
          'Temps estimé (minutes)',
          keyboardType: TextInputType.number,
        ),
        _buildTextField(_tagsController, 'Tags (séparés par des virgules)'),
        _buildTextField(_emojiController, 'Emoji (ex: \u{1F4D6})'),
        _buildTextField(_colorController, 'Couleur (Hex)'),
        _buildTextField(_notesController, 'Notes', maxLines: 3),
        _buildTextField(
          _personalCommentsController,
          'Commentaires personnels',
          maxLines: 3,
        ),
        const SizedBox(height: 8),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Favori'),
          value: _isFavorite,
          onChanged: (val) => setState(() => _isFavorite = val),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Verrouillé (Lecture seule)'),
          value: _isLocked,
          onChanged: (val) => setState(() => _isLocked = val),
        ),
      ],
    );
  }
}
