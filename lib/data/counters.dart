/// Materi Bilangan & Satuan Hitung (数と助数詞), terinspirasi struktur
/// Matsuyama Nihongo Center: tabel 1–10 per satuan, bacaan tak beraturan
/// ditandai, catatan cara membaca di atas 10.

/// Satu bacaan angka: tulisan, kana, romaji, penanda tak beraturan.
class CountReading {
  const CountReading(this.written, this.kana, this.romaji,
      {this.irregular = false});

  final String written;
  final String kana;
  final String romaji;

  /// Bacaan yang bunyinya berubah/tidak beraturan (ditandai warna).
  final bool irregular;
}

/// Satu satuan hitung (助数詞).
class Counter {
  const Counter({
    required this.kanji,
    required this.kana,
    required this.romaji,
    required this.usage,
    required this.example,
    required this.exampleId,
    required this.note,
    required this.readings,
  });

  final String kanji;
  final String kana;
  final String romaji;

  /// Dipakai untuk apa.
  final String usage;

  /// Contoh kalimat + terjemahan.
  final String example;
  final String exampleId;

  /// Catatan membaca angka di atas 10 / hal penting.
  final String note;

  /// Bacaan 1–10.
  final List<CountReading> readings;
}

CountReading _r(String w, String k, String r, [bool irr = false]) =>
    CountReading(w, k, r, irregular: irr);

/// Angka dasar.
const List<CountReading> basicNumbers = [
  CountReading('一', 'いち', 'ichi'),
  CountReading('二', 'に', 'ni'),
  CountReading('三', 'さん', 'san'),
  CountReading('四', 'よん', 'yon', irregular: true),
  CountReading('五', 'ご', 'go'),
  CountReading('六', 'ろく', 'roku'),
  CountReading('七', 'なな', 'nana', irregular: true),
  CountReading('八', 'はち', 'hachi'),
  CountReading('九', 'きゅう', 'kyuu', irregular: true),
  CountReading('十', 'じゅう', 'juu'),
  CountReading('百', 'ひゃく', 'hyaku'),
  CountReading('千', 'せん', 'sen'),
  CountReading('万', 'まん', 'man'),
];

/// Tanggal 1–10 (banyak yang tak beraturan).
const List<CountReading> dateReadings = [
  CountReading('一日', 'ついたち', 'tsuitachi', irregular: true),
  CountReading('二日', 'ふつか', 'futsuka', irregular: true),
  CountReading('三日', 'みっか', 'mikka', irregular: true),
  CountReading('四日', 'よっか', 'yokka', irregular: true),
  CountReading('五日', 'いつか', 'itsuka', irregular: true),
  CountReading('六日', 'むいか', 'muika', irregular: true),
  CountReading('七日', 'なのか', 'nanoka', irregular: true),
  CountReading('八日', 'ようか', 'youka', irregular: true),
  CountReading('九日', 'ここのか', 'kokonoka', irregular: true),
  CountReading('十日', 'とおか', 'tooka', irregular: true),
  CountReading('二十日', 'はつか', 'hatsuka', irregular: true),
];

