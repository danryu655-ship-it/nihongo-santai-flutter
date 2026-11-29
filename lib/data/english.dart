// Data belajar Bahasa Inggris (mode EN): kosakata, frasa, grammar,
// kuis, dan Mock Test Bahasa Inggris. Semua lokal/offline.

import 'mock_test.dart';
import 'quiz.dart';

/// Satu kata bahasa Inggris + artinya + jenis kata.
/// [jp] padanan Jepangnya (kana) — agar tiap kata tampil 3 bahasa.
class EnglishWord {
  const EnglishWord({
    required this.en,
    required this.id,
    required this.type,
    this.jp,
  });

  final String en;
  final String id;
  final String type; // noun | verb | adj | adv | ...
  final String? jp;
}

/// Satu frasa sehari-hari.
/// [jp] padanan Jepangnya — agar tiap frasa tampil 3 bahasa.
class EnglishPhrase {
  const EnglishPhrase({required this.en, required this.id, this.jp});

  final String en;
  final String id;
  final String? jp;
}

/// Satu poin grammar Inggris.
class EnglishGrammar {
  const EnglishGrammar({
    required this.title,
    required this.rule,
    required this.examples,
  });

  final String title;
  final String rule; // penjelasan singkat (Bahasa Indonesia)
  final List<EnglishPhrase> examples; // contoh kalimat en + id
}

