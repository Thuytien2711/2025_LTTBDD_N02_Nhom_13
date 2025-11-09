import 'package:flutter/material.dart';
import '../localization/localization.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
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
            t(context, 'about'),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '🎓 Giới thiệu nhóm phát triển',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),

                // 🟩 Thẻ thông tin nhóm
                Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.35),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        '👩‍💻 Nhóm: 13 - Lập trình cho thiết bị di động N02',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        '🧑‍🤝‍🧑 Thành viên:',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        ' - 	Nguyễn Thị Thủy	Tiên - 22010268',
                        style: TextStyle(color: Colors.white70),
                      ),
                      Text(
                        ' - 	Trần Hồng	Ngọc - 22010245',
                        style: TextStyle(color: Colors.white70),
                      ),
                      SizedBox(height: 14),
                      Text(
                        '💡 Mô tả: Ứng dụng demo mô phỏng Spotify, '
                        'sử dụng Flutter và Provider để quản lý trạng thái, '
                        'phát nhạc trực tuyến với giao diện hiện đại.',
                        style: TextStyle(color: Colors.white70, height: 1.4),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // 🔹 Thông tin phiên bản
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.35),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: const Text(
                    '📱 Phiên bản ứng dụng: 1.0.0+1\n'
                    '🛠️ Framework: Flutter 3.35.3\n'
                    '📦 State management: Provider',
                    style: TextStyle(color: Colors.white70, height: 1.5),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
