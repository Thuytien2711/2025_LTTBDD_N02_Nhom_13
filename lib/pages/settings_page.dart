import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';
import '../localization/localization.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();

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
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text(
            t(context, 'settings'),
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        body: ListView(
          padding: const EdgeInsets.symmetric(vertical: 8),
          children: [
            // 🔹 Phần hiển thị Avatar + Tên người dùng
            if (appState.isLoggedIn) _buildUserHeader(appState),

            // 🔹 Cài đặt ngôn ngữ
            _buildCard(
              context,
              ListTile(
                title: Text(
                  t(context, 'language'),
                  style: const TextStyle(color: Colors.white),
                ),
                trailing: DropdownButton<Locale>(
                  dropdownColor: const Color(0xFF1E1E1E),
                  value: appState.locale,
                  items: const [
                    DropdownMenuItem(
                      value: Locale('en'),
                      child: Text(
                        "English",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    DropdownMenuItem(
                      value: Locale('vi'),
                      child: Text(
                        "Tiếng Việt",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                  onChanged: (newLocale) {
                    if (newLocale != null) appState.setLocale(newLocale);
                  },
                ),
              ),
            ),

            // 🔹 About
            _buildCard(
              context,
              ListTile(
                leading: const Icon(Icons.group, color: Color(0xFF1DB954)),
                title: Text(
                  t(context, 'about'),
                  style: const TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.pushNamed(context, '/about');
                },
              ),
            ),

            // 🔹 Logout
            _buildCard(
              context,
              ListTile(
                leading: const Icon(Icons.logout, color: Color(0xFF1DB954)),
                title: Text(
                  t(context, 'Logout'),
                  style: const TextStyle(color: Colors.white),
                ),
                onTap: () {
                  final appState = context.read<AppState>();
                  appState.logout(); // đặt lại trạng thái đăng nhập

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(t(context, 'logged_out'))),
                  );

                  Navigator.pushReplacementNamed(context, '/login');
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Widget hiển thị avatar + tên người dùng (mặc định hình Spotify)
  Widget _buildUserHeader(AppState appState) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          ClipOval(
            child: SizedBox(
              width: 60, // lớn hơn
              height: 60,
              child: Image.network(
                'https://upload.wikimedia.org/wikipedia/commons/thumb/2/26/Spotify_logo_with_text.svg/256px-Spotify_logo_with_text.svg.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              appState.username ?? 'User',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Card chung cho các mục
  Widget _buildCard(BuildContext context, Widget child) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: child,
    );
  }
}