/// 120 kosakata dasar Inggris.
const List<EnglishWord> englishVocab = [
  // --- Sapaan & waktu (12) ---
  EnglishWord(en: 'hello', id: 'halo', type: 'interjection', jp: 'こんにちは'),
  EnglishWord(
    en: 'goodbye',
    id: 'selamat tinggal',
    type: 'interjection',
    jp: 'さようなら',
  ),
  EnglishWord(en: 'please', id: 'tolong', type: 'adverb', jp: 'おねがいします'),
  EnglishWord(en: 'thank you', id: 'terima kasih', type: 'phrase', jp: 'ありがとう'),
  EnglishWord(en: 'sorry', id: 'maaf', type: 'adjective', jp: 'すみません'),
  EnglishWord(en: 'yes', id: 'ya', type: 'adverb', jp: 'はい'),
  EnglishWord(en: 'no', id: 'tidak', type: 'adverb', jp: 'いいえ'),
  EnglishWord(en: 'morning', id: 'pagi', type: 'noun', jp: 'あさ'),
  EnglishWord(en: 'afternoon', id: 'siang/sore', type: 'noun', jp: 'ひる'),
  EnglishWord(en: 'evening', id: 'malam (sore)', type: 'noun', jp: 'ゆうがた'),
  EnglishWord(en: 'today', id: 'hari ini', type: 'adverb', jp: 'きょう'),
  EnglishWord(en: 'tomorrow', id: 'besok', type: 'adverb', jp: 'あした'),
  // --- Keluarga & orang (14) ---
  EnglishWord(en: 'father', id: 'ayah', type: 'noun', jp: 'ちち'),
  EnglishWord(en: 'mother', id: 'ibu', type: 'noun', jp: 'はは'),
  EnglishWord(en: 'brother', id: 'saudara laki-laki', type: 'noun', jp: 'あに'),
  EnglishWord(en: 'sister', id: 'saudara perempuan', type: 'noun', jp: 'あね'),
  EnglishWord(en: 'son', id: 'anak laki-laki', type: 'noun', jp: 'むすこ'),
  EnglishWord(en: 'daughter', id: 'anak perempuan', type: 'noun', jp: 'むすめ'),
  EnglishWord(en: 'family', id: 'keluarga', type: 'noun', jp: 'かぞく'),
  EnglishWord(en: 'friend', id: 'teman', type: 'noun', jp: 'ともだち'),
  EnglishWord(en: 'baby', id: 'bayi', type: 'noun', jp: 'あかちゃん'),
  EnglishWord(en: 'child', id: 'anak', type: 'noun', jp: 'こども'),
  EnglishWord(en: 'man', id: 'pria', type: 'noun', jp: 'おとこ'),
  EnglishWord(en: 'woman', id: 'wanita', type: 'noun', jp: 'おんな'),
  EnglishWord(en: 'teacher', id: 'guru', type: 'noun', jp: 'せんせい'),
  EnglishWord(en: 'student', id: 'murid', type: 'noun', jp: 'がくせい'),
  // --- Makanan & minuman (18) ---
  EnglishWord(en: 'water', id: 'air', type: 'noun', jp: 'みず'),
  EnglishWord(en: 'rice', id: 'nasi', type: 'noun', jp: 'ごはん'),
  EnglishWord(en: 'bread', id: 'roti', type: 'noun', jp: 'パン'),
  EnglishWord(en: 'egg', id: 'telur', type: 'noun', jp: 'たまご'),
  EnglishWord(en: 'fish', id: 'ikan', type: 'noun', jp: 'さかな'),
  EnglishWord(en: 'chicken', id: 'ayam', type: 'noun', jp: 'とりにく'),
  EnglishWord(en: 'meat', id: 'daging', type: 'noun', jp: 'にく'),
  EnglishWord(en: 'milk', id: 'susu', type: 'noun', jp: 'ぎゅうにゅう'),
  EnglishWord(en: 'coffee', id: 'kopi', type: 'noun', jp: 'コーヒー'),
  EnglishWord(en: 'tea', id: 'teh', type: 'noun', jp: 'おちゃ'),
  EnglishWord(en: 'juice', id: 'jus', type: 'noun', jp: 'ジュース'),
  EnglishWord(en: 'fruit', id: 'buah', type: 'noun', jp: 'くだもの'),
  EnglishWord(en: 'apple', id: 'apel', type: 'noun', jp: 'りんご'),
  EnglishWord(en: 'banana', id: 'pisang', type: 'noun', jp: 'バナナ'),
  EnglishWord(en: 'sugar', id: 'gula', type: 'noun', jp: 'さとう'),
  EnglishWord(en: 'salt', id: 'garam', type: 'noun', jp: 'しお'),
  EnglishWord(en: 'breakfast', id: 'sarapan', type: 'noun', jp: 'あさごはん'),
  EnglishWord(en: 'dinner', id: 'makan malam', type: 'noun', jp: 'ばんごはん'),
  // --- Sekolah & kerja (14) ---
  EnglishWord(en: 'book', id: 'buku', type: 'noun', jp: 'ほん'),
  EnglishWord(en: 'pen', id: 'pena', type: 'noun', jp: 'ペン'),
  EnglishWord(en: 'school', id: 'sekolah', type: 'noun', jp: 'がっこう'),
  EnglishWord(en: 'class', id: 'kelas', type: 'noun', jp: 'クラス'),
  EnglishWord(en: 'lesson', id: 'pelajaran', type: 'noun', jp: 'じゅぎょう'),
  EnglishWord(en: 'homework', id: 'pekerjaan rumah', type: 'noun', jp: 'しゅくだい'),
  EnglishWord(en: 'question', id: 'pertanyaan', type: 'noun', jp: 'しつもん'),
  EnglishWord(en: 'answer', id: 'jawaban', type: 'noun', jp: 'こたえ'),
  EnglishWord(en: 'work', id: 'pekerjaan', type: 'noun', jp: 'しごと'),
  EnglishWord(en: 'office', id: 'kantor', type: 'noun', jp: 'オフィス'),
  EnglishWord(en: 'money', id: 'uang', type: 'noun', jp: 'おかね'),
  EnglishWord(en: 'time', id: 'waktu', type: 'noun', jp: 'じかん'),
  EnglishWord(en: 'computer', id: 'komputer', type: 'noun', jp: 'コンピューター'),
  EnglishWord(en: 'phone', id: 'telepon', type: 'noun', jp: 'でんわ'),
  // --- Perjalanan & tempat (18) ---
  EnglishWord(en: 'house', id: 'rumah', type: 'noun', jp: 'いえ'),
  EnglishWord(en: 'room', id: 'kamar', type: 'noun', jp: 'へや'),
  EnglishWord(en: 'door', id: 'pintu', type: 'noun', jp: 'ドア'),
  EnglishWord(en: 'window', id: 'jendela', type: 'noun', jp: 'まど'),
  EnglishWord(en: 'table', id: 'meja', type: 'noun', jp: 'テーブル'),
  EnglishWord(en: 'chair', id: 'kursi', type: 'noun', jp: 'いす'),
  EnglishWord(en: 'bed', id: 'tempat tidur', type: 'noun', jp: 'ベッド'),
  EnglishWord(en: 'kitchen', id: 'dapur', type: 'noun', jp: 'だいどころ'),
  EnglishWord(en: 'bathroom', id: 'kamar mandi', type: 'noun', jp: 'おふろ'),
  EnglishWord(en: 'street', id: 'jalan', type: 'noun', jp: 'みち'),
  EnglishWord(en: 'city', id: 'kota', type: 'noun', jp: 'まち'),
  EnglishWord(en: 'village', id: 'desa', type: 'noun', jp: 'むら'),
  EnglishWord(en: 'shop', id: 'toko', type: 'noun', jp: 'みせ'),
  EnglishWord(en: 'market', id: 'pasar', type: 'noun', jp: 'いちば'),
  EnglishWord(en: 'station', id: 'stasiun', type: 'noun', jp: 'えき'),
  EnglishWord(en: 'train', id: 'kereta', type: 'noun', jp: 'でんしゃ'),
  EnglishWord(en: 'bus', id: 'bus', type: 'noun', jp: 'バス'),
  EnglishWord(en: 'car', id: 'mobil', type: 'noun', jp: 'くるま'),
  // --- Tubuh & alam (16) ---
  EnglishWord(en: 'head', id: 'kepala', type: 'noun', jp: 'あたま'),
  EnglishWord(en: 'eye', id: 'mata', type: 'noun', jp: 'め'),
  EnglishWord(en: 'ear', id: 'telinga', type: 'noun', jp: 'みみ'),
  EnglishWord(en: 'nose', id: 'hidung', type: 'noun', jp: 'はな'),
  EnglishWord(en: 'mouth', id: 'mulut', type: 'noun', jp: 'くち'),
  EnglishWord(en: 'hand', id: 'tangan', type: 'noun', jp: 'て'),
  EnglishWord(en: 'foot', id: 'kaki', type: 'noun', jp: 'あし'),
  EnglishWord(en: 'hair', id: 'rambut', type: 'noun', jp: 'かみ'),
  EnglishWord(en: 'sun', id: 'matahari', type: 'noun', jp: 'たいよう'),
  EnglishWord(en: 'moon', id: 'bulan', type: 'noun', jp: 'つき'),
  EnglishWord(en: 'sky', id: 'langit', type: 'noun', jp: 'そら'),
  EnglishWord(en: 'sea', id: 'laut', type: 'noun', jp: 'うみ'),
  EnglishWord(en: 'river', id: 'sungai', type: 'noun', jp: 'かわ'),
  EnglishWord(en: 'mountain', id: 'gunung', type: 'noun', jp: 'やま'),
  EnglishWord(en: 'tree', id: 'pohon', type: 'noun', jp: 'き'),
  EnglishWord(en: 'rain', id: 'hujan', type: 'noun', jp: 'あめ'),
  // --- Kata kerja (16) ---
  EnglishWord(en: 'eat', id: 'makan', type: 'verb', jp: 'たべる'),
  EnglishWord(en: 'drink', id: 'minum', type: 'verb', jp: 'のむ'),
  EnglishWord(en: 'sleep', id: 'tidur', type: 'verb', jp: 'ねる'),
  EnglishWord(en: 'walk', id: 'berjalan', type: 'verb', jp: 'あるく'),
  EnglishWord(en: 'run', id: 'berlari', type: 'verb', jp: 'はしる'),
  EnglishWord(en: 'sit', id: 'duduk', type: 'verb', jp: 'すわる'),
  EnglishWord(en: 'read', id: 'membaca', type: 'verb', jp: 'よむ'),
  EnglishWord(en: 'write', id: 'menulis', type: 'verb', jp: 'かく'),
  EnglishWord(en: 'speak', id: 'berbicara', type: 'verb', jp: 'はなす'),
  EnglishWord(en: 'listen', id: 'mendengarkan', type: 'verb', jp: 'きく'),
  EnglishWord(en: 'learn', id: 'belajar', type: 'verb', jp: 'まなぶ'),
  EnglishWord(en: 'buy', id: 'membeli', type: 'verb', jp: 'かう'),
  EnglishWord(en: 'open', id: 'membuka', type: 'verb', jp: 'あける'),
  EnglishWord(en: 'go', id: 'pergi', type: 'verb', jp: 'いく'),
  EnglishWord(en: 'come', id: 'datang', type: 'verb', jp: 'くる'),
  EnglishWord(en: 'help', id: 'membantu', type: 'verb', jp: 'たすける'),
  // --- Kata sifat (12) ---
  EnglishWord(en: 'big', id: 'besar', type: 'adjective', jp: 'おおきい'),
  EnglishWord(en: 'small', id: 'kecil', type: 'adjective', jp: 'ちいさい'),
  EnglishWord(en: 'long', id: 'panjang', type: 'adjective', jp: 'ながい'),
  EnglishWord(en: 'short', id: 'pendek', type: 'adjective', jp: 'みじかい'),
  EnglishWord(en: 'hot', id: 'panas', type: 'adjective', jp: 'あつい'),
  EnglishWord(en: 'cold', id: 'dingin', type: 'adjective', jp: 'さむい'),
  EnglishWord(en: 'new', id: 'baru', type: 'adjective', jp: 'あたらしい'),
  EnglishWord(en: 'old', id: 'lama/tua', type: 'adjective', jp: 'ふるい'),
  EnglishWord(en: 'good', id: 'baik', type: 'adjective', jp: 'いい'),
  EnglishWord(en: 'happy', id: 'senang', type: 'adjective', jp: 'うれしい'),
  EnglishWord(en: 'fast', id: 'cepat', type: 'adjective', jp: 'はやい'),
  EnglishWord(en: 'easy', id: 'mudah', type: 'adjective', jp: 'かんたん'),
];

