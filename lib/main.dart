import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'app_state.dart';
import 'pages/main_page.dart';
import 'pages/library_page.dart';
import 'pages/search_page.dart';
import 'pages/settings_page.dart';
import 'pages/player_page.dart';
import 'pages/playlist_detail_page.dart';
import 'pages/about_page.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart'; // ⚡ Thêm dòng này
import 'models/playlist.dart';
import 'localization/localization.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AppState(),
      child: const SpotifyCloneApp(),
    ),
  );
}

class SpotifyCloneApp extends StatelessWidget {
  const SpotifyCloneApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Spotify Clone',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF121212),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      locale: appState.locale,
      supportedLocales: const [Locale('en'), Locale('vi')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      // 🧭 Routes
      routes: {
        '/': (_) => const AuthGate(),
        '/login': (_) => const LoginPage(),
        '/register': (_) => const RegisterPage(), // ⚡ Route mới
        '/home': (_) => const MainPage(),
        '/search': (_) => const SearchPage(),
        '/library': (_) => const LibraryPage(),
        '/settings': (_) => const SettingsPage(),
        '/player': (_) => const PlayerPage(),
        '/about': (_) => const AboutPage(),
        '/playlistDetail': (context) {
          final playlist =
              ModalRoute.of(context)!.settings.arguments as Playlist;
          return PlaylistDetailPage(playlist: playlist);
        },
      },
    );
  }
}

// ⚡ Widget trung gian: Kiểm tra trạng thái đăng nhập
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();

    if (appState.isLoggedIn) {
      // Nếu đã đăng nhập → vào trang chính
      return const MainPage();
    } else {
      // Nếu chưa đăng nhập → vào trang Login
      return const LoginPage();
    }
  }
}
