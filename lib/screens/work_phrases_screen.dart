import 'package:flutter/material.dart';

import '../data/ui_strings.dart';
import '../data/work_phrases.dart';
import '../services/tts_service.dart';
import '../widgets.dart';

/// Frasa Kerja jalur SSW / JFT-Basic: salam, keselamatan, instruksi,
/// dan laporan masalah di tempat kerja Jepang. Ketuk untuk mendengarkan.
class WorkPhrasesScreen extends StatefulWidget {
  const WorkPhrasesScreen({super.key});

  @override
  State<WorkPhrasesScreen> createState() => _WorkPhrasesScreenState();
}

class _WorkPhrasesScreenState extends State<WorkPhrasesScreen> {
  String _category = 'all';
  String _query = '';

  Future<void> _speak(String text) async {
    final ok = await TtsService.instance.speak(text);
    if (!mounted) return;
    if (!ok) showMsg(context, tr('tts_missing'));
  }

  List<WorkPhrase> get _filtered {
    final q = _query.trim().toLowerCase();
    return workPhrases.where((p) {
      if (_category != 'all' && p.category != _category) return false;
      if (q.isEmpty) return true;
      return p.japanese.contains(q) ||
          p.romaji.toLowerCase().contains(q) ||
          p.indonesian.toLowerCase().contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final items = _filtered;
    return Scaffold(
      appBar: AppBar(title: Text(tr('work_phrases_count'))),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: tr('search_phrase'),
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                isDense: true,
              ),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Row(
              children: [
                _chip('all', tr('all')),
                for (final c in workPhraseCategories) _chip(c, c),
              ],
            ),
          ),
          Expanded(
            child: items.isEmpty
                ? Center(child: Text(tr('no_phrase_match')))
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      if (_category == 'all' && _query.trim().isEmpty)
                        for (final c in workPhraseCategories) ...[
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8, top: 4),
                            child: Text(
                              c,
                              style: const TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ),
                          for (final p
                              in items.where((e) => e.category == c)) ...[
                            _phraseCard(p),
                            const SizedBox(height: 10),
                          ],
                        ]
                      else
                        for (final p in items) ...[
                          _phraseCard(p),
                          const SizedBox(height: 10),
                        ],
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _chip(String value, String label) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: _category == value,
        onSelected: (_) => setState(() => _category = value),
      ),
    );
  }

  Widget _phraseCard(WorkPhrase p) {
    return AppCard(
      onTap: () => _speak(p.japanese),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  p.japanese,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 2),
                Text(
                  p.romaji,
                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                ),
                const SizedBox(height: 2),
                Text(p.indonesian, style: const TextStyle(fontSize: 14)),
              ],
            ),
          ),
          const Icon(Icons.volume_up, color: Colors.grey),
        ],
      ),
    );
  }
}
