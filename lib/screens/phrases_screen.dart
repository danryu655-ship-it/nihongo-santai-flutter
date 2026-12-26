import 'package:flutter/material.dart';

import '../data/kimi_no_tenohira.dart';
import '../data/menu.dart';
import '../data/phrases.dart';
import '../services/tts_service.dart';
import '../widgets.dart';
import 'conjugation_screen.dart';
import 'counters_screen.dart';
import 'fukushi_screen.dart';
import 'jikoshoukai_screen.dart';
import 'reading_screen.dart';
import 'work_phrases_screen.dart';
import '../data/ui_strings.dart';

class PhrasesScreen extends StatefulWidget {
  const PhrasesScreen({super.key, required this.state});

  final dynamic state; // AppState tidak dipakai di sini, dipertahankan untuk konsistensi

  @override
  State<PhrasesScreen> createState() => _PhrasesScreenState();
}

class _PhrasesScreenState extends State<PhrasesScreen> {
  String _view = 'hub'; // hub | frasa | menu

  @override
  Widget build(BuildContext context) {
    switch (_view) {
      case 'frasa':
        return _PhraseListView(onBack: () => setState(() => _view = 'hub'));
      case 'menu':
        return _MenuView(onBack: () => setState(() => _view = 'hub'));
      case 'lirik':
        return _LyricListView(onBack: () => setState(() => _view = 'hub'));
      default:
        return ListView(
          padding: navScrollPadding(context),
          children: [
            AppCard(
              onTap: () => setState(() => _view = 'frasa'),
              child: Row(
                children: [
                  const Text('💬', style: TextStyle(fontSize: 32)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(tr('phrase_cards'),
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        Text(tr('phrase_cards_desc'),
                            style:
                                TextStyle(color: Colors.grey, fontSize: 13)),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: Colors.grey),
                ],
              ),
            ),
            const SizedBox(height: 10),
            AppCard(
              onTap: () => setState(() => _view = 'menu'),
              child: Row(
                children: [
                  const Text('🍜', style: TextStyle(fontSize: 32)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(tr('menu_allergy'),
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        Text(tr('menu_allergy_desc'),
                            style:
                                TextStyle(color: Colors.grey, fontSize: 13)),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: Colors.grey),
                ],
              ),
            ),
            const SizedBox(height: 10),
            AppCard(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      JikoshoukaiScreen(state: widget.state),
                ),
              ),
              child: Row(
                children: [
                  const Text('🙋', style: TextStyle(fontSize: 32)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(tr('jikoshoukai'),
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        Text(
                            tr('jikoshoukai_desc'),
                            style:
                                TextStyle(color: Colors.grey, fontSize: 13)),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: Colors.grey),
                ],
              ),
            ),
            const SizedBox(height: 10),
            AppCard(
              onTap: () => setState(() => _view = 'lirik'),
              child: Row(
                children: [
                  const Text('🎵', style: TextStyle(fontSize: 32)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(tr('learn_kotoba'),
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        Text(tr('learn_kotoba_desc'),
                            style:
                                TextStyle(color: Colors.grey, fontSize: 13)),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: Colors.grey),
                ],
              ),
            ),
            const SizedBox(height: 10),
            AppCard(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ReadingScreen(state: widget.state),
                ),
              ),
              child: Row(
                children: [
                  const Text('📖', style: TextStyle(fontSize: 32)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(tr('reading_stories'),
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        Text(tr('reading_stories_desc'),
                            style:
                                TextStyle(color: Colors.grey, fontSize: 13)),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: Colors.grey),
                ],
              ),
            ),
            const SizedBox(height: 10),
            AppCard(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      ConjugationScreen(state: widget.state),
                ),
              ),
              child: Row(
                children: [
                  const Text('🔀', style: TextStyle(fontSize: 32)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(tr('conjugation'),
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        Text(tr('conjugation_desc'),
                            style:
                                TextStyle(color: Colors.grey, fontSize: 13)),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: Colors.grey),
                ],
              ),
            ),
            const SizedBox(height: 10),
            AppCard(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const WorkPhrasesScreen(),
                ),
              ),
              child: Row(
                children: [
                  const Text('🏭', style: TextStyle(fontSize: 32)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(tr('work_phrases'),
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        Text(tr('work_phrases_desc'),
                            style:
                                TextStyle(color: Colors.grey, fontSize: 13)),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: Colors.grey),
                ],
              ),
            ),
            const SizedBox(height: 10),
            AppCard(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CountersScreen(),
                ),
              ),
              child: Row(
                children: [
                  const Text('🔢', style: TextStyle(fontSize: 32)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(tr('counters'),
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        Text(tr('counters_desc'),
                            style:
                                TextStyle(color: Colors.grey, fontSize: 13)),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: Colors.grey),
                ],
              ),
            ),
            const SizedBox(height: 10),
            AppCard(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FukushiScreen(),
                ),
              ),
              child: Row(
                children: [
                  const Text('🧭', style: TextStyle(fontSize: 32)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(tr('fukushi'),
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        Text(tr('fukushi_desc'),
                            style:
                                TextStyle(color: Colors.grey, fontSize: 13)),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: Colors.grey),
                ],
              ),
            ),
          ],
        );
    }
  }
}

