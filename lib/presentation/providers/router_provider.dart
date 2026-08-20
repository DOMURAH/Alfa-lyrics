import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_premium_app/core/constants/app_colors.dart';
import 'package:flutter_premium_app/core/utils/animation_constants.dart';
import 'package:flutter_premium_app/presentation/pages/dashboard_page.dart';
import 'package:flutter_premium_app/presentation/pages/subject_list_page.dart';
import 'package:flutter_premium_app/presentation/pages/create_subject_page.dart';
import 'package:flutter_premium_app/presentation/pages/create_chapter_page.dart';
import 'package:flutter_premium_app/presentation/pages/settings_page.dart';
import 'package:flutter_premium_app/presentation/pages/favorites_page.dart';
import 'package:flutter_premium_app/presentation/pages/history_page.dart';
import 'package:flutter_premium_app/presentation/pages/collections_page.dart';
import 'package:flutter_premium_app/presentation/pages/export_page.dart';
import 'package:flutter_premium_app/presentation/pages/notifications_page.dart';
import 'package:flutter_premium_app/presentation/pages/subject_detail_page.dart';
import 'package:flutter_premium_app/presentation/pages/chapter_detail_page.dart';
import 'package:flutter_premium_app/presentation/pages/edit_chapter_page.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/dashboard',
    routes: [
      ShellRoute(
        builder: (context, state, child) => AppShell(
          currentLocation: state.uri.path,
          child: child,
        ),
        routes: [
          GoRoute(
            path: '/dashboard',
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const DashboardPage(),
              transitionsBuilder: _cinematicPageTransition,
              reverseTransitionDuration: AnimConst.pageTransition,
              transitionDuration: AnimConst.pageTransition,
            ),
          ),
          GoRoute(
            path: '/subjects',
            pageBuilder: (context, state) {
              final subjectId = int.tryParse(
                state.uri.queryParameters['subjectId'] ?? '',
              );
              return CustomTransitionPage(
                key: state.pageKey,
                child: subjectId == null
                    ? const SubjectListPage()
                    : SubjectDetailPage(subjectId: subjectId),
                transitionsBuilder: _cinematicPageTransition,
                reverseTransitionDuration: AnimConst.pageTransition,
                transitionDuration: AnimConst.pageTransition,
              );
            },
          ),
          GoRoute(
            path: '/create',
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const CreateSubjectPage(),
              transitionsBuilder: _cinematicPageTransition,
              reverseTransitionDuration: AnimConst.pageTransition,
              transitionDuration: AnimConst.pageTransition,
            ),
          ),
          GoRoute(
            path: '/create-chapter',
            pageBuilder: (context, state) {
              final subjectId = int.tryParse(
                state.uri.queryParameters['subjectId'] ?? '',
              );
              return CustomTransitionPage(
                key: state.pageKey,
                child: CreateChapterPage(subjectId: subjectId),
                transitionsBuilder: _cinematicPageTransition,
                reverseTransitionDuration: AnimConst.pageTransition,
                transitionDuration: AnimConst.pageTransition,
              );
            },
          ),
          GoRoute(
            path: '/settings',
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const SettingsPage(),
              transitionsBuilder: _cinematicPageTransition,
              reverseTransitionDuration: AnimConst.pageTransition,
              transitionDuration: AnimConst.pageTransition,
            ),
          ),
          GoRoute(
            path: '/chapter-detail',
            pageBuilder: (context, state) {
              final chapterId = int.tryParse(
                state.uri.queryParameters['chapterId'] ?? '',
              );
              final subjectId = int.tryParse(
                state.uri.queryParameters['subjectId'] ?? '',
              );
              if (chapterId == null || subjectId == null) {
                return CustomTransitionPage(
                  key: state.pageKey,
                  child: const Scaffold(
                    body: Center(child: Text('Chapitre introuvable')),
                  ),
                  transitionsBuilder: _cinematicPageTransition,
                  reverseTransitionDuration: AnimConst.pageTransition,
                  transitionDuration: AnimConst.pageTransition,
                );
              }
              // Lazy import avoided: add page import at top.
              return CustomTransitionPage(
                key: state.pageKey,
                child: ChapterDetailPage(
                  chapterId: chapterId,
                  subjectId: subjectId,
                ),
                transitionsBuilder: _cinematicPageTransition,
                reverseTransitionDuration: AnimConst.pageTransition,
                transitionDuration: AnimConst.pageTransition,
              );
            },
          ),
          GoRoute(
            path: '/edit-chapter',
            pageBuilder: (context, state) {
              final chapterId = int.tryParse(
                state.uri.queryParameters['chapterId'] ?? '',
              );
              final subjectId = int.tryParse(
                state.uri.queryParameters['subjectId'] ?? '',
              );
              if (chapterId == null || subjectId == null) {
                return CustomTransitionPage(
                  key: state.pageKey,
                  child: const Scaffold(
                    body: Center(child: Text('Édition indisponible')),
                  ),
                  transitionsBuilder: _cinematicPageTransition,
                  reverseTransitionDuration: AnimConst.pageTransition,
                  transitionDuration: AnimConst.pageTransition,
                );
              }
              return CustomTransitionPage(
                key: state.pageKey,
                child: EditChapterPage(
                  chapterId: chapterId,
                  subjectId: subjectId,
                ),
                transitionsBuilder: _cinematicPageTransition,
                reverseTransitionDuration: AnimConst.pageTransition,
                transitionDuration: AnimConst.pageTransition,
              );
            },
          ),
          GoRoute(
            path: '/favorites',
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const FavoritesPage(),
              transitionsBuilder: _cinematicPageTransition,
              reverseTransitionDuration: AnimConst.pageTransition,
              transitionDuration: AnimConst.pageTransition,
            ),
          ),
          GoRoute(
            path: '/history',
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const HistoryPage(),
              transitionsBuilder: _cinematicPageTransition,
              reverseTransitionDuration: AnimConst.pageTransition,
              transitionDuration: AnimConst.pageTransition,
            ),
          ),
          GoRoute(
            path: '/collections',
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const CollectionsPage(),
              transitionsBuilder: _cinematicPageTransition,
              reverseTransitionDuration: AnimConst.pageTransition,
              transitionDuration: AnimConst.pageTransition,
            ),
          ),
          GoRoute(
            path: '/export',
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const ExportPage(),
              transitionsBuilder: _cinematicPageTransition,
              reverseTransitionDuration: AnimConst.pageTransition,
              transitionDuration: AnimConst.pageTransition,
            ),
          ),
          GoRoute(
            path: '/notifications',
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const NotificationsPage(),
              transitionsBuilder: _cinematicPageTransition,
              reverseTransitionDuration: AnimConst.pageTransition,
              transitionDuration: AnimConst.pageTransition,
            ),
          ),
        ],
      ),
    ],
  );
});

