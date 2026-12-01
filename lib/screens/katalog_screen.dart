import 'package:flutter/material.dart';

import '../services/store.dart';
import '../widgets.dart';
import 'jikoshoukai_screen.dart';
import 'materi_screen.dart';
import 'mock_test_screen.dart';
import 'quest_screen.dart';
import 'settings_screen.dart';

/// Tab Katalog — etalase semua fitur aplikasi, supaya yang baru dibuat
/// mudah ditemukan (user 1 Des 08:21 WIB: "tambahkan navbar disamping
/// kana Katalog, untuk mempromosikan yang semalam sudah kita buat").
class KatalogScreen extends StatelessWidget {
  const KatalogScreen({
    super.key,
    required this.state,
    required this.onGoTab,
  });

  final AppState state;
  final void Function(int tab) onGoTab;

  void _push(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        const SectionTitle('Baru', icon: '✨'),
        _card(
          context,
          emoji: '🎨',
          title: 'Pengaturan & Warna Aksen',
          subtitle: 'Mode gelap reveal, ukuran teks, 7 warna tema',
          isNew: true,
          onTap: () => _push(context, SettingsScreen(state: state)),
        ),
        const SizedBox(height: 10),
        _card(
          context,
          emoji: '🙋',
          title: 'Jikoshoukai',
          subtitle: 'Latihan perkenalan diri N5: dengarkan, ulangi, buat versimu',
          isNew: true,
          onTap: () => _push(context, JikoshoukaiScreen(state: state)),
        ),
        const SectionTitle('Belajar', icon: '📚'),
        _card(
          context,
          emoji: '🎯',
          title: 'Quest',
          subtitle: '10 quest, 89 soal: hewan, tubuh, warna, angka, dan lagi',
          onTap: () => _push(context, QuestListScreen(state: state)),
        ),
        const SizedBox(height: 10),
        _card(
          context,
          emoji: '📝',
          title: 'Mock Test JLPT N5',
          subtitle: state.mockBest > 0
              ? 'Ujian tiruan 40 menit • skor terbaik ${state.mockBest}/180'
              : 'Ujian tiruan 40 menit • 32 soal • skor ala JLPT',
          onTap: () => _push(
            context,
            MockTestScreen(
              state: state,
              onBack: () => Navigator.of(context).pop(),
            ),
          ),
        ),
        const SizedBox(height: 10),
        _card(
          context,
          emoji: '📚',
          title: 'Materi N5',
          subtitle: '19 kanji, 489 kosakata, 24 grup bunpou',
          onTap: () => _push(
            context,
            MateriScreen(
              state: state,
              onBack: () => Navigator.of(context).pop(),
            ),
          ),
        ),
        const SizedBox(height: 10),
        _card(
          context,
          emoji: 'あ',
          title: 'Jalur Kana',
          subtitle: 'Jalur hiragana & katakana ala Duolingo',
          onTap: () => onGoTab(3),
        ),
        const SizedBox(height: 10),
        _card(
          context,
          emoji: '💬',
          title: 'Kartu Frasa',
          subtitle: '67 frasa perjalanan • ketuk untuk mendengarkan',
          onTap: () => onGoTab(1),
        ),
      ],
    );
  }

  Widget _card(
    BuildContext context, {
    required String emoji,
    required String title,
    required String subtitle,
    bool isNew = false,
    required VoidCallback onTap,
  }) {
    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 32)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    if (isNew) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: brand,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          'BARU',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }
}