/// 30 frasa sehari-hari Inggris.
const List<EnglishPhrase> englishPhrases = [
  EnglishPhrase(en: 'Good morning.', id: 'Selamat pagi.', jp: 'おはようございます。'),
  EnglishPhrase(en: 'How are you?', id: 'Apa kabar?', jp: 'おげんきですか。'),
  EnglishPhrase(
    en: "I'm fine, thank you.",
    id: 'Saya baik, terima kasih.',
    jp: 'げんきです、ありがとう。',
  ),
  EnglishPhrase(
    en: "What's your name?",
    id: 'Siapa namamu?',
    jp: 'おなまえはなんですか。',
  ),
  EnglishPhrase(en: 'My name is...', id: 'Nama saya...', jp: 'わたしのなまえは…です。'),
  EnglishPhrase(
    en: 'Nice to meet you.',
    id: 'Senang bertemu denganmu.',
    jp: 'はじめまして。',
  ),
  EnglishPhrase(
    en: 'Where are you from?',
    id: 'Kamu dari mana?',
    jp: 'どこからきましたか。',
  ),
  EnglishPhrase(
    en: "I'm from Indonesia.",
    id: 'Saya dari Indonesia.',
    jp: 'インドネシアからきました。',
  ),
  EnglishPhrase(en: 'How old are you?', id: 'Berapa umurmu?', jp: 'なんさいですか。'),
  EnglishPhrase(en: 'Excuse me.', id: 'Permisi.', jp: 'すみません。'),
  EnglishPhrase(en: "I'm sorry.", id: 'Maafkan saya.', jp: 'ごめんなさい。'),
  EnglishPhrase(
    en: 'Thank you very much.',
    id: 'Terima kasih banyak.',
    jp: 'どうもありがとうございます。',
  ),
  EnglishPhrase(en: "You're welcome.", id: 'Sama-sama.', jp: 'どういたしまして。'),
  EnglishPhrase(
    en: 'Please help me.',
    id: 'Tolong bantu saya.',
    jp: 'たすけてください。',
  ),
  EnglishPhrase(
    en: "I don't understand.",
    id: 'Saya tidak mengerti.',
    jp: 'わかりません。',
  ),
  EnglishPhrase(
    en: 'Can you speak slowly?',
    id: 'Bisakah kamu bicara pelan-pelan?',
    jp: 'ゆっくりはなしてください。',
  ),
  EnglishPhrase(en: 'What is this?', id: 'Apa ini?', jp: 'これはなんですか。'),
  EnglishPhrase(
    en: 'How much is this?',
    id: 'Berapa harganya?',
    jp: 'これはいくらですか。',
  ),
  EnglishPhrase(en: 'I like it.', id: 'Saya menyukainya.', jp: 'すきです。'),
  EnglishPhrase(
    en: "I don't like it.",
    id: 'Saya tidak menyukainya.',
    jp: 'すきじゃありません。',
  ),
  EnglishPhrase(
    en: 'Where is the toilet?',
    id: 'Di mana toilet?',
    jp: 'トイレはどこですか。',
  ),
  EnglishPhrase(
    en: 'What time is it?',
    id: 'Jam berapa sekarang?',
    jp: 'いまなんじですか。',
  ),
  EnglishPhrase(
    en: 'See you tomorrow.',
    id: 'Sampai jumpa besok.',
    jp: 'またあした。',
  ),
  EnglishPhrase(en: 'Good night.', id: 'Selamat malam.', jp: 'おやすみなさい。'),
  EnglishPhrase(
    en: 'Have a nice day!',
    id: 'Semoga harimu menyenangkan!',
    jp: 'よいいちにちを！',
  ),
  EnglishPhrase(
    en: 'Can I have the bill, please?',
    id: 'Boleh minta bonnya?',
    jp: 'おかいけいをおねがいします。',
  ),
  EnglishPhrase(
    en: 'I want to go to...',
    id: 'Saya ingin pergi ke...',
    jp: '…にいきたいです。',
  ),
  EnglishPhrase(
    en: 'Do you speak English?',
    id: 'Apakah kamu bisa berbahasa Inggris?',
    jp: 'えいごをはなせますか。',
  ),
  EnglishPhrase(en: 'Yes, a little.', id: 'Ya, sedikit.', jp: 'はい、すこし。'),
  EnglishPhrase(en: 'Goodbye!', id: 'Selamat tinggal!', jp: 'さようなら！'),
];

