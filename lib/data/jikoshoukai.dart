/// Latihan Jikoshoukai (perkenalan diri) ala video Nihon ikuzo
/// "LATIHAN JIKOSHOKAI - Perkenalan Diri" (27 Nov 2026): model perkenalan
/// 8 kalimat, lalu latihan per kalimat ("Dengarkan..." → "Giliranmu!
/// Ulangi!"), lalu template untuk mengganti detail dengan data sendiri.
class JikoshoukaiSentence {
  const JikoshoukaiSentence({
    required this.jp,
    required this.romaji,
    required this.id,
  });

  final String jp; // kalimat Bahasa Jepang
  final String romaji; // pelafalan
  final String id; // terjemahan Bahasa Indonesia
}

/// Model perkenalan dari video (tokoh Rudi Santoso, 19 tahun, dari
/// Indonesia, hobi memancing, keluarga 3 orang).
const jikoshoukaiModel = <JikoshoukaiSentence>[
  JikoshoukaiSentence(
    jp: 'はじめまして。',
    romaji: 'Hajimemashite.',
    id: 'Halo, senang berkenalan.',
  ),
  JikoshoukaiSentence(
    jp: 'ルディ・サントソです。',
    romaji: 'Rudi Santoso desu.',
    id: 'Saya Rudi Santoso.',
  ),
  JikoshoukaiSentence(
    jp: '19さいです。',
    romaji: 'Juukyuu-sai desu.',
    id: 'Saya berumur 19 tahun.',
  ),
  JikoshoukaiSentence(
    jp: 'インドネシアからきました。',
    romaji: 'Indoneshia kara kimashita.',
    id: 'Saya berasal dari Indonesia.',
  ),
  JikoshoukaiSentence(
    jp: 'しゅみはさかなつりです。',
    romaji: 'Shumi wa sakanatsuri desu.',
    id: 'Hobi saya memancing.',
  ),
  JikoshoukaiSentence(
    jp: 'かぞくはさんにんです。',
    romaji: 'Kazoku wa san-nin desu.',
    id: 'Keluarga saya berjumlah 3 orang.',
  ),
  JikoshoukaiSentence(
    jp: 'いま、にほんごをべんきょうしています。',
    romaji: 'Ima, nihongo o benkyo shite imasu.',
    id: 'Sekarang saya sedang belajar bahasa Jepang.',
  ),
  JikoshoukaiSentence(
    jp: 'どうぞよろしくおねがいします。',
    romaji: 'Dozo yoroshiku onegaishimasu.',
    id: 'Mohon bantuannya.',
  ),
];

/// Satu pilihan isian template (hobi / negara).
class JikoshoukaiOption {
  const JikoshoukaiOption({
    required this.label,
    required this.jp,
    required this.romaji,
  });

  final String label; // nama pilihan dalam Bahasa Indonesia
  final String jp;
  final String romaji;
}

const jikoshoukaiHobbies = <JikoshoukaiOption>[
  JikoshoukaiOption(label: 'Memancing', jp: 'さかなつり', romaji: 'sakanatsuri'),
  JikoshoukaiOption(label: 'Membaca', jp: 'どくしょ', romaji: 'dokusho'),
  JikoshoukaiOption(label: 'Musik', jp: 'おんがく', romaji: 'ongaku'),
  JikoshoukaiOption(label: 'Olahraga', jp: 'スポーツ', romaji: 'supotsu'),
  JikoshoukaiOption(label: 'Memasak', jp: 'りょうり', romaji: 'ryouri'),
  JikoshoukaiOption(label: 'Bepergian', jp: 'りょこう', romaji: 'ryokou'),
  JikoshoukaiOption(label: 'Bermain game', jp: 'ゲーム', romaji: 'gemu'),
  JikoshoukaiOption(label: 'Menonton film', jp: 'えいが', romaji: 'eiga'),
  JikoshoukaiOption(label: 'Bernyanyi', jp: 'うた', romaji: 'uta'),
  JikoshoukaiOption(label: 'Menggambar', jp: 'え', romaji: 'e'),
  JikoshoukaiOption(label: 'Fotografi', jp: 'しゃしん', romaji: 'shashin'),
  JikoshoukaiOption(label: 'Menari', jp: 'ダンス', romaji: 'dansu'),
];

