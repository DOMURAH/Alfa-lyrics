import 'dart:io';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_premium_app/domain/models/subject.dart' as domain;
import 'package:flutter_premium_app/presentation/providers/subjects_provider.dart';
import 'package:flutter_premium_app/core/constants/app_colors.dart';
import 'package:flutter_premium_app/core/utils/global_search.dart';
import 'package:flutter_premium_app/presentation/providers/chapter_provider.dart';
import 'package:flutter_premium_app/presentation/widgets/premium_glass_card.dart';

enum SubjectViewMode { list, grid, compact }

enum SubjectSortOption { date, name, chapters }

class SubjectListPage extends ConsumerStatefulWidget {
  const SubjectListPage({super.key});

  @override
  ConsumerState<SubjectListPage> createState() => _SubjectListPageState();
}

class _SubjectListPageState extends ConsumerState<SubjectListPage> {
  final TextEditingController _searchController = TextEditingController();
  SubjectViewMode _viewMode = SubjectViewMode.list;
  SubjectSortOption _sortOption = SubjectSortOption.date;
  String _themeFilter = 'Tous';
  String _typeFilter = 'Tous';
  bool _showFavorites = false;
  bool _showRecent = false;

  final List<String> _themeOptions = [
    'Tous',
    'Développement Personnel',
    'Business',
    'Méditation',
    'Spiritualité',
    'Chakras',
    'Philosophie',
    'Informatique',
    'IA',
    'Finance',
    'Santé',
  ];

  final List<String> _typeOptions = [
    'Tous',
    'Article',
    'Cours',
    'Audiobook',
    'Projet',
  ];

  List<domain.Subject> get _filteredSubjects {
    final query = _searchController.text.toLowerCase().trim();
    final subjects = ref.watch(subjectsProvider);
    final filtered = subjects.where((subject) {
      final chapterCount = ref.watch(chaptersProvider(subject.id ?? 0)).length;
      final effectiveChapterCount =
          subject.chapterCount > 0 ? subject.chapterCount : chapterCount;
      final chapterMatches = ref.watch(chaptersProvider(subject.id ?? 0)).any(
            (chapter) => GlobalSearchMatcher.matchesQuery(
              query: query,
              title: chapter.title,
              description: chapter.description ?? chapter.summary,
              theme: subject.theme,
              type: subject.type,
              tags: chapter.tags,
              content: chapter.content,
              createdAt: chapter.createdAt,
              modifiedAt: chapter.modifiedAt,
            ),
          );

      final matchesQuery = query.isEmpty ||
          GlobalSearchMatcher.matchesQuery(
            query: query,
            title: subject.title,
            description: subject.description,
            theme: subject.theme,
            type: subject.type,
            tags: subject.tags,
            createdAt: subject.createdAt,
            modifiedAt: subject.modifiedAt,
          ) ||
          chapterMatches;
      final matchesTheme =
          _themeFilter == 'Tous' || subject.theme == _themeFilter;
      final matchesType = _typeFilter == 'Tous' || subject.type == _typeFilter;
      final matchesFavorite = !_showFavorites || subject.isFavorite;
      final matchesRecent = !_showRecent ||
          subject.modifiedAt
              .isAfter(DateTime.now().subtract(const Duration(days: 2)));
      if (subject.status == domain.SubjectStatus.archived) {
        return false;
      }
      return matchesQuery &&
          matchesTheme &&
          matchesType &&
          matchesFavorite &&
          matchesRecent;
    }).toList();

    filtered.sort((a, b) {
      switch (_sortOption) {
        case SubjectSortOption.name:
          return a.title.compareTo(b.title);
        case SubjectSortOption.chapters:
          return (b.chapterCount > 0 ? b.chapterCount : 0)
              .compareTo(a.chapterCount > 0 ? a.chapterCount : 0);
        case SubjectSortOption.date:
        default:
          return b.modifiedAt.compareTo(a.modifiedAt);
      }
    });

    return filtered;
  }

