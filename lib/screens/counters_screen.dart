import 'package:flutter/material.dart';

import '../data/counters.dart';
import '../data/ui_strings.dart';
import '../services/tts_service.dart';
import '../widgets.dart';

/// Bilangan & Satuan Hitung (数と助数詞): angka dasar, tanggal, dan
/// 12 satuan hitung dengan tabel bacaan 1–10. Bacaan tak beraturan
/// ditandai warna. Ketuk bacaan untuk mendengarnya.
class CountersScreen extends StatefulWidget {
  const CountersScreen({super.key});

  @override
  State<CountersScreen> createState() => _CountersScreenState();
}

class _CountersScreenState extends State<CountersScreen> {
  String _query = '';
  String? _openKanji;

  Future<void> _speak(String text) async {
    final ok = await TtsService.instance.speak(text);
    if (!mounted) return;
    if (!ok) showMsg(context, tr('tts_missing'));
  }

  List<Counter> get _filtered {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return counters;
    return counters.where((c) {
      return c.kanji.contains(q) ||
          c.kana.contains(q) ||
          c.romaji.toLowerCase().contains(q) ||
          c.usage.toLowerCase().contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final items = _filtered;
    return Scaffold(
      appBar: AppBar(title: Text(tr('counters_title'))),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: tr('search_counter'),
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                isDense: true,
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (_query.trim().isEmpty) ...[
                  _sectionTitle(tr('basic_numbers')),
                  _readingGrid(basicNumbers),
                  const SizedBox(height: 16),
                  _sectionTitle(tr('date_readings')),
                  _readingGrid(dateReadings),
                  const SizedBox(height: 16),
                ],
                _sectionTitle(tr('counter_units')),
                if (items.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Center(child: Text(tr('no_phrase_match'))),
                  )
                else
                  for (final c in items) ...[
                    _counterCard(c),
                    const SizedBox(height: 10),
                  ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _readingGrid(List<CountReading> readings) {
    return AppCard(
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [for (final r in readings) _readingChip(r)],
      ),
    );
  }

  Widget _readingChip(CountReading r) {
    final color = r.irregular ? brand : null;
    return InkWell(
      onTap: () => _speak(r.written),
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          border: Border.all(
            color: r.irregular ? brand : Colors.grey.shade400,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              r.written,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              '${r.kana} • ${r.romaji}',
              style: TextStyle(fontSize: 11, color: color ?? Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _counterCard(Counter c) {
    final open = _openKanji == c.kanji;
    return AppCard(
      onTap: () => setState(() => _openKanji = open ? null : c.kanji),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                c.kanji,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${c.kana} • ${c.romaji}',
                      style: const TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                    Text(c.usage, style: const TextStyle(fontSize: 14)),
                  ],
                ),
              ),
              Icon(
                open ? Icons.expand_less : Icons.expand_more,
                color: Colors.grey,
              ),
            ],
          ),
          if (open) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [for (final r in c.readings) _readingChip(r)],
            ),
            const SizedBox(height: 12),
            InkWell(
              onTap: () => _speak(c.example),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          c.example,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          c.exampleId,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.volume_up, color: Colors.grey),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '💡 ${c.note}',
              style: const TextStyle(fontSize: 13, color: Colors.grey),
            ),
          ],
        ],
      ),
    );
  }
}