const jikoshoukaiCountries = <JikoshoukaiOption>[
  JikoshoukaiOption(label: 'Indonesia', jp: 'インドネシア', romaji: 'Indoneshia'),
  JikoshoukaiOption(label: 'Malaysia', jp: 'マレーシア', romaji: 'Mareshia'),
  JikoshoukaiOption(label: 'Singapura', jp: 'シンガポール', romaji: 'Shingaporu'),
  JikoshoukaiOption(label: 'Thailand', jp: 'タイ', romaji: 'Tai'),
  JikoshoukaiOption(label: 'Vietnam', jp: 'ベトナム', romaji: 'Betonamu'),
  JikoshoukaiOption(label: 'Filipina', jp: 'フィリピン', romaji: 'Firipin'),
  JikoshoukaiOption(label: 'Jepang', jp: 'にほん', romaji: 'Nihon'),
  JikoshoukaiOption(label: 'Amerika', jp: 'アメリカ', romaji: 'Amerika'),
  JikoshoukaiOption(label: 'Inggris', jp: 'イギリス', romaji: 'Igirisu'),
  JikoshoukaiOption(label: 'Australia', jp: 'オーストラリア', romaji: 'Osutoraria'),
  JikoshoukaiOption(label: 'Kanada', jp: 'カナダ', romaji: 'Kanada'),
  JikoshoukaiOption(label: 'Jerman', jp: 'ドイツ', romaji: 'Doitsu'),
];

/// Susun perkenalan dari data pengguna. Nama ditulis apa adanya (huruf
/// Latin) seperti di video — TTS tetap membacanya sebagai nama.
List<JikoshoukaiSentence> buildJikoshoukai({
  required String name,
  required int age,
  required JikoshoukaiOption country,
  required JikoshoukaiOption hobby,
  required int family,
}) {
  return <JikoshoukaiSentence>[
    const JikoshoukaiSentence(
      jp: 'はじめまして。',
      romaji: 'Hajimemashite.',
      id: 'Halo, senang berkenalan.',
    ),
    JikoshoukaiSentence(
      jp: '$nameです。',
      romaji: '$name desu.',
      id: 'Saya $name.',
    ),
    JikoshoukaiSentence(
      jp: '$ageさいです。',
      romaji: '$age-sai desu.',
      id: 'Saya berumur $age tahun.',
    ),
    JikoshoukaiSentence(
      jp: '${country.jp}からきました。',
      romaji: '${country.romaji} kara kimashita.',
      id: 'Saya berasal dari ${country.label}.',
    ),
    JikoshoukaiSentence(
      jp: 'しゅみは${hobby.jp}です。',
      romaji: 'Shumi wa ${hobby.romaji} desu.',
      id: 'Hobi saya ${hobby.label.toLowerCase()}.',
    ),
    JikoshoukaiSentence(
      jp: 'かぞくは$familyにんです。',
      romaji: 'Kazoku wa $family-nin desu.',
      id: 'Keluarga saya berjumlah $family orang.',
    ),
    const JikoshoukaiSentence(
      jp: 'いま、にほんごをべんきょうしています。',
      romaji: 'Ima, nihongo o benkyo shite imasu.',
      id: 'Sekarang saya sedang belajar bahasa Jepang.',
    ),
    const JikoshoukaiSentence(
      jp: 'どうぞよろしくおねがいします。',
      romaji: 'Dozo yoroshiku onegaishimasu.',
      id: 'Mohon bantuannya.',
    ),
  ];
}
