import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';

class LanguageSwitcher extends StatelessWidget {
  const LanguageSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();

    return PopupMenuButton<Locale>(
      onSelected: (locale) {
        appState.setLocale(locale);
      },
      itemBuilder: (_) => const [
        PopupMenuItem(value: Locale('vi'), child: Text('🇻🇳 Tiếng Việt')),
        PopupMenuItem(value: Locale('en'), child: Text('🇬🇧 English')),
      ],
      child: Row(
        children: [
          Text(
            appState.locale.languageCode.toUpperCase(),
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(width: 6),
          const Icon(Icons.language),
        ],
      ),
    );
  }
}
