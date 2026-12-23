import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/mock_test.dart';
import '../data/ui_strings.dart';
import '../data/wallpapers.dart';
import '../widgets.dart';

/// Semua penyimpanan aplikasi memakai prefix `nsf_`.
/// Data versi WebView lama (tbo_*/nst_*) TIDAK bisa pindah — Flutter mulai dari nol.
class AppState extends ChangeNotifier {
  AppState._(this._prefs);

  final SharedPreferences _prefs;

  static Future<AppState> load() async {
    final prefs = await SharedPreferences.getInstance();
    final s = AppState._(prefs);
    s._loadAll();
    return s;
  }

  // ---------- Progress belajar ----------
  int xp = 0;
  int streak = 0;
  String lastDay = ''; // format yyyy-m-d
  Map<String, int> done = {}; // lessonId -> skor (10)

  // ---------- Kamus / terjemah ----------
  List<String> favs = []; // kunci japanese
  List<String> recents = []; // kunci japanese, maks 8
  bool forceOffline = false;
  bool softDark = false; // default terang lembut (layar lain belum ikut palet)

  /// Skala ukuran teks seluruh aplikasi (0.85 kecil – 1.25 XL).
  double textScale = 1.0;

  /// Warna aksen aplikasi (nilai ARGB) — lihat applyAccent di widgets.dart.
  int accentValue = 0xFF4338CA;

  /// Wallpaper latar aplikasi: 'none' | id di wallpaperOptions | 'custom'.
  String wallpaper = 'none';

  /// Efek partikel di dashboard (tab Belajar): kelopak sakura, atau
  /// salju bila wallpaper Fuji aktif. Bisa dimatikan di Pengaturan.
  bool effectsEnabled = true;

  /// Path file wallpaper custom (salinan di dokumen aplikasi).
  String? customWallpaperPath;

  // ---------- Belajar ----------
  List<int> konbiniDone = []; // indeks konbiniItems
  int quizBest = 0;

  // ---------- Materi ----------
  List<String> kanjiHafal = []; // kanji yang ditandai hafal
  List<String> kosakataHafal = []; // kunci japanese yang ditandai hafal

  // ---------- Identitas siswa (Sekolah) ----------
  String? studentKey; // kunci siswa (dibuat dari nama, mis. 'budi-santoso-k7x2'), null = belum pilih
  String? studentName; // nama tampil siswa baru (diketik sendiri); null = pakai daftar siswa lama
  bool schoolPending = false; // true = ada progres yang gagal terkirim

  // ---------- Mock Test JLPT ----------
  String jlptTarget = ''; // ISO yyyy-mm-dd, '' = pakai defaultJlptTarget
  int mockBest = 0; // total terbaik /180 (mode Jepang)
  String mockBestDate = '';
  int mockBestEn = 0; // total terbaik /100 (mode Inggris)
  String mockBestEnDate = '';
  int mockBestJft = 0; // total terbaik /250 (Mock JFT-Basic)
  String mockBestJftDate = '';
  List<Map<String, dynamic>> mockHistory =
      []; // {date,total,passed,sections,lang}
  String learnLang = 'jp'; // mode belajar: 'jp' | 'en' | 'id'

  // ---------- Kana ----------
  Map<String, double> kanaProgress = {}; // huruf kana -> penguasaan 0..1

  // ---------- Quest ----------
  Map<String, int> questBest = {}; // questId -> skor terbaik

  // ---------- Jikoshoukai ----------
  Map<String, String> jikoshoukai = {}; // name, age, country, hobby, family

  int get level => xp ~/ 100 + 1;
  int get xpIntoLevel => xp % 100;
  int get lessonsDone => done.length;