// ─── Cinematic Page Transition ──────────────────────────────────────
// Combines: Slide + Fade + Scale + Blur for a premium feel.
Widget _cinematicPageTransition(
  BuildContext context,
  Animation<double> animation,
  Animation<double> secondaryAnimation,
  Widget child,
) {
  // Determine forward vs backward based on animation status
  final isForward =
      animation.status == AnimationStatus.forward || animation.value < 0.5;

  final curved = CurvedAnimation(parent: animation, curve: AnimConst.entrance);
  final secondaryCurved = CurvedAnimation(
    parent: secondaryAnimation,
    curve: AnimConst.exit,
  );

  // Blur transition: un-blur when entering, blur when leaving
  final blurAnimation = Tween<double>(
    begin: AnimConst.blurMedium,
    end: AnimConst.blurNone,
  ).animate(curved);

  return AnimatedBuilder(
    animation: animation,
    builder: (context, _) {
      // Secondary (outgoing) page: slide left + fade out + scale down
      final outgoingSlide = Tween<Offset>(
        begin: Offset.zero,
        end: const Offset(-0.08, 0),
      ).animate(secondaryCurved);

      final outgoingFade = Tween<double>(
        begin: 1.0,
        end: 0.0,
      ).animate(secondaryCurved);

      // Build the outgoing layer behind
      final outgoing = secondaryAnimation.status != AnimationStatus.dismissed
          ? FractionalTranslation(
              translation: outgoingSlide.value,
              child: Opacity(
                opacity: outgoingFade.value,
                child: ImageFiltered(
                  imageFilter: ImageFilter.blur(
                    sigmaX: secondaryAnimation.value * 3,
                    sigmaY: secondaryAnimation.value * 3,
                  ),
                  child: const SizedBox.shrink(), // placeholder for secondary
                ),
              ),
            )
          : const SizedBox.shrink();

      // Incoming (main) page: slide from right + fade in + scale up + un-blur
      final slideIn = Tween<Offset>(
        begin: const Offset(0.08, 0),
        end: Offset.zero,
      ).animate(curved);

      final scaleIn = Tween<double>(
        begin: AnimConst.scaleLarge,
        end: 1.0,
      ).animate(curved);

      final fadeIn = Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(curved);

      return Stack(
        children: [
          // Outgoing page (behind)
          if (secondaryAnimation.value > 0) outgoing,
          // Incoming page (main)
          ImageFiltered(
            imageFilter: ImageFilter.blur(
              sigmaX: blurAnimation.value,
              sigmaY: blurAnimation.value,
            ),
            child: SlideTransition(
              position: slideIn,
              child: FadeTransition(
                opacity: fadeIn,
                child: ScaleTransition(
                  scale: scaleIn,
                  alignment: Alignment.center,
                  child: child,
                ),
              ),
            ),
          ),
        ],
      );
    },
  );
}

