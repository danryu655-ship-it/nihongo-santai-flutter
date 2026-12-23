// Bank soal Mock Test JLPT ala GoPrep: ujian tiruan berwaktu dengan skor
// ala JLPT asli (tiap bagian diskalakan ke 60 poin, total 180; lulus bila
// total >= 80 DAN tiap bagian >= 19 — sama seperti ambang N5 asli).
// Semua data lokal/offline; soal Choukai dibunyikan lewat TTS perangkat.

/// Bagian ujian JLPT N5.
enum MockSection { mojiGoi, bunpou, dokkai, choukai }

/// Metadata tiap bagian: nama Jepang, Indonesia, Inggris.
class MockSectionMeta {
  const MockSectionMeta({required this.jp, required this.id, required this.en});

  final String jp;
  final String id;
  final String en;
}

const Map<MockSection, MockSectionMeta> mockSectionMeta = {
  MockSection.mojiGoi: MockSectionMeta(
    jp: '文字・語彙',
    id: 'Moji-Goi',
    en: 'Vocabulary',
  ),
  MockSection.bunpou: MockSectionMeta(jp: '文法', id: 'Bunpou', en: 'Grammar'),
  MockSection.dokkai: MockSectionMeta(jp: '読解', id: 'Dokkai', en: 'Reading'),
  MockSection.choukai: MockSectionMeta(
    jp: '聴解',
    id: 'Choukai',
    en: 'Listening',
  ),
};

/// Satu soal mock test.
class MockQuestion {
  const MockQuestion({
    required this.section,
    required this.question,
    required this.options,
    required this.answerIndex,
    required this.explanation,
    this.passage,
    this.audioScript,
  });

  final MockSection section;

  /// Teks soal (untuk Choukai: pertanyaan yang dijawab setelah mendengar).
  final String question;

  /// 4 pilihan jawaban.
  final List<String> options;

  /// Indeks jawaban benar.
  final int answerIndex;

  /// Pembahasan singkat (Bahasa Indonesia).
  final String explanation;

  /// Bacaan (hanya Dokkai): ditampilkan di atas soal.
  final String? passage;

  /// Naskah audio (hanya Choukai): dibunyikan lewat TTS.
  final String? audioScript;
}

/// Satu set mock test lengkap.
class MockSet {
  const MockSet({
    required this.id,
    required this.title,
    required this.level,
    required this.note,
    required this.questions,
    this.lang = 'jp',
    this.sectionMax = 60,
    this.passTotal = 80,
    this.passSection = 19,
    this.sectionMinutes = const {
      MockSection.mojiGoi: 10,
      MockSection.bunpou: 12,
      MockSection.dokkai: 8,
      MockSection.choukai: 10,
    },
    this.sectionNames,
    this.sectionWeights,
    this.sectionOrder = MockSection.values,
  });

  final String id;
  final String title;
  final String level;
  final String note;
  final List<MockQuestion> questions;

  /// Bahasa set: 'jp' (JLPT) atau 'en' (English).
  final String lang;

  /// Skor maks tiap bagian (JP: 60 ala JLPT, EN: 25).
  final int sectionMax;

  /// Ambang lulus total (JP: 80/180, EN: 60/100).
  final int passTotal;

  /// Ambang lulus tiap bagian (JP: 19, EN: 10).
  final int passSection;

  /// Batas waktu tiap bagian (menit).
  final Map<MockSection, int> sectionMinutes;

  /// Nama bagian khusus (mis. JFT: 会話と表現). Null = nama bawaan.
  final Map<MockSection, String>? sectionNames;

  /// Bobot skor maks tiap bagian bila tidak sama (JFT: total 250).
  /// Null = semua bagian [sectionMax].
  final Map<MockSection, int>? sectionWeights;

  /// Urutan pengerjaan bagian.
  final List<MockSection> sectionOrder;

  int sectionMaxOf(MockSection s) => sectionWeights?[s] ?? sectionMax;

  int get totalMinutes => sectionMinutes.values.fold(0, (a, b) => a + b);

  int get totalMax => sectionWeights == null
      ? sectionMax * MockSection.values.length
      : sectionWeights!.values.fold(0, (a, b) => a + b);

  List<MockQuestion> questionsOf(MockSection s) =>
      questions.where((q) => q.section == s).toList();
}

/// Skor satu bagian diskalakan ke bobot bagiannya.
int mockScaledScore(MockSet set, MockSection section, int correct, int total) {
  if (total <= 0) return 0;
  return (correct / total * set.sectionMaxOf(section)).round();
}

