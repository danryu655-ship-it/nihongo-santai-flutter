// Data Latihan Konjugasi (Henkan) kata kerja N5 — ditulis manual.
// Semua bentuk ditulis kana supaya pemula fokus ke pola perubahannya.

/// Satu kata kerja + empat bentuk dasarnya.
class VerbEntry {
  const VerbEntry({
    required this.kanji,
    required this.kana,
    required this.arti,
    required this.group,
    required this.masu,
    required this.nai,
    required this.ta,
    required this.te,
    this.note,
  });

  /// Bentuk kamus dengan kanji (mis. 書く).
  final String kanji;

  /// Bentuk kamus kana (mis. かく).
  final String kana;

  /// Arti Bahasa Indonesia.
  final String arti;

  /// Golongan kata kerja: 1 (godan), 2 (ichidan), 3 (tidak beraturan).
  final int group;

  final String masu;
  final String nai;
  final String ta;
  final String te;

  /// Catatan khusus (pengecualian) bila ada.
  final String? note;

  /// Ambil bentuk berdasarkan nama: 'masu' | 'nai' | 'ta' | 'te'.
  String formOf(String form) => switch (form) {
        'masu' => masu,
        'nai' => nai,
        'ta' => ta,
        _ => te,
      };
}

const List<VerbEntry> conjugationVerbs = [
  // ---------- Golongan 1 (godan) ----------
  VerbEntry(kanji: '書く', kana: 'かく', arti: 'menulis', group: 1, masu: 'かきます', nai: 'かかない', ta: 'かいた', te: 'かいて'),
  VerbEntry(kanji: '聞く', kana: 'きく', arti: 'mendengar / bertanya', group: 1, masu: 'ききます', nai: 'きかない', ta: 'きいた', te: 'きいて'),
  VerbEntry(kanji: '働く', kana: 'はたらく', arti: 'bekerja', group: 1, masu: 'はたらきます', nai: 'はたらかない', ta: 'はたらいた', te: 'はたらいて'),
  VerbEntry(kanji: '行く', kana: 'いく', arti: 'pergi', group: 1, masu: 'いきます', nai: 'いかない', ta: 'いった', te: 'いって', note: 'Pengecualian: bentuk て/た-nya いって・いった, bukan いいて・いいた.'),
  VerbEntry(kanji: '話す', kana: 'はなす', arti: 'berbicara', group: 1, masu: 'はなします', nai: 'はなさない', ta: 'はなした', te: 'はなして'),
  VerbEntry(kanji: '待つ', kana: 'まつ', arti: 'menunggu', group: 1, masu: 'まちます', nai: 'またない', ta: 'まった', te: 'まって'),
  VerbEntry(kanji: '持つ', kana: 'もつ', arti: 'memegang / membawa', group: 1, masu: 'もちます', nai: 'もたない', ta: 'もった', te: 'もって'),
  VerbEntry(kanji: '立つ', kana: 'たつ', arti: 'berdiri', group: 1, masu: 'たちます', nai: 'たたない', ta: 'たった', te: 'たって'),
  VerbEntry(kanji: '買う', kana: 'かう', arti: 'membeli', group: 1, masu: 'かいます', nai: 'かわない', ta: 'かった', te: 'かって', note: 'Bentuk ない kata kerja berakhiran う berubah jadi わない.'),
  VerbEntry(kanji: '会う', kana: 'あう', arti: 'bertemu', group: 1, masu: 'あいます', nai: 'あわない', ta: 'あった', te: 'あって'),
  VerbEntry(kanji: '使う', kana: 'つかう', arti: 'memakai', group: 1, masu: 'つかいます', nai: 'つかわない', ta: 'つかった', te: 'つかって'),
  VerbEntry(kanji: '手伝う', kana: 'てつだう', arti: 'membantu', group: 1, masu: 'てつだいます', nai: 'てつだわない', ta: 'てつだった', te: 'てつだって'),
  VerbEntry(kanji: '飲む', kana: 'のむ', arti: 'minum', group: 1, masu: 'のみます', nai: 'のまない', ta: 'のんだ', te: 'のんで'),
  VerbEntry(kanji: '読む', kana: 'よむ', arti: 'membaca', group: 1, masu: 'よみます', nai: 'よまない', ta: 'よんだ', te: 'よんで'),
  VerbEntry(kanji: '休む', kana: 'やすむ', arti: 'istirahat', group: 1, masu: 'やすみます', nai: 'やすまない', ta: 'やすんだ', te: 'やすんで'),
  VerbEntry(kanji: '遊ぶ', kana: 'あそぶ', arti: 'bermain', group: 1, masu: 'あそびます', nai: 'あそばない', ta: 'あそんだ', te: 'あそんで'),
  VerbEntry(kanji: '泳ぐ', kana: 'およぐ', arti: 'berenang', group: 1, masu: 'およぎます', nai: 'およがない', ta: 'およいだ', te: 'およいで'),
  VerbEntry(kanji: '急ぐ', kana: 'いそぐ', arti: 'terburu-buru', group: 1, masu: 'いそぎます', nai: 'いそがない', ta: 'いそいだ', te: 'いそいで'),
  VerbEntry(kanji: '帰る', kana: 'かえる', arti: 'pulang', group: 1, masu: 'かえります', nai: 'かえらない', ta: 'かえった', te: 'かえって', note: 'Walau berakhiran える, 帰る itu golongan 1.'),
  VerbEntry(kanji: '入る', kana: 'はいる', arti: 'masuk', group: 1, masu: 'はいります', nai: 'はいらない', ta: 'はいった', te: 'はいって', note: 'Walau berakhiran いる, 入る itu golongan 1.'),
  VerbEntry(kanji: '取る', kana: 'とる', arti: 'mengambil', group: 1, masu: 'とります', nai: 'とらない', ta: 'とった', te: 'とって'),
  VerbEntry(kanji: '作る', kana: 'つくる', arti: 'membuat', group: 1, masu: 'つくります', nai: 'つくらない', ta: 'つくった', te: 'つくって'),
  VerbEntry(kanji: '分かる', kana: 'わかる', arti: 'mengerti', group: 1, masu: 'わかります', nai: 'わからない', ta: 'わかった', te: 'わかって'),
  VerbEntry(kanji: 'ある', kana: 'ある', arti: 'ada (benda)', group: 1, masu: 'あります', nai: 'ない', ta: 'あった', te: 'あって', note: 'Pengecualian: bentuk ない-nya cukup ない.'),
  VerbEntry(kanji: 'なる', kana: 'なる', arti: 'menjadi', group: 1, masu: 'なります', nai: 'ならない', ta: 'なった', te: 'なって'),
  VerbEntry(kanji: '座る', kana: 'すわる', arti: 'duduk', group: 1, masu: 'すわります', nai: 'すわらない', ta: 'すわった', te: 'すわって'),
  VerbEntry(kanji: '終わる', kana: 'おわる', arti: 'selesai / berakhir', group: 1, masu: 'おわります', nai: 'おわらない', ta: 'おわった', te: 'おわって'),
  VerbEntry(kanji: '始まる', kana: 'はじまる', arti: 'mulai (sesuatu)', group: 1, masu: 'はじまります', nai: 'はじまらない', ta: 'はじまった', te: 'はじまって'),
  // ---------- Golongan 2 (ichidan) ----------
  VerbEntry(kanji: '食べる', kana: 'たべる', arti: 'makan', group: 2, masu: 'たべます', nai: 'たべない', ta: 'たべた', te: 'たべて'),
  VerbEntry(kanji: '見る', kana: 'みる', arti: 'melihat', group: 2, masu: 'みます', nai: 'みない', ta: 'みた', te: 'みて'),
  VerbEntry(kanji: '寝る', kana: 'ねる', arti: 'tidur', group: 2, masu: 'ねます', nai: 'ねない', ta: 'ねた', te: 'ねて'),
  VerbEntry(kanji: '起きる', kana: 'おきる', arti: 'bangun', group: 2, masu: 'おきます', nai: 'おきない', ta: 'おきた', te: 'おきて'),
  VerbEntry(kanji: '出る', kana: 'でる', arti: 'keluar', group: 2, masu: 'でます', nai: 'でない', ta: 'でた', te: 'でて'),
  VerbEntry(kanji: '借りる', kana: 'かりる', arti: 'meminjam', group: 2, masu: 'かります', nai: 'かりない', ta: 'かりた', te: 'かりて'),
  VerbEntry(kanji: '教える', kana: 'おしえる', arti: 'mengajar / memberi tahu', group: 2, masu: 'おしえます', nai: 'おしえない', ta: 'おしえた', te: 'おしえて'),
  VerbEntry(kanji: '忘れる', kana: 'わすれる', arti: 'lupa', group: 2, masu: 'わすれます', nai: 'わすれない', ta: 'わすれた', te: 'わすれて'),
  VerbEntry(kanji: '開ける', kana: 'あける', arti: 'membuka', group: 2, masu: 'あけます', nai: 'あけない', ta: 'あけた', te: 'あけて'),
  VerbEntry(kanji: '閉める', kana: 'しめる', arti: 'menutup', group: 2, masu: 'しめます', nai: 'しめない', ta: 'しめた', te: 'しめて'),
  VerbEntry(kanji: '付ける', kana: 'つける', arti: 'menyalakan', group: 2, masu: 'つけます', nai: 'つけない', ta: 'つけた', te: 'つけて'),
  VerbEntry(kanji: '出かける', kana: 'でかける', arti: 'pergi keluar', group: 2, masu: 'でかけます', nai: 'でかけない', ta: 'でかけた', te: 'でかけて'),
  VerbEntry(kanji: 'いる', kana: 'いる', arti: 'ada (makhluk hidup)', group: 2, masu: 'います', nai: 'いない', ta: 'いた', te: 'いて'),
  // ---------- Golongan 3 (tidak beraturan) ----------
  VerbEntry(kanji: 'する', kana: 'する', arti: 'melakukan', group: 3, masu: 'します', nai: 'しない', ta: 'した', te: 'して'),
  VerbEntry(kanji: '来る', kana: 'くる', arti: 'datang', group: 3, masu: 'きます', nai: 'こない', ta: 'きた', te: 'きて'),
  VerbEntry(kanji: '勉強する', kana: 'べんきょうする', arti: 'belajar', group: 3, masu: 'べんきょうします', nai: 'べんきょうしない', ta: 'べんきょうした', te: 'べんきょうして'),
];
