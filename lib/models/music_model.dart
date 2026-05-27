class Song {
  final String id;
  final String title;
  final String duration;
  final String genre;
  final String lyrics;
  final String description;

  const Song({
    required this.id,
    required this.title,
    required this.duration,
    required this.genre,
    required this.lyrics,
    required this.description,
  });
}

class Album {
  final String id;
  final String title;
  final String year;
  final String genre;
  final String description;
  final String coverEmoji;
  final List<String> gradientColors;
  final List<Song> songs;

  const Album({
    required this.id,
    required this.title,
    required this.year,
    required this.genre,
    required this.description,
    required this.coverEmoji,
    required this.gradientColors,
    required this.songs,
  });
}
