import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';

class MiniPlayer extends StatelessWidget {
  const MiniPlayer({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final song = appState.currentSong;

    if (song == null) return const SizedBox.shrink();

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/player');
      },
      child: Container(
        height: 60, // Chiều cao chuẩn mini player
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: const BoxDecoration(
          color: Color(0xFF121212), // nền tối
        ),
        child: Row(
          children: [
            // 🔹 Hình album
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: song.imageUrl != null
                  ? Image.network(
                      song.imageUrl!,
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    )
                  : Container(
                      width: 50,
                      height: 50,
                      color: Colors.grey.shade800,
                      child: const Icon(Icons.music_note, color: Colors.white),
                    ),
            ),
            const SizedBox(width: 12),

            // 🔹 Thông tin bài hát
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    song.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Colors.white,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    song.artist,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),

                  // 🔹 Thanh tiến độ bài hát
                  ClipRRect(
                    borderRadius: BorderRadius.circular(2),
                    child: SizedBox(height: 3),

                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            // 🔹 Nút Play/Pause
            IconButton(
              icon: Icon(
                appState.isPlaying ? Icons.pause : Icons.play_arrow,
                color: const Color(0xFF1DB954),
                size: 28,
              ),
              onPressed: () async {
                if (appState.isPlaying) {
                  await appState.pauseSong();
                } else {
                  await appState.resumeSong();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
