// lib/pages/playlist_detail_page.dart
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';
import '../models/playlist.dart';

class PlaylistDetailPage extends StatelessWidget {
  final Playlist playlist;
  const PlaylistDetailPage({super.key, required this.playlist});

  @override
  Widget build(BuildContext context) {
    final appState = context.read<AppState>();

    return Scaffold(
      body: Stack(
        children: [
          // Background blur
          Positioned.fill(
            child: Image.network(playlist.imageUrl, fit: BoxFit.cover),
          ),
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Container(color: Colors.black.withOpacity(0.6)),
            ),
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // AppBar
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Text(
                      "Playlist",
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                    const SizedBox(width: 40),
                  ],
                ),
                const SizedBox(height: 20),

                // Hero image
                Center(
                  child: Hero(
                    tag: playlist.title,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        playlist.imageUrl,
                        width: 200,
                        height: 200,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Play All / Shuffle
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1DB954),
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 4,
                        shadowColor: Colors.black54,
                      ),
                      onPressed: () =>
                          appState.playAll(playlist.songs, shuffle: false),
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: const Text("Play All"),
                    ),
                    const SizedBox(width: 16),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white24,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 0,
                      ),
                      onPressed: () =>
                          appState.playAll(playlist.songs, shuffle: true),
                      icon: const Icon(Icons.shuffle),
                      label: const Text("Shuffle"),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Danh sách bài hát
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: playlist.songs.map((song) {
                        return SongTileInPlaylist(song: song);
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Custom SongTile dùng cho PlaylistDetailPage
class SongTileInPlaylist extends StatefulWidget {
  final dynamic song;
  const SongTileInPlaylist({super.key, required this.song});

  @override
  State<SongTileInPlaylist> createState() => _SongTileInPlaylistState();
}

class _SongTileInPlaylistState extends State<SongTileInPlaylist> {
  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final isPlaying = appState.currentSong?.title == widget.song.title;
    final isFavorite = appState.isFavorite(widget.song);

    return InkWell(
      onTap: () async {
        await appState.playSong(widget.song);
        Navigator.pushNamed(context, '/player');
      },
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isPlaying ? Colors.green.withOpacity(0.2) : Colors.white10,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                widget.song.imageUrl ??
                    'https://cdn-icons-png.flaticon.com/512/727/727245.png',
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.song.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    widget.song.artist,
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                IconButton(
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: isFavorite
                        ? const Color(0xFF1DB954)
                        : Colors.white70,
                  ),
                  onPressed: () {
                    appState.toggleFavorite(widget.song);
                  },
                ),
                Icon(
                  isPlaying
                      ? Icons.equalizer_rounded
                      : Icons.play_arrow_rounded,
                  color: isPlaying ? Colors.greenAccent : Colors.white70,
                  size: 28,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
