import 'dart:async';

import 'package:flutter/material.dart';

import '../data/english.dart';
import '../data/mock_test.dart';
import '../services/store.dart';
import '../services/tts_service.dart';
import '../widgets.dart';

/// Mock Test ala GoPrep: ujian tiruan berwaktu (4 bagian), pembahasan
/// tiap soal, riwayat + skor terbaik, dan rencana belajar. Set mengikuti
/// mode belajar: JP -> JLPT N5 (skor /180, lulus >= 80 & tiap bagian
/// >= 19), EN -> English Beginner (skor /100, lulus >= 60 & tiap bagian
/// >= 10). Semua offline; audio Listening dibunyikan lewat TTS perangkat
/// (maks 2 kali per soal).
class MockTestScreen extends StatefulWidget {
  const MockTestScreen({super.key, required this.state, required this.onBack});

  final AppState state;
  final VoidCallback onBack;

  @override
  State<MockTestScreen> createState() => _MockTestScreenState();
}

class _MockTestScreenState extends State<MockTestScreen> {
  static const _sections = MockSection.values;

  String _phase = 'intro'; // intro | test | result

  /// Set mock mengikuti mode belajar (JP -> JLPT N5, EN -> English).
  MockSet get _set =>
      widget.state.learnLang == 'en' ? mockEnglishSet1 : mockN5Set1;

  /// Nama bagian sesuai bahasa set (JP: kanji • Indonesia, EN: English).
  String _secName(MockSection sec) {
    final meta = mockSectionMeta[sec]!;
    return _set.lang == 'en' ? meta.en : '${meta.jp} • ${meta.id}';
  }

  // --- Status ujian berjalan ---
  int _sectionIdx = 0;
  int _localIdx = 0;
  Map<int, int> _answers = {}; // indeks soal global -> pilihan yang dipilih
  Map<int, int> _plays = {}; // indeks soal global -> berapa kali audio diputar
  int _secondsLeft = 0;
  Timer? _timer;
  bool _playingAudio = false;

  // --- Hasil ---
  Map<MockSection, int> _scaled = {};
  Map<MockSection, int> _correct = {};
  int _total = 0;
  bool _passed = false;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  // ================= Helpers =================

  MockSection get _section => _sections[_sectionIdx];
  List<MockQuestion> get _sectionQs => _set.questionsOf(_section);
  MockQuestion get _q => _sectionQs[_localIdx];

  int get _globalIdx => _set.questions.indexOf(_q);

