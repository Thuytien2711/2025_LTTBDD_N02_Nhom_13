import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';
import '../models/song.dart';

class SongTile extends StatefulWidget {
  final Song song;
  final VoidCallback? onAdd; // 🔹 thêm onAdd

  const SongTile({super.key, required this.song, this.onAdd});

  @override
  State<SongTile> createState() => _SongTileState();
}

class _SongTileState extends State<SongTile> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final isPlaying = appState.currentSong?.title == widget.song.title;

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
            // Ảnh bài hát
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
            // Thông tin bài hát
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
            // Nút Favorite + Add + Play
            Row(
              children: [
                // Favorite
                IconButton(
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: isFavorite
                        ? const Color(0xFF1DB954)
                        : Colors.white70,
                  ),
                  onPressed: () {
                    setState(() {
                      isFavorite = !isFavorite;
                    });
                  },
                ),
                // Add vào Playlist
                if (widget.onAdd != null)
                  IconButton(
                    icon: const Icon(Icons.add, color: Colors.white70),
                    onPressed: widget.onAdd,
                  ),
                // Biểu tượng đang phát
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
