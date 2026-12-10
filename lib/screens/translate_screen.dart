import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/dictionary.dart';
import '../services/store.dart';
import '../services/translate_service.dart';
import '../services/tts_service.dart';
import '../widgets.dart';
import '../data/ui_strings.dart';

class TranslateScreen extends StatefulWidget {
  const TranslateScreen({super.key, required this.state});

  final AppState state;

  @override
  State<TranslateScreen> createState() => _TranslateScreenState();
}

class _TranslateScreenState extends State<TranslateScreen>
    with WidgetsBindingObserver {
  final _dictCtrl = TextEditingController();
  final _trCtrl = TextEditingController();
  List<DictEntry> _dictResults = [];
  String _trResult = '';
  String _trNote = '';
  bool _translating = false;
  bool? _online; // null = belum dicek
  TtsLang _src = TtsLang.ja;
  TtsLang _dst = TtsLang.id;
  bool _srcAuto = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _probe();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _dictCtrl.dispose();
    _trCtrl.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Aplikasi kembali ke foreground (mis. setelah pindah aplikasi /
    // hidupkan data): cek ulang koneksi supaya chip tidak merah selamanya.
    if (state == AppLifecycleState.resumed) _probe();
  }

  Future<void> _probe() async {
    if (widget.state.forceOffline) {
      setState(() => _online = false);
      return;
    }
    final ok = await probeOnline();
    if (mounted) setState(() => _online = ok);
  }

  /// Cek ulang manual lewat ketuk chip status.
  Future<void> _recheck() async {
    if (widget.state.forceOffline) return;
    setState(() => _online = null); // tampil "⏳ Mengecek koneksi…"
    await _probe();
  }

  void _onDictChanged(String q) {
    setState(() => _dictResults = searchDictionary(q));
  }

  Future<void> _doTranslate() async {
    final text = _trCtrl.text.trim();
    if (text.isEmpty) {
      setState(() {
        _trResult = '';
        _trNote = tr('type_first');
      });
      return;
    }
    setState(() {
      _translating = true;
      _trResult = '';
      _trNote = '';
    });
    String? out;
    String note;
    var onlineOk = false;
    final srcCode = _srcAuto ? 'auto' : _src.code;
    if (!widget.state.forceOffline && _online != false) {
      out = await translateOnline(text, srcCode, _dst);
      if (out != null) {
        // Bukti nyata internet jalan: terjemah online berhasil.
        onlineOk = true;
        note = tr('translated_online');
      } else {
        out = offlineTranslate(text, _dst);
        note = out == null
            ? tr('online_fail_no_dict')
            : tr('online_fail_offline');
      }
    } else {
      out = offlineTranslate(text, _dst);
      note = out == null
          ? tr('offline_mode_notfound')
          : tr('offline_result');
    }
    if (!mounted) return;
    setState(() {
      _translating = false;
      _trResult = out ?? '';
      _trNote = note;
      if (onlineOk) _online = true;
    });
  }

  Future<void> _speak(String text) async {
    final ok = await TtsService.instance.speak(text);
    if (!mounted) return;
    if (!ok) {
      showMsg(
        context,
        tr('tts_missing'),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: navScrollPadding(context),
      children: [
        _buildNetRow(),
        SectionTitle(tr('translate_online'), icon: '🌐'),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _trCtrl,
                maxLines: 3,
                minLines: 2,
                decoration: InputDecoration(
                  hintText: tr('input_hint'),
                  border: OutlineInputBorder(),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _srcAuto ? 'auto' : _src.code,
                      decoration: InputDecoration(
                        labelText: tr('from_label'),
                        border: OutlineInputBorder(),
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                      ),
                      items: [
                        DropdownMenuItem(
                            value: 'auto', child: Text(tr('auto_detect'))),
                        DropdownMenuItem(
                            value: 'ja', child: Text(tr('lang_japanese'))),
                        DropdownMenuItem(
                            value: 'id', child: Text(tr('lang_indonesian'))),
                        DropdownMenuItem(
                            value: 'en', child: Text(tr('lang_english'))),
                      ],
                      onChanged: (v) {
                        setState(() {
                          if (v == 'auto') {
                            _srcAuto = true;
                          } else {
                            _srcAuto = false;
                            _src = TtsLang.values
                                .firstWhere((e) => e.code == v);
                          }
                        });
                      },
                    ),
                  ),
                  IconButton(
                    tooltip: tr('swap_lang'),
                    onPressed: () {
                      setState(() {
                        final tmp = _dst;
                        _dst = _srcAuto ? TtsLang.ja : _src;
                        _src = tmp;
                        _srcAuto = false;
                      });
                    },
                    icon: Icon(Icons.swap_horiz, color: brand),
                  ),
                  Expanded(
                    child: DropdownButtonFormField<TtsLang>(
                      value: _dst,
                      decoration: const InputDecoration(
                        labelText: 'Ke',
                        border: OutlineInputBorder(),
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                      ),
                      items: TtsLang.values
                          .map(
                            (l) => DropdownMenuItem(
                              value: l,
                              child: Text(l.label),
                            ),
                          )
                          .toList(),
                      onChanged: (v) {
                        if (v != null) setState(() => _dst = v);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              PrimaryButton(
                label: _translating ? tr('translating') : tr('translate_btn'),
                icon: Icons.translate,
                onPressed: _translating ? null : _doTranslate,
              ),
              if (_trResult.isNotEmpty) ...[
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: brandTint(context),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: SelectableText(
                    _trResult,
                    style: const TextStyle(fontSize: 17),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    TextButton.icon(
                      onPressed: () {
                        Clipboard.setData(
                            ClipboardData(text: _trResult));
                        showMsg(context, tr('copied'));
                      },
                      icon: const Icon(Icons.copy, size: 16),
                      label: Text(tr('copy')),
                    ),
                    TextButton.icon(
                      onPressed: () => _speak(_trResult),
                      icon: const Icon(Icons.volume_up, size: 18),
                      label: Text(tr('listen')),
                    ),
                  ],
                ),
              ],
              if (_trNote.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    _trNote,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ),
            ],
          ),
        ),
        SectionTitle(tr('search_dict'), icon: '📖'),
        TextField(
          controller: _dictCtrl,
          onChanged: _onDictChanged,
          decoration: InputDecoration(
            hintText: tr('search_dict_hint'),
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          ),
        ),
        const SizedBox(height: 10),
        if (_dictCtrl.text.isEmpty)
          Text(
            tr('type_search_hint'),
            style: TextStyle(color: Colors.grey, fontSize: 13),
          )
        else if (_dictResults.isEmpty)
          Text(
            tr('not_in_dict'),
            style: TextStyle(color: Colors.grey, fontSize: 13),
          )
        else
          ..._dictResults.map(_wordCard),
        SectionTitle(tr('last_seen'), icon: '🕘'),
        _chips(
          widget.state.recents,
          emptyText: tr('none_yet'),
          star: false,
        ),
        SectionTitle(tr('favorites'), icon: '⭐'),
        _chips(
          widget.state.favs,
          emptyText: tr('fav_hint'),
          star: true,
        ),
      ],
    );
  }

  Widget _buildNetRow() {
    final forced = widget.state.forceOffline;
    final online = _online;
    final label = forced
        ? tr('offline_forced')
        : online == null
            ? tr('checking_conn')
            : online
                ? tr('online')
                : tr('offline');
    return Row(
      children: [
        InkWell(
          onTap: forced ? null : _recheck,
          borderRadius: BorderRadius.circular(16),
          child: Chip(
            label: Text(label, style: const TextStyle(fontSize: 12)),
            backgroundColor: Colors.white,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: OutlinedButton(
            onPressed: () {
              final next = !forced;
              widget.state.setForceOffline(next);
              if (next) {
                setState(() => _online = false);
              } else {
                _probe();
              }
            },
            child: Text(
              forced ? tr('turn_off_forced') : tr('force_offline'),
              style: const TextStyle(fontSize: 12),
            ),
          ),
        ),
      ],
    );
  }

  Widget _chips(List<String> keys, {required String emptyText, required bool star}) {
    if (keys.isEmpty) {
      return Text(emptyText,
          style: const TextStyle(color: Colors.grey, fontSize: 13));
    }
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: keys.map((j) {
        final e = dictionary.firstWhere(
          (x) => x.japanese == j,
          orElse: () => dictionary.first,
        );
        return ActionChip(
          label: Text(
            '${star ? '⭐ ' : ''}${e.japanese} — ${e.indonesian}',
            style: const TextStyle(fontSize: 12),
          ),
          onPressed: () {
            _dictCtrl.text = e.japanese;
            _onDictChanged(e.japanese);
          },
        );
      }).toList(),
    );
  }

  Widget _wordCard(DictEntry e) {
    final fav = widget.state.isFav(e.japanese);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  e.japanese,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              IconButton(
                tooltip: fav ? tr('remove_fav') : tr('save_fav'),
                onPressed: () {
                  widget.state.toggleFav(e.japanese);
                  setState(() {});
                },
                icon: Icon(
                  fav ? Icons.star : Icons.star_border,
                  color: fav ? Colors.amber : Colors.grey,
                ),
              ),
              IconButton(
                tooltip: tr('copy'),
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: e.japanese));
                  showMsg(context, tr('copied_text', {'text': e.japanese}));
                },
                icon: const Icon(Icons.copy, size: 20),
              ),
            ],
          ),
          Text(
            '${e.kana} • ${e.romaji}',
            style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
          ),
          const SizedBox(height: 6),
          Text('🇮🇩 ${e.indonesian}', style: const TextStyle(fontSize: 15)),
          Text('🇬🇧 ${e.english}', style: const TextStyle(fontSize: 15)),
          const SizedBox(height: 4),
          Chip(
            label: Text(
              dictionaryCategories[e.category] ?? e.category,
              style: const TextStyle(fontSize: 11),
            ),
            backgroundColor: brandLight,
            visualDensity: VisualDensity.compact,
          ),
          Row(
            children: [
              TextButton.icon(
                onPressed: () {
                  widget.state.addRecent(e.japanese);
                  _speak(e.japanese);
                },
                icon: const Icon(Icons.volume_up, size: 18),
                label: Text(tr('listen')),
              ),
              TextButton(
                onPressed: () {
                  widget.state.addRecent(e.japanese);
                  setState(() {});
                  showMsg(context, tr('mark_seen'));
                },
                child: Text(tr('mark_seen_btn')),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
