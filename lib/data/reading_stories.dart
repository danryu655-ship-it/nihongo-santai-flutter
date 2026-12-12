// Data Cerita Bacaan (Reading Story) N5 — ditulis manual.
// Tiap kalimat dipecah jadi segmen; segmen berkanji membawa furigana
// supaya layar bisa menggambar bacaan kecil di atas kanji.

/// Satu segmen kalimat: teks + furigana (kosong bila kana biasa).
class StorySegment {
  const StorySegment(this.text, [this.furigana = '']);

  final String text;
  final String furigana;
}

/// Satu kalimat cerita + terjemahan Indonesia.
class StorySentence {
  const StorySentence({required this.segments, required this.indonesian});

  final List<StorySegment> segments;
  final String indonesian;

  /// Kalimat utuh tanpa furigana (untuk TTS).
  String get japanese => segments.map((s) => s.text).join();
}

/// Satu soal pemahaman cerita (pilihan ganda Bahasa Indonesia).
class StoryQuestion {
  const StoryQuestion({
    required this.question,
    required this.options,
    required this.answerIndex,
  });

  final String question;
  final List<String> options;
  final int answerIndex;
}

/// Satu cerita bacaan.
class ReadingStory {
  const ReadingStory({
    required this.id,
    required this.emoji,
    required this.titleJp,
    required this.titleId,
    required this.level,
    required this.sentences,
    required this.questions,
  });

  final String id;
  final String emoji;
  final String titleJp;
  final String titleId;
  final String level;
  final List<StorySentence> sentences;
  final List<StoryQuestion> questions;
}

