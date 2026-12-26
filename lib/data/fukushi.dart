/// Materi Fukushi (副詞, kata keterangan) & Kata Hubung, dikelompokkan
/// per fungsi dengan contoh kalimat — struktur mengikuti Matsuyama
/// Nihongo Center.

/// Satu kata keterangan / kata hubung.
class Fukushi {
  const Fukushi({
    required this.japanese,
    required this.romaji,
    required this.indonesian,
    required this.category,
    required this.example,
    required this.exampleId,
    this.note,
  });

  final String japanese;
  final String romaji;
  final String indonesian;
  final String category;
  final String example;
  final String exampleId;

  /// Catatan cara pakai / bedanya dengan kata mirip.
  final String? note;
}

const List<String> fukushiCategories = [
  'Frekuensi',
  'Derajat',
  'Waktu',
  'Cara',
  'Sikap & Kepastian',
  'Kata Hubung',
];

const List<Fukushi> fukushiList = [
  // ---------- Frekuensi ----------
  Fukushi(japanese: 'いつも', romaji: 'itsumo', indonesian: 'selalu', category: 'Frekuensi', example: 'いつも朝6時に起きます。', exampleId: 'Saya selalu bangun jam 6 pagi.'),
  Fukushi(japanese: 'よく', romaji: 'yoku', indonesian: 'sering', category: 'Frekuensi', example: 'よく日本語を勉強します。', exampleId: 'Saya sering belajar bahasa Jepang.', note: 'よく juga berarti "dengan baik": よく分かりました (saya paham betul).'),
  Fukushi(japanese: 'ときどき', romaji: 'tokidoki', indonesian: 'kadang-kadang', category: 'Frekuensi', example: 'ときどき映画を見ます。', exampleId: 'Kadang-kadang saya menonton film.'),
  Fukushi(japanese: 'あまり', romaji: 'amari', indonesian: 'tidak begitu (dengan negatif)', category: 'Frekuensi', example: 'あまりテレビを見ません。', exampleId: 'Saya tidak begitu menonton TV.', note: 'Selalu pasangan kalimat negatif: あまり〜ません.'),
  Fukushi(japanese: 'ぜんぜん', romaji: 'zenzen', indonesian: 'sama sekali tidak (dengan negatif)', category: 'Frekuensi', example: '漢字がぜんぜん分かりません。', exampleId: 'Saya sama sekali tidak paham kanji.', note: 'Pasangan negatif, lebih kuat dari あまり.'),
  Fukushi(japanese: '毎日', romaji: 'mainichi', indonesian: 'setiap hari', category: 'Frekuensi', example: '毎日働いています。', exampleId: 'Saya bekerja setiap hari.'),
  // ---------- Derajat ----------
  Fukushi(japanese: 'とても', romaji: 'totemo', indonesian: 'sangat', category: 'Derajat', example: '今日はとても暑いです。', exampleId: 'Hari ini sangat panas.'),
  Fukushi(japanese: 'すごく', romaji: 'sugoku', indonesian: 'banget (kasual)', category: 'Derajat', example: 'このラーメンはすごくおいしいです。', exampleId: 'Ramen ini enak banget.', note: 'Versi kasual dari とても.'),
  Fukushi(japanese: '少し', romaji: 'sukoshi', indonesian: 'sedikit', category: 'Derajat', example: '日本語が少し話せます。', exampleId: 'Saya bisa sedikit bicara bahasa Jepang.'),
  Fukushi(japanese: 'ちょっと', romaji: 'chotto', indonesian: 'sebentar / sedikit (kasual)', category: 'Derajat', example: 'ちょっと待ってください。', exampleId: 'Tolong tunggu sebentar.', note: 'Juga dipakai melembutkan penolakan: ちょっと… (agak susah).'),
  Fukushi(japanese: 'たくさん', romaji: 'takusan', indonesian: 'banyak', category: 'Derajat', example: '人がたくさんいます。', exampleId: 'Orangnya banyak.'),
  Fukushi(japanese: 'だいたい', romaji: 'daitai', indonesian: 'kira-kira / sebagian besar', category: 'Derajat', example: 'だいたい分かりました。', exampleId: 'Saya kira-kira sudah paham.'),
  // ---------- Waktu ----------
  Fukushi(japanese: 'もう', romaji: 'mou', indonesian: 'sudah', category: 'Waktu', example: 'もう食べました。', exampleId: 'Saya sudah makan.', note: 'もう + lampau = sudah. まだ + negatif = belum.'),
  Fukushi(japanese: 'まだ', romaji: 'mada', indonesian: 'belum / masih', category: 'Waktu', example: 'まだ終わっていません。', exampleId: 'Belum selesai.'),
  Fukushi(japanese: 'すぐ', romaji: 'sugu', indonesian: 'segera / langsung', category: 'Waktu', example: 'すぐ行きます。', exampleId: 'Saya segera pergi.'),
  Fukushi(japanese: 'さっき', romaji: 'sakki', indonesian: 'baru saja (tadi)', category: 'Waktu', example: 'さっき電話がありました。', exampleId: 'Baru saja ada telepon.'),
  Fukushi(japanese: '後で', romaji: 'atode', indonesian: 'nanti / setelah itu', category: 'Waktu', example: '後で連絡します。', exampleId: 'Nanti saya hubungi.'),
  Fukushi(japanese: '前に', romaji: 'mae ni', indonesian: 'sebelumnya / dulu', category: 'Waktu', example: '前に日本へ行きました。', exampleId: 'Dulu saya pernah pergi ke Jepang.'),
  // ---------- Cara ----------
  Fukushi(japanese: 'ゆっくり', romaji: 'yukkuri', indonesian: 'perlahan / santai', category: 'Cara', example: 'ゆっくり話してください。', exampleId: 'Tolong bicara perlahan.'),
  Fukushi(japanese: 'はっきり', romaji: 'hakkiri', indonesian: 'dengan jelas', category: 'Cara', example: 'はっきり言ってください。', exampleId: 'Tolong katakan dengan jelas.'),
  Fukushi(japanese: 'しっかり', romaji: 'shikkari', indonesian: 'dengan sungguh-sungguh / erat', category: 'Cara', example: 'しっかり勉強してください。', exampleId: 'Belajarlah dengan sungguh-sungguh.'),
  Fukushi(japanese: 'ちゃんと', romaji: 'chanto', indonesian: 'dengan benar / rapi', category: 'Cara', example: 'ちゃんと確認しました。', exampleId: 'Sudah saya cek dengan benar.'),
  Fukushi(japanese: '一緒に', romaji: 'issho ni', indonesian: 'bersama-sama', category: 'Cara', example: '一緒に行きましょう。', exampleId: 'Ayo pergi bersama.'),
  Fukushi(japanese: '一人で', romaji: 'hitori de', indonesian: 'sendirian', category: 'Cara', example: '一人で日本へ来ました。', exampleId: 'Saya datang ke Jepang sendirian.'),
  // ---------- Sikap & Kepastian ----------
  Fukushi(japanese: 'たぶん', romaji: 'tabun', indonesian: 'mungkin / barangkali', category: 'Sikap & Kepastian', example: 'たぶん明日雨です。', exampleId: 'Besok mungkin hujan.'),
  Fukushi(japanese: 'きっと', romaji: 'kitto', indonesian: 'pasti (keyakinan)', category: 'Sikap & Kepastian', example: 'きっと合格します。', exampleId: 'Pasti lulus.', note: 'Lebih yakin dari たぶん.'),
  Fukushi(japanese: 'もちろん', romaji: 'mochiron', indonesian: 'tentu saja', category: 'Sikap & Kepastian', example: 'もちろん大丈夫です。', exampleId: 'Tentu saja tidak apa-apa.'),
  Fukushi(japanese: 'ぜひ', romaji: 'zehi', indonesian: 'silakan / sangat ingin', category: 'Sikap & Kepastian', example: 'ぜひ来てください。', exampleId: 'Silakan datang, ya.'),
  Fukushi(japanese: 'やっぱり', romaji: 'yappari', indonesian: 'ternyata / memang', category: 'Sikap & Kepastian', example: 'やっぱり難しかったです。', exampleId: 'Ternyata memang sulit.'),
  Fukushi(japanese: '実は', romaji: 'jitsu wa', indonesian: 'sebenarnya', category: 'Sikap & Kepastian', example: '実は明日休みです。', exampleId: 'Sebenarnya besok saya libur.'),
  // ---------- Kata Hubung ----------
  Fukushi(japanese: 'そして', romaji: 'soshite', indonesian: 'lalu / dan kemudian', category: 'Kata Hubung', example: '家へ帰りました。そして、寝ました。', exampleId: 'Saya pulang. Lalu tidur.'),
  Fukushi(japanese: 'それから', romaji: 'sorekara', indonesian: 'setelah itu', category: 'Kata Hubung', example: '仕事をしました。それから、買い物をしました。', exampleId: 'Saya bekerja. Setelah itu belanja.'),
  Fukushi(japanese: 'でも', romaji: 'demo', indonesian: 'tetapi (kasual)', category: 'Kata Hubung', example: '日本語は難しいです。でも、楽しいです。', exampleId: 'Bahasa Jepang sulit. Tetapi menyenangkan.'),
  Fukushi(japanese: 'しかし', romaji: 'shikashi', indonesian: 'namun (formal/tulis)', category: 'Kata Hubung', example: '雨でした。しかし、試合をしました。', exampleId: 'Hujan. Namun pertandingan tetap jalan.', note: 'Versi formal dari でも, sering di tulisan.'),
  Fukushi(japanese: 'だから', romaji: 'dakara', indonesian: 'karena itu / jadi', category: 'Kata Hubung', example: '病気です。だから、休みます。', exampleId: 'Saya sakit. Jadi saya libur.'),
  Fukushi(japanese: '例えば', romaji: 'tatoeba', indonesian: 'misalnya', category: 'Kata Hubung', example: '果物、例えばりんごが好きです。', exampleId: 'Saya suka buah, misalnya apel.'),
  Fukushi(japanese: 'まず', romaji: 'mazu', indonesian: 'pertama-tama', category: 'Kata Hubung', example: 'まず、手を洗ってください。', exampleId: 'Pertama-tama, cuci tangan dulu.'),
  Fukushi(japanese: '次に', romaji: 'tsugi ni', indonesian: 'selanjutnya', category: 'Kata Hubung', example: '次に、このボタンを押してください。', exampleId: 'Selanjutnya, tekan tombol ini.'),
];
