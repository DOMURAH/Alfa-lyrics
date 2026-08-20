import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter_premium_app/core/constants/app_colors.dart';
import 'package:flutter_premium_app/domain/models/subject.dart';
import 'package:flutter_premium_app/presentation/providers/subjects_provider.dart';
import 'package:flutter_premium_app/presentation/widgets/premium_glass_card.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CollectionsPage extends ConsumerStatefulWidget {
  const CollectionsPage({super.key});

  @override
  ConsumerState<CollectionsPage> createState() => _CollectionsPageState();
}

class _CollectionsPageState extends ConsumerState<CollectionsPage> {
  static const String _storageKey = 'collections_data';
  final List<Map<String, dynamic>> collections = [];
  int? _hoveredCollectionIndex;

  @override
  void initState() {
    super.initState();
    _loadCollections();
  }

  Future<void> _loadCollections() async {
    final prefs = await SharedPreferences.getInstance();
    final rawData = prefs.getString(_storageKey);

    if (rawData == null || rawData.isEmpty) {
      return;
    }

    try {
      final decoded = jsonDecode(rawData);
      if (decoded is! List) {
        return;
      }

      final loadedCollections = <Map<String, dynamic>>[];
      for (final item in decoded) {
        if (item is! Map) {
          continue;
        }
        final map = Map<String, dynamic>.from(item);
        final subjectIds = (map['subjectIds'] as List<dynamic>?)
                ?.map<int>((id) => id as int)
                .toList() ??
            <int>[];

        loadedCollections.add({
          'name': map['name'] ?? 'Collection',
          'icon': map['icon'] ?? 'folder_special',
          'count': map['count'] ?? subjectIds.length,
          'subjectIds': subjectIds,
        });
      }

      if (!mounted) return;
      setState(() {
        collections
          ..clear()
          ..addAll(loadedCollections);
      });
    } catch (_) {
      // Ignore invalid stored data and keep the UI empty.
    }
  }

  Future<void> _saveCollections() async {
    final prefs = await SharedPreferences.getInstance();
    final serializedCollections = collections.map((collection) {
      return {
        'name': collection['name'],
        'icon': collection['icon'],
        'count': collection['count'],
        'subjectIds': collection['subjectIds'],
      };
    }).toList();

    await prefs.setString(_storageKey, jsonEncode(serializedCollections));
  }

  IconData _getCollectionIcon(String? iconName) {
    switch (iconName) {
      case 'folder_special':
        return Icons.folder_special;
      case 'folder':
        return Icons.folder;
      case 'book':
        return Icons.book;
      default:
        return Icons.folder_special;
    }
  }

