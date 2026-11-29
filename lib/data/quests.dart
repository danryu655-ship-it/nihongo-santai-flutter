/// Quest ala video 60SecLessons (ORBIT Education): kuis kosakata 7–10 soal
/// — tiap soal menampilkan gambar + kata Inggris, lalu 3 pilihan jawaban
/// Bahasa Jepang (hiragana/katakana + romaji). Audio: "Kore wa nan desu
/// ka?" lalu kata benar diucapkan dua kali.
///
/// Isi soal mengikuti urutan videonya masing-masing.
class QuestItem {
  const QuestItem({
    required this.emoji,
    required this.en,
    required this.jp,
    required this.romaji,
  });

  final String emoji; // gambar (pengganti ilustrasi kartun video)
  final String en; // kata Inggris (ditampilkan di atas, seperti di video)
  final String jp; // jawaban benar (hiragana/katakana)
  final String romaji; // pelafalan jawaban benar
}

/// Satu quest: kumpulan soal dari satu tema.
class Quest {
  const Quest({
    required this.id,
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.xp,
    required this.items,
  });

  final String id;
  final String emoji;
  final String title;
  final String subtitle;
  final int xp; // XP yang didapat saat menyelesaikan quest
  final List<QuestItem> items; // satu item = satu soal

  int get questionCount => items.length;
}

// ---------- Quest Hewan (video pertama, 26 Nov 2026) ----------
const questHewanItems = <QuestItem>[
  QuestItem(emoji: '🐔', en: 'Chicken', jp: 'にわとり', romaji: 'niwatori'),
  QuestItem(emoji: '🐄', en: 'Cow', jp: 'うし', romaji: 'ushi'),
  QuestItem(emoji: '🐱', en: 'Cat', jp: 'ねこ', romaji: 'neko'),
  QuestItem(emoji: '🐴', en: 'Horse', jp: 'うま', romaji: 'uma'),
  QuestItem(emoji: '🐭', en: 'Mouse', jp: 'ねずみ', romaji: 'nezumi'),
  QuestItem(emoji: '🐶', en: 'Dog', jp: 'いぬ', romaji: 'inu'),
  QuestItem(emoji: '🐐', en: 'Goat', jp: 'やぎ', romaji: 'yagi'),
  QuestItem(emoji: '🐷', en: 'Pig', jp: 'ぶた', romaji: 'buta'),
];

const questHewan = Quest(
  id: 'hewan',
  emoji: '🐾',
  title: 'Quest Hewan',
  subtitle: '8 soal: tebak nama hewan dalam Bahasa Jepang',
  xp: 10,
  items: questHewanItems,
);

// ---------- Quest Hewan Liar (video 23 Nov 2026) ----------
const questHewanLiarItems = <QuestItem>[
  QuestItem(emoji: '🦁', en: 'Lion', jp: 'ライオン', romaji: 'raion'),
  QuestItem(emoji: '🦎', en: 'Lizard', jp: 'トカゲ', romaji: 'tokage'),
  QuestItem(emoji: '🦓', en: 'Zebra', jp: 'シマウマ', romaji: 'shimauma'),
  QuestItem(emoji: '🐊', en: 'Crocodile', jp: 'ワニ', romaji: 'wani'),
  QuestItem(emoji: '🐍', en: 'Snake', jp: 'ヘビ', romaji: 'hebi'),
  QuestItem(emoji: '🐻‍❄️', en: 'Polar bear', jp: 'しろくま', romaji: 'shirokuma'),
  QuestItem(emoji: '🦔', en: 'Hedgehog', jp: 'ハリネズミ', romaji: 'harinezumi'),
  QuestItem(emoji: '🐨', en: 'Koala', jp: 'コアラ', romaji: 'koara'),
];

const questHewanLiar = Quest(
  id: 'hewan-liar',
  emoji: '🦁',
  title: 'Quest Hewan Liar',
  subtitle: '8 soal: singa, zebra, ular, koala dan teman-teman',
  xp: 10,
  items: questHewanLiarItems,
);

