import 'package:flutter/material.dart';

import '../data/jikoshoukai.dart';
import '../services/store.dart';
import '../services/tts_service.dart';
import '../widgets.dart';

/// Latihan Jikoshoukai (perkenalan diri) ala video Nihon ikuzo:
/// Contoh (model 8 kalimat) → Latihan ("Dengarkan..." lalu "Giliranmu!
/// Ulangi!") → Buat Sendiri (template dengan data pengguna).
class JikoshoukaiScreen extends StatefulWidget {
  const JikoshoukaiScreen({super.key, required this.state});

  final AppState state;

  @override
  State<JikoshoukaiScreen> createState() => _JikoshoukaiScreenState();
}

class _JikoshoukaiScreenState extends State<JikoshoukaiScreen> {
  // --- Latihan: kalimat yang sudah dibuka jawabannya ---
  final Set<int> _revealed = {};

  // --- Buat Sendiri: form ---
  late final TextEditingController _nameCtrl;
  late final TextEditingController _ageCtrl;
  JikoshoukaiOption _country = jikoshoukaiCountries.first;
  JikoshoukaiOption _hobby = jikoshoukaiHobbies.first;
  int _family = 3;
  List<JikoshoukaiSentence>? _mine;

  @override
  void initState() {
    super.initState();
    final saved = widget.state.jikoshoukai;
    _nameCtrl = TextEditingController(text: saved['name'] ?? '');
    _ageCtrl = TextEditingController(text: saved['age'] ?? '');
    final countryLabel = saved['country'];
    if (countryLabel != null) {
      _country = jikoshoukaiCountries.firstWhere(
        (c) => c.label == countryLabel,
        orElse: () => jikoshoukaiCountries.first,
      );
    }
    final hobbyLabel = saved['hobby'];
    if (hobbyLabel != null) {
      _hobby = jikoshoukaiHobbies.firstWhere(
        (h) => h.label == hobbyLabel,
        orElse: () => jikoshoukaiHobbies.first,
      );
    }
    _family = int.tryParse(saved['family'] ?? '') ?? 3;
    if (saved.isNotEmpty) _buildMine(silent: true);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _ageCtrl.dispose();
    super.dispose();
  }

