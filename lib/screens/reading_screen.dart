import 'package:flutter/material.dart';

import '../data/reading_stories.dart';
import '../data/ui_strings.dart';
import '../services/school_sync.dart';
import '../services/store.dart';
import '../services/tts_service.dart';
import '../widgets.dart';

/// Cerita Bacaan: cerita pendek N5 dengan furigana, terjemahan,
/// tombol dengar per kalimat, dan kuis pemahaman di akhir.
class ReadingScreen extends StatelessWidget {
  const ReadingScreen({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tr('reading_stories_count'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final story in readingStories) ...[
            AppCard(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      _StoryReaderScreen(state: state, story: story),
                ),
              ),
              child: Row(
                children: [
                  Text(story.emoji, style: const TextStyle(fontSize: 32)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          story.titleJp,
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          '${story.titleId} • ${story.level} • '
                          '${tr('sentences_count', {'n': story.sentences.length})}',
                          style:
                              const TextStyle(color: Colors.grey, fontSize: 13),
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
      ),
    );
  }
}

class _StoryReaderScreen extends StatefulWidget {
  const _StoryReaderScreen({required this.state, required this.story});

  final AppState state;
  final ReadingStory story;

  @override
  State<_StoryReaderScreen> createState() => _StoryReaderScreenState();
}

class _StoryReaderScreenState extends State<_StoryReaderScreen> {
  bool _showTranslation = false;
  late final List<int?> _picked =
      List<int?>.filled(widget.story.questions.length, null);
  bool _rewarded = false;

  Future<void> _speak(String text) async {
    final ok = await TtsService.instance.speak(text);
    if (!mounted) return;
    if (!ok) showMsg(context, tr('tts_missing'));
  }

  void _answer(int qIndex, int optionIndex) {
    if (_picked[qIndex] != null) return;
    setState(() => _picked[qIndex] = optionIndex);
    if (_picked.every((p) => p != null) && !_rewarded) {
      _rewarded = true;
      final score = _score;
      if (score > 0) widget.state.addXp(score * 2);
      // Kuis cerita selesai — kirim snapshot progres ke Sekolah.
      SchoolSyncService.instance.syncNow(widget.state);
    }
  }

  int get _score {
    var n = 0;
    for (var i = 0; i < widget.story.questions.length; i++) {
      if (_picked[i] == widget.story.questions[i].answerIndex) n++;
    }
    return n;
  }

  bool get _quizDone => _picked.every((p) => p != null);

  @override
  Widget build(BuildContext context) {
    final story = widget.story;
    return Scaffold(
      appBar: AppBar(title: Text('${story.emoji} ${story.titleId}')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            story.titleJp,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            '${story.level} • ${tr('sentences_count', {'n': story.sentences.length})}',
            style: const TextStyle(color: Colors.grey, fontSize: 13),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => setState(
                      () => _showTranslation = !_showTranslation),
                  icon: Icon(_showTranslation
                      ? Icons.visibility_off
                      : Icons.visibility),
                  label: Text(tr(_showTranslation
                      ? 'hide_translation'
                      : 'show_translation')),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => _speak(
                      story.sentences.map((s) => s.japanese).join(' ')),
                  icon: const Icon(Icons.volume_up),
                  label: Text(tr('listen_all')),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          for (final sentence in story.sentences) ...[
            AppCard(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _furiganaText(sentence.segments),
                        if (_showTranslation) ...[
                          const SizedBox(height: 6),
                          Text(
                            sentence.indonesian,
                            style: const TextStyle(
                                color: Colors.grey, fontSize: 14),
                          ),
                        ],
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => _speak(sentence.japanese),
                    icon: const Icon(Icons.volume_up),
                    tooltip: tr('listen'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 8),
          Text(
            tr('comprehension_quiz'),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          for (var qi = 0; qi < story.questions.length; qi++) ...[
            _questionCard(qi),
            const SizedBox(height: 10),
          ],
          if (_quizDone) ...[
            const SizedBox(height: 4),
            AppCard(
              color: brandLight,
              child: Text(
                '${tr('quiz_result', {
                      'score': _score,
                      'total': story.questions.length
                    })}'
                '${_score > 0 ? ' • ${tr('xp_earned', {'n': _score * 2})}' : ''}',
                textAlign: TextAlign.center,
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ],
      ),
    );
  }

  Widget _questionCard(int qi) {
    final q = widget.story.questions[qi];
    final picked = _picked[qi];
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '${qi + 1}. ${q.question}',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          for (var oi = 0; oi < q.options.length; oi++) ...[
            _optionButton(qi, oi, picked),
            if (oi < q.options.length - 1) const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }

  Widget _optionButton(int qi, int oi, int? picked) {
    final q = widget.story.questions[qi];
    final isAnswer = oi == q.answerIndex;
    Color? bg;
    if (picked != null && isAnswer) {
      bg = Colors.green.withValues(alpha: 0.18);
    } else if (picked == oi && !isAnswer) {
      bg = Colors.red.withValues(alpha: 0.18);
    }
    return OutlinedButton(
      onPressed: picked == null ? () => _answer(qi, oi) : null,
      style: OutlinedButton.styleFrom(
        backgroundColor: bg,
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      ),
      child: Text(q.options[oi], style: const TextStyle(fontSize: 15)),
    );
  }

  /// Kalimat Jepang dengan furigana kecil di atas segmen berkanji.
  Widget _furiganaText(List<StorySegment> segments) {
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.end,
      children: [
        for (final s in segments)
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: 14,
                child: Text(
                  s.furigana,
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ),
              Text(s.text, style: const TextStyle(fontSize: 20, height: 1.25)),
            ],
          ),
      ],
    );
  }
}
