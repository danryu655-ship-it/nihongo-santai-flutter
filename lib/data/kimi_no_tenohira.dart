// Lirik lagu "Kimi no Tenohira" (君の手のひら — Telapak Tanganmu),
// lagu buatan user di Gemini, 7 Des 2026.
// File ini BUKAN auto-generated — jangan timpa dari extract-data.
// Dipakai dari tab Frasa (kartu hub "Lirik Lagu — Kimi no Tenohira").

/// Satu kalimat dari lirik "Kimi no Tenohira" (君の手のひら).
class LyricEntry {
  const LyricEntry({
    required this.japanese,
    required this.romaji,
    required this.indonesian,
    required this.day,
    this.note,
  });

  final String japanese;
  final String romaji;
  final String indonesian;

  /// Hari tema: "Senin", "Rabu", atau "Sabtu".
  final String day;

  /// Catatan pola / kosakata, tampil di bawah arti.
  final String? note;
}

/// Lirik Kimi no Tenohira — 8 kalimat pilihan (ramah pemula).
/// Bagian puitis / di atas N5 sengaja tidak dimasukkan.
const List<LyricEntry> kimiNoTenohira = [
  LyricEntry(
    japanese: "痛いことは嫌いですが、君の手のひらは嫌いじゃない",
    romaji: "Itai koto wa kirai desu ga, kimi no tenohira wa kirai janai",
    indonesian: "Aku benci hal yang menyakitkan, tapi telapak tanganmu tidak kubenci.",
    day: "Senin",
    note: "〜ですが = tapi • 嫌いじゃない = tidak benci (sebenarnya suka)",
  ),
  LyricEntry(
    japanese: "言葉は飴玉みたいに甘く広がって心満たす",
    romaji: "Kotoba wa amedama mitai ni amaku hirogatte kokoro mitasu",
    indonesian: "Kata-katamu menyebar manis seperti permen, memenuhi hati.",
    day: "Senin",
    note: "〜みたいに = seperti • 飴玉 amedama = permen",
  ),
  LyricEntry(
    japanese: "今日だってちゃんと内緒の毛づくろい",
    romaji: "Kyou datte chanto naisho no kedzukuroi",
    indonesian: "Hari ini pun diam-diam aku merapikan bulu.",
    day: "Rabu",
    note: "内緒 naisho = diam-diam • 毛づくろい kedzukuroi = merapikan bulu",
  ),
  LyricEntry(
    japanese: "にゃんていい子にするから愛して",
    romaji: "Nyan tte ii ko ni suru kara aishite",
    indonesian: "Aku akan jadi anak baik, jadi sayangi aku.",
    day: "Rabu",
    note: "いい子 ii ko = anak baik • 愛して aishite = sayangi aku",
  ),
  LyricEntry(
    japanese: "切なさは何なの？",
    romaji: "Setsunasa wa nan nano?",
    indonesian: "Rasa sesak / rindu ini apa sih?",
    day: "Sabtu",
    note: "切なさ setsunasa = rasa sesak / rindu",
  ),
  LyricEntry(
    japanese: "会えないご機嫌もしかして今日は",
    romaji: "Aenai gokigen moshikashite kyou wa",
    indonesian: "(Kalau) tidak bisa bertemu, suasana hatinya — mungkin hari ini…",
    day: "Sabtu",
    note: "会えない aenai = tidak bisa bertemu • もしかして = mungkin",
  ),
  LyricEntry(
    japanese: "優しく撫でてくれるのかな",
    romaji: "Yasashiku nadete kureru no kana",
    indonesian: "Akankah kau membelaiku dengan lembut?",
    day: "Sabtu",
    note: "〜てくれる = melakukan sesuatu untukku • 〜のかな = bertanya-tanya",
  ),
  LyricEntry(
    japanese: "私しか知らない",
    romaji: "Watashi shika shiranai",
    indonesian: "Hanya aku yang tahu.",
    day: "Sabtu",
    note: "〜しか = hanya",
  ),
];