/// 12 poin grammar dasar Inggris.
const List<EnglishGrammar> englishGrammar = [
  EnglishGrammar(
    title: 'To be (am / is / are)',
    rule: 'I + am, he/she/it + is, you/we/they + are. Dipakai untuk keadaan & identitas.',
    examples: [
      EnglishPhrase(en: 'I am a student.', id: 'Saya seorang murid.'),
      EnglishPhrase(en: 'She is happy.', id: 'Dia (perempuan) senang.'),
    ],
  ),
  EnglishGrammar(
    title: 'A / An / The',
    rule: 'a + kata berawalan bunyi konsonan (a book), an + bunyi vokal (an apple), the untuk yang sudah jelas (the sun).',
    examples: [
      EnglishPhrase(en: 'I have a pen.', id: 'Saya punya sebuah pena.'),
      EnglishPhrase(en: 'This is an egg.', id: 'Ini sebuah telur.'),
    ],
  ),
  EnglishGrammar(
    title: 'Present Simple',
    rule: 'Kebiasaan & fakta: Subject + verb. He/she/it tambah -s (He eats rice).',
    examples: [
      EnglishPhrase(
        en: 'I eat rice every day.',
        id: 'Saya makan nasi setiap hari.',
      ),
      EnglishPhrase(en: 'She reads a book.', id: 'Dia membaca buku.'),
    ],
  ),
  EnglishGrammar(
    title: 'Past Simple',
    rule: 'Kejadian lampau: verb bentuk ke-2 (go → went, eat → ate, + -ed untuk regular).',
    examples: [
      EnglishPhrase(
        en: 'I went to school yesterday.',
        id: 'Saya pergi ke sekolah kemarin.',
      ),
      EnglishPhrase(
        en: 'He watched TV last night.',
        id: 'Dia menonton TV tadi malam.',
      ),
    ],
  ),
  EnglishGrammar(
    title: 'Plural (-s / -es)',
    rule: 'Umumnya + -s (book → books). Berakhiran -s/-x/-ch/-sh tambah -es (box → boxes).',
    examples: [
      EnglishPhrase(en: 'Two books.', id: 'Dua buku.'),
      EnglishPhrase(en: 'Three boxes.', id: 'Tiga kotak.'),
    ],
  ),
  EnglishGrammar(
    title: 'Prepositions (in / on / at)',
    rule: 'in + bulan/tahun/pagi (in July), on + hari/tanggal (on Monday), at + jam (at 7 o’clock).',
    examples: [
      EnglishPhrase(en: 'I wake up at 6 o’clock.', id: 'Saya bangun jam 6.'),
      EnglishPhrase(
        en: 'My birthday is on Monday.',
        id: 'Ulang tahunku hari Senin.',
      ),
    ],
  ),
  EnglishGrammar(
    title: 'Can / Can’t',
    rule: 'Can = bisa/sanggup. Can’t = tidak bisa. Bentuknya sama untuk semua subject.',
    examples: [
      EnglishPhrase(en: 'I can swim.', id: 'Saya bisa berenang.'),
      EnglishPhrase(en: "She can't drive.", id: 'Dia tidak bisa menyetir.'),
    ],
  ),
  EnglishGrammar(
    title: 'Comparatives',
    rule: 'Bandingkan dua hal: adjective pendek + -er than (bigger than), panjang pakai more (more beautiful than).',
    examples: [
      EnglishPhrase(
        en: 'This book is bigger than that one.',
        id: 'Buku ini lebih besar dari yang itu.',
      ),
      EnglishPhrase(
        en: 'English is more difficult than Indonesian.',
        id: 'Bahasa Inggris lebih sulit dari Bahasa Indonesia.',
      ),
    ],
  ),
  EnglishGrammar(
    title: 'There is / There are',
    rule: 'There is + satu benda, There are + banyak benda.',
    examples: [
      EnglishPhrase(
        en: 'There is a book on the table.',
        id: 'Ada sebuah buku di atas meja.',
      ),
      EnglishPhrase(en: 'There are two cats.', id: 'Ada dua kucing.'),
    ],
  ),
  EnglishGrammar(
    title: 'Possessive (my / your / ’s)',
    rule: 'my/your/his/her = milikku/milikmu. Nama + ’s = milik (Tom’s book = buku Tom).',
    examples: [
      EnglishPhrase(en: 'This is my bag.', id: 'Ini tas saya.'),
      EnglishPhrase(en: "That is Anna's house.", id: 'Itu rumah Anna.'),
    ],
  ),
  EnglishGrammar(
    title: 'Questions (Do / Does / What / Where)',
    rule: 'Do + I/you/we/they, Does + he/she/it. What = apa, Where = di mana, When = kapan.',
    examples: [
      EnglishPhrase(en: 'Do you like tea?', id: 'Apakah kamu suka teh?'),
      EnglishPhrase(en: 'Where do you live?', id: 'Di mana kamu tinggal?'),
    ],
  ),
  EnglishGrammar(
    title: 'Adverbs of Frequency',
    rule: 'always (selalu) > usually (biasanya) > sometimes (kadang) > never (tidak pernah). Diletakkan sebelum kata kerja.',
    examples: [
      EnglishPhrase(en: 'I always eat breakfast.', id: 'Saya selalu sarapan.'),
      EnglishPhrase(
        en: 'He never drinks coffee.',
        id: 'Dia tidak pernah minum kopi.',
      ),
    ],
  ),
];