  List<String> get _searchSuggestions {
    final query = _searchController.text.toLowerCase().trim();
    if (query.isEmpty) {
      return ['IA', 'Méditation', 'Business', 'Finance', 'Santé'];
    }
    final suggestions = <String>{};
    final subjects = ref.watch(subjectsProvider);
    for (final subject in subjects) {
      if (subject.title.toLowerCase().contains(query) ||
          (subject.description ?? '').toLowerCase().contains(query) ||
          subject.theme.toLowerCase().contains(query)) {
        suggestions.add(subject.theme);
        suggestions.add(subject.type);
      }
    }
    return suggestions.take(8).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Container(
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
                  child: const Text('Mes Sujets',
                      style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                ),
                const SizedBox(height: 14),
                _buildSearchBar(),
                const SizedBox(height: 14),
                _buildSuggestionRow(),
                const SizedBox(height: 20),
                _buildActionBar(context),
                const SizedBox(height: 10),
                if (_searchController.text.trim().isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      'Résultats instantanés pour “${_searchController.text.trim()}”',
                      style: const TextStyle(
                        color: Colors.white54,
                        fontSize: 13,
                      ),
                    ),
                  ),
                const SizedBox(height: 8),
                Expanded(
                  child: _buildResults(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return PremiumGlassCard(
      borderRadius: BorderRadius.circular(28),
      blur: 20,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
      child: Row(
        children: [
          const Icon(Icons.search, color: Colors.white54),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _searchController,
              style: const TextStyle(color: Colors.white),
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(
                hintText: 'Recherche intelligente...',
                hintStyle: TextStyle(color: Colors.white38),
                border: InputBorder.none,
              ),
            ),
          ),
          if (_searchController.text.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.close, color: Colors.white54),
              onPressed: () => setState(() {
                _searchController.clear();
              }),
            ),
        ],
      ),
    );
  }

  Widget _buildSuggestionRow() {
    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        children: _searchSuggestions.map((suggestion) {
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: ActionChip(
              label:
                  Text(suggestion, style: const TextStyle(color: Colors.white)),
              backgroundColor: AppColors.surfaceGray.withOpacity(0.88),
              onPressed: () => setState(() {
                _searchController.text = suggestion;
              }),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildActionBar(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _buildSortButton()),
        const SizedBox(width: 12),
        ElevatedButton.icon(
          onPressed: () => _openFilterSheet(context),
          icon: const Icon(Icons.filter_list, color: Colors.black),
          label: const Text('Trier / Filtrer'),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.iceCyan,
            foregroundColor: Colors.black,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
          ),
        ),
      ],
    );
  }

  void _openFilterSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.55,
        minChildSize: 0.4,
        maxChildSize: 0.95,
        expand: false,
        builder: (context, scrollController) {
          return Container(
            decoration: BoxDecoration(
              color: AppColors.deepBlack,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(28),
                topRight: Radius.circular(28),
              ),
              border: Border.all(color: Colors.white12),
            ),
            padding: const EdgeInsets.all(20),
            child: SingleChildScrollView(
              controller: scrollController,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 60,
                      height: 6,
                      decoration: BoxDecoration(
                        color: Colors.white24,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text('Trier & filtrer',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      )),
                  const SizedBox(height: 18),
                  _buildSortButton(),
                  const SizedBox(height: 16),
                  PremiumGlassCard(
                    borderRadius: BorderRadius.circular(24),
                    blur: 18,
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Thème',
                            style: TextStyle(color: Colors.white70)),
                        const SizedBox(height: 10),
                        DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: _themeFilter,
                            dropdownColor: AppColors.surfaceGray,
                            style: const TextStyle(color: Colors.white),
                            iconEnabledColor: Colors.white54,
                            isExpanded: true,
                            items: _themeOptions
                                .map((option) => DropdownMenuItem(
                                      value: option,
                                      child: Text(option),
                                    ))
                                .toList(),
                            onChanged: (value) {
                              if (value != null) {
                                setState(() => _themeFilter = value);
                              }
                            },
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text('Type',
                            style: TextStyle(color: Colors.white70)),
                        const SizedBox(height: 10),
                        DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: _typeFilter,
                            dropdownColor: AppColors.surfaceGray,
                            style: const TextStyle(color: Colors.white),
                            iconEnabledColor: Colors.white54,
                            isExpanded: true,
                            items: _typeOptions
                                .map((option) => DropdownMenuItem(
                                      value: option,
                                      child: Text(option),
                                    ))
                                .toList(),
                            onChanged: (value) {
                              if (value != null) {
                                setState(() => _typeFilter = value);
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _buildToggleChip(
                          'Favoris',
                          _showFavorites,
                          () => setState(() {
                            _showFavorites = !_showFavorites;
                          }),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _buildToggleChip(
                          'Récents',
                          _showRecent,
                          () => setState(() {
                            _showRecent = !_showRecent;
                          }),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.iceCyan,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 14),
                    ),
                    child: const Text('Fermer'),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSortButton() {
    return PremiumGlassCard(
      borderRadius: BorderRadius.circular(24),
      blur: 18,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          const Icon(Icons.sort, color: Colors.white54),
          const SizedBox(width: 12),
          Expanded(
            child: DropdownButtonHideUnderline(
              child: DropdownButton<SubjectSortOption>(
                value: _sortOption,
                dropdownColor: AppColors.surfaceGray,
                isExpanded: true,
                style: const TextStyle(color: Colors.white),
                iconEnabledColor: Colors.white54,
                items: const [
                  DropdownMenuItem(
                    value: SubjectSortOption.date,
                    child: Text('Tri : date'),
                  ),
                  DropdownMenuItem(
                    value: SubjectSortOption.name,
                    child: Text('Tri : nom'),
                  ),
                  DropdownMenuItem(
                    value: SubjectSortOption.chapters,
                    child: Text('Tri : chapitres'),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _sortOption = value);
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleChip(String label, bool selected, VoidCallback onTap) {
    return ChoiceChip(
      selected: selected,
      label: Text(label),
      selectedColor: AppColors.iceCyan.withOpacity(0.25),
      backgroundColor: AppColors.surfaceGray.withOpacity(0.85),
      labelStyle:
          TextStyle(color: selected ? AppColors.iceCyan : Colors.white70),
      onSelected: (_) => onTap(),
    );
  }

  Widget _buildResults() {
    final filtered = _filteredSubjects;
    if (filtered.isEmpty) {
      return Center(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Icon(Icons.book_outlined, size: 72, color: Colors.white24),
              const SizedBox(height: 18),
              const Text('Vous n’avez pas encore de sujet',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70, fontSize: 18)),
              const SizedBox(height: 10),
              const Text(
                'Commencez par créer un nouveau sujet et organisez votre apprentissage avec style.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white54, fontSize: 14),
              ),
              const SizedBox(height: 22),
              ElevatedButton.icon(
                onPressed: () => context.go('/create'),
                icon: const Icon(Icons.add),
                label: const Text('Créer un sujet'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.iceCyan,
                  foregroundColor: Colors.black,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        if (_viewMode == SubjectViewMode.compact) {
          return ListView.builder(
            physics: const BouncingScrollPhysics(),
            itemCount: filtered.length,
            itemBuilder: (context, index) => _SubjectCard(
              subject: filtered[index],
              compact: true,
            ),
          );
        }

        final maxCrossAxisExtent = constraints.maxWidth > 1200
            ? 400.0
            : constraints.maxWidth > 800
                ? 360.0
                : constraints.maxWidth > 600
                    ? 320.0
                    : 280.0;

        // Remplir l'espace horizontal disponible
        final crossAxisCount =
            (constraints.maxWidth / (maxCrossAxisExtent + 16))
                .floor()
                .clamp(1, 6);

        return GridView.builder(
          physics: const BouncingScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            // MODIFICATION ICI : Augmentation du ratio pour réduire la hauteur automatique des cases du GridView
            childAspectRatio: 1.35,
          ),
          itemCount: filtered.length,
          itemBuilder: (context, index) => _SubjectCard(
            subject: filtered[index],
            compact: false,
          ),
        );
      },
    );
  }
}

class _SubjectCard extends ConsumerWidget {
  final domain.Subject subject;
  final bool compact;

  const _SubjectCard({required this.subject, this.compact = false});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chapterCount = ref.watch(chaptersProvider(subject.id ?? 0)).length;

    return InkWell(
      borderRadius: BorderRadius.circular(26),
      onTap: () {
        if (subject.id == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
                content: Text('Ce sujet n’est pas encore enregistré.')),
          );
          return;
        }
        context.push('/subjects?subjectId=${subject.id}');
      },
      child: PremiumGlassCard(
        borderRadius: BorderRadius.circular(26),
        blur: 20,
        padding: const EdgeInsets.all(16.0),
        child: compact
            ? _compactContent(context, ref, chapterCount)
            : _expandedContent(context, ref, chapterCount),
      ),
    );
  }

  Widget _compactContent(
      BuildContext context, WidgetRef ref, int chapterCount) {
    return Row(
      children: [
        _leadingIcon(),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                subject.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 4),
              Text(
                '${subject.theme} · ${subject.type}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.white60, fontSize: 12),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              icon: Icon(
                subject.isFavorite ? Icons.favorite : Icons.favorite_border,
                color: subject.isFavorite ? Colors.redAccent : Colors.white38,
                size: 22,
              ),
              tooltip: subject.isFavorite
                  ? 'Retirer des favoris'
                  : 'Ajouter aux favoris',
              onPressed: () {
                ref.read(subjectsProvider.notifier).updateSubject(
                      subject.copyWith(isFavorite: !subject.isFavorite),
                    );
              },
            ),
            const SizedBox(width: 12),
            IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              icon: const Icon(Icons.add_circle_outline,
                  color: Colors.white70, size: 22),
              tooltip: 'Nouveau chapitre',
              onPressed: () => GoRouter.of(context)
                  .go('/create-chapter?subjectId=${subject.id}'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _expandedContent(
      BuildContext context, WidgetRef ref, int chapterCount) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment:
          MainAxisAlignment.start, // Aligne en haut sans étirer inutilement
      children: [
        Row(
          children: [
            _leadingIcon(),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                subject.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize:
                        16, // CORRECTION : Passage de 10 à 16 pour une taille de titre lisible
                    fontWeight: FontWeight.w700),
              ),
            ),
            IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              icon: Icon(
                subject.isFavorite ? Icons.favorite : Icons.favorite_border,
                color: subject.isFavorite ? Colors.redAccent : Colors.white38,
                size: 20,
              ),
              tooltip: subject.isFavorite
                  ? 'Retirer des favoris'
                  : 'Ajouter aux favoris',
              onPressed: () {
                ref.read(subjectsProvider.notifier).updateSubject(
                      subject.copyWith(isFavorite: !subject.isFavorite),
                    );
              },
            ),
            const SizedBox(width: 12),
            IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              icon: const Icon(Icons.add_circle_outline,
                  color: Colors.white70, size: 20),
              tooltip: 'Nouveau chapitre',
              onPressed: () => GoRouter.of(context)
                  .go('/create-chapter?subjectId=${subject.id}'),
            ),
          ],
        ),
        const SizedBox(height: 10),
        // MODIFICATION : Utilisation d'un Expanded ou Flexible pour contenir proprement la description si l'espace est restreint
        Flexible(
          child: Text(
            subject.description ?? '',
            style: const TextStyle(color: Colors.white60, fontSize: 13),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(height: 12),
        // Reste du contenu qui s'adapte sans pousser vers le bas
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: [
            _InfoPill(label: subject.theme, color: AppColors.electricViolet),
            _InfoPill(label: subject.type, color: AppColors.iceCyan),
            _InfoPill(label: '$chapterCount chap.', color: Colors.white24),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 10,
          children: [
            TextButton.icon(
              onPressed: () => GoRouter.of(context)
                  .go('/create-chapter?subjectId=${subject.id}'),
              icon: const Icon(Icons.add, color: AppColors.iceCyan, size: 18),
              label: const Text(
                'Chapitre',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),
              style: TextButton.styleFrom(
                backgroundColor: AppColors.surfaceGray.withOpacity(0.5),
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
            TextButton.icon(
              onPressed: () => showModalBottomSheet(
                context: context,
                backgroundColor: AppColors.surfaceGray,
                builder: (_) => SafeArea(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ListTile(
                        leading: const Icon(Icons.add),
                        title: const Text('Créer un chapitre'),
                        onTap: () {
                          Navigator.of(context).pop();
                          GoRouter.of(context)
                              .go('/create-chapter?subjectId=${subject.id}');
                        },
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.delete_outline,
                            color: Colors.redAccent),
                        title: const Text(
                          'Supprimer le sujet',
                          style: TextStyle(color: Colors.redAccent),
                        ),
                        onTap: () async {
                          // 1) fermeture du bottomsheet
                          Navigator.of(context).pop();

                          // 2) confirmation utilisateur
                          final shouldDelete = await showDialog<bool>(
                            context: context,
                            builder: (dialogContext) {
                              return AlertDialog(
                                backgroundColor: AppColors.surfaceGray,
                                title: const Text('Confirmation'),
                                content: Text(
                                  'Supprimer “${subject.title}” ?\nCette action est irréversible.',
                                  style: const TextStyle(color: Colors.white70),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.of(dialogContext).pop(false),
                                    child: const Text('Annuler'),
                                  ),
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.of(dialogContext).pop(true),
                                    child: const Text('Supprimer',
                                        style:
                                            TextStyle(color: Colors.redAccent)),
                                  ),
                                ],
                              );
                            },
                          );

                          if (shouldDelete != true) return;

                          // 3) suppression
                          if (subject.id == null) return;

                          ref.read(subjectsProvider.notifier).updateSubject(
                              subject.copyWith(
                                  status: domain.SubjectStatus.archived));

                          // 4) retour à l’écran liste (optionnel, pour éviter une carte “fantôme”)
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Sujet supprimé'),
                              ),
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
              icon:
                  const Icon(Icons.more_vert, color: Colors.white70, size: 18),
              label: const Text(
                'Actions',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),
              style: TextButton.styleFrom(
                backgroundColor: AppColors.surfaceGray.withOpacity(0.5),
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _leadingIcon() {
    return Container(
      width: compact ? 44 : 48,
      height: compact ? 44 : 48,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: Colors.transparent,
      ),
      child: (subject.coverImage != null && subject.coverImage!.isNotEmpty)
          ? ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.file(
                File(subject.coverImage!),
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
            )
          : Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                    colors: [AppColors.electricViolet, AppColors.iceCyan]),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(Icons.book, color: Colors.white, size: 22),
            ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  final String label;
  final Color color;

  const _InfoPill({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.18),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(label,
          style: TextStyle(
              color: color, fontSize: 11, fontWeight: FontWeight.w600)),
    );
  }
}
