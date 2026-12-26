import 'package:flutter/material.dart';

import '../data/fukushi.dart';
import '../data/ui_strings.dart';
import '../services/tts_service.dart';
import '../widgets.dart';

/// Fukushi & Kata Hubung: kata keterangan dikelompokkan per fungsi
/// (frekuensi, derajat, waktu, cara, sikap) plus kata hubung, lengkap
/// contoh kalimat dan catatan bedanya dengan kata mirip. Ketuk kartu
/// untuk mendengar contohnya.
class FukushiScreen extends StatefulWidget {
  const FukushiScreen({super.key});

  @override
  State<FukushiScreen> createState() => _FukushiScreenState();
}

class _FukushiScreenState extends State<FukushiScreen> {
  String _category = 'all';
  String _query = '';

  Future<void> _speak(String text) async {
    final ok = await TtsService.instance.speak(text);
    if (!mounted) return;
    if (!ok) showMsg(context, tr('tts_missing'));
  }

  List<Fukushi> get _filtered {
    final q = _query.trim().toLowerCase();
    return fukushiList.where((f) {
      if (_category != 'all' && f.category != _category) return false;
      if (q.isEmpty) return true;
      return f.japanese.contains(q) ||
          f.romaji.toLowerCase().contains(q) ||
          f.indonesian.toLowerCase().contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final items = _filtered;
    return Scaffold(
      appBar: AppBar(title: Text(tr('fukushi_title'))),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: tr('search_fukushi'),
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
                for (final c in fukushiCategories) _chip(c, c),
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
                        for (final c in fukushiCategories) ...[
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8, top: 4),
                            child: Text(
                              c,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          for (final f
                              in items.where((e) => e.category == c)) ...[
                            _fukushiCard(f),
                            const SizedBox(height: 10),
                          ],
                        ]
                      else
                        for (final f in items) ...[
                          _fukushiCard(f),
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

  Widget _fukushiCard(Fukushi f) {
    return AppCard(
      onTap: () => _speak(f.example),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      f.japanese,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${f.romaji} • ${f.indonesian}',
                      style: const TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.volume_up, color: Colors.grey),
            ],
          ),
          const SizedBox(height: 8),
          Text(f.example, style: const TextStyle(fontSize: 15)),
          Text(
            f.exampleId,
            style: const TextStyle(color: Colors.grey, fontSize: 13),
          ),
          if (f.note != null) ...[
            const SizedBox(height: 6),
            Text(
              '💡 ${f.note}',
              style: const TextStyle(fontSize: 13, color: Colors.grey),
            ),
          ],
        ],
      ),
    );
  }
}