  // ---------- Load ----------
  void _loadAll() {
    final prog = _json('nsf_prog_v1');
    xp = (prog['xp'] as num?)?.toInt() ?? 0;
    streak = (prog['streak'] as num?)?.toInt() ?? 0;
    lastDay = prog['lastDay'] as String? ?? '';
    final d = prog['done'];
    if (d is Map) {
      done = d.map((k, v) => MapEntry(k.toString(), (v as num).toInt()));
    }
    favs = _strList('nsf_fav');
    recents = _strList('nsf_recent');
    forceOffline = _prefs.getBool('nsf_force_offline') ?? false;
    softDark = _prefs.getBool('nsf_soft_dark') ?? false;
    textScale = _prefs.getDouble('nsf_text_scale') ?? 1.0;
    if (textScale < 0.8 || textScale > 1.3) textScale = 1.0;
    accentValue = _prefs.getInt('nsf_accent') ?? 0xFF4338CA;
    applyAccent(accentValue);
    wallpaper = _prefs.getString('nsf_wallpaper') ?? 'none';
    effectsEnabled = _prefs.getBool('nsf_effects_enabled') ?? true;
    customWallpaperPath = _prefs.getString('nsf_custom_wallpaper');
    if (customWallpaperPath != null &&
        !File(customWallpaperPath!).existsSync()) {
      customWallpaperPath = null;
    }
    if (wallpaper == 'custom' && customWallpaperPath == null) {
      wallpaper = 'none';
    }
    if (wallpaper != 'none' &&
        wallpaper != 'custom' &&
        wallpaperAsset(wallpaper) == null) {
      wallpaper = 'none';
    }

    konbiniDone = _intList('nsf_konbini_v1');
    quizBest = _prefs.getInt('nsf_quiz_best_v1') ?? 0;

    kanjiHafal = _strList('nsf_kanji_hafal');
    kosakataHafal = _strList('nsf_kosakata_hafal');

    studentKey = _prefs.getString('nsf_student_key');
    studentName = _prefs.getString('nsf_student_name');
    schoolPending = _prefs.getBool('nsf_school_pending') ?? false;

    final kp = _json('nsf_kana_progress');
    kanaProgress = kp.map(
      (k, v) =>
          MapEntry(k.toString(), (v as num).toDouble().clamp(0, 1).toDouble()),
    );

    jlptTarget = _prefs.getString('nsf_jlpt_target') ?? '';
    if (jlptTarget.isEmpty) {
      jlptTarget = defaultJlptTarget(DateTime.now());
    }
    mockBest = _prefs.getInt('nsf_mock_best') ?? 0;
    mockBestDate = _prefs.getString('nsf_mock_best_date') ?? '';
    mockBestEn = _prefs.getInt('nsf_mock_best_en') ?? 0;
    mockBestEnDate = _prefs.getString('nsf_mock_best_en_date') ?? '';
    mockBestJft = _prefs.getInt('nsf_mock_best_jft') ?? 0;
    mockBestJftDate = _prefs.getString('nsf_mock_best_jft_date') ?? '';
    learnLang = _prefs.getString('nsf_learn_lang') ?? 'jp';
    if (learnLang != 'en' && learnLang != 'id') learnLang = 'jp';
    UiStrings.lang = _prefs.getString('nsf_ui_lang') ?? 'id';
    if (UiStrings.lang != 'en' && UiStrings.lang != 'jp') {
      UiStrings.lang = 'id';
    }
    final qb = _json('nsf_quest_best');
    questBest = qb.map((k, v) => MapEntry(k, (v as num).toInt()));
    final jk = _json('nsf_jikoshoukai');
    jikoshoukai = jk.map((k, v) => MapEntry(k, v.toString()));
    final mh = _prefs.getString('nsf_mock_history');
    if (mh != null && mh.isNotEmpty) {
      try {
        final v = jsonDecode(mh);
        if (v is List) {
          mockHistory = v.whereType<Map<String, dynamic>>().toList();
        }
      } catch (_) {}
    }
  }

  Map<String, dynamic> _json(String key) {
    final raw = _prefs.getString(key);
    if (raw == null || raw.isEmpty) return {};
    try {
      final v = jsonDecode(raw);
      return v is Map<String, dynamic> ? v : {};
    } catch (_) {
      return {};
    }
  }

  List<String> _strList(String key) {
    final raw = _prefs.getString(key);
    if (raw == null) return [];
    try {
      final v = jsonDecode(raw);
      return v is List ? v.map((e) => e.toString()).toList() : [];
    } catch (_) {
      return [];
    }
  }

  List<int> _intList(String key) {
    final raw = _prefs.getString(key);
    if (raw == null) return [];
    try {
      final v = jsonDecode(raw);
      return v is List ? v.map((e) => (e as num).toInt()).toList() : [];
    } catch (_) {
      return [];
    }
  }

  Future<void> _save(String key, Object value) async {
    if (value is String) {
      await _prefs.setString(key, value);
    } else if (value is bool) {
      await _prefs.setBool(key, value);
    } else if (value is int) {
      await _prefs.setInt(key, value);
    }
  }

  void _saveProg() {
    _save(
      'nsf_prog_v1',
      jsonEncode({
        'xp': xp,
        'streak': streak,
        'lastDay': lastDay,
        'done': done,
      }),
    );
  }

  // ---------- Progress ----------
  void addXp(int n) {
    xp += n;
    _saveProg();
    notifyListeners();
  }

