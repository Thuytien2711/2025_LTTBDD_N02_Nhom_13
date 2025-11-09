import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';
import '../widgets/playlist_card.dart';
import '../models/playlist.dart';
import '../localization/localization.dart'; // ⚡ Dịch ngôn ngữ
import 'playlist_detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final playlists = appState.playlists;

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF1DB954), // xanh Spotify
            Color(0xFF121212), // đen đậm
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
          children: [
            // 🔹 Tiêu đề Spotify
            Text(
              t(context, 'app_title'), // ⚡ Dịch tự động
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 25),

            // 🔹 Recently Played
            _buildSection(
              context: context,
              titleKey: 'recently_played',
              playlists: playlists,
            ),

            const SizedBox(height: 30),

            // 🔹 Made For You
            _buildSection(
              context: context,
              titleKey: 'made_for_you',
              playlists: playlists.reversed.toList(),
            ),

            const SizedBox(height: 30),

            // 🔹 Popular Playlists
            _buildSection(
              context: context,
              titleKey: 'popular_playlists',
              playlists: playlists,
            ),

            const SizedBox(height: 80), // chừa chỗ mini player
          ],
        ),
      ),
    );
  }

  Widget _buildSection({
    required BuildContext context,
    required String titleKey,
    required List<Playlist> playlists,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          t(context, titleKey), // ⚡ Dịch tự động
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: playlists.map((playlist) {
              return Padding(
                padding: const EdgeInsets.only(right: 14),
                child: PlaylistCard(
                  playlist: playlist,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PlaylistDetailPage(playlist: playlist),
                      ),
                    );
                  },
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