  void _showCreateCollectionDialog() {
    final TextEditingController nameController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Créer collection',
      transitionDuration: const Duration(milliseconds: 400),
      pageBuilder: (dialogContext, animation, secondaryAnimation) {
        return const SizedBox.shrink();
      },
      transitionBuilder: (dialogContext, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
          child: ScaleTransition(
            scale:
                CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
            child: AlertDialog(
              backgroundColor: AppColors.nightGray,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: const Text(
                'Nouvelle Collection',
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              content: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      controller: nameController,
                      style: const TextStyle(color: Colors.white),
                      autofocus: true,
                      decoration: InputDecoration(
                        hintText: 'Nom de la collection',
                        hintStyle: const TextStyle(color: Colors.white54),
                        filled: true,
                        fillColor: AppColors.deepBlack.withOpacity(0.5),
                        enabledBorder: OutlineInputBorder(
                          borderSide: const BorderSide(color: Colors.white24),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide:
                              const BorderSide(color: AppColors.iceCyan),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: const BorderSide(color: Colors.redAccent),
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Veuillez entrer un nom';
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: const Text(
                    'Annuler',
                    style: TextStyle(color: Colors.white54),
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.iceCyan,
                    foregroundColor: AppColors.deepBlack,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () async {
                    if (formKey.currentState!.validate()) {
                      setState(() {
                        collections.add({
                          'name': nameController.text.trim(),
                          'icon': 'folder_special',
                          'count': 0,
                          'subjectIds': <int>[],
                        });
                      });
                      await _saveCollections();
                      Navigator.of(dialogContext).pop();
                    }
                  },
                  child: const Text(
                    'Créer',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _removeSubjectFromCollection(
    Map<String, dynamic> collection,
    int subjectId,
  ) async {
    setState(() {
      final currentIds =
          List<int>.from(collection['subjectIds'] ?? const <int>[]);
      currentIds.remove(subjectId);
      collection['subjectIds'] = currentIds;
      collection['count'] = currentIds.length;
    });
    await _saveCollections();
  }

  Future<void> _deleteCollection(Map<String, dynamic> collection) async {
    setState(() {
      collections.remove(collection);
    });
    await _saveCollections();
  }

  void _showCollectionDetails(Map<String, dynamic> collection) {
    final existingSubjects = ref.read(subjectsProvider);
    final subjectIds =
        List<int>.from(collection['subjectIds'] ?? const <int>[]);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return Container(
          decoration: const BoxDecoration(
            color: AppColors.nightGray,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.iceCyan.withOpacity(0.16),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(Icons.folder_special,
                        color: AppColors.iceCyan),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          collection['name'] as String,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${subjectIds.length} sujet(s) dans cette collection',
                          style: const TextStyle(
                              color: Colors.white54, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      subjectIds.isEmpty
                          ? 'Ajoutez un sujet déjà créé'
                          : 'Sujets dans cette collection',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () async {
                      await _deleteCollection(collection);
                      Navigator.pop(sheetContext);
                    },
                    icon: const Icon(Icons.delete_outline,
                        color: Colors.redAccent),
                    label: const Text(
                      'Supprimer',
                      style: TextStyle(color: Colors.redAccent),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (subjectIds.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final subjectId in subjectIds)
                      Builder(
                        builder: (context) {
                          Subject? subject;
                          for (final item in existingSubjects) {
                            if (item.id == subjectId) {
                              subject = item;
                              break;
                            }
                          }

                          if (subject == null) {
                            return const SizedBox.shrink();
                          }
                          return Container(
                            margin: const EdgeInsets.only(bottom: 8),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.05),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 4),
                              title: Text(
                                subject.title,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              subtitle: Text(
                                subject.theme,
                                style: const TextStyle(
                                    color: Colors.white54, fontSize: 12),
                              ),
                              trailing: IconButton(
                                onPressed: () async {
                                  if (subject == null) return;
                                  await _removeSubjectFromCollection(
                                      collection, subject.id ?? 0);
                                  Navigator.pop(sheetContext);
                                  _showCollectionDetails(collection);
                                },
                                icon: const Icon(Icons.remove_circle_outline,
                                    color: Colors.redAccent),
                              ),
                            ),
                          );
                        },
                      ),
                  ],
                )
              else if (existingSubjects.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    'Aucun sujet n’a encore été créé.',
                    style: TextStyle(color: Colors.white54),
                  ),
                )
              else
                Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: existingSubjects.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final subject = existingSubjects[index];
                      final alreadyAdded = subjectIds.contains(subject.id);
                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 4),
                          title: Text(
                            subject.title,
                            style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600),
                          ),
                          subtitle: Text(
                            subject.theme,
                            style: const TextStyle(
                                color: Colors.white54, fontSize: 12),
                          ),
                          trailing: ElevatedButton(
                            onPressed: alreadyAdded
                                ? null
                                : () async {
                                    setState(() {
                                      if (!subjectIds.contains(subject.id)) {
                                        subjectIds.add(subject.id ?? 0);
                                      }
                                      collection['subjectIds'] =
                                          List<int>.from(subjectIds);
                                      collection['count'] = subjectIds.length;
                                    });
                                    await _saveCollections();
                                    Navigator.pop(sheetContext);
                                    _showCollectionDetails(collection);
                                  },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: alreadyAdded
                                  ? Colors.white12
                                  : AppColors.iceCyan,
                              foregroundColor: alreadyAdded
                                  ? Colors.white54
                                  : AppColors.deepBlack,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)),
                            ),
                            child: Text(alreadyAdded ? 'Ajouté' : 'Ajouter'),
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final subjects = ref.watch(subjectsProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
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
                  child: const Text(
                    'Collections',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                FadeIn(
                  child: const Text(
                    'Organisez vos sujets en dossiers',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 450),
                    switchInCurve: Curves.easeOutCubic,
                    switchOutCurve: Curves.easeInCubic,
                    child: collections.isEmpty
                        ? Center(
                            key: const ValueKey('empty-state'),
                            child: FadeInUp(
                              child: const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.folder_open,
                                      size: 64, color: Colors.white24),
                                  SizedBox(height: 14),
                                  Text(
                                    'Aucune collection pour le moment',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    'Créez vos premières collections après avoir ajouté des sujets.',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.white54,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : GridView.builder(
                            key: const ValueKey('collections-grid'),
                            physics: const BouncingScrollPhysics(),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 12,
                              crossAxisSpacing: 12,
                              childAspectRatio: 0.95,
                            ),
                            itemCount: collections.length,
                            itemBuilder: (context, index) {
                              final collection = collections[index];
                              final isHovered =
                                  _hoveredCollectionIndex == index;

                              return FadeInUp(
                                duration:
                                    Duration(milliseconds: 300 + (index * 100)),
                                child: MouseRegion(
                                  onEnter: (_) => setState(
                                      () => _hoveredCollectionIndex = index),
                                  onExit: (_) => setState(
                                      () => _hoveredCollectionIndex = null),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 220),
                                    curve: Curves.easeOutCubic,
                                    transform: Matrix4.identity()
                                      ..scale(isHovered ? 1.03 : 1.0),
                                    child: Material(
                                      color: Colors.transparent,
                                      child: InkWell(
                                        onTap: () =>
                                            _showCollectionDetails(collection),
                                        borderRadius: BorderRadius.circular(24),
                                        child: Hero(
                                          tag:
                                              'collection-${collection['name']}$index',
                                          child: PremiumGlassCard(
                                            borderRadius:
                                                BorderRadius.circular(24),
                                            blur: 18,
                                            padding: const EdgeInsets.all(18),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Container(
                                                  width: 56,
                                                  height: 56,
                                                  decoration: BoxDecoration(
                                                    color: AppColors.iceCyan
                                                        .withOpacity(0.2),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            16),
                                                  ),
                                                  child: Icon(
                                                    _getCollectionIcon(
                                                        collection['icon']
                                                            as String?),
                                                    color: AppColors.iceCyan,
                                                    size: 28,
                                                  ),
                                                ),
                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      collection['name']
                                                          as String,
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: const TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                      ),
                                                    ),
                                                    const SizedBox(height: 4),
                                                    AnimatedSwitcher(
                                                      duration: const Duration(
                                                          milliseconds: 220),
                                                      child: Text(
                                                        '${collection['count']} sujet(s)',
                                                        key: ValueKey(
                                                            '${collection['name']}-${collection['count']}'),
                                                        style: const TextStyle(
                                                          color: Colors.white54,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ),
                if (subjects.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      '${subjects.length} sujet(s) déjà disponible(s)',
                      style:
                          const TextStyle(color: Colors.white54, fontSize: 12),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 70.0),
        child: FadeInUp(
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.iceCyan.withOpacity(0.4),
                  blurRadius: 12,
                  spreadRadius: 2,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: FloatingActionButton.extended(
              onPressed: _showCreateCollectionDialog,
              backgroundColor: AppColors.iceCyan,
              elevation: 0,
              icon: const Icon(Icons.add, color: AppColors.deepBlack, size: 28),
              label: const Text('Créer',
                  style: TextStyle(
                      color: AppColors.deepBlack, fontWeight: FontWeight.w700)),
            ),
          ),
        ),
      ),
    );
  }
}