  String _fmtDate(String iso) {
    final p = iso.split('-');
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des',
    ];
    final m = int.tryParse(p[1]) ?? 1;
    return '${int.tryParse(p[2]) ?? 1} ${months[m - 1]} ${p[0]}';
  }

  int _daysLeft(String iso) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final dt = DateTime.parse(iso);
    return dt.difference(today).inDays;
  }

  String _mmss(int s) {
    final m = s ~/ 60;
    final r = s % 60;
    return '${m.toString().padLeft(2, '0')}:${r.toString().padLeft(2, '0')}';
  }

  // ================= Alur ujian =================

  void _startTest() {
    _timer?.cancel();
    setState(() {
      _phase = 'test';
      _sectionIdx = 0;
      _localIdx = 0;
      _answers = {};
      _plays = {};
      _secondsLeft = _set.sectionMinutes[_sections[0]]! * 60;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  void _tick() {
    if (!mounted || _phase != 'test') return;
    if (_secondsLeft <= 1) {
      _nextSection();
      return;
    }
    setState(() => _secondsLeft--);
  }

  void _nextSection() {
    if (_sectionIdx + 1 >= _sections.length) {
      _finish();
      return;
    }
    setState(() {
      _sectionIdx++;
      _localIdx = 0;
      _secondsLeft = _set.sectionMinutes[_sections[_sectionIdx]]! * 60;
    });
  }

  void _finish() {
    _timer?.cancel();
    final scaled = <MockSection, int>{};
    final correct = <MockSection, int>{};
    for (final s in _sections) {
      final qs = _set.questionsOf(s);
      var c = 0;
      for (final q in qs) {
        final gi = _set.questions.indexOf(q);
        if (_answers[gi] == q.answerIndex) c++;
      }
      correct[s] = c;
      scaled[s] = mockScaledScore(_set, c, qs.length);
    }
    final total = scaled.values.fold(0, (a, b) => a + b);
    final passed = mockPassed(_set, scaled);
    widget.state.saveMockResult(
      total: total,
      scaled: scaled,
      passed: passed,
      lang: _set.lang,
    );
    widget.state.addXp(10);
    setState(() {
      _scaled = scaled;
      _correct = correct;
      _total = total;
      _passed = passed;
      _phase = 'result';
    });
  }

  Future<bool> _confirmExit() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Keluar dari mock test?'),
        content: const Text(
          'Waktu berjalan terus dan jawaban yang sudah diisi tidak tersimpan.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Lanjutkan ujian'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Keluar', style: TextStyle(color: badRed)),
          ),
        ],
      ),
    );
    return ok ?? false;
  }

  Future<void> _playAudio() async {
    final gi = _globalIdx;
    if ((_plays[gi] ?? 0) >= 2 || _playingAudio) return;
    final script = _q.audioScript;
    if (script == null) return;
    setState(() {
      _plays[gi] = (_plays[gi] ?? 0) + 1;
      _playingAudio = true;
    });
    if (_set.lang == 'en') {
      await TtsService.instance.speakEn(script);
    } else {
      await TtsService.instance.speak(script);
    }
    if (mounted) setState(() => _playingAudio = false);
  }

  void _showGrid() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Soal — ${_secName(_section)}'),
        content: SizedBox(
          width: double.maxFinite,
          child: GridView.builder(
            shrinkWrap: true,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 5,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
            ),
            itemCount: _sectionQs.length,
            itemBuilder: (c, i) {
              final gi = _set.questions.indexOf(_sectionQs[i]);
              final answered = _answers.containsKey(gi);
              return InkWell(
                onTap: () {
                  Navigator.pop(ctx);
                  setState(() => _localIdx = i);
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: i == _localIdx
                        ? brand
                        : answered
                        ? okGreen
                        : Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text(
                      '${i + 1}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: (i == _localIdx || answered)
                            ? Colors.white
                            : Colors.black87,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  // ================= Build =================

  @override
  Widget build(BuildContext context) {
    switch (_phase) {
      case 'test':
        return _testView();
      case 'result':
        return _resultView();
      default:
        return _introView();
    }
  }

  // ---------- Intro + rencana belajar ----------

  /// Kartu Rencana Belajar JLPT (hanya mode Jepang).
  Widget _jlptPlanCard(AppState s, MockSection? weakest) {
    final target = s.jlptTarget;
    final days = _daysLeft(target);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '📅 Rencana Belajar',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Text('Target ujian: '),
              DropdownButton<String>(
                value: jlptDates.contains(target) ? target : jlptDates.first,
                items: jlptDates
                    .map(
                      (d) =>
                          DropdownMenuItem(value: d, child: Text(_fmtDate(d))),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) s.setJlptTarget(v);
                },
              ),
            ],
          ),
          Text(
            days > 0
                ? '$days hari lagi menuju ujian.'
                : days == 0
                ? 'Ujian hari ini. Ganbatte!'
                : 'Tanggal ujian sudah lewat — pilih tanggal berikutnya.',
            style: const TextStyle(fontSize: 13),
          ),
          const SizedBox(height: 6),
          Text(
            weakest == null
                ? 'Kerjakan satu mock test dulu — hasilnya akan menunjukkan bagian terlemahmu, lalu rencana latihan fokus ke bagian itu.'
                : 'Bagian terlemahmu: ${_secName(weakest)}. Fokus latihan bagian itu tiap hari sampai ujian.',
            style: const TextStyle(fontSize: 13, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  /// Kartu info Mock English (hanya mode Inggris).
  Widget _enInfoCard() {
    return const AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '🇬🇧 Tentang Mock Ini',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'Mock Bahasa Inggris level Beginner (setara A1): 24 soal dalam 30 menit — '
            'Vocabulary, Grammar, Reading, dan Listening (suara Inggris, maks 2× putar). '
            'Lulus bila total ≥ 60 dan tiap bagian ≥ 10.',
            style: TextStyle(fontSize: 13),
          ),
          SizedBox(height: 6),
          Text(
            'Tips: latih 10 kosakata baru tiap hari dari Materi Inggris, lalu ulang mock ini untuk melihat skor naik.',
            style: TextStyle(fontSize: 13, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _introView() {
    final s = widget.state;
    final last = s.mockHistoryForLang(_set.lang).isNotEmpty
        ? s.mockHistoryForLang(_set.lang).last
        : null;
    MockSection? weakest;
    if (last != null) {
      final secs = last['sections'] as Map<String, dynamic>? ?? {};
      var min = 999;
      for (final sec in _sections) {
        final v = (secs[sec.name] as num?)?.toInt() ?? 60;
        if (v < min) {
          min = v;
          weakest = sec;
        }
      }
    }

    return ListView(
      padding: navScrollPadding(context),
      children: [
        Row(
          children: [
            IconButton(
              onPressed: widget.onBack,
              icon: const Icon(Icons.arrow_back),
            ),
            Text(
              _set.lang == 'en' ? 'Mock Test English' : 'Mock Test JLPT',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        AppCard(
          color: brandLight,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _set.title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${_set.note} • ${_set.questions.length} soal • 4 bagian',
                style: const TextStyle(fontSize: 13, color: Colors.grey),
              ),
              const SizedBox(height: 10),
              for (final sec in _sections) ...[
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${_secName(sec)} — '
                        '${_set.questionsOf(sec).length} soal • '
                        '${_set.sectionMinutes[sec]} menit',
                        style: const TextStyle(fontSize: 13),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
              ],
              const SizedBox(height: 6),
              Text(
                _set.lang == 'en'
                    ? 'Skor: tiap bagian diskalakan ke ${_set.sectionMax} poin, total ${_set.totalMax}. '
                          'Lulus bila total ≥ ${_set.passTotal} dan tiap bagian ≥ ${_set.passSection}.'
                    : 'Skor ala JLPT asli: tiap bagian diskalakan ke 60 poin, total 180. '
                          'Lulus bila total ≥ 80 dan tiap bagian ≥ 19.',
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        if (_set.lang == 'jp') _jlptPlanCard(s, weakest) else _enInfoCard(),
        if (s.mockBestForLang(_set.lang) > 0) ...[
          const SizedBox(height: 12),
          AppCard(
            child: Row(
              children: [
                const Text('🏅', style: TextStyle(fontSize: 28)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Skor terbaik: ${s.mockBestForLang(_set.lang)} / ${_set.totalMax}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Terbaik sejak ${s.mockBestDateForLang(_set.lang).isEmpty ? '-' : _fmtDate(s.mockBestDateForLang(_set.lang))} • '
                        '${s.mockHistoryForLang(_set.lang).length} kali percobaan',
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
        if (s.mockHistoryForLang(_set.lang).isNotEmpty) ...[
          const SizedBox(height: 12),
          const Text(
            'Riwayat Mock Test',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          for (final h in s.mockHistoryForLang(_set.lang).reversed.take(3)) ...[
            AppCard(
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '${_fmtDate(h['date'] as String? ?? '')} — '
                      '${h['total'] as int? ?? 0} / ${_set.totalMax}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: (h['passed'] as bool? ?? false) ? okGreen : badRed,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      (h['passed'] as bool? ?? false) ? 'LULUS' : 'BELUM LULUS',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ],
        ],
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: brand,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            onPressed: _startTest,
            child: const Text(
              '▶  Mulai Mock Test',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Sekali mulai, waktu tiap bagian berjalan terus. Jawaban kosong dihitung salah.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }

  // ---------- Ujian berjalan ----------
  Widget _testView() {
    final answered = _sectionQs
        .where((q) => _answers.containsKey(_set.questions.indexOf(q)))
        .length;
    final lowTime = _secondsLeft <= 60;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        if (await _confirmExit()) {
          _timer?.cancel();
          widget.onBack();
        }
      },
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(8, 8, 16, 8),
            child: Row(
              children: [
                IconButton(
                  onPressed: () async {
                    if (await _confirmExit()) {
                      _timer?.cancel();
                      widget.onBack();
                    }
                  },
                  icon: const Icon(Icons.close),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${_secName(_section)}  (Bagian ${_sectionIdx + 1}/4)',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      LinearProgressIndicator(
                        value: _sectionQs.isEmpty
                            ? 0
                            : answered / _sectionQs.length,
                        backgroundColor: Colors.grey.shade300,
                        color: brand,
                        minHeight: 6,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: lowTime ? badRed : brand,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '⏱ ${_mmss(_secondsLeft)}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: _showGrid,
                  icon: const Icon(Icons.grid_view),
                  tooltip: 'Daftar soal',
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              children: [
                Text(
                  'Soal ${_localIdx + 1} dari ${_sectionQs.length}',
                  style: const TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 8),
                if (_q.passage != null) ...[
                  AppCard(
                    color: brandLight,
                    child: Text(
                      _q.passage!,
                      style: const TextStyle(fontSize: 15, height: 1.6),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                if (_q.audioScript != null) ...[
                  AppCard(
                    child: Column(
                      children: [
                        const Text(
                          '🔊 Dengarkan percakapannya, lalu jawab.',
                          style: TextStyle(fontSize: 13, color: Colors.grey),
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: brand,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed:
                                (_plays[_globalIdx] ?? 0) >= 2 || _playingAudio
                                ? null
                                : _playAudio,
                            icon: Icon(
                              _playingAudio
                                  ? Icons.hourglass_top
                                  : Icons.volume_up,
                            ),
                            label: Text(
                              _playingAudio
                                  ? 'Memutar…'
                                  : 'Putar audio (${(_plays[_globalIdx] ?? 0)}/2)',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Audio hanya bisa diputar 2 kali per soal.',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                Text(
                  _q.question,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 14),
                for (var i = 0; i < _q.options.length; i++) ...[
                  _optionButton(i),
                  const SizedBox(height: 10),
                ],
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.fromLTRB(
              16,
              8,
              16,
              MediaQuery.paddingOf(context).bottom + 12,
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _localIdx > 0
                        ? () => setState(() => _localIdx--)
                        : null,
                    child: const Text('← Sebelumnya'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: brand,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      final lastQ = _localIdx + 1 >= _sectionQs.length;
                      if (!lastQ) {
                        setState(() => _localIdx++);
                        return;
                      }
                      if (_sectionIdx + 1 >= _sections.length) {
                        _showFinishConfirm();
                      } else {
                        _nextSection();
                      }
                    },
                    child: Text(
                      _localIdx + 1 >= _sectionQs.length
                          ? (_sectionIdx + 1 >= _sections.length
                                ? 'Selesai ✓'
                                : 'Bagian berikut →')
                          : 'Berikutnya →',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _optionButton(int i) {
    final picked = _answers[_globalIdx] == i;
    return InkWell(
      onTap: () => setState(() => _answers[_globalIdx] = i),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: picked ? brand : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: picked ? brand : Colors.grey.shade300,
            width: picked ? 2 : 1,
          ),
        ),
        child: Text(
          _q.options[i],
          style: TextStyle(
            fontSize: 16,
            fontWeight: picked ? FontWeight.bold : FontWeight.normal,
            color: picked ? Colors.white : Colors.black87,
          ),
        ),
      ),
    );
  }

  void _showFinishConfirm() {
    final totalAnswered = _answers.length;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Selesai mock test?'),
        content: Text(
          'Kamu menjawab $totalAnswered dari ${_set.questions.length} soal. '
          'Soal kosong dihitung salah.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Periksa lagi'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              _finish();
            },
            child: const Text(
              'Lihat hasil',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  // ---------- Hasil ----------
  Widget _resultView() {
    return ListView(
      padding: navScrollPadding(context),
      children: [
        Row(
          children: [
            IconButton(
              onPressed: widget.onBack,
              icon: const Icon(Icons.arrow_back),
            ),
            const Text(
              'Hasil Mock Test',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        AppCard(
          color: _passed ? const Color(0xFFDCFCE7) : const Color(0xFFFEE2E2),
          child: Column(
            children: [
              Text(
                '$_total / ${_set.totalMax}',
                style: const TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: _passed ? okGreen : badRed,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _passed ? '🎉 LULUS' : 'BELUM LULUS',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _passed
                    ? 'Selamat! Skormu sudah di atas ambang lulus (≥ ${_set.passTotal}, tiap bagian ≥ ${_set.passSection}).'
                    : 'Belum lulus — butuh total ≥ ${_set.passTotal} dan tiap bagian ≥ ${_set.passSection}. Lihat bagian terlemah di bawah, lalu coba lagi.',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 13, color: Colors.grey),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        for (final sec in _sections) ...[
          _sectionResult(sec),
          const SizedBox(height: 10),
        ],
        const SizedBox(height: 4),
        AppCard(
          child: Text(_weakestAdvice(), style: const TextStyle(fontSize: 13)),
        ),
        const SizedBox(height: 16),
        const Text(
          'Pembahasan Soal',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        for (var gi = 0; gi < _set.questions.length; gi++) ...[
          _reviewTile(gi),
          const SizedBox(height: 8),
        ],
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: brand,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            onPressed: () => setState(() => _phase = 'intro'),
            child: const Text(
              'Ulangi Mock Test',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }

  Widget _sectionResult(MockSection sec) {
    final qs = _set.questionsOf(sec);
    final c = _correct[sec] ?? 0;
    final sc = _scaled[sec] ?? 0;
    final ok = sc >= _set.passSection;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  _secName(sec),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Text(
                '$c/${qs.length} benar • $sc/${_set.sectionMax}',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: ok ? okGreen : badRed,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: sc / _set.sectionMax,
            backgroundColor: Colors.grey.shade200,
            color: ok ? okGreen : badRed,
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
        ],
      ),
    );
  }

  String _weakestAdvice() {
    MockSection? weakest;
    var min = 999;
    for (final sec in _sections) {
      final v = _scaled[sec] ?? _set.sectionMax;
      if (v < min) {
        min = v;
        weakest = sec;
      }
    }
    if (weakest == null) return '';
    if (_set.lang == 'en') {
      return '🎯 Bagian terlemah: ${_secName(weakest)} — $min/${_set.sectionMax}. '
          'Saran: latihan ${_secName(weakest)} 10 soal tiap hari dari Materi Inggris, '
          'lalu ulang mock ini minggu depan.';
    }
    return '🎯 Bagian terlemah: ${_secName(weakest)} — $min/${_set.sectionMax}. '
        'Saran: latihan ${_secName(weakest)} 10 soal tiap hari sampai ujian ${_fmtDate(widget.state.jlptTarget)}. '
        'Bagian lain yang sudah kuat tinggal dijaga dengan 1 mock test tiap minggu.';
  }

  Widget _reviewTile(int gi) {
    final q = _set.questions[gi];
    final picked = _answers[gi];
    final correct = picked == q.answerIndex;
    return AppCard(
      child: ExpansionTile(
        tilePadding: EdgeInsets.zero,
        title: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: correct ? okGreen : badRed,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  '${gi + 1}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                '${_secName(q.section)} — ${correct ? 'Benar' : 'Salah'}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        children: [
          if (q.passage != null) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: brandLight,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                q.passage!,
                style: const TextStyle(fontSize: 14, height: 1.5),
              ),
            ),
            const SizedBox(height: 8),
          ],
          Text(
            q.question,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          if (picked != null)
            Text(
              'Jawabanmu: ${q.options[picked]}',
              style: TextStyle(
                color: correct ? okGreen : badRed,
                fontWeight: FontWeight.bold,
              ),
            ),
          if (picked == null)
            const Text(
              'Jawabanmu: (kosong)',
              style: TextStyle(color: badRed, fontWeight: FontWeight.bold),
            ),
          const SizedBox(height: 4),
          Text(
            'Jawaban benar: ${q.options[q.answerIndex]}',
            style: const TextStyle(color: okGreen, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            '💡 ${q.explanation}',
            style: const TextStyle(fontSize: 13, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
