import 'dart:math';
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:flutter_premium_app/core/constants/app_colors.dart';
import 'package:flutter_premium_app/core/utils/animation_constants.dart';
import 'package:flutter_premium_app/presentation/widgets/premium_glass_card.dart';
import 'package:flutter_premium_app/presentation/providers/subjects_provider.dart';
import 'package:flutter_premium_app/presentation/providers/activity_provider.dart';
import 'package:flutter_premium_app/presentation/providers/dashboard_provider.dart';
import 'package:flutter_premium_app/domain/models/chapter.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(dashboardProvider);
    final activities = ref.watch(activityProvider);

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
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                // ─── Header ─────────────────────────
                FadeInDown(
                  child: Row(
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Dashboard',
                                style: TextStyle(
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white)),
                            SizedBox(height: 4),
                            Text(
                              'Votre espace de pilotage intelligent',
                              style: TextStyle(
                                  color: Colors.white60, fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                      _RefreshButton(onTap: () {
                        ref.read(dashboardProvider.notifier).load();
                        ref.read(subjectsProvider.notifier).refresh();
                      }),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // ─── KPI Cards ──────────────────────
                _KPIRow(stats: stats),
                const SizedBox(height: 20),

                // ─── Progression Globale ────────────
                FadeInUp(
                  delay: const Duration(milliseconds: 200),
                  child: _ProgressionCard(stats: stats),
                ),
                const SizedBox(height: 20),

                // ─── Graphique d'Activité ───────────
                FadeInUp(
                  delay: const Duration(milliseconds: 300),
                  child: _ChartCard(chapters: stats.allChapters),
                ),
                const SizedBox(height: 20),

                // ─── Calendrier d'Activité ──────────
                FadeInUp(
                  delay: const Duration(milliseconds: 400),
                  child: _CalendarCard(activityMap: stats.activityMap),
                ),
                const SizedBox(height: 20),

                // ─── Derniers Sujets ────────────────
                if (stats.recentSubjects.isNotEmpty) ...[
                  FadeInUp(
                    delay: const Duration(milliseconds: 500),
                    child: _RecentSubjectsCard(subjects: stats.recentSubjects),
                  ),
                  const SizedBox(height: 20),
                ],

                // ─── Favoris ────────────────────────
                if (stats.favoriteSubjects.isNotEmpty) ...[
                  FadeInUp(
                    delay: const Duration(milliseconds: 600),
                    child: _FavoritesCard(subjects: stats.favoriteSubjects),
                  ),
                  const SizedBox(height: 20),
                ],

                // ─── Activité Récente ───────────────
                FadeInUp(
                  delay: const Duration(milliseconds: 700),
                  child: _ActivityTimelineCard(activities: activities),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Refresh Button ──────────────────────────────────────────────────────

class _RefreshButton extends StatefulWidget {
  final VoidCallback onTap;
  const _RefreshButton({required this.onTap});

  @override
  State<_RefreshButton> createState() => _RefreshButtonState();
}

class _RefreshButtonState extends State<_RefreshButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _controller.forward(from: 0);
        widget.onTap();
      },
      child: RotationTransition(
        turns: _controller,
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.08),
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(Icons.refresh, color: AppColors.iceCyan, size: 22),
        ),
      ),
    );
  }
}

// ─── KPI Row ─────────────────────────────────────────────────────────────

class _KPIRow extends StatelessWidget {
  final DashboardStats stats;
  const _KPIRow({required this.stats});

