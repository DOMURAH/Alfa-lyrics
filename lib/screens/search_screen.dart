import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/music_data.dart';
import '../models/music_model.dart';
import 'song_screen.dart';
import 'album_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Song> _songResults = [];
  List<Album> _albumResults = [];
  bool _hasSearched = false;

  void _search(String query) {
    if (query.trim().isEmpty) {
      setState(() {
        _songResults = [];
        _albumResults = [];
        _hasSearched = false;
      });
      return;
    }

    final q = query.toLowerCase();

    final songs = MusicData.getAllSongs().where((s) {
      return s.title.toLowerCase().contains(q) ||
          s.genre.toLowerCase().contains(q) ||
          s.lyrics.toLowerCase().contains(q) ||
          s.description.toLowerCase().contains(q);
    }).toList();

    final albums = MusicData.albums.where((a) {
      return a.title.toLowerCase().contains(q) ||
          a.genre.toLowerCase().contains(q) ||
          a.description.toLowerCase().contains(q) ||
          a.year.contains(q);
    }).toList();

    setState(() {
      _songResults = songs;
      _albumResults = albums;
      _hasSearched = true;
    });
  }

  Color _parseColor(String hex) {
    hex = hex.replaceFirst('#', '');
    return Color(int.parse('FF$hex', radix: 16));
  }

  @override
  Widget build(BuildContext context) {
    final totalResults = _songResults.length + _albumResults.length;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.07),
                            border: Border.all(color: Colors.white12),
                          ),
                          child: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      ShaderMask(
                        shaderCallback: (bounds) => const LinearGradient(
                          colors: [Color(0xFFFF6B00), Color(0xFFFFA500)],
                        ).createShader(bounds),
                        child: Text(
                          'Recherche',
                          style: GoogleFonts.rajdhani(
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Search field
                  Container(
                    height: 52,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: Colors.white.withOpacity(0.07),
                      border: Border.all(
                        color: _searchController.text.isNotEmpty
                            ? const Color(0xFFFF6B00).withOpacity(0.5)
                            : Colors.white12,
                      ),
                    ),
                    child: TextField(
                      controller: _searchController,
                      autofocus: true,
                      onChanged: _search,
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 15,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Titre, genre, paroles...',
                        hintStyle: GoogleFonts.inter(
                          color: Colors.white30,
                          fontSize: 15,
                        ),
                        prefixIcon: const Icon(
                          Icons.search_rounded,
                          color: Color(0xFFFF6B00),
                          size: 22,
                        ),
                        suffixIcon: _searchController.text.isNotEmpty
                            ? GestureDetector(
                                onTap: () {
                                  _searchController.clear();
                                  _search('');
                                },
                                child: const Icon(
                                  Icons.clear_rounded,
                                  color: Colors.white38,
                                  size: 20,
                                ),
                              )
                            : null,
                        border: InputBorder.none,
                        contentPadding:
                            const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                  if (_hasSearched) ...[
                    const SizedBox(height: 12),
                    Text(
                      totalResults == 0
                          ? 'Aucun résultat trouvé'
                          : '$totalResults résultat${totalResults > 1 ? 's' : ''} trouvé${totalResults > 1 ? 's' : ''}',
                      style: GoogleFonts.inter(
                        color: totalResults == 0
                            ? Colors.redAccent.withOpacity(0.8)
                            : const Color(0xFFFF6B00),
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                ],
              ),
            ),
            // Results
            Expanded(
              child: !_hasSearched
                  ? _buildSearchHints()
                  : totalResults == 0
                      ? _buildEmptyState()
                      : ListView(
                          padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
                          children: [
                            if (_albumResults.isNotEmpty) ...[
                              _buildSectionHeader(
                                  'Albums', _albumResults.length),
                              const SizedBox(height: 10),
                              ..._albumResults.map((album) => _AlbumResult(
                                    album: album,
                                    parseColor: _parseColor,
                                  )),
                              const SizedBox(height: 20),
                            ],
                            if (_songResults.isNotEmpty) ...[
                              _buildSectionHeader(
                                  'Chansons', _songResults.length),
                              const SizedBox(height: 10),
                              ..._songResults.map((song) {
                                final album =
                                    MusicData.findAlbumBySong(song.id)!;
                                return _SongResult(
                                  song: song,
                                  album: album,
                                  query: _searchController.text,
                                  parseColor: _parseColor,
                                );
                              }),
                            ],
                          ],
                        ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, int count) {
    return Row(
      children: [
        Container(
          width: 3,
          height: 16,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(2),
            color: const Color(0xFFFF6B00),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          title.toUpperCase(),
          style: GoogleFonts.inter(
            color: Colors.white70,
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: const Color(0xFFFF6B00).withOpacity(0.2),
          ),
          child: Text(
            '$count',
            style: GoogleFonts.inter(
              color: const Color(0xFFFF6B00),
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchHints() {
    final genres = [
      'Soul',
      'Rock',
      'Jazz',
      'Afrobeats',
      'Rap',
      'Gospel',
      'Ambient'
    ];
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Suggestions',
            style: GoogleFonts.inter(
              color: Colors.white38,
              fontSize: 13,
              fontWeight: FontWeight.w600,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: genres.map((genre) {
              return GestureDetector(
                onTap: () {
                  _searchController.text = genre;
                  _search(genre);
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white.withOpacity(0.07),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: Text(
                    genre,
                    style: GoogleFonts.inter(
                      color: Colors.white60,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.search_off_rounded,
            color: Colors.white24,
            size: 64,
          ),
          const SizedBox(height: 16),
          Text(
            'Aucun résultat',
            style: GoogleFonts.rajdhani(
              color: Colors.white38,
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Essayez un autre mot-clé',
            style: GoogleFonts.inter(
              color: Colors.white24,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

class _AlbumResult extends StatelessWidget {
  final Album album;
  final Color Function(String) parseColor;

  const _AlbumResult({required this.album, required this.parseColor});

  @override
  Widget build(BuildContext context) {
    final color = parseColor(album.gradientColors[0]);
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => AlbumScreen(album: album)),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: color.withOpacity(0.08),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  colors: [
                    parseColor(album.gradientColors[0]),
                    parseColor(album.gradientColors[1]),
                  ],
                ),
              ),
              child: Center(
                child: Text(album.coverEmoji,
                    style: const TextStyle(fontSize: 24)),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    album.title,
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    '${album.genre} · ${album.songs.length} titres',
                    style: GoogleFonts.inter(
                      color: Colors.white38,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.album_rounded, color: color.withOpacity(0.5), size: 16),
            const SizedBox(width: 4),
            Text(
              'Album',
              style: GoogleFonts.inter(
                color: color,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SongResult extends StatelessWidget {
  final Song song;
  final Album album;
  final String query;
  final Color Function(String) parseColor;

  const _SongResult({
    required this.song,
    required this.album,
    required this.query,
    required this.parseColor,
  });

  String? _getLyricsSnippet() {
    final q = query.toLowerCase();
    final lines = song.lyrics.split('\n');
    for (final line in lines) {
      if (line.toLowerCase().contains(q) && !line.startsWith('[')) {
        return line.trim();
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final color = parseColor(album.gradientColors[0]);
    final snippet = _getLyricsSnippet();

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => SongScreen(song: song, album: album),
        ),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: Colors.white.withOpacity(0.05),
          border: Border.all(color: Colors.white),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: LinearGradient(
                  colors: [color.withOpacity(0.3), color.withOpacity(0.1)],
                ),
              ),
              child: Center(
                child: Icon(Icons.music_note_rounded, color: color, size: 20),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    song.title,
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    '${album.title} · ${song.duration}',
                    style: GoogleFonts.inter(
                      color: Colors.white38,
                      fontSize: 12,
                    ),
                  ),
                  if (snippet != null) ...[
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        color: color.withOpacity(0.1),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.lyrics_rounded, color: color, size: 12),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              '"$snippet"',
                              style: GoogleFonts.inter(
                                color: color.withOpacity(0.9),
                                fontSize: 11,
                                fontStyle: FontStyle.italic,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: Colors.white24,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
