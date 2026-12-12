import 'dart:math';

import 'package:flutter/material.dart';

import '../data/ui_strings.dart';
import '../data/verb_conjugation.dart';
import '../services/school_sync.dart';
import '../services/store.dart';
import '../widgets.dart';

/// Latihan Konjugasi (Henkan): 10 soal mengubah kata kerja N5
/// ke bentuk ます・ない・た・て, pilihan ganda + penjelasan pola.
class ConjugationScreen extends StatefulWidget {
  const ConjugationScreen({super.key, required this.state});

  final AppState state;

  @override
  State<ConjugationScreen> createState() => _ConjugationScreenState();
}

class _Question {
  const _Question({
    required this.verb,
    required this.form,
    required this.options,
    required this.answerIndex,
  });

  final VerbEntry verb;

  /// 'masu' | 'nai' | 'ta' | 'te'
  final String form;
  final List<String> options;
  final int answerIndex;
}

class _ConjugationScreenState extends State<ConjugationScreen> {
  static const _forms = ['masu', 'nai', 'ta', 'te'];
  static const _total = 10;

  List<_Question> _questions = [];
  int _index = 0;
  int _score = 0;
  int? _picked;
  bool _started = false;
  bool _finished = false;

  void _start() {
    final rnd = Random();
    final verbs = [...conjugationVerbs]..shuffle(rnd);
    _questions = [
      for (final verb in verbs.take(_total)) _makeQuestion(verb, rnd),
    ];
    setState(() {
      _started = true;
      _finished = false;
      _index = 0;
      _score = 0;
      _picked = null;
    });
  }

  _Question _makeQuestion(VerbEntry verb, Random rnd) {
    final form = _forms[rnd.nextInt(_forms.length)];
    final correct = verb.formOf(form);
    // Pengecoh: bentuk lain kata kerja yang sama + bentuk sama kata lain.
    final distractors = <String>{
      for (final f in _forms)
        if (f != form) verb.formOf(f),
    }.toList()
      ..shuffle(rnd);
    final others = [...conjugationVerbs]..shuffle(rnd);
    for (final other in others) {
      if (distractors.length >= 6) break;
      final candidate = other.formOf(form);
      if (candidate != correct && !distractors.contains(candidate)) {
        distractors.add(candidate);
      }
    }
    final options = [correct, ...distractors.take(3)]..shuffle(rnd);
    return _Question(
      verb: verb,
      form: form,
      options: options,
      answerIndex: options.indexOf(correct),
    );
  }

  void _answer(int i) {
    if (_picked != null) return;
    setState(() {
      _picked = i;
      if (i == _questions[_index].answerIndex) _score++;
    });
  }

  void _next() {
    if (_index + 1 >= _questions.length) {
      if (_score > 0) widget.state.addXp(_score);
      // Latihan selesai — kirim snapshot progres ke Sekolah.
      SchoolSyncService.instance.syncNow(widget.state);
      setState(() => _finished = true);
    } else {
      setState(() {
        _index++;
        _picked = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tr('conjugation'))),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: !_started
            ? _intro()
            : _finished
                ? _result()
                : _quiz(),
      ),
    );
  }

  Widget _intro() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text('🔀', style: TextStyle(fontSize: 56),
            textAlign: TextAlign.center),
        const SizedBox(height: 16),
        Text(
          tr('conjugation_intro'),
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 24),
        FilledButton(
          onPressed: _start,
          child: Text(tr('start_practice')),
        ),
      ],
    );
  }

  Widget _result() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text('🎉', style: TextStyle(fontSize: 56),
            textAlign: TextAlign.center),
        const SizedBox(height: 16),
        Text(
          tr('quiz_result', {'score': _score, 'total': _total}),
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        if (_score > 0) ...[
          const SizedBox(height: 8),
          Text(
            tr('xp_earned', {'n': _score}),
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
        const SizedBox(height: 24),
        FilledButton(
          onPressed: _start,
          child: Text(tr('try_again')),
        ),
      ],
    );
  }

  Widget _quiz() {
    final q = _questions[_index];
    final verb = q.verb;
    return ListView(
      children: [
        Text(
          tr('question_of', {'n': _index + 1, 'total': _total}),
          style: const TextStyle(color: Colors.grey, fontSize: 13),
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(value: (_index + 1) / _total),
        const SizedBox(height: 20),
        AppCard(
          child: Column(
            children: [
              Text(
                verb.kanji,
                style:
                    const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                '${verb.kana} • ${verb.arti}',
                style: const TextStyle(color: Colors.grey, fontSize: 15),
              ),
              const SizedBox(height: 12),
              Text(
                tr('which_form', {'form': tr('form_${q.form}')}),
                style:
                    const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        for (var i = 0; i < q.options.length; i++) ...[
          _optionButton(q, i),
          const SizedBox(height: 10),
        ],
        if (_picked != null) ...[
          const SizedBox(height: 6),
          AppCard(
            color: brandLight,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _picked == q.answerIndex
                      ? tr('correct')
                      : '${verb.formOf(q.form)}',
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                Text(
                  '${verb.kanji}（${verb.kana}）— '
                  '${tr('group_label', {'n': verb.group})}\n'
                  'ます: ${verb.masu} • ない: ${verb.nai} • '
                  'た: ${verb.ta} • て: ${verb.te}'
                  '${verb.note != null ? '\n${verb.note}' : ''}',
                  style: const TextStyle(fontSize: 14),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _next,
            child: Text(_index + 1 >= _total ? tr('next') : tr('next_q')),
          ),
        ],
      ],
    );
  }

  Widget _optionButton(_Question q, int i) {
    final isAnswer = i == q.answerIndex;
    Color? bg;
    if (_picked != null && isAnswer) {
      bg = Colors.green.withValues(alpha: 0.18);
    } else if (_picked == i && !isAnswer) {
      bg = Colors.red.withValues(alpha: 0.18);
    }
    return OutlinedButton(
      onPressed: _picked == null ? () => _answer(i) : null,
      style: OutlinedButton.styleFrom(
        backgroundColor: bg,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      ),
      child: Text(q.options[i], style: const TextStyle(fontSize: 18)),
    );
  }
}
