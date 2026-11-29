import 'package:flutter/material.dart';

import '../data/indonesian.dart';
import '../services/store.dart';
import '../services/tts_service.dart';
import '../widgets.dart';

/// Materi Bahasa Indonesia (mode ID): daftar kosakata + frasa.
/// Tiap item tampil 3 bahasa (Indonesia + Inggris + Jepang).
/// Ketuk kata untuk mendengar pengucapannya (TTS id-ID).
class IndonesianMateriScreen extends StatefulWidget {
  const IndonesianMateriScreen({
    super.key,
    required this.state,
    required this.onBack,
  });

  final AppState state;
  final VoidCallback onBack;

  @override
  State<IndonesianMateriScreen> createState() => _IndonesianMateriScreenState();
}

class _IndonesianMateriScreenState extends State<IndonesianMateriScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tab;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final words = _query.isEmpty
        ? indonesianVocab
        : indonesianVocab
              .where(
                (w) =>
                    w.id.toLowerCase().contains(_query.toLowerCase()) ||
                    w.en.toLowerCase().contains(_query.toLowerCase()),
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
              'Materi Bahasa Indonesia',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Cari kata Indonesia / Inggris…',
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
            Tab(text: 'Kosakata (60)'),
            Tab(text: 'Frasa (20)'),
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
                    onTap: () => TtsService.instance.speakId(w.id),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                w.id,
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                '${w.en} • ${w.jp}',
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
              ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                itemCount: indonesianPhrases.length,
                itemBuilder: (c, i) {
                  final p = indonesianPhrases[i];
                  return AppCard(
                    onTap: () => TtsService.instance.speakId(p.id),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                p.id,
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
                        Text(
                          p.en,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                        Text(
                          p.jp,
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
            ],
          ),
        ),
      ],
    );
  }
}
