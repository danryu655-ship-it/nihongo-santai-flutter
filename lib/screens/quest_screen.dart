import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import '../data/quests.dart';
import '../services/school_sync.dart';
import '../services/store.dart';
import '../services/tts_service.dart';
import '../widgets.dart';
import '../data/ui_strings.dart';

/// Daftar quest. Quest berikutnya tinggal ditambah di `allQuests`.
class QuestListScreen extends StatelessWidget {
  const QuestListScreen({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final dark = state.softDark;
    final bg = dark ? const Color(0xFF1C1B1A) : const Color(0xFFF7F5F0);
    final ink = dark ? const Color(0xFFEAE5DC) : const Color(0xFF1F2A37);
    final sub = dark ? const Color(0xFFB3ACA0) : const Color(0xFF5B6B7C);
    final cardBg = dark ? const Color(0xFF282624) : Colors.white;
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: brand,
        foregroundColor: Colors.white,
        title: Text(tr('quest')),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: allQuests.length,
        itemBuilder: (context, i) {
          final q = allQuests[i];
          final best = state.questBest[q.id];
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => QuestRunnerScreen(state: state, quest: q),
                ),
              ),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: const BoxDecoration(
                        color: Color(0xFFE8ECF1),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          q.emoji,
                          style: const TextStyle(fontSize: 28),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            q.title,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: ink,
                            ),
                          ),
                          Text(q.subtitle, style: TextStyle(color: sub)),
                          const SizedBox(height: 4),
                          Text(
                            best == null
                                ? '${q.questionCount} soal • +${q.xp} XP'
                                : 'Skor terbaik: $best/${q.questionCount} • +${q.xp} XP',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: best == null ? sub : Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: Colors.grey),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Satu quest berjalan — ala video: gambar hewan + kata Inggris di atas,
/// 3 pilihan jawaban hiragana/katakana + romaji, bilah progres soal 1/8 s.d. 8/8,
/// jawaban benar hijau + centang, audio "Kore wa nan desu ka?" lalu kata
/// benar diucapkan dua kali.
class QuestRunnerScreen extends StatefulWidget {
  const QuestRunnerScreen({
    super.key,
    required this.state,
    required this.quest,
  });

  final AppState state;
  final Quest quest;

  @override
  State<QuestRunnerScreen> createState() => _QuestRunnerScreenState();
}

class _QuestRunnerScreenState extends State<QuestRunnerScreen> {
  late final List<List<QuestItem>> _options;
  int _qi = 0;
  int _score = 0;
  int _picked = -1; // indeks opsi yang diketuk, -1 = belum jawab
  bool _done = false;

  @override
  void initState() {
    super.initState();
    final rnd = Random();
    final n = widget.quest.items.length;
    _options = List.generate(n, (i) {
      final pool = <QuestItem>[
        widget.quest.items[i],
        widget.quest.items[(i + 1) % n],
        widget.quest.items[(i + 3) % n],
      ];
      pool.shuffle(rnd);
      return pool;
    });
    _askQuestion();
  }

  QuestItem get _current => widget.quest.items[_qi];

  Future<void> _askQuestion() async {
    await TtsService.instance.speak('Kore wa nan desu ka?');
  }

