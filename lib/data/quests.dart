/// Quest ala video 60SecLessons (ORBIT Education, 26 Nov 2026):
/// kuis kosakata hewan 8 soal — tiap soal menampilkan gambar hewan + kata
/// Inggris, lalu 3 pilihan jawaban Bahasa Jepang (hiragana + romaji).
/// Audio: "Kore wa nan desu ka?" lalu kata benar diucapkan dua kali.
///
/// Isi soal mengikuti urutan video: Chicken, Cow, Cat, Horse, Mouse,
/// Dog, Goat, Pig.
class QuestAnimal {
  const QuestAnimal({
    required this.emoji,
    required this.en,
    required this.jp,
    required this.romaji,
  });

  final String emoji; // gambar hewan (pengganti ilustrasi kartun video)
  final String en; // kata Inggris (ditampilkan di atas, seperti di video)
  final String jp; // jawaban benar (hiragana)
  final String romaji; // pelafalan jawaban benar
}

const questAnimals = <QuestAnimal>[
  QuestAnimal(emoji: '🐔', en: 'Chicken', jp: 'にわとり', romaji: 'niwatori'),
  QuestAnimal(emoji: '🐄', en: 'Cow', jp: 'うし', romaji: 'ushi'),
  QuestAnimal(emoji: '🐱', en: 'Cat', jp: 'ねこ', romaji: 'neko'),
  QuestAnimal(emoji: '🐴', en: 'Horse', jp: 'うま', romaji: 'uma'),
  QuestAnimal(emoji: '🐭', en: 'Mouse', jp: 'ねずみ', romaji: 'nezumi'),
  QuestAnimal(emoji: '🐶', en: 'Dog', jp: 'いぬ', romaji: 'inu'),
  QuestAnimal(emoji: '🐐', en: 'Goat', jp: 'やぎ', romaji: 'yagi'),
  QuestAnimal(emoji: '🐷', en: 'Pig', jp: 'ぶた', romaji: 'buta'),
];

/// Satu quest: kumpulan soal dari satu tema.
class Quest {
  const Quest({
    required this.id,
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.xp,
    required this.animals,
  });

  final String id;
  final String emoji;
  final String title;
  final String subtitle;
  final int xp; // XP yang didapat saat menyelesaikan quest
  final List<QuestAnimal> animals; // satu hewan = satu soal

  int get questionCount => animals.length;
}

const questHewan = Quest(
  id: 'hewan',
  emoji: '🐾',
  title: 'Quest Hewan',
  subtitle: '8 soal: tebak nama hewan dalam Bahasa Jepang',
  xp: 10,
  animals: questAnimals,
);

/// Daftar semua quest. Quest berikutnya tinggal ditambah di sini.
const allQuests = <Quest>[questHewan];