// ─── App Shell with Enhanced Transitions ─────────────────────────────

class AppShell extends StatelessWidget {
  final Widget child;
  final String currentLocation;

  const AppShell({
    required this.child,
    required this.currentLocation,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final hideShellButtons = currentLocation == '/settings';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          if (!hideShellButtons)
            IconButton(
              tooltip: 'Paramètres',
              icon: const Icon(Icons.settings, color: Colors.white70),
              onPressed: () => GoRouter.of(context).go('/settings'),
            ),
        ],
      ),
      body: _CinematicBodySwitcher(child: child),
      floatingActionButton: null,
      bottomNavigationBar: hideShellButtons
          ? null
          : _PremiumBottomNav(currentLocation: currentLocation),
      extendBody: true,
    );
  }
}

/// Enhanced AnimatedSwitcher with blur + scale + slide for shell body.
class _CinematicBodySwitcher extends StatelessWidget {
  final Widget child;

  const _CinematicBodySwitcher({required this.child});

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: AnimConst.slow,
      switchInCurve: AnimConst.entrance,
      switchOutCurve: AnimConst.exit,
      layoutBuilder: (currentChild, previousChildren) {
        return Stack(
          alignment: Alignment.center,
          children: <Widget>[
            ...previousChildren,
            if (currentChild != null) currentChild,
          ],
        );
      },
      transitionBuilder: (widget, animation) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: AnimConst.entrance,
        );

        // Blur transition
        final blurTween = Tween<double>(
          begin: AnimConst.blurSubtle,
          end: AnimConst.blurNone,
        ).animate(curved);

        // Slide transition
        final slideTween = Tween<Offset>(
          begin: const Offset(0.04, 0),
          end: Offset.zero,
        ).animate(curved);

        // Scale transition
        final scaleTween = Tween<double>(
          begin: AnimConst.scaleLarge,
          end: 1.0,
        ).animate(curved);

        // Fade transition
        final fadeTween = Tween<double>(
          begin: 0.0,
          end: 1.0,
        ).animate(curved);

        return AnimatedBuilder(
          animation: animation,
          builder: (context, _) {
            return ImageFiltered(
              imageFilter: ImageFilter.blur(
                sigmaX: blurTween.value,
                sigmaY: blurTween.value,
              ),
              child: SlideTransition(
                position: slideTween,
                child: FadeTransition(
                  opacity: fadeTween,
                  child: ScaleTransition(
                    scale: scaleTween,
                    child: widget,
                  ),
                ),
              ),
            );
          },
        );
      },
      child: child,
    );
  }
}

// ─── Premium Bottom Navigation ───────────────────────────────────────

class _PremiumBottomNav extends StatefulWidget {
  final String currentLocation;

  const _PremiumBottomNav({required this.currentLocation});

  @override
  State<_PremiumBottomNav> createState() => _PremiumBottomNavState();
}