/// Kuis kosakata Inggris (10 soal).
const List<QuizQuestion> englishQuizVocab = [
  QuizQuestion(
    question: '"Apple" artinya apa?',
    options: ['Apel', 'Pisang', 'Jeruk', 'Anggur'],
    answerIndex: 0,
  ),
  QuizQuestion(
    question: '"Book" artinya apa?',
    options: ['Pena', 'Buku', 'Meja', 'Tas'],
    answerIndex: 1,
  ),
  QuizQuestion(
    question: '"Water" artinya apa?',
    options: ['Api', 'Air', 'Nasi', 'Teh'],
    answerIndex: 1,
  ),
  QuizQuestion(
    question: '"Happy" artinya apa?',
    options: ['Sedih', 'Marah', 'Senang', 'Lelah'],
    answerIndex: 2,
  ),
  QuizQuestion(
    question: '"Teacher" artinya apa?',
    options: ['Murid', 'Dokter', 'Guru', 'Teman'],
    answerIndex: 2,
  ),
  QuizQuestion(
    question: '"Big" artinya apa?',
    options: ['Kecil', 'Besar', 'Panjang', 'Pendek'],
    answerIndex: 1,
  ),
  QuizQuestion(
    question: '"Eat" artinya apa?',
    options: ['Minum', 'Tidur', 'Makan', 'Berlari'],
    answerIndex: 2,
  ),
  QuizQuestion(
    question: '"House" artinya apa?',
    options: ['Rumah', 'Sekolah', 'Toko', 'Kantor'],
    answerIndex: 0,
  ),
  QuizQuestion(
    question: '"Fast" artinya apa?',
    options: ['Lambat', 'Cepat', 'Kuat', 'Mudah'],
    answerIndex: 1,
  ),
  QuizQuestion(
    question: '"Morning" artinya apa?',
    options: ['Malam', 'Siang', 'Sore', 'Pagi'],
    answerIndex: 3,
  ),
];