  @override
  Widget build(BuildContext context) {
    final hours = stats.totalMinutesSpent ~/ 60;
    final minutes = stats.totalMinutesSpent % 60;
    final timeStr = hours > 0
        ? '${hours}h${minutes > 0 ? '${minutes}m' : ''}'
        : '${minutes}m';

    final kpis = <Map<String, dynamic>>[
      {
        'label': 'Sujets',
        'value': '${stats.totalSubjects}',
        'icon': Icons.book,
        'color': AppColors.iceCyan
      },
      {
        'label': 'Chapitres',
        'value': '${stats.totalChapters}',
        'icon': Icons.article,
        'color': Colors.purpleAccent
      },
      {
        'label': 'Temps',
        'value': timeStr,
        'icon': Icons.timer,
        'color': Colors.orangeAccent
      },
      {
        'label': 'Objectifs',
        'value': '${stats.objectivesReached}',
        'icon': Icons.emoji_events,
        'color': Colors.greenAccent
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 5,
        crossAxisSpacing: 8,
        childAspectRatio: 1.8,
      ),
      itemCount: kpis.length,
      itemBuilder: (context, index) {
        final kpi = kpis[index];
        return _KPICard(
          label: kpi['label'] as String,
          value: kpi['value'] as String,
          icon: kpi['icon'] as IconData,
          color: kpi['color'] as Color,
        )
            .animate()
            .fadeIn(
                duration: AnimConst.normal,
                delay: AnimConst.staggerForIndex(index))
            .slideY(
                begin: 0.3,
                end: 0,
                duration: AnimConst.normal,
                delay: AnimConst.staggerForIndex(index))
            .scale(
                begin: const Offset(0.85, 0.85),
                end: const Offset(1, 1),
                duration: AnimConst.normal,
                delay: AnimConst.staggerForIndex(index));
      },
    );
  }
}