/// 12 satuan hitung paling kepakai.
final List<Counter> counters = [
  Counter(
    kanji: '〜人',
    kana: 'にん',
    romaji: 'nin',
    usage: 'Orang',
    example: '学生が三人います。',
    exampleId: 'Ada tiga pelajar.',
    note: '1 dan 2 orang khusus: 一人 (hitori), 二人 (futari). Di atas 10: 十一人 (juuichinin) dst.',
    readings: [
      _r('一人', 'ひとり', 'hitori', true),
      _r('二人', 'ふたり', 'futari', true),
      _r('三人', 'さんにん', 'sannin'),
      _r('四人', 'よにん', 'yonin', true),
      _r('五人', 'ごにん', 'gonin'),
      _r('六人', 'ろくにん', 'rokunin'),
      _r('七人', 'ななにん', 'nananin'),
      _r('八人', 'はちにん', 'hachinin'),
      _r('九人', 'きゅうにん', 'kyuunin'),
      _r('十人', 'じゅうにん', 'juunin'),
    ],
  ),
  Counter(
    kanji: '〜つ',
    kana: 'つ',
    romaji: 'tsu',
    usage: 'Benda umum (satuan serbaguna, hanya 1–10)',
    example: 'りんごを三つください。',
    exampleId: 'Tolong apelnya tiga.',
    note: 'Hanya sampai 10. Di atas 10 pakai angka biasa atau satuan khusus bendanya.',
    readings: [
      _r('一つ', 'ひとつ', 'hitotsu', true),
      _r('二つ', 'ふたつ', 'futatsu', true),
      _r('三つ', 'みっつ', 'mittsu', true),
      _r('四つ', 'よっつ', 'yottsu', true),
      _r('五つ', 'いつつ', 'itsutsu', true),
      _r('六つ', 'むっつ', 'muttsu', true),
      _r('七つ', 'ななつ', 'nanatsu', true),
      _r('八つ', 'やっつ', 'yattsu', true),
      _r('九つ', 'ここのつ', 'kokonotsu', true),
      _r('十', 'とお', 'too', true),
    ],
  ),
  Counter(
    kanji: '〜本',
    kana: 'ほん',
    romaji: 'hon',
    usage: 'Benda panjang: botol, pena, payung, pohon',
    example: 'ペンが二本あります。',
    exampleId: 'Ada dua pena.',
    note: 'Bunyi berubah: 1・6・8・10 jadi 〜ぽん, 3 jadi 〜ぼん. Di atas 10 ikut pola satuan.',
    readings: [
      _r('一本', 'いっぽん', 'ippon', true),
      _r('二本', 'にほん', 'nihon'),
      _r('三本', 'さんぼん', 'sanbon', true),
      _r('四本', 'よんほん', 'yonhon'),
      _r('五本', 'ごほん', 'gohon'),
      _r('六本', 'ろっぽん', 'roppon', true),
      _r('七本', 'ななほん', 'nanahon'),
      _r('八本', 'はっぽん', 'happon', true),
      _r('九本', 'きゅうほん', 'kyuuhon'),
      _r('十本', 'じゅっぽん', 'juppon', true),
    ],
  ),
  Counter(
    kanji: '〜枚',
    kana: 'まい',
    romaji: 'mai',
    usage: 'Benda tipis: kertas, baju, piring, tiket',
    example: '紙を五枚ください。',
    exampleId: 'Tolong kertasnya lima lembar.',
    note: 'Beraturan semua. Di atas 10: 十一枚 (juuichimai) dst.',
    readings: [
      _r('一枚', 'いちまい', 'ichimai'),
      _r('二枚', 'にまい', 'nimai'),
      _r('三枚', 'さんまい', 'sanmai'),
      _r('四枚', 'よんまい', 'yonmai'),
      _r('五枚', 'ごまい', 'gomai'),
      _r('六枚', 'ろくまい', 'rokumai'),
      _r('七枚', 'ななまい', 'nanamai'),
      _r('八枚', 'はちまい', 'hachimai'),
      _r('九枚', 'きゅうまい', 'kyuumai'),
      _r('十枚', 'じゅうまい', 'juumai'),
    ],
  ),
  Counter(
    kanji: '〜台',
    kana: 'だい',
    romaji: 'dai',
    usage: 'Mesin & kendaraan: mobil, komputer, TV',
    example: '車が一台あります。',
    exampleId: 'Ada satu mobil.',
    note: 'Beraturan semua. Di atas 10: 十一台 (juuichidai) dst.',
    readings: [
      _r('一台', 'いちだい', 'ichidai'),
      _r('二台', 'にだい', 'nidai'),
      _r('三台', 'さんだい', 'sandai'),
      _r('四台', 'よんだい', 'yondai'),
      _r('五台', 'ごだい', 'godai'),
      _r('六台', 'ろくだい', 'rokudai'),
      _r('七台', 'ななだい', 'nanadai'),
      _r('八台', 'はちだい', 'hachidai'),
      _r('九台', 'きゅうだい', 'kyuudai'),
      _r('十台', 'じゅうだい', 'juudai'),
    ],
  ),
  Counter(
    kanji: '〜匹',
    kana: 'ひき',
    romaji: 'hiki',
    usage: 'Hewan kecil: kucing, anjing, ikan',
    example: '猫が二匹います。',
    exampleId: 'Ada dua kucing.',
    note: 'Bunyi berubah: 1・6・8・10 jadi 〜ぴき, 3 jadi 〜びき.',
    readings: [
      _r('一匹', 'いっぴき', 'ippiki', true),
      _r('二匹', 'にひき', 'nihiki'),
      _r('三匹', 'さんびき', 'sanbiki', true),
      _r('四匹', 'よんひき', 'yonhiki'),
      _r('五匹', 'ごひき', 'gohiki'),
      _r('六匹', 'ろっぴき', 'roppiki', true),
      _r('七匹', 'ななひき', 'nanahiki'),
      _r('八匹', 'はっぴき', 'happiki', true),
      _r('九匹', 'きゅうひき', 'kyuuhiki'),
      _r('十匹', 'じゅっぴき', 'juppiki', true),
    ],
  ),
  Counter(
    kanji: '〜冊',
    kana: 'さつ',
    romaji: 'satsu',
    usage: 'Buku & majalah',
    example: '本を三冊読みました。',
    exampleId: 'Saya membaca tiga buku.',
    note: '1・8・10 bunyinya memendek: いっさつ, はっさつ, じゅっさつ.',
    readings: [
      _r('一冊', 'いっさつ', 'issatsu', true),
      _r('二冊', 'にさつ', 'nisatsu'),
      _r('三冊', 'さんさつ', 'sansatsu'),
      _r('四冊', 'よんさつ', 'yonsatsu'),
      _r('五冊', 'ごさつ', 'gosatsu'),
      _r('六冊', 'ろくさつ', 'rokusatsu'),
      _r('七冊', 'ななさつ', 'nanasatsu'),
      _r('八冊', 'はっさつ', 'hassatsu', true),
      _r('九冊', 'きゅうさつ', 'kyuusatsu'),
      _r('十冊', 'じゅっさつ', 'jussatsu', true),
    ],
  ),
  Counter(
    kanji: '〜杯',
    kana: 'はい',
    romaji: 'hai',
    usage: 'Gelas/cangkir minuman, mangkuk nasi',
    example: '水を一杯ください。',
    exampleId: 'Tolong air segelas.',
    note: 'Bunyi berubah seperti 〜本: 1・6・8・10 〜ぱい, 3 〜ばい.',
    readings: [
      _r('一杯', 'いっぱい', 'ippai', true),
      _r('二杯', 'にはい', 'nihai'),
      _r('三杯', 'さんばい', 'sanbai', true),
      _r('四杯', 'よんはい', 'yonhai'),
      _r('五杯', 'ごはい', 'gohai'),
      _r('六杯', 'ろっぱい', 'roppai', true),
      _r('七杯', 'ななはい', 'nanahai'),
      _r('八杯', 'はっぱい', 'happai', true),
      _r('九杯', 'きゅうはい', 'kyuuhai'),
      _r('十杯', 'じゅっぱい', 'juppai', true),
    ],
  ),
  Counter(
    kanji: '〜階',
    kana: 'かい',
    romaji: 'kai',
    usage: 'Lantai gedung',
    example: '会議室は三階です。',
    exampleId: 'Ruang rapat di lantai tiga.',
    note: '1・6・8・10 bunyinya memendek: いっかい, ろっかい, はっかい, じゅっかい.',
    readings: [
      _r('一階', 'いっかい', 'ikkai', true),
      _r('二階', 'にかい', 'nikai'),
      _r('三階', 'さんがい', 'sangai', true),
      _r('四階', 'よんかい', 'yonkai'),
      _r('五階', 'ごかい', 'gokai'),
      _r('六階', 'ろっかい', 'rokkai', true),
      _r('七階', 'ななかい', 'nanakai'),
      _r('八階', 'はっかい', 'hakkai', true),
      _r('九階', 'きゅうかい', 'kyuukai'),
      _r('十階', 'じゅっかい', 'jukkai', true),
    ],
  ),
  Counter(
    kanji: '〜歳',
    kana: 'さい',
    romaji: 'sai',
    usage: 'Umur',
    example: '弟は十歳です。',
    exampleId: 'Adik saya berumur sepuluh tahun.',
    note: '20 tahun khusus: 二十歳 (hatachi). 1・8・10 memendek seperti 〜冊.',
    readings: [
      _r('一歳', 'いっさい', 'issai', true),
      _r('二歳', 'にさい', 'nisai'),
      _r('三歳', 'さんさい', 'sansai'),
      _r('四歳', 'よんさい', 'yonsai'),
      _r('五歳', 'ごさい', 'gosai'),
      _r('六歳', 'ろくさい', 'rokusai'),
      _r('七歳', 'ななさい', 'nanasai'),
      _r('八歳', 'はっさい', 'hassai', true),
      _r('九歳', 'きゅうさい', 'kyuusai'),
      _r('十歳', 'じゅっさい', 'jussai', true),
    ],
  ),
  Counter(
    kanji: '〜個',
    kana: 'こ',
    romaji: 'ko',
    usage: 'Benda kecil umum: telur, apel, kotak',
    example: '卵を六個買いました。',
    exampleId: 'Saya membeli enam butir telur.',
    note: '1・6・8・10 bunyinya memendek: いっこ, ろっこ, はっこ, じゅっこ.',
    readings: [
      _r('一個', 'いっこ', 'ikko', true),
      _r('二個', 'にこ', 'niko'),
      _r('三個', 'さんこ', 'sanko'),
      _r('四個', 'よんこ', 'yonko'),
      _r('五個', 'ごこ', 'goko'),
      _r('六個', 'ろっこ', 'rokko', true),
      _r('七個', 'ななこ', 'nanako'),
      _r('八個', 'はっこ', 'hakko', true),
      _r('九個', 'きゅうこ', 'kyuuko'),
      _r('十個', 'じゅっこ', 'jukko', true),
    ],
  ),
  Counter(
    kanji: '〜回',
    kana: 'かい',
    romaji: 'kai',
    usage: 'Berapa kali (frekuensi)',
    example: '日本へ二回行きました。',
    exampleId: 'Saya sudah dua kali pergi ke Jepang.',
    note: '1・6・8・10 bunyinya memendek: いっかい, ろっかい, はっかい, じゅっかい.',
    readings: [
      _r('一回', 'いっかい', 'ikkai', true),
      _r('二回', 'にかい', 'nikai'),
      _r('三回', 'さんかい', 'sankai'),
      _r('四回', 'よんかい', 'yonkai'),
      _r('五回', 'ごかい', 'gokai'),
      _r('六回', 'ろっかい', 'rokkai', true),
      _r('七回', 'ななかい', 'nanakai'),
      _r('八回', 'はっかい', 'hakkai', true),
      _r('九回', 'きゅうかい', 'kyuukai'),
      _r('十回', 'じゅっかい', 'jukkai', true),
    ],
  ),
];