class _PremiumBottomNavState extends State<_PremiumBottomNav>
    with SingleTickerProviderStateMixin {
  bool _showMenu = false;
  late AnimationController _menuController;
  late Animation<double> _menuAnimation;

  @override
  void initState() {
    super.initState();
    _menuController = AnimationController(
      vsync: this,
      duration: AnimConst.normal,
    );
    _menuAnimation = CurvedAnimation(
      parent: _menuController,
      curve: AnimConst.entrance,
    );
  }

  @override
  void dispose() {
    _menuController.dispose();
    super.dispose();
  }

  void _toggleMenu() {
    setState(() {
      _showMenu = !_showMenu;
      if (_showMenu) {
        _menuController.forward();
      } else {
        _menuController.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = <String>['/dashboard', '/subjects', '/create']
        .indexOf(widget.currentLocation);
    final items = [
      {'icon': Icons.bar_chart, 'label': 'Tableau'},
      {'icon': Icons.book, 'label': 'Sujets'},
      {'icon': Icons.add_circle, 'label': 'Créer'},
    ];

    final menuItems = [
      {'icon': Icons.favorite, 'label': 'Favoris', 'route': '/favorites'},
      {'icon': Icons.history, 'label': 'Historique', 'route': '/history'},
      {'icon': Icons.folder, 'label': 'Collections', 'route': '/collections'},
      {'icon': Icons.download, 'label': 'Export', 'route': '/export'},
      {
        'icon': Icons.notifications,
        'label': 'Notifications',
        'route': '/notifications'
      },
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Expandable menu with stagger animation
        if (_showMenu)
          SizeTransition(
            sizeFactor: _menuAnimation,
            axisAlignment: -1.0,
            child: FadeTransition(
              opacity: _menuAnimation,
              child: AnimatedContainer(
                duration: AnimConst.normal,
                curve: AnimConst.entrance,
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.55),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.white.withOpacity(0.08)),
                ),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 5,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    childAspectRatio: 0.8,
                  ),
                  itemCount: menuItems.length,
                  itemBuilder: (context, index) {
                    final item = menuItems[index];
                    return _AnimatedMenuItem(
                      index: index,
                      icon: item['icon'] as IconData,
                      label: item['label'] as String,
                      animation: _menuAnimation,
                      onTap: () {
                        context.go(item['route'] as String);
                        _toggleMenu();
                      },
                    );
                  },
                ),
              ),
            ),
          ),
        // Main bottom nav bar
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: AnimatedContainer(
            duration: AnimConst.slow,
            curve: AnimConst.entrance,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.55),
              borderRadius: BorderRadius.circular(32),
              border: Border.all(color: Colors.white.withOpacity(0.08)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                )
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: BottomNavigationBar(
                    currentIndex: currentIndex < 0 ? 0 : currentIndex,
                    onTap: (index) {
                      final routes = ['/dashboard', '/subjects', '/create'];
                      context.go(routes[index]);
                    },
                    backgroundColor: Colors.transparent,
                    selectedItemColor: AppColors.iceCyan,
                    unselectedItemColor: Colors.white70,
                    showUnselectedLabels: true,
                    elevation: 0,
                    type: BottomNavigationBarType.fixed,
                    items: items.map((item) {
                      final isSelected = items.indexOf(item) == currentIndex;
                      return BottomNavigationBarItem(
                        icon: _SpringNavIcon(
                          icon: item['icon'] as IconData,
                          isSelected: isSelected,
                        ),
                        label: item['label'] as String,
                      );
                    }).toList(),
                  ),
                ),
                Container(
                  width: 1,
                  height: 60,
                  color: Colors.white.withOpacity(0.1),
                ),
                SizedBox(
                  width: 60,
                  child: _MenuToggle(
                    isExpanded: _showMenu,
                    onTap: _toggleMenu,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Bottom nav icon with spring animation on selection change.
class _SpringNavIcon extends StatelessWidget {
  final IconData icon;
  final bool isSelected;

  const _SpringNavIcon({
    required this.icon,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 350),
      curve: AnimConst.spring,
      builder: (context, value, child) {
        final t = value.clamp(0.0, 1.0);

        return Transform.scale(
          scale: isSelected ? 1.0 : 0.85 + (t * 0.15),
          child: Transform.rotate(
            angle: isSelected ? 0.0 : (1.0 - t) * 0.1,
            child: Opacity(
              opacity: t,
              child: child,
            ),
          ),
        );
      },
      child: Icon(icon),
    );
  }
}

/// Menu toggle button with rotation animation.
class _MenuToggle extends StatelessWidget {
  final bool isExpanded;
  final VoidCallback onTap;

  const _MenuToggle({
    required this.isExpanded,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AnimConst.normal,
        curve: AnimConst.spring,
        child: IconButton(
          onPressed: onTap,
          icon: AnimatedSwitcher(
            duration: AnimConst.normal,
            transitionBuilder: (child, animation) {
              return RotationTransition(
                turns: Tween<double>(begin: 0.75, end: 0).animate(
                  CurvedAnimation(parent: animation, curve: AnimConst.entrance),
                ),
                child: FadeTransition(
                  opacity: animation,
                  child: ScaleTransition(
                    scale: Tween<double>(begin: 0.5, end: 1.0).animate(
                      CurvedAnimation(
                          parent: animation, curve: AnimConst.bounce),
                    ),
                    child: child,
                  ),
                ),
              );
            },
            child: Icon(
              isExpanded ? Icons.close : Icons.more_horiz,
              color: isExpanded ? AppColors.iceCyan : Colors.white70,
              key: ValueKey<bool>(isExpanded),
            ),
          ),
          tooltip: 'Plus d\'options',
        ),
      ),
    );
  }
}

/// Animated menu grid item with stagger entrance.
class _AnimatedMenuItem extends StatelessWidget {
  final int index;
  final IconData icon;
  final String label;
  final Animation<double> animation;
  final VoidCallback onTap;

  const _AnimatedMenuItem({
    required this.index,
    required this.icon,
    required this.label,
    required this.animation,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final staggered = CurvedAnimation(
      parent: animation,
      curve: Interval(
        index * 0.12,
        (index * 0.12) + 0.5,
        curve: AnimConst.bounce,
      ),
    );

    return ScaleTransition(
      scale: Tween<double>(begin: 0.0, end: 1.0).animate(staggered),
      child: FadeTransition(
        opacity: staggered,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: onTap,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: AppColors.iceCyan, size: 22),
                const SizedBox(height: 4),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 9,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