  void _answer(int idx) {
    if (_picked != -1) return;
    final correct = _options[_qi][idx] == _current;
    setState(() {
      _picked = idx;
      if (correct) _score++;
    });
    if (correct) {
      // Seperti di video: kata benar diucapkan dua kali.
      unawaited(TtsService.instance.speak('${_current.jp}。${_current.jp}'));
    }
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (!mounted) return;
      if (_qi + 1 < widget.quest.items.length) {
        setState(() {
          _qi++;
          _picked = -1;
        });
        _askQuestion();
      } else {
        widget.state.addXp(widget.quest.xp);
        widget.state.saveQuestResult(widget.quest.id, _score);
        // Sinkronisasi otomatis: XP quest langsung terkirim ke Sekolah.
        SchoolSyncService.instance.syncNow(widget.state);
        setState(() => _done = true);
      }
    });
  }

  void _replay() {
    setState(() {
      _qi = 0;
      _score = 0;
      _picked = -1;
      _done = false;
    });
    _askQuestion();
  }

  @override
  Widget build(BuildContext context) {
    final dark = widget.state.softDark;
    final bg = dark ? const Color(0xFF1C1B1A) : const Color(0xFFF7F5F0);
    final ink = dark ? const Color(0xFFEAE5DC) : const Color(0xFF1F2A37);
    final sub = dark ? const Color(0xFFB3ACA0) : const Color(0xFF5B6B7C);
    final total = widget.quest.items.length;
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: brand,
        foregroundColor: Colors.white,
        title: Text(widget.quest.title),
      ),
      body: _done ? _resultView(ink, sub) : _questionView(ink, sub, total),
    );
  }

  Widget _questionView(Color ink, Color sub, int total) {
    final opts = _options[_qi];
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Bilah progres ala video (Soal 1/8 s.d. 8/8).
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Soal ${_qi + 1}/$total',
                style: TextStyle(fontWeight: FontWeight.bold, color: ink),
              ),
              Text(
                tr('score', {'score': _score}),
                style: TextStyle(fontWeight: FontWeight.bold, color: ink),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: (_qi + 1) / total,
              minHeight: 8,
              backgroundColor: Colors.grey.shade300,
              valueColor: AlwaysStoppedAnimation<Color>(brand),
            ),
          ),
          const SizedBox(height: 24),
          // Kartu hewan: kata Inggris di atas (seperti di video).
          Container(
            padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
            decoration: BoxDecoration(
              color: const Color(0xFFE8ECF1),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                Text(
                  _current.en,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: ink,
                  ),
                ),
                const SizedBox(height: 12),
                Text(_current.emoji, style: const TextStyle(fontSize: 88)),
                const SizedBox(height: 12),
                TextButton.icon(
                  onPressed: _askQuestion,
                  icon: Icon(Icons.volume_up, color: brand),
                  label: Text(
                    'Kore wa nan desu ka?',
                    style: TextStyle(color: brand, fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // 3 pilihan jawaban: hiragana + romaji.
          for (var i = 0; i < opts.length; i++) ...[
            _optionButton(opts[i], i, ink, sub),
            const SizedBox(height: 12),
          ],
          if (_picked != -1)
            Text(
              _options[_qi][_picked] == _current
                  ? tr('correct')
                  : 'Jawaban benar: ${_current.jp} (${_current.romaji})',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: _options[_qi][_picked] == _current
                    ? Colors.green
                    : Colors.red,
              ),
            ),
        ],
      ),
    );
  }

  Widget _optionButton(QuestItem opt, int idx, Color ink, Color sub) {
    final answered = _picked != -1;
    final isCorrect = opt == _current;
    final isPicked = _picked == idx;
    Color? bg;
    Color border = Colors.grey.shade300;
    if (answered && isCorrect) {
      bg = Colors.green.shade100;
      border = Colors.green;
    } else if (answered && isPicked) {
      bg = Colors.red.shade100;
      border = Colors.red;
    }
    return InkWell(
      onTap: answered ? null : () => _answer(idx),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
        decoration: BoxDecoration(
          color: bg ?? Colors.white,
          border: Border.all(color: border, width: 2),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    opt.jp,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: ink,
                    ),
                  ),
                  Text(opt.romaji, style: TextStyle(color: sub)),
                ],
              ),
            ),
            if (answered && isCorrect)
              const Icon(Icons.check_circle, color: Colors.green, size: 28)
            else if (answered && isPicked)
              const Icon(Icons.cancel, color: Colors.red, size: 28),
          ],
        ),
      ),
    );
  }

  Widget _resultView(Color ink, Color sub) {
    final total = widget.quest.items.length;
    final stars = _score == total
        ? 3
        : (_score >= 6 ? 2 : (_score >= 4 ? 1 : 0));
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '⭐' * stars + '☆' * (3 - stars),
              style: const TextStyle(fontSize: 40),
            ),
            const SizedBox(height: 16),
            Text(
              tr('quest_done'),
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: ink,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              tr('your_score_slash', {'score': _score, 'total': total}),
              style: TextStyle(fontSize: 20, color: sub),
            ),
            const SizedBox(height: 8),
            Text(
              '+${widget.quest.xp} XP',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: brand,
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _replay,
              style: ElevatedButton.styleFrom(
                backgroundColor: brand,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 14,
                ),
              ),
              child: Text(tr('play_again_simple'), style: TextStyle(fontSize: 16)),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(tr('back_to_quests')),
            ),
          ],
        ),
      ),
    );
  }
}