// ---------- Quest Tubuh (video 20 Nov 2026) ----------
const questTubuhItems = <QuestItem>[
  QuestItem(emoji: '👁️', en: 'Eye', jp: 'め', romaji: 'me'),
  QuestItem(emoji: '👆', en: 'Finger', jp: 'ゆび', romaji: 'yubi'),
  QuestItem(emoji: '👃', en: 'Nose', jp: 'はな', romaji: 'hana'),
  QuestItem(emoji: '👂', en: 'Ear', jp: 'みみ', romaji: 'mimi'),
  QuestItem(emoji: '✋', en: 'Hand', jp: 'て', romaji: 'te'),
  QuestItem(emoji: '👄', en: 'Mouth', jp: 'くち', romaji: 'kuchi'),
  QuestItem(emoji: '❤️', en: 'Heart', jp: 'ハート', romaji: 'hato'),
  QuestItem(emoji: '💪', en: 'Arm', jp: 'うで', romaji: 'ude'),
];

const questTubuh = Quest(
  id: 'tubuh',
  emoji: '👁️',
  title: 'Quest Tubuh',
  subtitle: '8 soal: bagian tubuh dalam Bahasa Jepang',
  xp: 10,
  items: questTubuhItems,
);

// ---------- Quest Pakaian (video 27 Nov 2026, 7 soal) ----------
const questPakaianItems = <QuestItem>[
  QuestItem(emoji: '🎩', en: 'Hat', jp: 'ぼうし', romaji: 'boshi'),
  QuestItem(emoji: '👗', en: 'Dress', jp: 'ワンピース', romaji: 'wanpisu'),
  QuestItem(emoji: '👖', en: 'Pants', jp: 'ズボン', romaji: 'zubon'),
  QuestItem(emoji: '🧤', en: 'Gloves', jp: 'てぶくろ', romaji: 'tebukuro'),
  QuestItem(emoji: '🧦', en: 'Socks', jp: 'くつした', romaji: 'kutsushita'),
  QuestItem(emoji: '👔', en: 'Tie', jp: 'ネクタイ', romaji: 'nekutai'),
  QuestItem(emoji: '👕', en: 'Shirt', jp: 'シャツ', romaji: 'shatsu'),
];

const questPakaian = Quest(
  id: 'pakaian',
  emoji: '👕',
  title: 'Quest Pakaian',
  subtitle: '7 soal: baju, topi, kaos kaki dan teman-teman',
  xp: 10,
  items: questPakaianItems,
);

// ---------- Quest Alam (video 22 Nov 2026) ----------
const questAlamItems = <QuestItem>[
  QuestItem(emoji: '☀️', en: 'Sun', jp: 'たいよう', romaji: 'taiyou'),
  QuestItem(emoji: '🌋', en: 'Volcano', jp: 'かざん', romaji: 'kazan'),
  QuestItem(emoji: '🏞️', en: 'River', jp: 'かわ', romaji: 'kawa'),
  QuestItem(emoji: '❄️', en: 'Snow', jp: 'ゆき', romaji: 'yuki'),
  QuestItem(emoji: '⭐', en: 'Star', jp: 'ほし', romaji: 'hoshi'),
  QuestItem(emoji: '🌈', en: 'Rainbow', jp: 'にじ', romaji: 'niji'),
  QuestItem(emoji: '🌵', en: 'Cactus', jp: 'サボテン', romaji: 'saboten'),
  QuestItem(emoji: '🌳', en: 'Tree', jp: 'き', romaji: 'ki'),
];

const questAlam = Quest(
  id: 'alam',
  emoji: '🌋',
  title: 'Quest Alam',
  subtitle: '8 soal: matahari, gunung berapi, pelangi dan teman-teman',
  xp: 10,
  items: questAlamItems,
);

