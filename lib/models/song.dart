class Song {
  const Song({
    required this.id,
    required this.title,
    required this.artist,
    required this.album,
    required this.artwork,
    required this.source,
    this.isAsset = true,
  });

  final String id;
  final String title;
  final String artist;
  final String album;
  final String artwork;
  final String source;
  final bool isAsset;
}
