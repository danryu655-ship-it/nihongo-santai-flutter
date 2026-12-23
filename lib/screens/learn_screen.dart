import 'dart:math';

import 'package:flutter/material.dart';

import '../data/konbini.dart';
import '../data/lessons.dart';
import '../data/quiz.dart';
import '../data/dictionary.dart';
import '../data/english.dart';
import '../data/indonesian.dart';
import '../data/grammar_extra.dart';
import '../data/kanji.dart';
import '../services/store.dart';
import '../widgets.dart';
import 'lesson_player.dart';
import 'flashcard_screen.dart';
import 'quiz_view.dart';
import 'materi_screen.dart';
import 'english_materi_screen.dart';
import 'indonesian_materi_screen.dart';
import 'mock_test_screen.dart';
import 'quest_screen.dart';
import '../data/ui_strings.dart';

class LearnScreen extends StatefulWidget {
  const LearnScreen({super.key, required this.state});

  final AppState state;

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  String _view = 'hub'; // hub | lessons | konbini | quiz-moji | quiz-bunpou | kursus | progres | materi

  bool _isUnlocked(int globalIndex) {
    if (globalIndex == 0) return true;
    return widget.state.done.containsKey(lessons[globalIndex - 1].id);
  }

  bool _levelUnlocked(String levelId) {
    final idx = levels.indexWhere((l) => l.id == levelId);
    if (idx <= 0) return true;
    final prev = levels[idx - 1].id;
    return lessons
        .where((l) => l.level == prev)
        .every((l) => widget.state.done.containsKey(l.id));
  }

  bool _levelDone(String levelId) {
    return lessons
        .where((l) => l.level == levelId)
        .every((l) => widget.state.done.containsKey(l.id));
  }

  @override
  Widget build(BuildContext context) {
    switch (_view) {
      case 'lessons':
        return _lessonsView();
      case 'konbini':
        return _konbiniView();
      case 'quiz-moji':
        return QuizView(
          state: widget.state,
          onBack: () => setState(() => _view = 'hub'),
          title: tr('moji_goi'),
          questions: travelQuiz,
        );
      case 'quiz-bunpou':
        return QuizView(
          state: widget.state,
          onBack: () => setState(() => _view = 'hub'),
          title: tr('bunpou'),
          questions: _bunpouQuestions(),
          saveBest: false,
        );
      case 'quiz-en-vocab':
        return QuizView(
          state: widget.state,
          onBack: () => setState(() => _view = 'hub'),
          title: tr('eng_vocab'),
          questions: englishQuizVocab,
          saveBest: false,
        );
      case 'quiz-en-grammar':
        return QuizView(
          state: widget.state,
          onBack: () => setState(() => _view = 'hub'),
          title: tr('eng_grammar'),
          questions: englishQuizGrammar,
          saveBest: false,
        );
      case 'quiz-id-vocab':
        return QuizView(
          state: widget.state,
          onBack: () => setState(() => _view = 'hub'),
          title: tr('id_vocab'),
          questions: indonesianQuizVocab,
          saveBest: false,
        );
      case 'quiz-id-phrases':
        return QuizView(
          state: widget.state,
          onBack: () => setState(() => _view = 'hub'),
          title: tr('id_phrases'),
          questions: indonesianQuizPhrases,
          saveBest: false,
        );
      case 'materi-en':
        return EnglishMateriScreen(
          state: widget.state,
          onBack: () => setState(() => _view = 'hub'),
        );
      case 'materi-id':
        return IndonesianMateriScreen(
          state: widget.state,
          onBack: () => setState(() => _view = 'hub'),
        );
      case 'kursus':
        return _kursusView();
      case 'progres':
        return _progresView();
      case 'materi':
        return MateriScreen(
          state: widget.state,
          onBack: () => setState(() => _view = 'hub'),
        );
      case 'mock':
        return MockTestScreen(
          state: widget.state,
          onBack: () => setState(() => _view = 'hub'),
        );
      case 'mock-jft':
        return MockTestScreen(
          state: widget.state,
          exam: 'jft',
          onBack: () => setState(() => _view = 'hub'),
        );
      default:
        return _hubView();
    }
  }

