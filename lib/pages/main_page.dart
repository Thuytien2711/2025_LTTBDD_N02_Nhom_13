import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';
import '../localization/localization.dart'; // 🟢 thêm để dịch
import 'home_page.dart';
import 'search_page.dart';
import 'library_page.dart';
import 'settings_page.dart';
import 'player_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    HomePage(),
    SearchPage(),
    LibraryPage(),
    SettingsPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: Stack(
        children: [
          _pages[_selectedIndex],

          // 🎶 Mini Player hiển thị khi có bài hát
          if (appState.currentSong != null)
            Align(
              alignment: Alignment.bottomCenter,
              child: _MiniPlayer(appState: appState),
            ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        backgroundColor: const Color(0xFF181818),
        selectedItemColor: Colors.greenAccent,
        unselectedItemColor: Colors.white70,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home_filled),
            label: t(context, 'home'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.search),
            label: t(context, 'search'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.library_music),
            label: t(context, 'library'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.settings),
            label: t(context, 'settings'),
          ),
        ],
      ),
    );
  }
}

// 🎧 Mini Player Widget
class _MiniPlayer extends StatelessWidget {
  final AppState appState;
  const _MiniPlayer({required this.appState});

  @override
  Widget build(BuildContext context) {
    final song = appState.currentSong!;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const PlayerPage()),
        );
      },
      child: Container(
        height: 70,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        margin: const EdgeInsets.only(bottom: 60, left: 10, right: 10),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 8),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                song.imageUrl,
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),

            // Tên bài hát + nghệ sĩ
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    song.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    song.artist,
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            // Nút điều khiển nhạc
            IconButton(
              icon: const Icon(Icons.skip_previous, color: Colors.white),
              onPressed: appState.playPrevious,
            ),
            IconButton(
              icon: Icon(
                appState.isPlaying ? Icons.pause_circle : Icons.play_circle,
                color: Colors.greenAccent,
                size: 34,
              ),
              onPressed: appState.togglePlayPause,
            ),
            IconButton(
              icon: const Icon(Icons.skip_next, color: Colors.white),
              onPressed: appState.playNext,
            ),
          ],
        ),
      ),
    );
  }
}