// ---------- Quest Warna (format kuis warna yang sama, 10 warna dasar) ----------
const questWarnaItems = <QuestItem>[
  QuestItem(emoji: '🔵', en: 'Blue', jp: 'あお', romaji: 'ao'),
  QuestItem(emoji: '🔴', en: 'Red', jp: 'あか', romaji: 'aka'),
  QuestItem(emoji: '🟡', en: 'Yellow', jp: 'きいろ', romaji: 'kiiro'),
  QuestItem(emoji: '⚪', en: 'White', jp: 'しろ', romaji: 'shiro'),
  QuestItem(emoji: '⚫', en: 'Black', jp: 'くろ', romaji: 'kuro'),
  QuestItem(emoji: '🟢', en: 'Green', jp: 'みどり', romaji: 'midori'),
  QuestItem(emoji: '🟤', en: 'Brown', jp: 'ちゃいろ', romaji: 'chairo'),
  QuestItem(emoji: '🩷', en: 'Pink', jp: 'ピンク', romaji: 'pinku'),
  QuestItem(emoji: '🟠', en: 'Orange', jp: 'オレンジ', romaji: 'orenji'),
  QuestItem(emoji: '🟣', en: 'Purple', jp: 'むらさき', romaji: 'murasaki'),
];

const questWarna = Quest(
  id: 'warna',
  emoji: '🎨',
  title: 'Quest Warna',
  subtitle: '10 soal: warna dalam Bahasa Jepang',
  xp: 10,
  items: questWarnaItems,
);

// ---------- Quest Sayuran (video sayuran ORBIT Education, 5 Okt & 25 Nov 2026) ----------
const questSayuranItems = <QuestItem>[
  QuestItem(emoji: '🥕', en: 'Carrot', jp: 'にんじん', romaji: 'ninjin'),
  QuestItem(emoji: '🧅', en: 'Onion', jp: 'たまねぎ', romaji: 'tamanegi'),
  QuestItem(emoji: '🥔', en: 'Potato', jp: 'じゃがいも', romaji: 'jagaimo'),
  QuestItem(emoji: '🥬', en: 'Cabbage', jp: 'キャベツ', romaji: 'kyabetsu'),
  QuestItem(emoji: '🌿', en: 'Spinach', jp: 'ほうれんそう', romaji: 'horenso'),
  QuestItem(emoji: '🥒', en: 'Cucumber', jp: 'きゅうり', romaji: 'kyuri'),
  QuestItem(emoji: '🍅', en: 'Tomato', jp: 'トマト', romaji: 'tomato'),
  QuestItem(emoji: '🌽', en: 'Corn', jp: 'とうもろこし', romaji: 'tomorokoshi'),
  QuestItem(emoji: '🍆', en: 'Eggplant', jp: 'なす', romaji: 'nasu'),
  QuestItem(emoji: '🫑', en: 'Green pepper', jp: 'ピーマン', romaji: 'piman'),
];

const questSayuran = Quest(
  id: 'sayuran',
  emoji: '🥕',
  title: 'Quest Sayuran',
  subtitle: '10 soal: wortel, tomat, jagung dan teman-teman',
  xp: 10,
  items: questSayuranItems,
);

// ---------- Quest Makanan (video makanan ORBIT Education, 10 Sep & 25 Okt 2026) ----------
const questMakananItems = <QuestItem>[
  QuestItem(emoji: '🍚', en: 'Rice', jp: 'ごはん', romaji: 'gohan'),
  QuestItem(emoji: '🍞', en: 'Bread', jp: 'パン', romaji: 'pan'),
  QuestItem(emoji: '🍖', en: 'Meat', jp: 'にく', romaji: 'niku'),
  QuestItem(emoji: '🐟', en: 'Fish', jp: 'さかな', romaji: 'sakana'),
  QuestItem(emoji: '🥚', en: 'Egg', jp: 'たまご', romaji: 'tamago'),
  QuestItem(emoji: '🍎', en: 'Apple', jp: 'りんご', romaji: 'ringo'),
  QuestItem(emoji: '🍌', en: 'Banana', jp: 'バナナ', romaji: 'banana'),
  QuestItem(emoji: '🍓', en: 'Strawberry', jp: 'いちご', romaji: 'ichigo'),
  QuestItem(emoji: '🍊', en: 'Tangerine', jp: 'みかん', romaji: 'mikan'),
  QuestItem(emoji: '🍇', en: 'Grapes', jp: 'ぶどう', romaji: 'budo'),
  QuestItem(emoji: '🧀', en: 'Cheese', jp: 'チーズ', romaji: 'chizu'),
  QuestItem(emoji: '☕', en: 'Coffee', jp: 'コーヒー', romaji: 'kohi'),
];

