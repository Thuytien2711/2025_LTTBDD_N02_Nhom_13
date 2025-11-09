import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:just_audio/just_audio.dart';
import '../app_state.dart';
import '../models/song.dart';

class PlayerPage extends StatefulWidget {
  const PlayerPage({super.key});

  @override
  State<PlayerPage> createState() => _PlayerPageState();
}

class _PlayerPageState extends State<PlayerPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _rotationController;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();
  }

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final Song? song = appState.currentSong;

    if (song == null) {
      return Scaffold(
        backgroundColor: Colors.black,
        body: const Center(
          child: Text("No song playing", style: TextStyle(color: Colors.white)),
        ),
      );
    }

    final player = appState.player;
    final isPlaying = appState.isPlaying;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 🌈 Gradient nền chuyển màu theo bài hát
          AnimatedContainer(
            duration: const Duration(seconds: 2),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.greenAccent.shade400.withOpacity(0.5),
                  Colors.black.withOpacity(0.9),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // Nội dung chính
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Thanh tiêu đề
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.keyboard_arrow_down,
                          color: Colors.white,
                          size: 32,
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Text(
                        "Now Playing",
                        style: TextStyle(
                          color: Colors.white70,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(width: 48), // cân giữa
                    ],
                  ),

                  const SizedBox(height: 10),

                  // Ảnh album xoay
                  Hero(
                    tag: song.title,
                    child: RotationTransition(
                      turns: _rotationController,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(200),
                        child: Image.network(
                          song.imageUrl ??
                              'https://cdn-icons-png.flaticon.com/512/727/727245.png',
                          height: 280,
                          width: 280,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Tên bài hát & ca sĩ
                  Column(
                    children: [
                      Text(
                        song.title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        song.artist,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // Thanh tiến trình bài hát
                  StreamBuilder<Duration>(
                    stream: player.positionStream,
                    builder: (context, snapshot) {
                      final current = snapshot.data ?? Duration.zero;
                      final total = appState.duration;

                      return Column(
                        children: [
                          Slider(
                            activeColor: Colors.greenAccent,
                            inactiveColor: Colors.white24,
                            min: 0,
                            max: total.inMilliseconds.toDouble(),
                            value: min(
                              current.inMilliseconds.toDouble(),
                              total.inMilliseconds.toDouble(),
                            ),
                            onChanged: (value) {
                              player.seek(
                                Duration(milliseconds: value.toInt()),
                              );
                            },
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                _formatTime(current),
                                style: const TextStyle(color: Colors.white70),
                              ),
                              Text(
                                _formatTime(total),
                                style: const TextStyle(color: Colors.white70),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  ),

                  const SizedBox(height: 30),

                  // Nút điều khiển phát nhạc
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.skip_previous_rounded,
                          color: Colors.white,
                          size: 40,
                        ),
                        onPressed: appState.playPreviousSong,
                      ),
                      GestureDetector(
                        onTap: () {
                          isPlaying
                              ? appState.pauseSong()
                              : appState.resumeSong();
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          height: 80,
                          width: 80,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: isPlaying
                                  ? [Colors.redAccent, Colors.deepOrange]
                                  : [Colors.greenAccent, Colors.teal],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.4),
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Icon(
                            isPlaying
                                ? Icons.pause_rounded
                                : Icons.play_arrow_rounded,
                            color: Colors.white,
                            size: 45,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.skip_next_rounded,
                          color: Colors.white,
                          size: 40,
                        ),
                        onPressed: appState.playNextSong,
                      ),
                    ],
                  ),

                  const SizedBox(height: 50),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }
}
