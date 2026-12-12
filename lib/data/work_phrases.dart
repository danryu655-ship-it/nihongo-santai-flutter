// Data Frasa Kerja (jalur SSW / JFT-Basic) — ditulis manual.
// Frasa yang paling sering dipakai di tempat kerja Jepang:
// salam, keselamatan, instruksi, dan laporan masalah.

/// Satu frasa kerja.
class WorkPhrase {
  const WorkPhrase({
    required this.japanese,
    required this.romaji,
    required this.indonesian,
    required this.category,
  });

  final String japanese;
  final String romaji;
  final String indonesian;
  final String category;
}

/// Kategori frasa kerja, urut tampil.
const List<String> workPhraseCategories = [
  'Salam Kerja',
  'Keselamatan',
  'Instruksi & Konfirmasi',
  'Lapor & Masalah',
];

const List<WorkPhrase> workPhrases = [
  // ---------- Salam Kerja ----------
  WorkPhrase(japanese: 'おはようございます', romaji: 'ohayō gozaimasu', indonesian: 'Selamat pagi (salam masuk kerja)', category: 'Salam Kerja'),
  WorkPhrase(japanese: 'お疲れ様です', romaji: 'otsukaresama desu', indonesian: 'Terima kasih atas kerja kerasnya (salam antar rekan)', category: 'Salam Kerja'),
  WorkPhrase(japanese: 'よろしくお願いします', romaji: 'yoroshiku onegai shimasu', indonesian: 'Mohon bimbingannya', category: 'Salam Kerja'),
  WorkPhrase(japanese: 'お先に失礼します', romaji: 'osaki ni shitsurei shimasu', indonesian: 'Saya pulang duluan (sopan)', category: 'Salam Kerja'),
  WorkPhrase(japanese: 'ありがとうございました', romaji: 'arigatō gozaimashita', indonesian: 'Terima kasih (setelah dibantu / selesai)', category: 'Salam Kerja'),
  WorkPhrase(japanese: 'すみません、ちょっといいですか', romaji: 'sumimasen, chotto ii desu ka', indonesian: 'Permisi, boleh sebentar?', category: 'Salam Kerja'),
  // ---------- Keselamatan ----------
  WorkPhrase(japanese: '気をつけてください', romaji: 'ki o tsukete kudasai', indonesian: 'Tolong hati-hati', category: 'Keselamatan'),
  WorkPhrase(japanese: '危ないです', romaji: 'abunai desu', indonesian: 'Berbahaya!', category: 'Keselamatan'),
  WorkPhrase(japanese: 'ヘルメットをかぶってください', romaji: 'herumetto o kabutte kudasai', indonesian: 'Tolong pakai helm', category: 'Keselamatan'),
  WorkPhrase(japanese: '手袋をしてください', romaji: 'tebukuro o shite kudasai', indonesian: 'Tolong pakai sarung tangan', category: 'Keselamatan'),
  WorkPhrase(japanese: '触らないでください', romaji: 'sawaranaide kudasai', indonesian: 'Tolong jangan disentuh', category: 'Keselamatan'),
  WorkPhrase(japanese: 'ここは滑ります', romaji: 'koko wa suberimasu', indonesian: 'Di sini licin', category: 'Keselamatan'),
  // ---------- Instruksi & Konfirmasi ----------
  WorkPhrase(japanese: '分かりました', romaji: 'wakarimashita', indonesian: 'Mengerti / Siap', category: 'Instruksi & Konfirmasi'),
  WorkPhrase(japanese: '分かりません', romaji: 'wakarimasen', indonesian: 'Saya tidak mengerti', category: 'Instruksi & Konfirmasi'),
  WorkPhrase(japanese: 'もう一度お願いします', romaji: 'mō ichido onegai shimasu', indonesian: 'Tolong ulangi sekali lagi', category: 'Instruksi & Konfirmasi'),
  WorkPhrase(japanese: 'ゆっくり話してください', romaji: 'yukkuri hanashite kudasai', indonesian: 'Tolong bicara pelan-pelan', category: 'Instruksi & Konfirmasi'),
  WorkPhrase(japanese: '確認してください', romaji: 'kakunin shite kudasai', indonesian: 'Tolong periksa / konfirmasi', category: 'Instruksi & Konfirmasi'),
  WorkPhrase(japanese: 'ここに置いてください', romaji: 'koko ni oite kudasai', indonesian: 'Tolong letakkan di sini', category: 'Instruksi & Konfirmasi'),
  // ---------- Lapor & Masalah ----------
  WorkPhrase(japanese: '終わりました', romaji: 'owarimashita', indonesian: 'Sudah selesai', category: 'Lapor & Masalah'),
  WorkPhrase(japanese: 'まだです', romaji: 'mada desu', indonesian: 'Belum selesai', category: 'Lapor & Masalah'),
  WorkPhrase(japanese: '壊れました', romaji: 'kowaremashita', indonesian: 'Rusak', category: 'Lapor & Masalah'),
  WorkPhrase(japanese: 'けがをしました', romaji: 'kega o shimashita', indonesian: 'Saya terluka', category: 'Lapor & Masalah'),
  WorkPhrase(japanese: '気分が悪いです', romaji: 'kibun ga warui desu', indonesian: 'Saya merasa tidak enak badan', category: 'Lapor & Masalah'),
  WorkPhrase(japanese: '残業はありますか', romaji: 'zangyō wa arimasu ka', indonesian: 'Apakah ada lembur?', category: 'Lapor & Masalah'),
];