const List<ReadingStory> readingStories = [
  ReadingStory(
    id: 'asa-no-sanpo',
    emoji: '🌅',
    titleJp: 'あさの さんぽ',
    titleId: 'Jalan Pagi',
    level: 'N5',
    sentences: [
      StorySentence(
        segments: [
          StorySegment('私', 'わたし'),
          StorySegment('は'),
          StorySegment('毎朝', 'まいあさ'),
          StorySegment('六時', 'ろくじ'),
          StorySegment('に'),
          StorySegment('起', 'お'),
          StorySegment('きます。'),
        ],
        indonesian: 'Saya bangun jam enam setiap pagi.',
      ),
      StorySentence(
        segments: [
          StorySegment('顔', 'かお'),
          StorySegment('を'),
          StorySegment('洗', 'あら'),
          StorySegment('って、'),
          StorySegment('水', 'みず'),
          StorySegment('を'),
          StorySegment('飲', 'の'),
          StorySegment('みます。'),
        ],
        indonesian: 'Saya cuci muka lalu minum air.',
      ),
      StorySentence(
        segments: [
          StorySegment('犬', 'いぬ'),
          StorySegment('のポチと'),
          StorySegment('公園', 'こうえん'),
          StorySegment('へ'),
          StorySegment('行', 'い'),
          StorySegment('きます。'),
        ],
        indonesian: 'Saya pergi ke taman bersama anjing Pochi.',
      ),
      StorySentence(
        segments: [
          StorySegment('公園', 'こうえん'),
          StorySegment('には'),
          StorySegment('大', 'おお'),
          StorySegment('きい'),
          StorySegment('木', 'き'),
          StorySegment('がたくさんあります。'),
        ],
        indonesian: 'Di taman ada banyak pohon besar.',
      ),
      StorySentence(
        segments: [
          StorySegment('ポチは'),
          StorySegment('走', 'はし'),
          StorySegment('るのが'),
          StorySegment('大好', 'だいす'),
          StorySegment('きです。'),
        ],
        indonesian: 'Pochi sangat suka berlari.',
      ),
      StorySentence(
        segments: [
          StorySegment('家', 'いえ'),
          StorySegment('へ'),
          StorySegment('帰', 'かえ'),
          StorySegment('って、'),
          StorySegment('朝', 'あさ'),
          StorySegment('ごはんを'),
          StorySegment('食', 'た'),
          StorySegment('べます。'),
        ],
        indonesian: 'Pulang ke rumah, lalu sarapan.',
      ),
    ],
    questions: [
      StoryQuestion(
        question: 'Penulis bangun jam berapa?',
        options: ['Jam lima', 'Jam enam', 'Jam tujuh', 'Jam delapan'],
        answerIndex: 1,
      ),
      StoryQuestion(
        question: 'Penulis pergi ke taman bersama siapa?',
        options: ['Teman', 'Kucing', 'Anjing Pochi', 'Adik'],
        answerIndex: 2,
      ),
      StoryQuestion(
        question: 'Apa yang sangat disukai Pochi?',
        options: ['Berlari', 'Tidur', 'Makan', 'Berenang'],
        answerIndex: 0,
      ),
    ],
  ),
  ReadingStory(
    id: 'konbini-de',
    emoji: '🏪',
    titleJp: 'コンビニで',
    titleId: 'Di Konbini',
    level: 'N5',
    sentences: [
      StorySentence(
        segments: [
          StorySegment('夜', 'よる'),
          StorySegment('、おなかがすきました。'),
        ],
        indonesian: 'Malam hari, saya lapar.',
      ),
      StorySentence(
        segments: [
          StorySegment('近', 'ちか'),
          StorySegment('くのコンビニへ'),
          StorySegment('行', 'い'),
          StorySegment('きました。'),
        ],
        indonesian: 'Saya pergi ke konbini terdekat.',
      ),
      StorySentence(
        segments: [
          StorySegment('おにぎりとお'),
          StorySegment('茶', 'ちゃ'),
          StorySegment('を'),
          StorySegment('買', 'か'),
          StorySegment('いました。'),
        ],
        indonesian: 'Saya membeli onigiri dan teh.',
      ),
      StorySentence(
        segments: [
          StorySegment('店員', 'てんいん'),
          StorySegment('さんは「'),
          StorySegment('温', 'あたた'),
          StorySegment('めますか」と'),
          StorySegment('聞', 'き'),
          StorySegment('きました。'),
        ],
        indonesian: 'Pegawai toko bertanya, "Mau dihangatkan?"',
      ),
      StorySentence(
        segments: [
          StorySegment('私', 'わたし'),
          StorySegment('は「お'),
          StorySegment('願', 'ねが'),
          StorySegment('いします」と'),
          StorySegment('言', 'い'),
          StorySegment('いました。'),
        ],
        indonesian: 'Saya menjawab, "Tolong ya."',
      ),
      StorySentence(
        segments: [
          StorySegment('おにぎりはとてもおいしかったです。'),
        ],
        indonesian: 'Onigirinya sangat enak.',
      ),
    ],
    questions: [
      StoryQuestion(
        question: 'Kenapa penulis pergi ke konbini?',
        options: ['Haus', 'Lapar', 'Mau beli obat', 'Mau bayar listrik'],
        answerIndex: 1,
      ),
      StoryQuestion(
        question: 'Apa yang dibeli penulis?',
        options: [
          'Roti dan susu',
          'Onigiri dan teh',
          'Mie dan kopi',
          'Nasi dan ayam',
        ],
        answerIndex: 1,
      ),
      StoryQuestion(
        question: 'Apa yang ditanyakan pegawai toko?',
        options: [
          'Mau kantong plastik?',
          'Mau dihangatkan?',
          'Bayar pakai apa?',
          'Mau yang pedas?',
        ],
        answerIndex: 1,
      ),
    ],
  ),
  ReadingStory(
    id: 'neko-no-mimi',
    emoji: '🐱',
    titleJp: 'ねこのミミ',
    titleId: 'Kucing Mimi',
    level: 'N5',
    sentences: [
      StorySentence(
        segments: [
          StorySegment('私', 'わたし'),
          StorySegment('の'),
          StorySegment('家', 'いえ'),
          StorySegment('には'),
          StorySegment('猫', 'ねこ'),
          StorySegment('がいます。'),
        ],
        indonesian: 'Di rumah saya ada kucing.',
      ),
      StorySentence(
        segments: [
          StorySegment('名前', 'なまえ'),
          StorySegment('はミミです。'),
        ],
        indonesian: 'Namanya Mimi.',
      ),
      StorySentence(
        segments: [
          StorySegment('ミミは'),
          StorySegment('白', 'しろ'),
          StorySegment('くて、'),
          StorySegment('小', 'ちい'),
          StorySegment('さいです。'),
        ],
        indonesian: 'Mimi berwarna putih dan kecil.',
      ),
      StorySentence(
        segments: [
          StorySegment('毎日', 'まいにち'),
          StorySegment('、'),
          StorySegment('窓', 'まど'),
          StorySegment('の'),
          StorySegment('近', 'ちか'),
          StorySegment('くで'),
          StorySegment('寝', 'ね'),
          StorySegment('ます。'),
        ],
        indonesian: 'Setiap hari ia tidur di dekat jendela.',
      ),
      StorySentence(
        segments: [
          StorySegment('魚', 'さかな'),
          StorySegment('が'),
          StorySegment('大好', 'だいす'),
          StorySegment('きです。'),
        ],
        indonesian: 'Ia sangat suka ikan.',
      ),
      StorySentence(
        segments: [
          StorySegment('私', 'わたし'),
          StorySegment('が'),
          StorySegment('帰', 'かえ'),
          StorySegment('ると、ミミは'),
          StorySegment('玄関', 'げんかん'),
          StorySegment('へ'),
          StorySegment('来', 'き'),
          StorySegment('ます。'),
        ],
        indonesian: 'Saat saya pulang, Mimi datang ke pintu masuk.',
      ),
    ],
    questions: [
      StoryQuestion(
        question: 'Apa warna Mimi?',
        options: ['Hitam', 'Cokelat', 'Putih', 'Abu-abu'],
        answerIndex: 2,
      ),
      StoryQuestion(
        question: 'Di mana Mimi tidur setiap hari?',
        options: ['Di dapur', 'Di dekat jendela', 'Di taman', 'Di kamar mandi'],
        answerIndex: 1,
      ),
      StoryQuestion(
        question: 'Apa makanan kesukaan Mimi?',
        options: ['Ayam', 'Ikan', 'Roti', 'Susu'],
        answerIndex: 1,
      ),
    ],
  ),
  ReadingStory(
    id: 'densha-no-naka-de',
    emoji: '🚃',
    titleJp: 'でんしゃの なかで',
    titleId: 'Di Dalam Kereta',
    level: 'N5',
    sentences: [
      StorySentence(
        segments: [
          StorySegment('今日', 'きょう'),
          StorySegment('は'),
          StorySegment('友達', 'ともだち'),
          StorySegment('と'),
          StorySegment('京都', 'きょうと'),
          StorySegment('へ'),
          StorySegment('行', 'い'),
          StorySegment('きます。'),
        ],
        indonesian: 'Hari ini saya pergi ke Kyoto bersama teman.',
      ),
      StorySentence(
        segments: [
          StorySegment('電車', 'でんしゃ'),
          StorySegment('の'),
          StorySegment('中', 'なか'),
          StorySegment('は'),
          StorySegment('人', 'ひと'),
          StorySegment('が'),
          StorySegment('多', 'おお'),
          StorySegment('いです。'),
        ],
        indonesian: 'Di dalam kereta banyak orang.',
      ),
      StorySentence(
        segments: [
          StorySegment('私', 'わたし'),
          StorySegment('は'),
          StorySegment('窓', 'まど'),
          StorySegment('の'),
          StorySegment('近', 'ちか'),
          StorySegment('くに'),
          StorySegment('座', 'すわ'),
          StorySegment('りました。'),
        ],
        indonesian: 'Saya duduk di dekat jendela.',
      ),
      StorySentence(
        segments: [
          StorySegment('外', 'そと'),
          StorySegment('には'),
          StorySegment('山', 'やま'),
          StorySegment('と'),
          StorySegment('川', 'かわ'),
          StorySegment('が'),
          StorySegment('見', 'み'),
          StorySegment('えます。'),
        ],
        indonesian: 'Di luar terlihat gunung dan sungai.',
      ),
      StorySentence(
        segments: [
          StorySegment('友達', 'ともだち'),
          StorySegment('は'),
          StorySegment('写真', 'しゃしん'),
          StorySegment('をたくさん'),
          StorySegment('撮', 'と'),
          StorySegment('りました。'),
        ],
        indonesian: 'Teman saya mengambil banyak foto.',
      ),
      StorySentence(
        segments: [
          StorySegment('京都', 'きょうと'),
          StorySegment('まであと'),
          StorySegment('三十分', 'さんじゅっぷん'),
          StorySegment('です。'),
        ],
        indonesian: 'Ke Kyoto masih tiga puluh menit lagi.',
      ),
    ],
    questions: [
      StoryQuestion(
        question: 'Penulis pergi ke mana?',
        options: ['Osaka', 'Kyoto', 'Tokyo', 'Nara'],
        answerIndex: 1,
      ),
      StoryQuestion(
        question: 'Penulis duduk di mana?',
        options: ['Di dekat pintu', 'Di dekat jendela', 'Di tengah', 'Berdiri'],
        answerIndex: 1,
      ),
      StoryQuestion(
        question: 'Berapa lama lagi sampai Kyoto?',
        options: [
          'Sepuluh menit',
          'Dua puluh menit',
          'Tiga puluh menit',
          'Satu jam',
        ],
        answerIndex: 2,
      ),
    ],
  ),
  ReadingStory(
    id: 'tomodachi-no-tanjoubi',
    emoji: '🎂',
    titleJp: 'ともだちの たんじょうび',
    titleId: 'Ulang Tahun Teman',
    level: 'N5',
    sentences: [
      StorySentence(
        segments: [
          StorySegment('明日', 'あした'),
          StorySegment('は'),
          StorySegment('友達', 'ともだち'),
          StorySegment('の'),
          StorySegment('誕生日', 'たんじょうび'),
          StorySegment('です。'),
        ],
        indonesian: 'Besok adalah ulang tahun teman saya.',
      ),
      StorySentence(
        segments: [
          StorySegment('私', 'わたし'),
          StorySegment('はプレゼントを'),
          StorySegment('買', 'か'),
          StorySegment('いに'),
          StorySegment('店', 'みせ'),
          StorySegment('へ'),
          StorySegment('行', 'い'),
          StorySegment('きました。'),
        ],
        indonesian: 'Saya pergi ke toko untuk membeli hadiah.',
      ),
      StorySentence(
        segments: [
          StorySegment('友達', 'ともだち'),
          StorySegment('は'),
          StorySegment('本', 'ほん'),
          StorySegment('が'),
          StorySegment('好', 'す'),
          StorySegment('きです。'),
        ],
        indonesian: 'Teman saya suka buku.',
      ),
      StorySentence(
        segments: [
          StorySegment('だから、きれいな'),
          StorySegment('絵本', 'えほん'),
          StorySegment('を'),
          StorySegment('買', 'か'),
          StorySegment('いました。'),
        ],
        indonesian: 'Karena itu, saya membeli buku bergambar yang indah.',
      ),
      StorySentence(
        segments: [
          StorySegment('カードに「お'),
          StorySegment('誕生日', 'たんじょうび'),
          StorySegment('おめでとう」と'),
          StorySegment('書', 'か'),
          StorySegment('きました。'),
        ],
        indonesian: 'Saya menulis "Selamat ulang tahun" di kartu.',
      ),
      StorySentence(
        segments: [
          StorySegment('友達', 'ともだち'),
          StorySegment('が'),
          StorySegment('喜', 'よろこ'),
          StorySegment('ぶと'),
          StorySegment('思', 'おも'),
          StorySegment('います。'),
        ],
        indonesian: 'Saya rasa teman saya akan senang.',
      ),
    ],
    questions: [
      StoryQuestion(
        question: 'Kapan ulang tahun teman penulis?',
        options: ['Hari ini', 'Besok', 'Lusa', 'Minggu depan'],
        answerIndex: 1,
      ),
      StoryQuestion(
        question: 'Apa yang dibeli penulis?',
        options: ['Bunga', 'Kue', 'Buku bergambar', 'Tas'],
        answerIndex: 2,
      ),
      StoryQuestion(
        question: 'Kenapa penulis memilih hadiah itu?',
        options: [
          'Harganya murah',
          'Temannya suka buku',
          'Tokonya dekat',
          'Warnanya bagus',
        ],
        answerIndex: 1,
      ),
    ],
  ),
  ReadingStory(
    id: 'ame-no-hi',
    emoji: '🌧️',
    titleJp: 'あめの ひ',
    titleId: 'Hari Hujan',
    level: 'N5',
    sentences: [
      StorySentence(
        segments: [
          StorySegment('今日', 'きょう'),
          StorySegment('は'),
          StorySegment('朝', 'あさ'),
          StorySegment('から'),
          StorySegment('雨', 'あめ'),
          StorySegment('です。'),
        ],
        indonesian: 'Hari ini hujan sejak pagi.',
      ),
      StorySentence(
        segments: [
          StorySegment('私', 'わたし'),
          StorySegment('は'),
          StorySegment('傘', 'かさ'),
          StorySegment('を'),
          StorySegment('持', 'も'),
          StorySegment('って'),
          StorySegment('学校', 'がっこう'),
          StorySegment('へ'),
          StorySegment('行', 'い'),
          StorySegment('きました。'),
        ],
        indonesian: 'Saya pergi ke sekolah membawa payung.',
      ),
      StorySentence(
        segments: [
          StorySegment('靴', 'くつ'),
          StorySegment('が'),
          StorySegment('少', 'すこ'),
          StorySegment('し'),
          StorySegment('濡', 'ぬ'),
          StorySegment('れました。'),
        ],
        indonesian: 'Sepatu saya sedikit basah.',
      ),
      StorySentence(
        segments: [
          StorySegment('教室', 'きょうしつ'),
          StorySegment('で'),
          StorySegment('温', 'あたた'),
          StorySegment('かいお'),
          StorySegment('茶', 'ちゃ'),
          StorySegment('を'),
          StorySegment('飲', 'の'),
          StorySegment('みました。'),
        ],
        indonesian: 'Di kelas saya minum teh hangat.',
      ),
      StorySentence(
        segments: [
          StorySegment('午後', 'ごご'),
          StorySegment('、'),
          StorySegment('雨', 'あめ'),
          StorySegment('が'),
          StorySegment('止', 'や'),
          StorySegment('みました。'),
        ],
        indonesian: 'Sore hari, hujan berhenti.',
      ),
      StorySentence(
        segments: [
          StorySegment('空', 'そら'),
          StorySegment('に'),
          StorySegment('虹', 'にじ'),
          StorySegment('が'),
          StorySegment('見', 'み'),
          StorySegment('えました。'),
        ],
        indonesian: 'Di langit terlihat pelangi.',
      ),
    ],
    questions: [
      StoryQuestion(
        question: 'Apa yang dibawa penulis ke sekolah?',
        options: ['Topi', 'Payung', 'Jaket', 'Sarung tangan'],
        answerIndex: 1,
      ),
      StoryQuestion(
        question: 'Apa yang diminum penulis di kelas?',
        options: ['Kopi', 'Susu', 'Teh hangat', 'Jus'],
        answerIndex: 2,
      ),
      StoryQuestion(
        question: 'Apa yang terlihat di langit sore hari?',
        options: ['Bintang', 'Pelangi', 'Bulan', 'Pesawat'],
        answerIndex: 1,
      ),
    ],
  ),
];
