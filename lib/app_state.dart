import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';

import 'models/song.dart';
import 'services/audio_service.dart';

class AppState extends ChangeNotifier {
  AppState() {
    audio.playerStateStream.listen((_) => notifyListeners());
    audio.positionStream.listen((_) => notifyListeners());
    audio.durationStream.listen((_) => notifyListeners());
  }

  final MusicAudioService audio = MusicAudioService();

  final List<Song> songs = [
    Song(
      id: '1',
      title: 'Midnight Glass',
      artist: 'Luna Echo',
      album: 'Afterglow',
      artwork: 'assets/images/album_1.png',
      source: 'assets/audio/demo_song.wav',
    ),
    Song(
      id: '2',
      title: 'Neon Dreams',
      artist: 'Nova Lane',
      album: 'Afterglow',
      artwork: 'assets/images/album_2.png',
      source: 'assets/audio/demo_song.wav',
    ),
    Song(
      id: '3',
      title: 'Slow Motion',
      artist: 'Velvet Sky',
      album: 'City Lights',
      artwork: 'assets/images/album_3.png',
      source: 'assets/audio/demo_song.wav',
    ),
    Song(
      id: '4',
      title: 'Blue Hour',
      artist: 'Mira Bloom',
      album: 'City Lights',
      artwork: 'assets/images/album_4.png',
      source: 'assets/audio/demo_song.wav',
    ),
  ];

  final List<Song> favorites = [];
  final List<Song> playlist = [];

  Song? currentSong;
  bool shuffle = false;
  LoopMode loopMode = LoopMode.off;
  String query = '';

  bool get isPlaying => audio.player.playing;

  Duration get position => audio.player.position;

  Duration get duration => audio.player.duration ?? Duration.zero;

  List<Song> get filteredSongs {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return List<Song>.from(songs);
    return songs.where((song) {
      return song.title.toLowerCase().contains(q) ||
          song.artist.toLowerCase().contains(q) ||
          song.album.toLowerCase().contains(q);
    }).toList();
  }

  Future<void> play(Song song) async {
    currentSong = song;
    notifyListeners();
    await audio.playSong(song);
    notifyListeners();
  }

  Future<void> togglePlayPause() async {
    if (currentSong == null) {
      await play(songs.first);
      return;
    }
    await audio.toggle();
    notifyListeners();
  }

  Future<void> next() async {
    if (currentSong == null) return;
    final index = songs.indexWhere((song) => song.id == currentSong!.id);
    if (index < 0) return;
    final nextIndex = shuffle ? (index + 2) % songs.length : (index + 1) % songs.length;
    await play(songs[nextIndex]);
  }

  Future<void> previous() async {
    if (currentSong == null) return;
    final index = songs.indexWhere((song) => song.id == currentSong!.id);
    if (index < 0) return;
    final previousIndex = (index - 1 + songs.length) % songs.length;
    await play(songs[previousIndex]);
  }

  Future<void> seek(double value) async {
    await audio.seek(Duration(milliseconds: value.round()));
  }

  void toggleFavorite(Song song) {
    final exists = favorites.any((item) => item.id == song.id);
    if (exists) {
      favorites.removeWhere((item) => item.id == song.id);
    } else {
      favorites.add(song);
    }
    notifyListeners();
  }

  bool isFavorite(Song song) => favorites.any((item) => item.id == song.id);

  void toggleShuffle() {
    shuffle = !shuffle;
    notifyListeners();
  }

  Future<void> cycleRepeat() async {
    switch (loopMode) {
      case LoopMode.off:
        loopMode = LoopMode.all;
        break;
      case LoopMode.all:
        loopMode = LoopMode.one;
        break;
      case LoopMode.one:
        loopMode = LoopMode.off;
        break;
    }
    await audio.setLoopMode(loopMode);
    notifyListeners();
  }

  Future<void> importFiles() async {
    final imported = await audio.pickAudioFiles();
    if (imported.isEmpty) return;
    songs.addAll(imported);
    notifyListeners();
  }

  void addToPlaylist(Song song) {
    if (!playlist.any((item) => item.id == song.id)) {
      playlist.add(song);
      notifyListeners();
    }
  }

  void setQuery(String value) {
    query = value;
    notifyListeners();
  }

  @override
  void dispose() {
    audio.dispose();
    super.dispose();
  }
}