class _KPICard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _KPICard(
      {required this.label,
      required this.value,
      required this.icon,
      required this.color});

  @override
  Widget build(BuildContext context) {
    return PremiumGlassCard(
      borderRadius: BorderRadius.circular(20),
      blur: 18,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    value,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  label,
                  style: const TextStyle(color: Colors.white60, fontSize: 12),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Progression Card ────────────────────────────────────────────────────

class _ProgressionCard extends StatelessWidget {
  final DashboardStats stats;
  const _ProgressionCard({required this.stats});

  @override
  Widget build(BuildContext context) {
    final percent = (stats.globalProgress * 100).round();

    return PremiumGlassCard(
      borderRadius: BorderRadius.circular(24),
      blur: 18,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.trending_up, color: AppColors.iceCyan, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: const Text('Progression Globale',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Stack(
            children: [
              Container(
                height: 14,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              FractionallySizedBox(
                widthFactor: stats.globalProgress.clamp(0.0, 1.0),
                child: Container(
                  height: 14,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.iceCyan, Colors.purpleAccent],
                    ),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                          color: AppColors.iceCyan.withOpacity(0.4),
                          blurRadius: 8,
                          spreadRadius: 1),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  '$percent% complétés',
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 12),
              Flexible(
                child: Text(
                  '${stats.allChapters.where((c) => c.status == ChapterStatus.completed).length}/${stats.totalChapters} chapitres',
                  style: const TextStyle(color: Colors.white54, fontSize: 12),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Chart Card ──────────────────────────────────────────────────────────

class _ChartCard extends StatelessWidget {
  final List<Chapter> chapters;
  const _ChartCard({required this.chapters});

  @override
  Widget build(BuildContext context) {
    // Build spots: group chapters by day over last 7 days
    final now = DateTime.now();
    final spots = <FlSpot>[];
    final labels = <String>[];
    for (int i = 6; i >= 0; i--) {
      final day =
          DateTime(now.year, now.month, now.day).subtract(Duration(days: i));
      final count = chapters.where((c) {
        final d =
            DateTime(c.createdAt.year, c.createdAt.month, c.createdAt.day);
        return d == day;
      }).length;
      spots.add(FlSpot((6 - i).toDouble(), count.toDouble()));
      final weekdays = ['Lun', 'Mar', 'Mer', 'Jeu', 'Ven', 'Sam', 'Dim'];
      labels.add(weekdays[day.weekday - 1]);
    }

    final maxY = spots.map((s) => s.y).fold<double>(2, max) + 1;

    return PremiumGlassCard(
      borderRadius: BorderRadius.circular(24),
      blur: 18,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.show_chart, color: Colors.purpleAccent, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: const Text('Statistiques (7 derniers jours)',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w700),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 180,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 1,
                  getDrawingHorizontalLine: (value) => FlLine(
                    color: Colors.white.withOpacity(0.05),
                    strokeWidth: 1,
                  ),
                ),
                titlesData: FlTitlesData(
                  topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false)),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 1,
                      reservedSize: 28,
                      getTitlesWidget: (value, meta) => Text(
                        value.toInt().toString(),
                        style: const TextStyle(
                            color: Colors.white38, fontSize: 11),
                      ),
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 1,
                      getTitlesWidget: (value, meta) {
                        final idx = value.toInt();
                        if (idx >= 0 && idx < labels.length) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(labels[idx],
                                style: const TextStyle(
                                    color: Colors.white54, fontSize: 11)),
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(show: false),
                minX: 0,
                maxX: 6,
                minY: 0,
                maxY: maxY,
                lineBarsData: [
                  LineChartBarData(
                    spots: spots,
                    isCurved: true,
                    color: AppColors.iceCyan,
                    barWidth: 3,
                    isStrokeCapRound: true,
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, p, bar, idx) => FlDotCirclePainter(
                        radius: 4,
                        color: AppColors.iceCyan,
                        strokeWidth: 2,
                        strokeColor: Colors.white24,
                      ),
                    ),
                    belowBarData: BarAreaData(
                      show: true,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          AppColors.iceCyan.withOpacity(0.3),
                          AppColors.iceCyan.withOpacity(0.0),
                        ],
                      ),
                    ),
                  ),
                ],
                lineTouchData: LineTouchData(
                  touchTooltipData: LineTouchTooltipData(
                    getTooltipItems: (touchedSpots) {
                      return touchedSpots.map((s) {
                        return LineTooltipItem(
                          '${s.y.toInt()} chapitres',
                          const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 12),
                        );
                      }).toList();
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Calendar Card ───────────────────────────────────────────────────────

class _CalendarCard extends StatefulWidget {
  final Map<DateTime, int> activityMap;
  const _CalendarCard({required this.activityMap});

  @override
  State<_CalendarCard> createState() => _CalendarCardState();
}

class _CalendarCardState extends State<_CalendarCard> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  Widget build(BuildContext context) {
    return PremiumGlassCard(
      borderRadius: BorderRadius.circular(24),
      blur: 18,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.calendar_month, color: Colors.orangeAccent, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: const Text('Calendrier d\'activité',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TableCalendar(
            firstDay: DateTime.utc(2024, 1, 1),
            lastDay: DateTime.utc(2030, 12, 31),
            focusedDay: _focusedDay,
            locale: 'fr_FR',
            startingDayOfWeek: StartingDayOfWeek.monday,
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
            },
            onPageChanged: (focusedDay) {
              _focusedDay = focusedDay;
            },
            eventLoader: (day) {
              final key = DateTime(day.year, day.month, day.day);
              final count = widget.activityMap[key] ?? 0;
              return List.generate(count, (_) => 'event');
            },
            calendarStyle: CalendarStyle(
              outsideDaysVisible: false,
              defaultTextStyle: const TextStyle(color: Colors.white70),
              weekendTextStyle: const TextStyle(color: Colors.white54),
              todayDecoration: BoxDecoration(
                color: AppColors.iceCyan.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
              todayTextStyle: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.bold),
              selectedDecoration: const BoxDecoration(
                color: AppColors.iceCyan,
                shape: BoxShape.circle,
              ),
              selectedTextStyle: const TextStyle(
                  color: Colors.black, fontWeight: FontWeight.bold),
              markerDecoration: BoxDecoration(
                color: Colors.greenAccent.withOpacity(0.8),
                shape: BoxShape.circle,
              ),
              markersMaxCount: 3,
              markerSize: 6,
              markerMargin: const EdgeInsets.symmetric(horizontal: 1),
            ),
            headerStyle: const HeaderStyle(
              formatButtonVisible: false,
              titleCentered: true,
              titleTextStyle: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600),
              leftChevronIcon: Icon(Icons.chevron_left, color: Colors.white54),
              rightChevronIcon:
                  Icon(Icons.chevron_right, color: Colors.white54),
            ),
            daysOfWeekStyle: const DaysOfWeekStyle(
              weekdayStyle: TextStyle(color: Colors.white54, fontSize: 12),
              weekendStyle: TextStyle(color: Colors.white38, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Recent Subjects Card ────────────────────────────────────────────────

class _RecentSubjectsCard extends StatelessWidget {
  final List subjects;
  const _RecentSubjectsCard({required this.subjects});

  @override
  Widget build(BuildContext context) {
    return PremiumGlassCard(
      borderRadius: BorderRadius.circular(24),
      blur: 18,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.access_time, color: AppColors.iceCyan, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: const Text('Derniers Sujets',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...subjects.map((s) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: GestureDetector(
                  onTap: () => context.go('/subjects?subjectId=${s.id}'),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.white.withOpacity(0.06)),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Color(
                                    int.tryParse(s.dominantColor) ?? 0xFF00F2FF)
                                .withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(Icons.book,
                              color: Color(
                                  int.tryParse(s.dominantColor) ?? 0xFF00F2FF),
                              size: 20),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(s.title,
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis),
                              Text('${s.chapterCount} chapitres',
                                  style: const TextStyle(
                                      color: Colors.white54, fontSize: 12)),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right,
                            color: Colors.white30, size: 20),
                      ],
                    ),
                  ),
                ),
              )),
        ],
      ),
    );
  }
}

// ─── Favorites Card ──────────────────────────────────────────────────────

class _FavoritesCard extends StatelessWidget {
  final List subjects;
  const _FavoritesCard({required this.subjects});

  @override
  Widget build(BuildContext context) {
    return PremiumGlassCard(
      borderRadius: BorderRadius.circular(24),
      blur: 18,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.favorite, color: Colors.redAccent, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: const Text('Favoris',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 100,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: subjects.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final s = subjects[index];
                return GestureDetector(
                  onTap: () => context.go('/subjects?subjectId=${s.id}'),
                  child: Container(
                    width: 140,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(int.tryParse(s.dominantColor) ?? 0xFF00F2FF)
                              .withOpacity(0.2),
                          Colors.transparent,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white.withOpacity(0.08)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Icon(Icons.favorite,
                            color: Colors.redAccent, size: 18),
                        Text(s.title,
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w600),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Activity Timeline Card ──────────────────────────────────────────────

class _ActivityTimelineCard extends ConsumerWidget {
  final List activities;
  const _ActivityTimelineCard({required this.activities});

  String _formatTimeAgo(DateTime timestamp) {
    final diff = DateTime.now().difference(timestamp);
    if (diff.inDays > 1) return 'Il y a ${diff.inDays} j';
    if (diff.inDays == 1) return 'Hier';
    if (diff.inHours > 0) return 'Il y a ${diff.inHours} h';
    if (diff.inMinutes > 0) return 'Il y a ${diff.inMinutes} min';
    return 'À l\'instant';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PremiumGlassCard(
      borderRadius: BorderRadius.circular(24),
      blur: 18,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.history, color: Colors.greenAccent, size: 22),
              const SizedBox(width: 10),
              const Expanded(
                child: Text('Activité Récente',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700)),
              ),
              GestureDetector(
                onTap: () => context.go('/history'),
                child: const Text('Tout voir',
                    style: TextStyle(color: AppColors.iceCyan, fontSize: 13)),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (activities.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Center(
                child: Text('Aucune activité récente.',
                    style: TextStyle(color: Colors.white54)),
              ),
            )
          else
            ...activities.take(5).map((activity) {
              IconData icon = Icons.info_outline;
              Color color = AppColors.iceCyan;
              if (activity.title.toLowerCase().contains('créé')) {
                icon = Icons.add_circle_outline;
                color = Colors.greenAccent;
              } else if (activity.title.toLowerCase().contains('supprimé')) {
                icon = Icons.delete_outline;
                color = Colors.redAccent;
              } else if (activity.title.toLowerCase().contains('modifié')) {
                icon = Icons.edit;
                color = Colors.orangeAccent;
              }

              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(icon, color: color, size: 18),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(activity.description,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis),
                          Text(_formatTimeAgo(activity.timestamp),
                              style: const TextStyle(
                                  color: Colors.white38, fontSize: 11),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),
        ],
      ),
    );
  }
}
