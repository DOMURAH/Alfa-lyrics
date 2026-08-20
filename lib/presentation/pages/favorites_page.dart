import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_premium_app/core/constants/app_colors.dart';
import 'package:flutter_premium_app/presentation/providers/subjects_provider.dart';
import 'package:flutter_premium_app/presentation/providers/chapter_provider.dart';
import 'package:flutter_premium_app/presentation/widgets/premium_glass_card.dart';
import 'package:animate_do/animate_do.dart';

class FavoritesPage extends ConsumerWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final subjects = ref.watch(subjectsProvider);
    final favorites = subjects.where((s) => s.isFavorite).toList();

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
                child: const Text('Favoris',
                    style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white)),
              ),
              const SizedBox(height: 14),
              FadeIn(
                child: Text(
                  '${favorites.length} sujet(s) favori(s)',
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: favorites.isEmpty
                    ? const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.favorite_outline,
                                size: 72, color: Colors.white24),
                            SizedBox(height: 18),
                            Text('Aucun sujet favori',
                                style: TextStyle(
                                    color: Colors.white70, fontSize: 18)),
                            SizedBox(height: 10),
                            Text(
                              'Ajoutez des sujets à vos favoris pour les retrouver rapidement',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: Colors.white54, fontSize: 14),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        physics: const BouncingScrollPhysics(),
                        itemCount: favorites.length,
                        itemBuilder: (context, index) {
                          final subject = favorites[index];
                          final chapterCount = ref
                              .watch(
                                chaptersProvider(subject.id ?? 0),
                              )
                              .length;

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 14),
                            child: FadeInUp(
                              delay: Duration(milliseconds: 80 * index),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(22),
                                onTap: () {
                                  if (subject.id != null) {
                                    context.push(
                                      '/subjects?subjectId=${subject.id}',
                                    );
                                  }
                                },
                                child: PremiumGlassCard(
                                  borderRadius: BorderRadius.circular(22),
                                  blur: 18,
                                  padding: const EdgeInsets.all(16),
                                  child: Row(
                                    children: [
                                      // Leading icon with dominant color
                                      Container(
                                        width: 52,
                                        height: 52,
                                        decoration: BoxDecoration(
                                          gradient: const LinearGradient(
                                            colors: [
                                              AppColors.electricViolet,
                                              AppColors.iceCyan,
                                            ],
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(16),
                                        ),
                                        child: const Icon(Icons.book,
                                            color: Colors.white, size: 26),
                                      ),
                                      const SizedBox(width: 14),
                                      // Title + metadata
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(subject.title,
                                                style: const TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 16,
                                                    fontWeight:
                                                        FontWeight.w700)),
                                            const SizedBox(height: 4),
                                            Text(
                                              '${subject.theme} · ${subject.type}',
                                              style: const TextStyle(
                                                  color: Colors.white60,
                                                  fontSize: 12),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              '$chapterCount chapitre(s)',
                                              style: const TextStyle(
                                                  color: Colors.white38,
                                                  fontSize: 11),
                                            ),
                                          ],
                                        ),
                                      ),
                                      // Favorite toggle button
                                      IconButton(
                                        icon: const Icon(Icons.favorite,
                                            color: Colors.redAccent, size: 24),
                                        tooltip: 'Retirer des favoris',
                                        onPressed: () {
                                          ref
                                              .read(subjectsProvider.notifier)
                                              .updateSubject(
                                                subject.copyWith(
                                                    isFavorite: false),
                                              );
                                        },
                                      ),
                                      const Icon(Icons.chevron_right,
                                          color: Colors.white38, size: 22),
                                    ],
                                  ),
                                ),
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