  void completeLesson(String lessonId) {
    done[lessonId] = 10;
    _bumpStreak();
    _saveProg();
    notifyListeners();
  }

  void _bumpStreak() {
    final now = DateTime.now();
    final today = '${now.year}-${now.month}-${now.day}';
    if (lastDay == today) return;
    final y = now.subtract(const Duration(days: 1));
    final ys = '${y.year}-${y.month}-${y.day}';
    streak = (lastDay == ys) ? streak + 1 : 1;
    lastDay = today;
  }

  // ---------- Kamus ----------
  bool isFav(String japanese) => favs.contains(japanese);

  void toggleFav(String japanese) {
    if (favs.contains(japanese)) {
      favs.remove(japanese);
    } else {
      favs.add(japanese);
    }
    _save('nsf_fav', jsonEncode(favs));
    notifyListeners();
  }

  void addRecent(String japanese) {
    recents = [
      japanese,
      ...recents.where((x) => x != japanese),
    ].take(8).toList();
    _save('nsf_recent', jsonEncode(recents));
    notifyListeners();
  }

  void setForceOffline(bool v) {
    forceOffline = v;
    _save('nsf_force_offline', v);
    notifyListeners();
  }

  void setSoftDark(bool v) {
    softDark = v;
    _save('nsf_soft_dark', v);
    notifyListeners();
  }

  void setTextScale(double v) {
    textScale = v.clamp(0.8, 1.3);
    _save('nsf_text_scale', textScale);
    notifyListeners();
  }

  void setAccent(int value) {
    accentValue = value;
    applyAccent(value);
    _save('nsf_accent', value);
    notifyListeners();
  }

  /// Ganti wallpaper latar aplikasi ('none' = tanpa wallpaper).
  /// Id tak dikenal ikut jadi 'none'; 'custom' butuh gambar custom
  /// yang sudah tersimpan, kalau tidak ada ikut jadi 'none'.
  void setWallpaper(String id) {
    if (id == customWallpaperId) {
      wallpaper = customWallpaperPath == null ? 'none' : 'custom';
    } else {
      wallpaper = wallpaperAsset(id) == null ? 'none' : id;
    }
    _save('nsf_wallpaper', wallpaper);
    notifyListeners();
  }

  /// Nyalakan/matikan efek partikel dashboard (sakura/salju).
  void setEffectsEnabled(bool value) {
    effectsEnabled = value;
    _prefs.setBool('nsf_effects_enabled', value);
    notifyListeners();
  }

  /// Simpan gambar custom sebagai wallpaper aktif. [path] = file salinan
  /// di dokumen aplikasi (bukan file cache galeri, supaya tidak hilang).
  void setCustomWallpaper(String path) {
    customWallpaperPath = path;
    wallpaper = customWallpaperId;
    _save('nsf_custom_wallpaper', path);
    _save('nsf_wallpaper', customWallpaperId);
    notifyListeners();
  }

  // ---------- Konbini / kuis ----------
  void toggleKonbini(int i) {
    if (konbiniDone.contains(i)) {
      konbiniDone.remove(i);
    } else {
      konbiniDone.add(i);
    }
    _save('nsf_konbini_v1', jsonEncode(konbiniDone));
    notifyListeners();
  }

  void setQuizBest(int score) {
    if (score > quizBest) {
      quizBest = score;
      _save('nsf_quiz_best_v1', score);
      notifyListeners();
    }
  }

  // ---------- Mock Test JLPT ----------
  void setJlptTarget(String iso) {
    jlptTarget = iso;
    _save('nsf_jlpt_target', iso);
    notifyListeners();
  }

  /// Ganti mode belajar (Jepang/Inggris/Indonesia) — isi tab Belajar ikut berubah.
  void setLearnLang(String lang) {
    learnLang = (lang == 'en' || lang == 'id') ? lang : 'jp';
    _save('nsf_learn_lang', learnLang);
    notifyListeners();
  }

  /// Bahasa tampilan aplikasi: 'id' | 'en' | 'jp'.
  String get uiLang => UiStrings.lang;

  /// Ganti bahasa tampilan aplikasi — menu, tombol, dan pengaturan ikut berubah.
  void setUiLang(String lang) {
    UiStrings.lang = (lang == 'en' || lang == 'jp') ? lang : 'id';
    _save('nsf_ui_lang', UiStrings.lang);
    notifyListeners();
  }

  /// Terjemahan string UI untuk [key] dalam bahasa tampilan aktif.
  String t(String key, [Map<String, Object>? args]) => tr(key, args);

