import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math' as math;
import '../models/music_model.dart';

class SongScreen extends StatefulWidget {
  final Song song;
  final Album album;

  const SongScreen({super.key, required this.song, required this.album});

  @override
  State<SongScreen> createState() => _SongScreenState();
}

class _SongScreenState extends State<SongScreen> with TickerProviderStateMixin {
  late AnimationController _waveController;

  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _waveController.dispose();
    super.dispose();
  }

  Color _parseColor(String hex) {
    hex = hex.replaceFirst('#', '');
    return Color(int.parse('FF$hex', radix: 16));
  }

  @override
  Widget build(BuildContext context) {
    final color1 = _parseColor(widget.album.gradientColors[0]);
    final color2 = _parseColor(widget.album.gradientColors[1]);

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: Stack(
        children: [
          Positioned(
            top: -60,
            left: -60,
            right: -60,
            child: Container(
              height: 300,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [color1.withOpacity(0.2), Colors.transparent],
                ),
              ),
            ),
          ),
          CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                backgroundColor: Colors.transparent,
                elevation: 0,
                leading: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    margin: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black38,
                    ),
                    child: const Icon(Icons.arrow_back_ios_new_rounded,
                        color: Colors.white, size: 18),
                  ),
                ),
                actions: [
                  Container(
                    margin: const EdgeInsets.only(right: 16, top: 8, bottom: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.black38,
                    ),
                    child: Center(
                      child: Text(
                        'Suno AI',
                        style: GoogleFonts.inter(
                          color: color1,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 60),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Album mini info
                      Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              gradient:
                                  LinearGradient(colors: [color1, color2]),
                            ),
                            child: Center(
                              child: Text(widget.album.coverEmoji,
                                  style: const TextStyle(fontSize: 20)),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.album.title,
                                style: GoogleFonts.inter(
                                  color: Colors.white70,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                widget.album.year,
                                style: GoogleFonts.inter(
                                  color: Colors.white30,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),
                      Text(
                        widget.song.title,
                        style: GoogleFonts.rajdhani(
                          color: Colors.white,
                          fontSize: 36,
                          fontWeight: FontWeight.w900,
                          height: 1.1,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Flexible(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: color1.withOpacity(0.15),
                                border:
                                    Border.all(color: color1.withOpacity(0.3)),
                              ),
                              child: Text(
                                widget.song.genre,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.inter(
                                  color: color1,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Icon(Icons.access_time_rounded,
                              color: Colors.white38, size: 14),
                          const SizedBox(width: 4),
                          Text(
                            widget.song.duration,
                            style: GoogleFonts.inter(
                                color: Colors.white38, fontSize: 13),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      // Player widget
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              color1.withOpacity(0.12),
                              color2.withOpacity(0.06),
                            ],
                          ),
                          border: Border.all(color: color1.withOpacity(0.2)),
                        ),
                        child: Column(
                          children: [
                            // Waveform
                            AnimatedBuilder(
                              animation: _waveController,
                              builder: (_, __) {
                                return Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: List.generate(20, (i) {
                                    final h = 10.0 +
                                        30 *
                                            (0.5 +
                                                0.5 *
                                                    math.sin(
                                                        _waveController.value *
                                                                2 *
                                                                math.pi +
                                                            i * 0.4));
                                    return Container(
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 2),
                                      width: 3,
                                      height: h,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(2),
                                        color: color1.withOpacity(
                                            0.6 + 0.4 * (i % 3) / 3),
                                      ),
                                    );
                                  }),
                                );
                              },
                            ),
                            const SizedBox(height: 16),
                            Container(
                              height: 4,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(2),
                                color: Colors.white10,
                              ),
                              child: FractionallySizedBox(
                                alignment: Alignment.centerLeft,
                                widthFactor: 0.35,
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(2),
                                    gradient: LinearGradient(
                                        colors: [color1, color2]),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('1:18',
                                    style: GoogleFonts.inter(
                                        color: Colors.white38, fontSize: 11)),
                                Text(widget.song.duration,
                                    style: GoogleFonts.inter(
                                        color: Colors.white38, fontSize: 11)),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.skip_previous_rounded,
                                    color: Colors.white54, size: 32),
                                const SizedBox(width: 20),
                                Container(
                                  width: 58,
                                  height: 58,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: LinearGradient(
                                        colors: [color1, color2]),
                                    boxShadow: [
                                      BoxShadow(
                                        color: color1.withOpacity(0.5),
                                        blurRadius: 20,
                                      ),
                                    ],
                                  ),
                                  child: const Icon(Icons.pause_rounded,
                                      color: Colors.white, size: 32),
                                ),
                                const SizedBox(width: 20),
                                const Icon(Icons.skip_next_rounded,
                                    color: Colors.white54, size: 32),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      // Description
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: Colors.white.withOpacity(0.04),
                          border: Border.all(color: Colors.white),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.music_note_rounded,
                                color: color1, size: 18),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                widget.song.description,
                                style: GoogleFonts.inter(
                                  color: Colors.white54,
                                  fontSize: 13,
                                  height: 1.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 28),
                      // Lyrics header
                      Row(
                        children: [
                          Container(
                            width: 4,
                            height: 20,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(2),
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [color1, color2],
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'PAROLES',
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 2,
                            ),
                          ),
                          const Spacer(),
                          Icon(Icons.lyrics_rounded, color: color1, size: 20),
                        ],
                      ),
                      const SizedBox(height: 16),
                      // Lyrics
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              color1.withOpacity(0.08),
                              Colors.transparent
                            ],
                          ),
                          border: Border.all(color: color1.withOpacity(0.15)),
                        ),
                        child: _buildLyrics(widget.song.lyrics, color1),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLyrics(String lyrics, Color accentColor) {
    final lines = lyrics.split('\n');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: lines.map((line) {
        final isSection = line.startsWith('[') && line.endsWith(']');
        if (line.isEmpty) return const SizedBox(height: 12);
        if (isSection) {
          return Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 6),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                color: accentColor.withOpacity(0.15),
              ),
              child: Text(
                line,
                style: GoogleFonts.inter(
                  color: accentColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          );
        }
        return Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Text(
            line,
            style: GoogleFonts.inter(
              color: Colors.white70,
              fontSize: 15,
              height: 1.6,
            ),
          ),
        );
      }).toList(),
    );
  }
}