  void _buildMine({bool silent = false}) {
    final name = _nameCtrl.text.trim();
    final age = int.tryParse(_ageCtrl.text.trim());
    if (name.isEmpty || age == null || age < 1 || age > 120) {
      if (!silent) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Isi nama dan umur yang benar dulu.')),
        );
      }
      return;
    }
    widget.state.saveJikoshoukai({
      'name': name,
      'age': '$age',
      'country': _country.label,
      'hobby': _hobby.label,
      'family': '$_family',
    });
    setState(() {
      _mine = buildJikoshoukai(
        name: name,
        age: age,
        country: _country,
        hobby: _hobby,
        family: _family,
      );
    });
  }

  Future<void> _speakAll(List<JikoshoukaiSentence> sentences) async {
    await TtsService.instance.speak(
      sentences.map((s) => s.jp).join(' '),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dark = widget.state.softDark;
    final bg = dark ? const Color(0xFF1C1B1A) : const Color(0xFFF7F5F0);
    final ink = dark ? const Color(0xFFEAE5DC) : const Color(0xFF1F2A37);
    final sub = dark ? const Color(0xFFB3ACA0) : const Color(0xFF5B6B7C);
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: bg,
        appBar: AppBar(
          backgroundColor: brand,
          foregroundColor: Colors.white,
          title: const Text('Jikoshoukai'),
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            tabs: [
              Tab(text: 'Contoh'),
              Tab(text: 'Latihan'),
              Tab(text: 'Buat Sendiri'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _contohTab(ink, sub),
            _latihanTab(ink, sub),
            _buatTab(ink, sub),
          ],
        ),
      ),
    );
  }

  Widget _contohTab(Color ink, Color sub) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Contoh perkenalan diri (Rudi Santoso, 19 tahun). Dengarkan dulu semuanya, lalu ikuti per kalimat di tab Latihan.',
          style: TextStyle(color: sub, fontSize: 14),
        ),
        const SizedBox(height: 12),
        ElevatedButton.icon(
          onPressed: () => _speakAll(jikoshoukaiModel),
          icon: const Icon(Icons.volume_up),
          label: const Text('Dengarkan semua'),
          style: ElevatedButton.styleFrom(
            backgroundColor: brand,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 12),
          ),
        ),
        const SizedBox(height: 16),
        for (var i = 0; i < jikoshoukaiModel.length; i++)
          _sentenceCard(jikoshoukaiModel[i], i + 1, ink, sub, hidden: false),
      ],
    );
  }

  Widget _latihanTab(Color ink, Color sub) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Giliranmu! Dengarkan tiap kalimat (tombol 🔊), lalu coba ucapkan sendiri sebelum membuka jawabannya.',
          style: TextStyle(color: sub, fontSize: 14),
        ),
        const SizedBox(height: 16),
        for (var i = 0; i < jikoshoukaiModel.length; i++)
          _sentenceCard(
            jikoshoukaiModel[i],
            i + 1,
            ink,
            sub,
            hidden: !_revealed.contains(i),
            onReveal: () => setState(() => _revealed.add(i)),
          ),
      ],
    );
  }

  Widget _sentenceCard(
    JikoshoukaiSentence s,
    int number,
    Color ink,
    Color sub, {
    required bool hidden,
    VoidCallback? onReveal,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: hidden ? onReveal : null,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: brand,
                foregroundColor: Colors.white,
                child: Text('$number'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      hidden ? '??? — ketuk untuk melihat jawaban' : s.jp,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: ink,
                      ),
                    ),
                    if (!hidden) ...[
                      Text(s.romaji, style: TextStyle(color: sub)),
                      const SizedBox(height: 4),
                      Text(s.id, style: TextStyle(color: sub)),
                    ] else
                      Text(s.id, style: TextStyle(color: sub)),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => TtsService.instance.speak(s.jp),
                icon: const Icon(Icons.volume_up, color: brand),
                tooltip: 'Dengarkan',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buatTab(Color ink, Color sub) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Isi datamu, lalu perkenalan versi kamu akan tersusun otomatis — tersimpan di HP, bisa didengarkan kapan saja.',
          style: TextStyle(color: sub, fontSize: 14),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _nameCtrl,
          decoration: const InputDecoration(
            labelText: 'Nama',
            hintText: 'cth: Danryu',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _ageCtrl,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Umur (tahun)',
            hintText: 'cth: 19',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<JikoshoukaiOption>(
          value: _country,
          decoration: const InputDecoration(
            labelText: 'Negara asal',
            border: OutlineInputBorder(),
          ),
          items: jikoshoukaiCountries
              .map(
                (c) => DropdownMenuItem(value: c, child: Text(c.label)),
              )
              .toList(),
          onChanged: (v) => setState(() => _country = v!),
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<JikoshoukaiOption>(
          value: _hobby,
          decoration: const InputDecoration(
            labelText: 'Hobi',
            border: OutlineInputBorder(),
          ),
          items: jikoshoukaiHobbies
              .map(
                (h) => DropdownMenuItem(value: h, child: Text(h.label)),
              )
              .toList(),
          onChanged: (v) => setState(() => _hobby = v!),
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<int>(
          value: _family,
          decoration: const InputDecoration(
            labelText: 'Jumlah anggota keluarga',
            border: OutlineInputBorder(),
          ),
          items: List.generate(
            10,
            (i) => DropdownMenuItem(
              value: i + 1,
              child: Text('${i + 1} orang'),
            ),
          ),
          onChanged: (v) => setState(() => _family = v!),
        ),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: () => _buildMine(),
          style: ElevatedButton.styleFrom(
            backgroundColor: brand,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          child: const Text(
            'Buat perkenalan saya',
            style: TextStyle(fontSize: 16),
          ),
        ),
        if (_mine != null) ...[
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Perkenalan saya',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: ink,
                ),
              ),
              TextButton.icon(
                onPressed: () => _speakAll(_mine!),
                icon: const Icon(Icons.volume_up, color: brand),
                label: const Text('Dengarkan'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          for (var i = 0; i < _mine!.length; i++)
            _sentenceCard(_mine![i], i + 1, ink, sub, hidden: false),
        ],
      ],
    );
  }
}