/// Lulus bila total >= [set.passTotal] dan tiap bagian >= [set.passSection].
bool mockPassed(MockSet set, Map<MockSection, int> scaled) {
  if (scaled.length < MockSection.values.length) return false;
  var total = 0;
  for (final s in MockSection.values) {
    final v = scaled[s] ?? 0;
    if (v < set.passSection) return false;
    total += v;
  }
  return total >= set.passTotal;
}

/// Tanggal ujian JLPT terdekat (Minggu pertama Juli & Desember).
const List<String> jlptDates = ['2026-12-06', '2027-07-04', '2027-12-05'];

/// Target default: tanggal JLPT pertama yang masih >= 30 hari lagi,
/// supaya rencana belajarnya masuk akal.
String defaultJlptTarget(DateTime now) {
  for (final d in jlptDates) {
    final dt = DateTime.parse(d);
    if (dt.difference(now).inDays >= 30) return d;
  }
  return jlptDates.last;
}

/// Mock N5 — Set 1 (Ringkas, 32 soal, 40 menit).
const MockSet mockN5Set1 = MockSet(
  id: 'n5-set1',
  title: 'Mock N5 — Set 1',
  level: 'N5',
  note: 'Ringkas • 32 soal • 40 menit',
  questions: [
    // ================= Moji-Goi (10) =================
    MockQuestion(
      section: MockSection.mojiGoi,
      question: '「山」の読み方はどれですか。',
      options: ['やま', 'かわ', 'もり', 'はやし'],
      answerIndex: 0,
      explanation: '山 (gunung) dibaca やま. 川 = かわ (sungai).',
    ),
    MockQuestion(
      section: MockSection.mojiGoi,
      question: '「水」の読み方はどれですか。',
      options: ['みず', 'ひ', 'かぜ', 'つち'],
      answerIndex: 0,
      explanation: '水 (air) dibaca みず. 火 = ひ (api), 風 = かぜ (angin).',
    ),
    MockQuestion(
      section: MockSection.mojiGoi,
      question: '「先生は学校に行きます。」— 「学校」の読み方はどれですか。',
      options: ['がっこう', 'せんせい', 'でんしゃ', 'としょかん'],
      answerIndex: 0,
      explanation: '学校 (sekolah) dibaca がっこう.',
    ),
    MockQuestion(
      section: MockSection.mojiGoi,
      question: '「今日は火曜日です。」— 「今日」の読み方はどれですか。',
      options: ['きょう', 'きのう', 'あした', 'こんばん'],
      answerIndex: 0,
      explanation: '今日 (hari ini) dibaca きょう. 昨日 = きのう, 明日 = あした.',
    ),
    MockQuestion(
      section: MockSection.mojiGoi,
      question: '「たべもの」の意味はどれですか。',
      options: ['Makanan', 'Minuman', 'Pakaian', 'Rumah'],
      answerIndex: 0,
      explanation: 'たべもの = 食べ物 = makanan. のみもの = minuman.',
    ),
    MockQuestion(
      section: MockSection.mojiGoi,
      question: '「あたらしい」の意味はどれですか。',
      options: ['Lama', 'Baru', 'Besar', 'Kecil'],
      answerIndex: 1,
      explanation: 'あたらしい = 新しい = baru. ふるい = lama.',
    ),
    MockQuestion(
      section: MockSection.mojiGoi,
      question: '「はやい」の意味はどれですか。',
      options: ['Cepat', 'Lambat', 'Tinggi', 'Rendah'],
      answerIndex: 0,
      explanation: 'はやい = 早い = cepat. おそい = lambat.',
    ),
    MockQuestion(
      section: MockSection.mojiGoi,
      question: 'わたしは まいあさ（　　）を のみます。',
      options: ['みず', 'ごはん', 'ほん', 'くつ'],
      answerIndex: 0,
      explanation:
          'のみます (minum) butuh benda cair: みず (air). ごはん = nasi (たべます).',
    ),
    MockQuestion(
      section: MockSection.mojiGoi,
      question: 'へやに（　　）があります。',
      options: ['つくえ', 'くるま', 'でんしゃ', 'ひこうき'],
      answerIndex: 0,
      explanation: 'へや (kamar) isinya つくえ (meja). くるま/でんしゃ/ひこうき ada di luar.',
    ),
    MockQuestion(
      section: MockSection.mojiGoi,
      question: '「川」の意味はどれですか。',
      options: ['Sungai', 'Gunung', 'Laut', 'Hutan'],
      answerIndex: 0,
      explanation: '川 = sungai. 山 = gunung, 海 = laut, 森 = hutan.',
    ),
    // ================= Bunpou (10) =================
    MockQuestion(
      section: MockSection.bunpou,
      question: 'わたしは まいにち 7じに（　　）。',
      options: ['おきます', 'おきました', 'おきて', 'おきない'],
      answerIndex: 0,
      explanation: 'Kebiasaan harian (まいにち) pakai bentuk sekarang: おきます.',
    ),
    MockQuestion(
      section: MockSection.bunpou,
      question: 'きのう、としょかんで ほんを（　　）。',
      options: ['よみました', 'よみます', 'よむ', 'よんで'],
      answerIndex: 0,
      explanation: 'きのう (kemarin) = lampau: よみました.',
    ),
    MockQuestion(
      section: MockSection.bunpou,
      question: 'わたしは コーヒー（　　）のみます。',
      options: ['を', 'に', 'で', 'へ'],
      answerIndex: 0,
      explanation: 'Objek yang diminum pakai を: コーヒーを のみます.',
    ),
    MockQuestion(
      section: MockSection.bunpou,
      question: 'わたしは ともだち（　　）いっしょに がっこうへ いきます。',
      options: ['と', 'を', 'が', 'の'],
      answerIndex: 0,
      explanation: 'いっしょに (bersama) pakai と: ともだちと いっしょに.',
    ),
    MockQuestion(
      section: MockSection.bunpou,
      question: 'わたしは にほんごを（　　）たいです。',
      options: ['べんきょうしたいです', 'べんきょうします', 'べんきょうした', 'べんきょうして'],
      answerIndex: 0,
      explanation:
          'Ingin belajar: kata kerja bentuk ます tanpa ます + たいです = べんきょうしたいです.',
    ),
    MockQuestion(
      section: MockSection.bunpou,
      question: 'あしたは あめが ふります。だから、かさを（　　）ください。',
      options: ['もって', 'もちます', 'もった', 'もつ'],
      answerIndex: 0,
      explanation: 'Permintaan (〜てください) pakai bentuk て: もって ください.',
    ),
    MockQuestion(
      section: MockSection.bunpou,
      question: 'この ほんは（　　）くないです。',
      options: ['たかい', 'たかく', 'たかくない', 'たかかった'],
      answerIndex: 2,
      explanation: 'Negatif kata sifat-i: ganti い jadi くない = たかくない.',
    ),
    MockQuestion(
      section: MockSection.bunpou,
      question: 'わたしは にほん（　　）すんでいます。',
      options: ['に', 'を', 'が', 'で'],
      answerIndex: 0,
      explanation: 'Tempat tinggal pakai に: にほんに すんでいます.',
    ),
    MockQuestion(
      section: MockSection.bunpou,
      question: 'わたしは 9じ（　　）3じ（　　）べんきょうします。',
      options: ['から・まで', 'に・を', 'で・へ', 'と・が'],
      answerIndex: 0,
      explanation: 'Rentang waktu: 〜から 〜まで = dari jam 9 sampai jam 3.',
    ),
    MockQuestion(
      section: MockSection.bunpou,
      question: 'もう ごはんを たべましたか。— いいえ、まだ（　　）。',
      options: ['たべていません', 'たべました', 'たべます', 'たべない'],
      answerIndex: 0,
      explanation: 'まだ (belum) + bentuk ていません: まだ たべていません.',
    ),
    // ================= Dokkai (4) =================
    MockQuestion(
      section: MockSection.dokkai,
      passage: 'あしたは がっこうが ありません。みんなで こうえんへ いきます。9じに がっこうの まえに あつまってください。おべんとうと みずを もってきてください。',
      question: 'あした、みんなは どこへ いきますか。',
      options: ['こうえん', 'がっこう', 'としょかん', 'えき'],
      answerIndex: 0,
      explanation: 'Tertulis: みんなで こうえんへ いきます (pergi ke taman).',
    ),
    MockQuestion(
      section: MockSection.dokkai,
      passage: 'あしたは がっこうが ありません。みんなで こうえんへ いきます。9じに がっこうの まえに あつまってください。おべんとうと みずを もってきてください。',
      question: 'なんじに あつまりますか。',
      options: ['9じ', '10じ', '8じ', '12じ'],
      answerIndex: 0,
      explanation: 'Tertulis: 9じに がっこうの まえに あつまってください.',
    ),
    MockQuestion(
      section: MockSection.dokkai,
      passage: 'たなかさんへ。きょうの パーティーは 6じから です。わたしの いえで します。ケーキを かってきてください。すずき',
      question: 'パーティーは なんじから ですか。',
      options: ['6じ', '5じ', '7じ', '8じ'],
      answerIndex: 0,
      explanation: 'Tertulis: パーティーは 6じから です.',
    ),
    MockQuestion(
      section: MockSection.dokkai,
      passage: 'たなかさんへ。きょうの パーティーは 6じから です。わたしの いえで します。ケーキを かってきてください。すずき',
      question: 'パーティーは どこで しますか。',
      options: ['すずきさんの いえ', 'たなかさんの いえ', 'がっこう', 'レストラン'],
      answerIndex: 0,
      explanation: 'わたしの いえ = rumah Suzuki (pengirim surat).',
    ),
    // ================= Choukai (8) =================
    MockQuestion(
      section: MockSection.choukai,
      audioScript: 'おんなの ひと：すみません、えきは どこですか。おとこの ひと：あの ビルの となりです。',
      question: 'えきは どこですか。',
      options: ['ビルの となり', 'ビルの うしろ', 'ビルの まえ', 'ビルの なか'],
      answerIndex: 0,
      explanation: 'Terdengar: あの ビルの となりです (di samping gedung itu).',
    ),
    MockQuestion(
      section: MockSection.choukai,
      audioScript: 'おとこの ひと：いま なんじですか。おんなの ひと：3じです。',
      question: 'いま なんじですか。',
      options: ['3じ', '2じ', '4じ', '5じ'],
      answerIndex: 0,
      explanation: 'Terdengar: 3じです.',
    ),
    MockQuestion(
      section: MockSection.choukai,
      audioScript: 'おんなの ひと：あしたは あめですか。おとこの ひと：いいえ、はれです。',
      question: 'あしたの てんきは どうですか。',
      options: ['はれ', 'あめ', 'くもり', 'ゆき'],
      answerIndex: 0,
      explanation: 'Terdengar: いいえ、はれです (tidak, cerah).',
    ),
    MockQuestion(
      section: MockSection.choukai,
      audioScript: 'おとこの ひと：この ほんは いくらですか。おんなの ひと：500えんです。',
      question: 'ほんは いくらですか。',
      options: ['500えん', '300えん', '100えん', '1000えん'],
      answerIndex: 0,
      explanation: 'Terdengar: 500えんです.',
    ),
    MockQuestion(
      section: MockSection.choukai,
      audioScript: 'おんなの ひと：すみません、トイレは どこですか。おとこの ひと：2かいの みぎです。',
      question: 'トイレは どこですか。',
      options: ['2かいの みぎ', '1かいの みぎ', '2かいの ひだり', '3かいの みぎ'],
      answerIndex: 0,
      explanation: 'Terdengar: 2かいの みぎです (lantai 2, kanan).',
    ),
    MockQuestion(
      section: MockSection.choukai,
      audioScript: 'おとこの ひと：なにを のみますか。おんなの ひと：おちゃを おねがいします。',
      question: 'おんなの ひとは なにを のみますか。',
      options: ['おちゃ', 'コーヒー', 'みず', 'ジュース'],
      answerIndex: 0,
      explanation: 'Terdengar: おちゃを おねがいします (teh).',
    ),
    MockQuestion(
      section: MockSection.choukai,
      audioScript: 'おんなの ひと：でんしゃは なんじに つきますか。おとこの ひと：10じ15ふんに つきます。',
      question: 'でんしゃは なんじに つきますか。',
      options: ['10じ15ふん', '10じ', '9じ15ふん', '11じ'],
      answerIndex: 0,
      explanation: 'Terdengar: 10じ15ふんに つきます.',
    ),
    MockQuestion(
      section: MockSection.choukai,
      audioScript:
          'おとこの ひと：あした、えいがを みませんか。おんなの ひと：いいですね。なんじに いきますか。おとこの ひと：2じに いきましょう。',
      question: 'ふたりは あした なんじに えいがを みますか。',
      options: ['2じ', '3じ', '1じ', '4じ'],
      answerIndex: 0,
      explanation: 'Terdengar: 2じに いきましょう (ayo pergi jam 2).',
    ),
  ],
);

/// Semua set mock JLPT yang tersedia (v1: baru N5 Set 1).
/// Set Bahasa Inggris ada di lib/data/english.dart (mockEnglishSet1).
const List<MockSet> mockSets = [mockN5Set1];
