import 'package:flutter/material.dart';

import '../data/english.dart';
import '../services/store.dart';
import '../services/tts_service.dart';
import '../widgets.dart';

/// Materi Bahasa Inggris (mode EN): daftar kosakata + poin grammar.
/// Ketuk kata untuk mendengar pengucapannya (TTS en-US).
class EnglishMateriScreen extends StatefulWidget {
  const EnglishMateriScreen({
    super.key,
    required this.state,
    required this.onBack,
  });

  final AppState state;
  final VoidCallback onBack;

  @override
  State<EnglishMateriScreen> createState() => _EnglishMateriScreenState();
}

class _EnglishMateriScreenState extends State<EnglishMateriScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tab;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final words = _query.isEmpty
        ? englishVocab
        : englishVocab
              .where(
                (w) =>
                    w.en.toLowerCase().contains(_query.toLowerCase()) ||
                    w.id.toLowerCase().contains(_query.toLowerCase()),
              )
              .toList();
    return Column(
      children: [
        Row(
          children: [
            IconButton(
              onPressed: widget.onBack,
              icon: const Icon(Icons.arrow_back),
            ),
            const Text(
              'Materi Bahasa Inggris',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Cari kata Inggris / artinya…',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
            ),
            onChanged: (v) => setState(() => _query = v),
          ),
        ),
        const SizedBox(height: 8),
        TabBar(
          controller: _tab,
          labelColor: brand,
          tabs: const [
            Tab(text: 'Kosakata (120)'),
            Tab(text: 'Frasa (30)'),
            Tab(text: 'Grammar (12)'),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: _tab,
            children: [
              ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                itemCount: words.length,
                itemBuilder: (c, i) {
                  final w = words[i];
                  return AppCard(
                    onTap: () => TtsService.instance.speakEn(w.en),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                w.en,
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              if (w.jp != null)
                                Text(
                                  w.jp!,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                ),
                              Text(
                                w.id,
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: brandLight,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            w.type,
                            style: const TextStyle(fontSize: 11, color: brand),
                          ),
                        ),
                        const SizedBox(width: 6),
                        const Icon(
                          Icons.volume_up,
                          size: 20,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  );
                },
              ),
              // --- Tab Frasa: 3 bahasa (EN + JP + ID) ---
              ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                itemCount: englishPhrases.length,
                itemBuilder: (c, i) {
                  final p = englishPhrases[i];
                  return AppCard(
                    onTap: () => TtsService.instance.speakEn(p.en),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                p.en,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const Icon(
                              Icons.volume_up,
                              size: 20,
                              color: Colors.grey,
                            ),
                          ],
                        ),
                        if (p.jp != null)
                          Text(
                            p.jp!,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                        Text(
                          p.id,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                children: [
                  for (final g in englishGrammar) ...[
                    AppCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            g.title,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(g.rule, style: const TextStyle(fontSize: 13)),
                          const SizedBox(height: 8),
                          for (final e in g.examples) ...[
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    e.en,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.volume_up, size: 20),
                                  onPressed: () =>
                                      TtsService.instance.speakEn(e.en),
                                ),
                              ],
                            ),
                            Text(
                              e.id,
                              style: const TextStyle(
                                fontSize: 13,
                                color: Colors.grey,
                              ),
                            ),
                            const SizedBox(height: 4),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
