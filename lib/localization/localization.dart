import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';

// 🌍 Từ điển đa ngôn ngữ
final Map<String, Map<String, String>> L = {
  'en': {
    // 🌐 Tabs / Common
    'home': 'Home',
    'search': 'Search',
    'library': 'Library',
    'about': 'About',
    'language': 'Language',

    // 🎵 Player
    'play': 'Play',
    'pause': 'Pause',

    // 📚 Library
    'your_library': 'Your Library',

    // 🔍 Search Page
    'songs': 'Songs',
    'playlists': 'Playlists',
    'search_hint': 'Search songs, artists, playlists',
    'trending_genres': 'Trending genres',
    'suggested_playlists': 'Suggested playlists',
    'no_results': 'No results found for',

    // 🏠 Home Page
    'app_title': 'Spotify 🎵',
    'recently_played': 'Recently Played',
    'made_for_you': 'Made For You',
    'popular_playlists': 'Popular Playlists',

    // ⚙️ Settings Page
    'settings': 'Settings',
    'choose_language': 'Choose Language',
    'english': 'English',
    'vietnamese': 'Vietnamese',
    'theme': 'Theme',
    'dark_mode': 'Dark Mode',
    'light_mode': 'Light Mode',
  },

  'vi': {
    // 🌐 Tabs / Common
    'home': 'Trang chủ',
    'search': 'Tìm kiếm',
    'library': 'Thư viện',
    'about': 'Giới thiệu',
    'language': 'Ngôn ngữ',

    // 🎵 Player
    'play': 'Phát',
    'pause': 'Tạm dừng',

    // 📚 Library
    'your_library': 'Thư viện của bạn',

    // 🔍 Search Page
    'songs': 'Bài hát',
    'playlists': 'Danh sách phát',
    'search_hint': 'Tìm kiếm bài hát, nghệ sĩ, playlist',
    'trending_genres': 'Thể loại nổi bật',
    'suggested_playlists': 'Gợi ý playlist',
    'no_results': 'Không tìm thấy kết quả cho',

    // 🏠 Home Page
    'app_title': 'Spotify 🎵',
    'recently_played': 'Đã nghe gần đây',
    'made_for_you': 'Dành cho bạn',
    'popular_playlists': 'Playlist phổ biến',

    // ⚙️ Settings Page
    'settings': 'Cài đặt',
    'choose_language': 'Chọn ngôn ngữ',
    'english': 'Tiếng Anh',
    'vietnamese': 'Tiếng Việt',
    'theme': 'Giao diện',
    'dark_mode': 'Chế độ tối',
    'Logout': 'Đăng xuất',
    'light_mode': 'Chế độ sáng',
  },
};

// 🗣️ Hàm dịch tiện lợi
String t(BuildContext context, String key) {
  final appState = Provider.of<AppState>(context, listen: false);
  final code = appState.locale.languageCode;
  return L[code]?[key] ?? key;
}