/// Kuis grammar Inggris (10 soal).
const List<QuizQuestion> englishQuizGrammar = [
  QuizQuestion(
    question: 'I ___ a student.',
    options: ['am', 'is', 'are', 'be'],
    answerIndex: 0,
  ),
  QuizQuestion(
    question: 'She ___ happy today.',
    options: ['am', 'is', 'are', 'be'],
    answerIndex: 1,
  ),
  QuizQuestion(
    question: 'This is ___ apple.',
    options: ['a', 'an', 'the', '—'],
    answerIndex: 1,
  ),
  QuizQuestion(
    question: 'He ___ rice every day.',
    options: ['eat', 'eats', 'eating', 'ate'],
    answerIndex: 1,
  ),
  QuizQuestion(
    question: 'I ___ to school yesterday.',
    options: ['go', 'goes', 'went', 'going'],
    answerIndex: 2,
  ),
  QuizQuestion(
    question: 'There ___ two books on the table.',
    options: ['is', 'are', 'am', 'be'],
    answerIndex: 1,
  ),
  QuizQuestion(
    question: 'I wake up ___ 6 o’clock.',
    options: ['in', 'on', 'at', 'of'],
    answerIndex: 2,
  ),
  QuizQuestion(
    question: 'She ___ swim very well.',
    options: ['can', 'cans', 'could to', 'can to'],
    answerIndex: 0,
  ),
  QuizQuestion(
    question: 'This book is ___ than that one.',
    options: ['big', 'bigger', 'biggest', 'more big'],
    answerIndex: 1,
  ),
  QuizQuestion(
    question: '___ you like coffee?',
    options: ['Does', 'Do', 'Is', 'Are'],
    answerIndex: 1,
  ),
];