Future<void> _speak(BuildContext context, String text) async {
  final ok = await TtsService.instance.speak(text);
  if (!context.mounted) return;
  if (!ok) {
    showMsg(
      context,
      tr('tts_missing'),
    );
  }
}

/// Dialog kartu besar dengan tombol dengarkan.
void _showBigCard(
  BuildContext context, {
  required String japanese,
  required String romaji,
  required String indonesian,
  String? extra,
  String? hint,
}) {
  showDialog(
    context: context,
    builder: (ctx) => Dialog(
      insetPadding: const EdgeInsets.all(20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                japanese,
                style:
                    const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(romaji,
                  style: const TextStyle(fontSize: 15, color: Colors.grey),
                  textAlign: TextAlign.center),
              const SizedBox(height: 12),
              Text(indonesian,
                  style: const TextStyle(fontSize: 16),
                  textAlign: TextAlign.center),
              if (extra != null) ...[
                const SizedBox(height: 8),
                Text(extra,
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                    textAlign: TextAlign.center),
              ],
              if (hint != null) ...[
                const SizedBox(height: 8),
                Text(hint,
                    style: TextStyle(
                        fontSize: 13,
                        fontStyle: FontStyle.italic,
                        color: brand),
                    textAlign: TextAlign.center),
              ],
              const SizedBox(height: 16),
              PrimaryButton(
                label: tr('listen_loud'),
                onPressed: () => _speak(ctx, japanese),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: Text(tr('close')),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

// ---------------- Daftar frasa ----------------

class _PhraseListView extends StatefulWidget {
  const _PhraseListView({required this.onBack});

  final VoidCallback onBack;

  @override
  State<_PhraseListView> createState() => _PhraseListViewState();
}

class _PhraseListViewState extends State<_PhraseListView> {
  String _query = '';
  String _cat = tr('all');

  @override
  Widget build(BuildContext context) {
    final cats = <String>[tr('all')];
    for (final p in phrases) {
      if (!cats.contains(p.category)) cats.add(p.category);
    }
    final filtered = phrases.where((p) {
      if (_cat != tr('all') && p.category != _cat) return false;
      if (_query.isEmpty) return true;
      final q = _query.toLowerCase();
      return p.japanese.contains(_query) ||
          p.romaji.toLowerCase().contains(q) ||
          p.indonesian.toLowerCase().contains(q) ||
          (p.english ?? '').toLowerCase().contains(q);
    }).toList();
    return ListView(
      padding: navScrollPadding(context),
      children: [
        Row(
          children: [
            IconButton(
              onPressed: widget.onBack,
              icon: const Icon(Icons.arrow_back),
            ),
            Text(tr('phrase_cards_count'),
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
        TextField(
          onChanged: (v) => setState(() => _query = v),
          decoration: InputDecoration(
            hintText: tr('search_phrase'),
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Theme.of(context).brightness == Brightness.dark
                ? const Color(0xFF282624)
                : Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.white.withValues(alpha: 0.12)
                    : Colors.grey.shade300,
              ),
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: cats
              .map(
                (c) => ChoiceChip(
                  label: Text(c, style: const TextStyle(fontSize: 12)),
                  selected: _cat == c,
                  selectedColor: brandLight,
                  onSelected: (_) => setState(() => _cat = c),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 10),
        if (filtered.isEmpty)
          Text(tr('no_phrase_match'),
              style: TextStyle(color: Colors.grey))
        else
          for (final p in filtered)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: AppCard(
                onTap: () => _showBigCard(
                  context,
                  japanese: p.japanese,
                  romaji: p.romaji,
                  indonesian: p.indonesian,
                  extra: p.english,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(p.japanese,
                              style: const TextStyle(
                                  fontSize: 17, fontWeight: FontWeight.bold)),
                          Text('${p.romaji} • ${p.indonesian}',
                              style: TextStyle(
                                  fontSize: 13, color: Colors.grey.shade600)),
                          Text(p.category,
                              style: TextStyle(
                                  fontSize: 11, color: brand)),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: tr('listen'),
                      onPressed: () => _speak(context, p.japanese),
                      icon: Icon(Icons.volume_up, color: brand),
                    ),
                  ],
                ),
              ),
            ),
      ],
    );
  }
}

// ---------------- Menu + kartu alergi/diet ----------------

class _MenuView extends StatefulWidget {
  const _MenuView({required this.onBack});

  final VoidCallback onBack;

  @override
  State<_MenuView> createState() => _MenuViewState();
}

class _MenuViewState extends State<_MenuView> {
  String _query = '';
  final Set<int> _pickedAllergy = {};
  String? _diet; // id dietOptions, null = tidak ada

  void _showAllergyCard() {
    if (_pickedAllergy.isEmpty && _diet == null) {
      showMsg(context, tr('pick_allergy_first'));
      return;
    }
    final ja = <String>[];
    final idLines = <String>[];
    if (_pickedAllergy.isNotEmpty) {
      ja.add('アレルギーがあります。');
      idLines.add(tr('i_have_allergy'));
      final names = _pickedAllergy
          .map((i) => allergyItems[i].japanese)
          .join('、');
      ja.add('$namesは食べられません。');
      idLines.add(
        'Saya tidak bisa makan: ${_pickedAllergy.map((i) => allergyItems[i].indonesian.toLowerCase()).join(', ')}.',
      );
    }
    if (_diet != null) {
      final d = dietOptions.firstWhere((x) => x.id == _diet);
      ja.add(d.japanese);
      idLines.add(d.indonesian);
    }
    _showBigCard(
      context,
      japanese: ja.join('\n'),
      romaji: 'arerugī kādo',
      indonesian: idLines.join(' '),
      hint: tr('show_card_staff'),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = menuItems.where((m) {
      if (_query.isEmpty) return true;
      final q = _query.toLowerCase();
      return m.japanese.contains(_query) ||
          m.romaji.toLowerCase().contains(q) ||
          m.indonesian.toLowerCase().contains(q);
    }).toList();
    return ListView(
      padding: navScrollPadding(context),
      children: [
        Row(
          children: [
            IconButton(
              onPressed: widget.onBack,
              icon: const Icon(Icons.arrow_back),
            ),
            Text(tr('menu_allergy'),
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
        SectionTitle(tr('allergy_diet_card'), icon: '⚠️'),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(tr('my_allergies'),
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: allergyItems.asMap().entries.map((e) {
                  final sel = _pickedAllergy.contains(e.key);
                  return FilterChip(
                    label: Text(
                      '${e.value.japanese} (${e.value.indonesian})',
                      style: const TextStyle(fontSize: 12),
                    ),
                    selected: sel,
                    selectedColor: const Color(0xFFFEE2E2),
                    onSelected: (_) {
                      setState(() {
                        if (sel) {
                          _pickedAllergy.remove(e.key);
                        } else {
                          _pickedAllergy.add(e.key);
                        }
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 10),
              Text(tr('diet_label'),
                  style: TextStyle(fontWeight: FontWeight.bold)),
              DropdownButtonFormField<String?>(
                value: _diet,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                ),
                items: [
                  DropdownMenuItem<String?>(
                    value: null,
                    child: Text(tr('none')),
                  ),
                  ...dietOptions.map(
                    (d) => DropdownMenuItem<String?>(
                      value: d.id,
                      child: Text(d.indonesian),
                    ),
                  ),
                ],
                onChanged: (v) => setState(() => _diet = v),
              ),
              const SizedBox(height: 12),
              PrimaryButton(
                label: tr('show_allergy_card'),
                icon: Icons.credit_card,
                onPressed: _showAllergyCard,
              ),
            ],
          ),
        ),
        SectionTitle(tr('menu_decoder'), icon: '🍜'),
        TextField(
          onChanged: (v) => setState(() => _query = v),
          decoration: InputDecoration(
            hintText: tr('search_menu'),
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Theme.of(context).brightness == Brightness.dark
                ? const Color(0xFF282624)
                : Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.white.withValues(alpha: 0.12)
                    : Colors.grey.shade300,
              ),
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          ),
        ),
        const SizedBox(height: 10),
        if (filtered.isEmpty)
          Text(tr('no_word_match'),
              style: TextStyle(color: Colors.grey))
        else
          for (final m in filtered)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: AppCard(
                onTap: () => _showBigCard(
                  context,
                  japanese: m.japanese,
                  romaji: m.romaji,
                  indonesian: m.indonesian,
                  extra: m.category,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(m.japanese,
                              style: const TextStyle(
                                  fontSize: 17, fontWeight: FontWeight.bold)),
                          Text('${m.romaji} • ${m.indonesian}',
                              style: TextStyle(
                                  fontSize: 13, color: Colors.grey.shade600)),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: tr('listen'),
                      onPressed: () => _speak(context, m.japanese),
                      icon: Icon(Icons.volume_up, color: brand),
                    ),
                  ],
                ),
              ),
            ),
      ],
    );
  }
}

// ---------------- Lirik lagu: Kimi no Tenohira ----------------

class _LyricListView extends StatefulWidget {
  const _LyricListView({required this.onBack});

  final VoidCallback onBack;

  @override
  State<_LyricListView> createState() => _LyricListViewState();
}

class _LyricListViewState extends State<_LyricListView> {
  String _query = '';
  String _day = tr('all');

  @override
  Widget build(BuildContext context) {
    final days = <String>[tr('all'), tr('monday'), tr('wednesday'), tr('saturday')];
    final filtered = kimiNoTenohira.where((l) {
      if (_day != tr('all') && l.day != _day) return false;
      if (_query.isEmpty) return true;
      final q = _query.toLowerCase();
      return l.japanese.contains(_query) ||
          l.romaji.toLowerCase().contains(q) ||
          l.indonesian.toLowerCase().contains(q);
    }).toList();
    return ListView(
      padding: navScrollPadding(context),
      children: [
        Row(
          children: [
            IconButton(
              onPressed: widget.onBack,
              icon: const Icon(Icons.arrow_back),
            ),
            Expanded(
              child: Text(tr('learn_kotoba_count'),
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
        const Text(
          'Lagu "Kimi no Tenohira" (君の手のひら — Telapak Tanganmu): lirik dari sudut pandang kucing ke pemiliknya. 8 kalimat pilihan, yang puitis / di atas N5 tidak dimasukkan.',
          style: TextStyle(color: Colors.grey, fontSize: 13),
        ),
        const SizedBox(height: 10),
        TextField(
          onChanged: (v) => setState(() => _query = v),
          decoration: InputDecoration(
            hintText: tr('search_sentence'),
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Theme.of(context).brightness == Brightness.dark
                ? const Color(0xFF282624)
                : Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.white.withValues(alpha: 0.12)
                    : Colors.grey.shade300,
              ),
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: days
              .map(
                (d) => ChoiceChip(
                  label: Text(d, style: const TextStyle(fontSize: 12)),
                  selected: _day == d,
                  selectedColor: brandLight,
                  onSelected: (_) => setState(() => _day = d),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 10),
        if (filtered.isEmpty)
          Text(tr('no_sentence_match'),
              style: TextStyle(color: Colors.grey))
        else
          for (final l in filtered)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: AppCard(
                onTap: () => _showBigCard(
                  context,
                  japanese: l.japanese,
                  romaji: l.romaji,
                  indonesian: l.indonesian,
                  extra: l.note,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l.japanese,
                              style: const TextStyle(
                                  fontSize: 17, fontWeight: FontWeight.bold)),
                          Text('${l.romaji} • ${l.indonesian}',
                              style: TextStyle(
                                  fontSize: 13, color: Colors.grey.shade600)),
                          Text(l.day,
                              style:
                                  TextStyle(fontSize: 11, color: brand)),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: tr('listen'),
                      onPressed: () => _speak(context, l.japanese),
                      icon: Icon(Icons.volume_up, color: brand),
                    ),
                  ],
                ),
              ),
            ),
      ],
    );
  }
}