  /// Hub Belajar ala Goukaku: header ilustrasi + grid 2x2 + Latihan Soal.
  Widget _hubView() {
    final dark = widget.state.softDark;
    final isEn = widget.state.learnLang == 'en';
    final isId = widget.state.learnLang == 'id';
    final cardBg = dark ? const Color(0xFF282624) : const Color(0xFFE8ECF1);
    final creamBg = dark ? const Color(0xFF2E2A24) : const Color(0xFFF5EFE3);
    final ink = dark ? const Color(0xFFEAE5DC) : const Color(0xFF1F2A37);
    final sub = dark ? const Color(0xFFB3ACA0) : const Color(0xFF5B6B7C);
    const kursusBg = Color(0xFF3D5A73);
    const amber = Color(0xFFE8C87A);

    void openFlashcard() {
      if (isId) {
        final cards = (List.of(indonesianVocab)..shuffle())
            .take(10)
            .map(
              (e) => FlashcardItem(kanjiOrKana: e.id, romaji: e.en, arti: e.jp),
            )
            .toList();
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => FlashcardScreen(
              kategori: tr('id_vocab'),
              customCards: cards,
            ),
          ),
        );
        return;
      }
      if (isEn) {
        final cards = (List.of(englishVocab)..shuffle())
            .take(10)
            .map(
              (e) => FlashcardItem(
                kanjiOrKana: e.en,
                romaji: e.jp ?? e.type,
                arti: e.id,
              ),
            )
            .toList();
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                FlashcardScreen(kategori: tr('eng_words'), customCards: cards),
          ),
        );
        return;
      }
      final cards = (List.of(dictionary)..shuffle())
          .take(10)
          .map(
            (e) => FlashcardItem(
              kanjiOrKana: e.japanese,
              romaji: e.romaji,
              arti: e.indonesian,
            ),
          )
          .toList();
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              FlashcardScreen(kategori: tr('daily_vocab'), customCards: cards),
        ),
      );
    }

    return ListView(
      padding: navScrollPadding(context),
      children: [
        // --- Header: judul di atas, ilustrasi utuh selebar kartu ---
        // Dulu gambar dipotong BoxFit.cover di panel samping (hanya
        // setengah orang yang kelihatan). Sekarang gambar tampil utuh
        // selebar kartu dengan BoxFit.fitWidth — kedua murid kelihatan.
        Container(
          decoration: BoxDecoration(
            color: dark ? const Color(0xFF282624) : const Color(0xFFE3EAF2),
            borderRadius: BorderRadius.circular(28),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tr('nav_learn'),
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: ink,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      isId
                          ? tr('learn_id_desc')
                          : isEn
                          ? tr('learn_en_desc')
                          : tr('learn_jp_desc'),
                      style: TextStyle(fontSize: 13.5, color: sub),
                    ),
                  ],
                ),
              ),
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(28),
                  bottomRight: Radius.circular(28),
                ),
                child: AspectRatio(
                  aspectRatio: 16 / 10,
                  child: Image.asset(
                    'assets/images/belajar-hero.jpg',
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        // --- Pilihan bahasa belajar: Jepang / Inggris / Indonesia ---
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Expanded(
                child: _langPill(
                  label: tr('lang_jp'),
                  active: !isEn && !isId,
                  onTap: () => widget.state.setLearnLang('jp'),
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: _langPill(
                  label: tr('lang_en'),
                  active: isEn,
                  onTap: () => widget.state.setLearnLang('en'),
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: _langPill(
                  label: tr('lang_id'),
                  active: isId,
                  onTap: () => widget.state.setLearnLang('id'),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        // --- Proses Penguasaan (khusus jalur Jepang) ---
        if (!isEn && !isId) ...[
          _masteryPanel(cardBg: cardBg, ink: ink, sub: sub),
          const SizedBox(height: 14),
        ],
        // --- Grid 2x2 ---
        Row(
          children: [
            Expanded(
              child: _goukakuCard(
                bg: cardBg,
                ink: ink,
                sub: sub,
                jp: isId
                    ? 'ID'
                    : isEn
                    ? 'EN'
                    : '暗記',
                emoji: '🃏',
                title: tr('flashcard'),
                subtitle: isId
                    ? tr('flashcard_desc_id')
                    : isEn
                    ? tr('flashcard_desc_en')
                    : tr('flashcard_desc_jp'),
                darkCard: false,
                onTap: openFlashcard,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _goukakuCard(
                bg: cardBg,
                ink: ink,
                sub: sub,
                jp: isId
                    ? 'ID'
                    : isEn
                    ? 'EN'
                    : '教材',
                emoji: '📖',
                title: tr('materi'),
                subtitle: isId
                    ? tr('materi_desc_id')
                    : isEn
                    ? tr('materi_desc_en')
                    : tr('materi_desc_jp'),
                darkCard: false,
                onTap: () => setState(
                  () => _view = isId
                      ? 'materi-id'
                      : isEn
                      ? 'materi-en'
                      : 'materi',
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: isId
                  ? _goukakuCard(
                      bg: kursusBg,
                      ink: Colors.white,
                      sub: Colors.white70,
                      jp: tr('quiz_title'),
                      emoji: '✏️',
                      title: tr('quiz_id'),
                      subtitle: tr('quiz_id_desc'),
                      darkCard: true,
                      jpColor: amber,
                      onTap: () => setState(() => _view = 'quiz-id-vocab'),
                    )
                  : isEn
                  ? _goukakuCard(
                      bg: kursusBg,
                      ink: Colors.white,
                      sub: Colors.white70,
                      jp: tr('test_title'),
                      emoji: '🎯',
                      title: tr('mock_english'),
                      subtitle: tr('mock_english_desc'),
                      darkCard: true,
                      jpColor: amber,
                      onTap: () => setState(() => _view = 'mock'),
                    )
                  : _goukakuCard(
                      bg: kursusBg,
                      ink: Colors.white,
                      sub: Colors.white70,
                      jp: '目標',
                      emoji: '⛰️',
                      title: tr('course'),
                      subtitle: tr('course_desc'),
                      darkCard: true,
                      jpColor: amber,
                      onTap: () => setState(() => _view = 'kursus'),
                    ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _goukakuCard(
                bg: creamBg,
                ink: ink,
                sub: sub,
                jp: tr('progress_title'),
                emoji: '🏅',
                title: 'MyGoukaku',
                subtitle: isId
                    ? tr('prog_desc_id')
                    : isEn
                    ? tr('prog_desc_en')
                    : tr('prog_desc_jp'),
                darkCard: false,
                onTap: () => setState(() => _view = 'progres'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),
        // --- Quest (ala video kuis hewan 60SecLessons) ---
        Text(
          tr('quest'),
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: ink,
          ),
        ),
        const SizedBox(height: 10),
        _latihanRow(
          bg: cardBg,
          ink: ink,
          sub: sub,
          jp: 'JP',
          emoji: '🎯',
          title: tr('quest'),
          subtitle: tr('quest_desc'),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => QuestListScreen(state: widget.state),
            ),
          ),
        ),
        const SizedBox(height: 22),
        // --- Latihan Soal ---
        Text(
          tr('practice'),
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: ink,
          ),
        ),
        const SizedBox(height: 10),
        if (isId) ...[
          _latihanRow(
            bg: cardBg,
            ink: ink,
            sub: sub,
            jp: 'ID',
            emoji: '✏️',
            title: tr('id_vocab'),
            subtitle: tr('practice_id_vocab_desc'),
            onTap: () => setState(() => _view = 'quiz-id-vocab'),
          ),
          const SizedBox(height: 10),
          _latihanRow(
            bg: cardBg,
            ink: ink,
            sub: sub,
            jp: 'ID',
            emoji: '💬',
            title: tr('id_phrases'),
            subtitle: tr('practice_id_phrase_desc'),
            onTap: () => setState(() => _view = 'quiz-id-phrases'),
          ),
        ] else if (isEn) ...[
          _latihanRow(
            bg: cardBg,
            ink: ink,
            sub: sub,
            jp: 'EN',
            emoji: '✏️',
            title: tr('practice_en_vocab'),
            subtitle: tr('practice_en_vocab_desc'),
            onTap: () => setState(() => _view = 'quiz-en-vocab'),
          ),
          const SizedBox(height: 10),
          _latihanRow(
            bg: cardBg,
            ink: ink,
            sub: sub,
            jp: 'EN',
            emoji: '🧩',
            title: tr('practice_en_grammar'),
            subtitle: tr('practice_en_grammar_desc'),
            onTap: () => setState(() => _view = 'quiz-en-grammar'),
          ),
          const SizedBox(height: 10),
          _latihanRow(
            bg: cardBg,
            ink: ink,
            sub: sub,
            jp: tr('test_title'),
            emoji: '🎯',
            title: tr('mock_test_english'),
            subtitle: widget.state.mockBestEn > 0
                ? 'Ujian tiruan 30 menit • skor terbaik ${widget.state.mockBestEn}/100'
                : tr('mock_test_english_desc'),
            onTap: () => setState(() => _view = 'mock'),
          ),
        ] else ...[
          _latihanRow(
            bg: cardBg,
            ink: ink,
            sub: sub,
            jp: '文字・語彙',
            emoji: '✏️',
            title: tr('moji_goi'),
            subtitle: '10 soal: kanji, kosakata, pemakaian kata',
            onTap: () => setState(() => _view = 'quiz-moji'),
          ),
          const SizedBox(height: 10),
          _latihanRow(
            bg: cardBg,
            ink: ink,
            sub: sub,
            jp: '文法',
            emoji: '🧩',
            title: tr('bunpou'),
            subtitle: '10 soal: tata bahasa dan susunan kalimat',
            onTap: () => setState(() => _view = 'quiz-bunpou'),
          ),
          const SizedBox(height: 10),
          _latihanRow(
            bg: cardBg,
            ink: ink,
            sub: sub,
            jp: '模擬試験',
            emoji: '🎯',
            title: tr('mock_test_jlpt'),
            subtitle: widget.state.mockBest > 0
                ? 'Ujian tiruan 40 menit • skor terbaik ${widget.state.mockBest}/180'
                : tr('mock_test_jlpt_desc'),
            onTap: () => setState(() => _view = 'mock'),
          ),
          const SizedBox(height: 10),
          _latihanRow(
            bg: cardBg,
            ink: ink,
            sub: sub,
            jp: 'JFT-Basic',
            emoji: '🏭',
            title: tr('mock_jft'),
            subtitle: widget.state.mockBestJft > 0
                ? 'Simulasi 60 menit • skor terbaik ${widget.state.mockBestJft}/250'
                : tr('mock_jft_desc'),
            onTap: () => setState(() => _view = 'mock-jft'),
          ),
        ],
      ],
    );
  }

  /// Tombol pil untuk pilihan bahasa belajar (Jepang/Inggris).
  Widget _langPill({
    required String label,
    required bool active,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: active ? brand : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: active ? Colors.white : null,
            ),
          ),
        ),
      ),
    );
  }

  /// Kartu grid ala Goukaku: ikon bulat + panah bulat, label JP, judul, subjudul.
  Widget _goukakuCard({
    required Color bg,
    required Color ink,
    required Color sub,
    required String jp,
    required String emoji,
    required String title,
    required String subtitle,
    required bool darkCard,
    Color? jpColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: darkCard
                        ? Colors.white.withValues(alpha: 0.15)
                        : Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(emoji, style: const TextStyle(fontSize: 24)),
                  ),
                ),
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: darkCard ? Colors.white : const Color(0xFF3D5A73),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.arrow_forward,
                    size: 18,
                    color: darkCard ? const Color(0xFF3D5A73) : Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              jp,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: jpColor ?? sub,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: ink,
              ),
            ),
            const SizedBox(height: 4),
            Text(subtitle, style: TextStyle(fontSize: 13, color: sub)),
          ],
        ),
      ),
    );
  }

  /// Baris Latihan Soal ala Goukaku: ikon bulat + teks + panah bulat.
  Widget _latihanRow({
    required Color bg,
    required Color ink,
    required Color sub,
    required String jp,
    required String emoji,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(emoji, style: const TextStyle(fontSize: 26)),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    jp,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: sub,
                    ),
                  ),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: ink,
                    ),
                  ),
                  Text(subtitle, style: TextStyle(fontSize: 13, color: sub)),
                ],
              ),
            ),
            Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(
                color: Color(0xFF3D5A73),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_forward,
                size: 18,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Rencana kursus: progres tiap level N5–N1 (data pelajaran yang sudah ada).
  Widget _kursusView() {
    return ListView(
      padding: navScrollPadding(context),
      children: [
        Row(
          children: [
            IconButton(
              onPressed: () => setState(() => _view = 'hub'),
              icon: const Icon(Icons.arrow_back),
            ),
            Text(
              tr('course'),
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        Text(
          tr('course_long_desc'),
          style: TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 12),
        for (final lv in levels) ...[
          AppCard(
            onTap: () => setState(() => _view = 'lessons'),
            child: Row(
              children: [
                Text(lv.icon, style: const TextStyle(fontSize: 28)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${lv.id} — ${lv.description}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      LinearProgressIndicator(
                        value: _levelProgress(lv.id),
                        backgroundColor: Colors.grey.shade300,
                        color: brand,
                        minHeight: 8,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${_levelDoneCount(lv.id)}/${lessons.where((l) => l.level == lv.id).length} selesai'
                        '${_levelDone(lv.id)
                            ? tr('master_suffix')
                            : _levelUnlocked(lv.id)
                            ? ''
                            : tr('locked_suffix')}',
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: Colors.grey),
              ],
            ),
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }

  double _levelProgress(String levelId) {
    final total = lessons.where((l) => l.level == levelId).length;
    if (total == 0) return 0;
    return _levelDoneCount(levelId) / total;
  }

  int _levelDoneCount(String levelId) {
    return lessons
        .where((l) => l.level == levelId && widget.state.done.containsKey(l.id))
        .length;
  }

  /// Progres belajar (dulu kartu progres di hub): level, XP, streak, pelajaran, skor kuis.
  /// Panel Proses Penguasaan: bar Pelajaran / Kotoba / Bunpou / Kanji
  /// dari data hafal & pelajaran selesai yang sudah tersimpan.
  Widget _masteryPanel({
    required Color cardBg,
    required Color ink,
    required Color sub,
  }) {
    final s = widget.state;
    final kotobaHafal =
        dictionary.where((w) => s.isKosakataHafal(w.japanese)).length;
    final bunpouLessons = lessons.where((l) => l.grammarId != null).toList();
    final bunpouDone =
        bunpouLessons.where((l) => s.done.containsKey(l.id)).length;
    final kanjiHafal =
        kanjiCards.where((k) => s.isKanjiHafal(k.kanji)).length;
    final levelText = [
      for (final lvl in ['N5', 'N4', 'N3', 'N2', 'N1'])
        '$lvl ${lessons.where((l) => l.level == lvl && s.done.containsKey(l.id)).length}'
            '/${lessons.where((l) => l.level == lvl).length}',
    ].join('  •  ');
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            tr('mastery_progress'),
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: ink,
            ),
          ),
          const SizedBox(height: 12),
          _masteryRow(tr('lessons'), s.lessonsDone, lessons.length, ink, sub),
          _masteryRow(
              tr('kotoba_label'), kotobaHafal, dictionary.length, ink, sub),
          _masteryRow(
              tr('bunpou'), bunpouDone, bunpouLessons.length, ink, sub),
          _masteryRow(tr('kanji'), kanjiHafal, kanjiCards.length, ink, sub),
          const SizedBox(height: 4),
          Text(levelText, style: TextStyle(fontSize: 12, color: sub)),
        ],
      ),
    );
  }

  Widget _masteryRow(
      String label, int done, int total, Color ink, Color sub) {
    final pct = total == 0 ? 0 : (done * 100 / total).round();
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: ink),
                ),
              ),
              Text(
                '$done/$total  •  $pct%',
                style: TextStyle(fontSize: 12.5, color: sub),
              ),
            ],
          ),
          const SizedBox(height: 5),
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: total == 0 ? 0 : done / total),
            duration: const Duration(milliseconds: 700),
            curve: Curves.easeOut,
            builder: (context, value, _) => LinearProgressIndicator(
              value: value,
              backgroundColor: sub.withValues(alpha: 0.18),
              color: brand,
              minHeight: 8,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _progresView() {
    final s = widget.state;
    return ListView(
      padding: navScrollPadding(context),
      children: [
        Row(
          children: [
            IconButton(
              onPressed: () => setState(() => _view = 'hub'),
              icon: const Icon(Icons.arrow_back),
            ),
            const Text(
              'MyGoukaku',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        AppCard(
          color: brandLight,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Level ${s.level}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 6),
              LinearProgressIndicator(
                value: s.xpIntoLevel / 100,
                backgroundColor: Colors.white,
                color: brand,
                minHeight: 8,
                borderRadius: BorderRadius.circular(4),
              ),
              const SizedBox(height: 6),
              Text(
                '${s.xpIntoLevel} / 100 XP ke level ${s.level + 1} • '
                'Streak 🔥 ${s.streak} hari • ${s.lessonsDone}/${lessons.length} pelajaran',
                style: const TextStyle(fontSize: 13),
              ),
              const SizedBox(height: 6),
              Text(
                'Skor terbaik Kuis Travel N5: ${s.quizBest} / 10',
                style: const TextStyle(fontSize: 13),
              ),
              if (s.mockBest > 0) ...[
                const SizedBox(height: 6),
                Text(
                  'Skor terbaik Mock Test N5: ${s.mockBest} / 180',
                  style: const TextStyle(fontSize: 13),
                ),
              ],
              if (s.mockBestEn > 0) ...[
                const SizedBox(height: 6),
                Text(
                  'Skor terbaik Mock Test English: ${s.mockBestEn} / 100',
                  style: const TextStyle(fontSize: 13),
                ),
              ],
              const SizedBox(height: 6),
              Text(
                tr('course_how') +
                tr('course_hearts') +
                tr('course_xp'),
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        _masteryPanel(
          cardBg: s.softDark
              ? const Color(0xFF282624)
              : const Color(0xFFE8ECF1),
          ink: s.softDark
              ? const Color(0xFFEAE5DC)
              : const Color(0xFF1F2A37),
          sub: s.softDark
              ? const Color(0xFFB3ACA0)
              : const Color(0xFF5B6B7C),
        ),
      ],
    );
  }

  /// 10 soal Bunpou acak dari bank soal tata bahasa (mc & fill saja).
  List<QuizQuestion> _bunpouQuestions() {
    final rnd = Random();
    final pool = <QuizQuestion>[];
    for (final list in allGrammarQuestions.values) {
      for (final g in list) {
        if ((g.type == 'mc' || g.type == 'fill') &&
            g.options != null &&
            g.answerIndex != null) {
          pool.add(
            QuizQuestion(
              question: g.type == 'mc'
                  ? (g.question ?? '')
                  : (g.sentence ?? ''),
              options: g.options!,
              answerIndex: g.answerIndex!,
            ),
          );
        }
      }
    }
    pool.shuffle(rnd);
    return pool.take(10).toList();
  }

  Widget _lessonsView() {
    return ListView(
      padding: navScrollPadding(context),
      children: [
        Row(
          children: [
            IconButton(
              onPressed: () => setState(() => _view = 'hub'),
              icon: const Icon(Icons.arrow_back),
            ),
            Text(
              tr('lessons'),
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        for (final lv in levels) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(2, 14, 2, 6),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    '${lv.icon} ${lv.id} — ${lv.description}',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: brand,
                    ),
                  ),
                ),
                if (_levelDone(lv.id))
                  Chip(
                    label: Text(tr('master_label'), style: TextStyle(fontSize: 11)),
                    backgroundColor: Colors.white,
                    visualDensity: VisualDensity.compact,
                  )
                else if (!_levelUnlocked(lv.id))
                  Text(
                    tr('locked_prev'),
                    style: TextStyle(fontSize: 11, color: Colors.grey),
                  ),
              ],
            ),
          ),
          for (final l in lessons.where((x) => x.level == lv.id)) _lessonRow(l),
        ],
      ],
    );
  }

  Widget _lessonRow(Lesson l) {
    final idx = lessons.indexOf(l);
    final locked = !_isUnlocked(idx);
    final doneScore = widget.state.done[l.id];
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: AppCard(
        color: locked ? Colors.grey.shade100 : Colors.white,
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: brandLight,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(l.icon, style: const TextStyle(fontSize: 22)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '${l.track} • ${l.description}',
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  if (l.intro != null)
                    Text(
                      tr('lesson_intro'),
                      style: TextStyle(fontSize: 11, color: brand),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            if (doneScore != null)
              Chip(
                label: Text(
                  tr('score_done', {'done': doneScore}),
                  style: const TextStyle(fontSize: 11),
                ),
                backgroundColor: const Color(0xFFDCFCE7),
                visualDensity: VisualDensity.compact,
              )
            else if (locked)
              const Text('🔒', style: TextStyle(fontSize: 18))
            else
              ElevatedButton(
                onPressed: () async {
                  await Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) =>
                          LessonPlayerPage(lesson: l, state: widget.state),
                    ),
                  );
                  setState(() {});
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: brand,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                ),
                child: Text(tr('start')),
              ),
          ],
        ),
      ),
    );
  }

  Widget _konbiniView() {
    final doneCount = widget.state.konbiniDone.length;
    final badge = doneCount >= 30
        ? tr('badge_30')
        : doneCount >= 20
        ? tr('badge_20')
        : doneCount >= 10
        ? tr('badge_10')
        : tr('badge_10_hint');
    final cats = <String>[];
    for (final item in konbiniItems) {
      if (!cats.contains(item.category)) cats.add(item.category);
    }
    return ListView(
      padding: navScrollPadding(context),
      children: [
        Row(
          children: [
            IconButton(
              onPressed: () => setState(() => _view = 'hub'),
              icon: const Icon(Icons.arrow_back),
            ),
            Text(
              tr('konbini'),
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        AppCard(
          color: brandLight,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                tr('konbini_done', {'done': doneCount}),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              LinearProgressIndicator(
                value: doneCount / 33,
                backgroundColor: Colors.white,
                color: brand,
                minHeight: 8,
                borderRadius: BorderRadius.circular(4),
              ),
              const SizedBox(height: 6),
              Text(badge, style: const TextStyle(fontSize: 13)),
            ],
          ),
        ),
        for (final c in cats) ...[
          SectionTitle(c, icon: '🏪'),
          for (var i = 0; i < konbiniItems.length; i++)
            if (konbiniItems[i].category == c)
              CheckboxListTile(
                value: widget.state.konbiniDone.contains(i),
                onChanged: (_) {
                  widget.state.toggleKonbini(i);
                  setState(() {});
                },
                title: Text(
                  konbiniItems[i].japanese,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  '${konbiniItems[i].romaji} • ${konbiniItems[i].indonesian}',
                ),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
                dense: true,
              ),
        ],
      ],
    );
  }
}

// ---------------- Kuis Travel N5 ----------------