const questMakanan = Quest(
  id: 'makanan',
  emoji: '🍚',
  title: 'Quest Makanan',
  subtitle: '12 soal: nasi, roti, ikan, buah dan teman-teman',
  xp: 10,
  items: questMakananItems,
);

// ---------- Quest Angka (video angka ORBIT Education, 31 Mei & 14 Agu 2026) ----------
// Angka 4 memakai よん (bukan し) — seperti di video 14 Agu 2026.
const questAngkaItems = <QuestItem>[
  QuestItem(emoji: '1️⃣', en: 'One', jp: 'いち', romaji: 'ichi'),
  QuestItem(emoji: '2️⃣', en: 'Two', jp: 'に', romaji: 'ni'),
  QuestItem(emoji: '3️⃣', en: 'Three', jp: 'さん', romaji: 'san'),
  QuestItem(emoji: '4️⃣', en: 'Four', jp: 'よん', romaji: 'yon'),
  QuestItem(emoji: '5️⃣', en: 'Five', jp: 'ご', romaji: 'go'),
  QuestItem(emoji: '6️⃣', en: 'Six', jp: 'ろく', romaji: 'roku'),
  QuestItem(emoji: '7️⃣', en: 'Seven', jp: 'なな', romaji: 'nana'),
  QuestItem(emoji: '8️⃣', en: 'Eight', jp: 'はち', romaji: 'hachi'),
  QuestItem(emoji: '9️⃣', en: 'Nine', jp: 'きゅう', romaji: 'kyu'),
  QuestItem(emoji: '🔟', en: 'Ten', jp: 'じゅう', romaji: 'ju'),
];

const questAngka = Quest(
  id: 'angka',
  emoji: '🔢',
  title: 'Quest Angka',
  subtitle: '10 soal: angka 1 sampai 10 dalam Bahasa Jepang',
  xp: 10,
  items: questAngkaItems,
);

// ---------- Quest Sifat (video sifat ORBIT Education, 17 Jul 2026) ----------
const questSifatItems = <QuestItem>[
  QuestItem(emoji: '🏎️', en: 'Fast', jp: 'はやい', romaji: 'hayai'),
  QuestItem(emoji: '🐢', en: 'Slow', jp: 'おそい', romaji: 'osoi'),
  QuestItem(emoji: '🏋️', en: 'Heavy', jp: 'おもい', romaji: 'omoi'),
  QuestItem(emoji: '🪶', en: 'Light', jp: 'かるい', romaji: 'karui'),
  QuestItem(emoji: '📏', en: 'Long', jp: 'ながい', romaji: 'nagai'),
  QuestItem(emoji: '✏️', en: 'Short', jp: 'みじかい', romaji: 'mijikai'),
  QuestItem(emoji: '🛣️', en: 'Wide', jp: 'ひろい', romaji: 'hiroi'),
  QuestItem(emoji: '🧵', en: 'Narrow', jp: 'せまい', romaji: 'semai'),
];

const questSifat = Quest(
  id: 'sifat',
  emoji: '⚡',
  title: 'Quest Sifat',
  subtitle: '8 soal: cepat, lambat, berat, ringan dan teman-teman',
  xp: 10,
  items: questSifatItems,
);

/// Daftar semua quest. Quest berikutnya tinggal ditambah di sini.
const allQuests = <Quest>[
  questHewan,
  questHewanLiar,
  questTubuh,
  questPakaian,
  questAlam,
  questWarna,
  questSayuran,
  questMakanan,
  questAngka,
  questSifat,
];
