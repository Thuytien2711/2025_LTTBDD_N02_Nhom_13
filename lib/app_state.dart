// lib/app_state.dart
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'models/song.dart';
import 'models/playlist.dart';

class AppState extends ChangeNotifier {
  // --------------------------------------------------
  // 1️⃣ Ngôn ngữ
  // --------------------------------------------------
  Locale _locale = const Locale('en');
  Locale get locale => _locale;

  void setLocale(Locale newLocale) {
    if (_locale != newLocale) {
      _locale = newLocale;
      notifyListeners();
    }
  }

  // --------------------------------------------------
  // 2️⃣ Trạng thái đăng nhập + thông tin người dùng
  // --------------------------------------------------
  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;

  String? username;
  String? avatarUrl;

  final List<Map<String, dynamic>> _users = [
    {'username': 'test', 'password': '123456', 'avatarUrl': null},
    {'username': 'demo', 'password': '123456', 'avatarUrl': null},
  ];

  void loginUser({required String username, required String password}) {
    final user = _users.firstWhere(
      (u) => u['username'] == username && u['password'] == password,
      orElse: () => {},
    );
    if (user.isNotEmpty) {
      _isLoggedIn = true;
      this.username = user['username'];
      this.avatarUrl = user['avatarUrl'];
      notifyListeners();
    } else {
      throw Exception('Sai username hoặc password');
    }
  }

  void registerUser({
    required String username,
    required String password,
    String? avatarUrl,
  }) {
    if (_users.any((u) => u['username'] == username)) {
      throw Exception('Username đã tồn tại');
    }
    _users.add({
      'username': username,
      'password': password,
      'avatarUrl': avatarUrl,
    });
    loginUser(username: username, password: password);
  }

  void logout() {
    _isLoggedIn = false;
    username = null;
    avatarUrl = null;
    stopPlayer();
    notifyListeners();
  }

  // --------------------------------------------------
  // 3️⃣ Audio Player
  // --------------------------------------------------
  final AudioPlayer _player = AudioPlayer();
  AudioPlayer get player => _player;

  final List<Song> _songs = [
    Song(
      title: 'Shape of You',
      artist: 'Ed Sheeran',
      url: 'https://samplelib.com/lib/preview/mp3/sample-3s.mp3',
      duration: const Duration(seconds: 3),
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/en/4/45/Divide_cover.png',
    ),
    Song(
      title: 'Believer',
      artist: 'Imagine Dragons',
      url: 'https://samplelib.com/lib/preview/mp3/sample-6s.mp3',
      duration: const Duration(seconds: 6),
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/en/0/0b/Imagine_Dragons_Believer.jpg',
    ),
    Song(
      title: 'Levitating',
      artist: 'Dua Lipa',
      url: 'https://samplelib.com/lib/preview/mp3/sample-9s.mp3',
      duration: const Duration(seconds: 9),
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/en/3/35/Dua_Lipa_-_Levitating.png',
    ),
  ];
  List<Song> get songs => List.unmodifiable(_songs);

  final List<Playlist> _playlists = samplePlaylists;
  List<Playlist> get playlists => List.unmodifiable(_playlists);

  // --------------------------------------------------
  // 4️⃣ Current playing
  // --------------------------------------------------
  Song? _currentSong;
  Song? get currentSong => _currentSong;

  List<Song> _currentQueue = [];
  List<Song> get currentQueue => List.unmodifiable(_currentQueue);

  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  bool _isPlaying = false;
  bool get isPlaying => _isPlaying;

  Duration _currentPosition = Duration.zero;
  Duration get currentPosition => _currentPosition;

  Duration get duration =>
      _player.duration ?? _currentSong?.duration ?? Duration.zero;

  // --------------------------------------------------
  // 5️⃣ Init Player listeners
  // --------------------------------------------------
  AppState() {
    _player.positionStream.listen((pos) {
      _currentPosition = pos;
      notifyListeners();
    });

    _player.playerStateStream.listen((state) {
      _isPlaying = state.playing;
      notifyListeners();
    });

    _player.currentIndexStream.listen((i) {
      if (i != null && i >= 0 && i < _currentQueue.length) {
        _currentIndex = i;
        _currentSong = _currentQueue[i];
        notifyListeners();
      }
    });
  }

  // --------------------------------------------------
  // 6️⃣ Playback controls
  // --------------------------------------------------
  Future<void> playSong(Song song) async {
    try {
      _currentQueue = [song];
      _currentSong = song;
      _currentIndex = 0;
      await _player.setUrl(song.url);
      await _player.play();
      _isPlaying = true;
      _currentPosition = Duration.zero;
      notifyListeners();
    } catch (e) {
      debugPrint('Error playSong: $e');
    }
  }

  Future<void> playAll(List<Song> songs, {bool shuffle = false}) async {
    if (songs.isEmpty) return;
    try {
      _currentQueue = List.from(songs);
      if (shuffle) _currentQueue.shuffle(Random());

      final sources = _currentQueue
          .map((s) => AudioSource.uri(Uri.parse(s.url)))
          .toList();
      final concat = ConcatenatingAudioSource(children: sources);

      await _player.setAudioSource(concat);
      await _player.play();

      _currentSong = _currentQueue.first;
      _currentIndex = 0;
      _isPlaying = true;
      _currentPosition = Duration.zero;
      notifyListeners();
    } catch (e) {
      debugPrint('Error playAll: $e');
    }
  }

  Future<void> pauseSong() async {
    await _player.pause();
    _isPlaying = false;
    notifyListeners();
  }

  Future<void> resumeSong() async {
    await _player.play();
    _isPlaying = true;
    notifyListeners();
  }

  Future<void> seekTo(Duration position) async {
    await _player.seek(position);
    _currentPosition = position;
    notifyListeners();
  }

  Future<void> playNextSong() async {
    try {
      await _player.seekToNext();
    } catch (e) {
      debugPrint('Error playNextSong: $e');
    }
  }

  Future<void> playPreviousSong() async {
    try {
      await _player.seekToPrevious();
    } catch (e) {
      debugPrint('Error playPreviousSong: $e');
    }
  }

  Future<void> stopPlayer() async {
    try {
      await _player.stop();
      _isPlaying = false;
      _currentSong = null;
      _currentQueue.clear();
      _currentIndex = 0;
      _currentPosition = Duration.zero;
      notifyListeners();
    } catch (e) {
      debugPrint('Error stopPlayer: $e');
    }
  }

  Future<void> togglePlayPause() async {
    _isPlaying ? await pauseSong() : await resumeSong();
  }

  Future<void> playNext() async => playNextSong();
  Future<void> playPrevious() async => playPreviousSong();

  // --------------------------------------------------
  // 7️⃣ Playlist & Favorites management
  // --------------------------------------------------
  final Set<Song> _favoriteSongs = {};

  bool isFavorite(Song song) => _favoriteSongs.contains(song);

  void toggleFavorite(Song song) {
    if (_favoriteSongs.contains(song)) {
      _favoriteSongs.remove(song);
    } else {
      _favoriteSongs.add(song);
    }
    notifyListeners();
  }

  // Getter public để LibraryPage truy cập
  List<Song> get favoriteSongs => _favoriteSongs.toList();

  void addSongToPlaylist(Song song, Playlist playlist) {
    if (!playlist.songs.contains(song)) {
      playlist.songs.add(song);
      notifyListeners();
    }
  }

  void removeSongFromPlaylist(Song song, Playlist playlist) {
    playlist.songs.remove(song);
    notifyListeners();
  }

  // --------------------------------------------------
  // 8️⃣ Dispose
  // --------------------------------------------------
  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }
}