/// Mock English — Set 1 (24 soal, 30 menit, level Beginner/A1).
/// Skor: tiap bagian /25, total /100, lulus bila total ≥ 60 dan tiap bagian ≥ 10.
const MockSet mockEnglishSet1 = MockSet(
  id: 'en-set1',
  title: 'Mock English — Set 1',
  level: 'Beginner',
  lang: 'en',
  sectionMax: 25,
  passTotal: 60,
  passSection: 10,
  note: 'Beginner • 24 soal • 30 menit',
  questions: [
    // ================= Vocabulary (8) =================
    MockQuestion(
      section: MockSection.mojiGoi,
      question: 'What does "library" mean?',
      options: ['Perpustakaan', 'Sekolah', 'Toko buku', 'Kantor'],
      answerIndex: 0,
      explanation: 'Library = perpustakaan, tempat meminjam buku.',
    ),
    MockQuestion(
      section: MockSection.mojiGoi,
      question: 'Choose the word that means "cepat".',
      options: ['slow', 'fast', 'late', 'easy'],
      answerIndex: 1,
      explanation: 'Fast = cepat. Slow = lambat.',
    ),
    MockQuestion(
      section: MockSection.mojiGoi,
      question: 'What is the opposite of "hot"?',
      options: ['warm', 'cold', 'big', 'new'],
      answerIndex: 1,
      explanation: 'Hot (panas) ↔ cold (dingin).',
    ),
    MockQuestion(
      section: MockSection.mojiGoi,
      question: 'I drink ___ every morning.',
      options: ['bread', 'rice', 'water', 'book'],
      answerIndex: 2,
      explanation: 'Drink (minum) butuh cairan: water (air).',
    ),
    MockQuestion(
      section: MockSection.mojiGoi,
      question: 'What does "beautiful" mean?',
      options: ['Indah', 'Besar', 'Kuat', 'Sulit'],
      answerIndex: 0,
      explanation: 'Beautiful = indah/cantik.',
    ),
    MockQuestion(
      section: MockSection.mojiGoi,
      question: 'Choose the correct word: I read a ___ every night.',
      options: ['book', 'bread', 'water', 'chair'],
      answerIndex: 0,
      explanation: 'Read (membaca) pasangannya book (buku).',
    ),
    MockQuestion(
      section: MockSection.mojiGoi,
      question: 'What does "doctor" mean?',
      options: ['Guru', 'Murid', 'Dokter', 'Teman'],
      answerIndex: 2,
      explanation: 'Doctor = dokter.',
    ),
    MockQuestion(
      section: MockSection.mojiGoi,
      question: 'Choose the word that means "rumah".',
      options: ['house', 'horse', 'mouse', 'homework'],
      answerIndex: 0,
      explanation: 'House = rumah. Horse = kuda.',
    ),
    // ================= Grammar (8) =================
    MockQuestion(
      section: MockSection.bunpou,
      question: 'They ___ my friends.',
      options: ['is', 'am', 'are', 'be'],
      answerIndex: 2,
      explanation: 'They pakai are: They are my friends.',
    ),
    MockQuestion(
      section: MockSection.bunpou,
      question: 'She ___ to school by bus.',
      options: ['go', 'goes', 'going', 'went to'],
      answerIndex: 1,
      explanation: 'She + verb -s: She goes to school.',
    ),
    MockQuestion(
      section: MockSection.bunpou,
      question: 'I ___ a book yesterday.',
      options: ['read', 'reads', 'reading', 'is reading'],
      answerIndex: 0,
      explanation:
          'Yesterday = lampau; read bentuk lampau tetap "read" (dibaca "red").',
    ),
    MockQuestion(
      section: MockSection.bunpou,
      question: 'There ___ a cat in the garden.',
      options: ['are', 'is', 'am', 'were'],
      answerIndex: 1,
      explanation: 'Satu kucing: There is a cat.',
    ),
    MockQuestion(
      section: MockSection.bunpou,
      question: 'My birthday is ___ July.',
      options: ['on', 'at', 'in', 'of'],
      answerIndex: 2,
      explanation: 'Bulan pakai in: in July.',
    ),
    MockQuestion(
      section: MockSection.bunpou,
      question: '___ she speak English?',
      options: ['Do', 'Does', 'Is', 'Are'],
      answerIndex: 1,
      explanation: 'She pakai Does: Does she speak English?',
    ),
    MockQuestion(
      section: MockSection.bunpou,
      question: 'This bag is ___ than that one.',
      options: ['cheap', 'cheaper', 'cheapest', 'more cheap'],
      answerIndex: 1,
      explanation: 'Comparative: cheaper than.',
    ),
    MockQuestion(
      section: MockSection.bunpou,
      question: 'I ___ swim, but I can’t drive.',
      options: ['cans', 'can', 'could to', 'am can'],
      answerIndex: 1,
      explanation: 'Can bentuknya sama untuk semua subject: I can swim.',
    ),
    // ================= Reading (4) =================
    MockQuestion(
      section: MockSection.dokkai,
      passage: 'Hi! My name is Anna. I am 12 years old. I live in Jakarta with my family. I have one brother and one sister. Every morning, I go to school by bus. My favorite subject is English.',
      question: 'Where does Anna live?',
      options: ['Jakarta', 'Bandung', 'Surabaya', 'Medan'],
      answerIndex: 0,
      explanation: 'Tertulis: I live in Jakarta.',
    ),
    MockQuestion(
      section: MockSection.dokkai,
      passage: 'Hi! My name is Anna. I am 12 years old. I live in Jakarta with my family. I have one brother and one sister. Every morning, I go to school by bus. My favorite subject is English.',
      question: 'What is Anna’s favorite subject?',
      options: ['Math', 'English', 'Science', 'Art'],
      answerIndex: 1,
      explanation: 'Tertulis: My favorite subject is English.',
    ),
    MockQuestion(
      section: MockSection.dokkai,
      passage: 'Tom is a doctor. He works at a hospital. He wakes up at 6 o’clock every day. He eats breakfast at home, then he goes to work by car. He likes his job very much.',
      question: 'Where does Tom work?',
      options: ['At a school', 'At a hospital', 'At a shop', 'At home'],
      answerIndex: 1,
      explanation: 'Tertulis: He works at a hospital.',
    ),
    MockQuestion(
      section: MockSection.dokkai,
      passage: 'Tom is a doctor. He works at a hospital. He wakes up at 6 o’clock every day. He eats breakfast at home, then he goes to work by car. He likes his job very much.',
      question: 'How does Tom go to work?',
      options: ['By bus', 'By train', 'By car', 'On foot'],
      answerIndex: 2,
      explanation: 'Tertulis: he goes to work by car.',
    ),
    // ================= Listening (4) =================
    MockQuestion(
      section: MockSection.choukai,
      audioScript: 'Woman: Excuse me, where is the station? Man: It is next to the bank.',
      question: 'Where is the station?',
      options: [
        'Next to the bank',
        'Behind the school',
        'In front of the shop',
        'Near the park',
      ],
      answerIndex: 0,
      explanation: 'Terdengar: It is next to the bank.',
    ),
    MockQuestion(
      section: MockSection.choukai,
      audioScript: 'Man: What time is it now? Woman: It is half past three.',
      question: 'What time is it?',
      options: [
        'Three o’clock',
        'Half past three',
        'Four o’clock',
        'Two thirty',
      ],
      answerIndex: 1,
      explanation: 'Terdengar: It is half past three (jam 3.30).',
    ),
    MockQuestion(
      section: MockSection.choukai,
      audioScript:
          'Woman: What do you want to drink? Man: Orange juice, please.',
      question: 'What does the man want?',
      options: ['Coffee', 'Tea', 'Orange juice', 'Water'],
      answerIndex: 2,
      explanation: 'Terdengar: Orange juice, please.',
    ),
    MockQuestion(
      section: MockSection.choukai,
      audioScript: 'Man: Do you like football? Woman: Yes, I love it. I play every Sunday.',
      question: 'When does the woman play football?',
      options: ['Every day', 'Every Sunday', 'Every Saturday', 'Every Monday'],
      answerIndex: 1,
      explanation: 'Terdengar: I play every Sunday.',
    ),
  ],
);