  /// Skor terbaik mock sesuai bahasa ('jp' -> /180, 'en' -> /100).
  int mockBestForLang(String lang) =>
      lang == 'en' ? mockBestEn : (lang == 'jft' ? mockBestJft : mockBest);

  String mockBestDateForLang(String lang) => lang == 'en'
      ? mockBestEnDate
      : (lang == 'jft' ? mockBestJftDate : mockBestDate);

  /// Riwayat mock untuk satu bahasa saja (terbaru dulu).
  List<Map<String, dynamic>> mockHistoryForLang(String lang) {
    return mockHistory
        .where((h) => (h['lang'] as String? ?? 'jp') == lang)
        .toList();
  }

  // ---------- Jikoshoukai ----------
  void saveJikoshoukai(Map<String, String> v) {
    jikoshoukai = Map.of(v);
    _save('nsf_jikoshoukai', jsonEncode(jikoshoukai));
    notifyListeners();
  }

  // ---------- Quest ----------
  void saveQuestResult(String questId, int score) {
    final prev = questBest[questId] ?? 0;
    if (score > prev) {
      questBest[questId] = score;
      _save('nsf_quest_best', jsonEncode(questBest));
    }
    notifyListeners();
  }

  void saveMockResult({
    required int total,
    required Map<MockSection, int> scaled,
    required bool passed,
    String lang = 'jp',
  }) {
    final now = DateTime.now();
    final date =
        '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    mockHistory.add({
      'date': date,
      'total': total,
      'passed': passed,
      'lang': lang,
      'sections': {for (final s in MockSection.values) s.name: scaled[s] ?? 0},
    });
    if (mockHistory.length > 20) {
      mockHistory = mockHistory.sublist(mockHistory.length - 20);
    }
    _save('nsf_mock_history', jsonEncode(mockHistory));
    if (lang == 'en') {
      if (total > mockBestEn) {
        mockBestEn = total;
        mockBestEnDate = date;
        _save('nsf_mock_best_en', total);
        _save('nsf_mock_best_en_date', date);
      }
    } else if (lang == 'jft') {
      if (total > mockBestJft) {
        mockBestJft = total;
        mockBestJftDate = date;
        _save('nsf_mock_best_jft', total);
        _save('nsf_mock_best_jft_date', date);
      }
    } else {
      if (total > mockBest) {
        mockBest = total;
        mockBestDate = date;
        _save('nsf_mock_best', total);
        _save('nsf_mock_best_date', date);
      }
    }
    notifyListeners();
  }

  // ---------- Materi: hafal ----------
  bool isKanjiHafal(String kanji) => kanjiHafal.contains(kanji);

  void toggleKanjiHafal(String kanji) {
    if (kanjiHafal.contains(kanji)) {
      kanjiHafal.remove(kanji);
    } else {
      kanjiHafal.add(kanji);
    }
    _save('nsf_kanji_hafal', jsonEncode(kanjiHafal));
    notifyListeners();
  }

  bool isKosakataHafal(String japanese) => kosakataHafal.contains(japanese);

  void toggleKosakataHafal(String japanese) {
    if (kosakataHafal.contains(japanese)) {
      kosakataHafal.remove(japanese);
    } else {
      kosakataHafal.add(japanese);
    }
    _save('nsf_kosakata_hafal', jsonEncode(kosakataHafal));
    notifyListeners();
  }

  // ---------- Kana ----------
  double kanaMastery(String kana) => kanaProgress[kana] ?? 0;

  // ---------- Identitas siswa (Sekolah) ----------
  void setStudentKey(String key) {
    studentKey = key;
    _save('nsf_student_key', key);
    notifyListeners();
  }

  /// Nama tampil untuk siswa baru (registrasi mandiri).
  void setStudentName(String name) {
    studentName = name;
    _save('nsf_student_name', name);
    notifyListeners();
  }

  void markSchoolPending() {
    if (!schoolPending) {
      schoolPending = true;
      _save('nsf_school_pending', true);
    }
  }

  void clearSchoolPending() {
    if (schoolPending) {
      schoolPending = false;
      _save('nsf_school_pending', false);
    }
  }

  /// Jawaban kuis benar: penguasaan huruf naik +0.25 (maks 1).
  /// Jawaban salah: turun -0.1 (min 0).
  void bumpKana(String kana, bool correct) {
    final cur = kanaProgress[kana] ?? 0;
    final next = correct
        ? (cur + 0.25).clamp(0, 1).toDouble()
        : (cur - 0.1).clamp(0, 1).toDouble();
    kanaProgress[kana] = next;
    _save('nsf_kana_progress', jsonEncode(kanaProgress));
    notifyListeners();
  }
}
