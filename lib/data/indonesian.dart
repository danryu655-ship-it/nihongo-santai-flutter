// Data belajar Bahasa Indonesia (mode ID): kosakata, frasa, kuis.
// Tiap item tampil 3 bahasa: Indonesia + Inggris + Jepang.

import 'quiz.dart';

/// Satu kata bahasa Indonesia + padanan Inggris & Jepang.
class IndonesianWord {
  const IndonesianWord({
    required this.id,
    required this.en,
    required this.jp,
    required this.type,
  });

  final String id;
  final String en;
  final String jp; // kana
  final String type; // noun | verb | adj | ...
}

/// Satu frasa bahasa Indonesia + padanan Inggris & Jepang.
class IndonesianPhrase {
  const IndonesianPhrase({
    required this.id,
    required this.en,
    required this.jp,
  });

  final String id;
  final String en;
  final String jp;
}

/// 60 kosakata dasar Indonesia.
const List<IndonesianWord> indonesianVocab = [
  // --- Sapaan & waktu (11) ---
  IndonesianWord(id: 'halo', en: 'hello', jp: 'こんにちは', type: 'interjection'),
  IndonesianWord(
    id: 'selamat pagi',
    en: 'good morning',
    jp: 'おはようございます',
    type: 'phrase',
  ),
  IndonesianWord(
    id: 'selamat siang',
    en: 'good afternoon',
    jp: 'こんにちは',
    type: 'phrase',
  ),
  IndonesianWord(
    id: 'selamat sore',
    en: 'good evening',
    jp: 'こんばんは',
    type: 'phrase',
  ),
  IndonesianWord(
    id: 'selamat malam',
    en: 'good night',
    jp: 'おやすみなさい',
    type: 'phrase',
  ),
  IndonesianWord(
    id: 'terima kasih',
    en: 'thank you',
    jp: 'ありがとう',
    type: 'phrase',
  ),
  IndonesianWord(id: 'maaf', en: 'sorry', jp: 'すみません', type: 'adjective'),
  IndonesianWord(id: 'tolong', en: 'please', jp: 'おねがいします', type: 'adverb'),
  IndonesianWord(id: 'ya', en: 'yes', jp: 'はい', type: 'adverb'),
  IndonesianWord(id: 'tidak', en: 'no', jp: 'いいえ', type: 'adverb'),
  IndonesianWord(
    id: 'sampai jumpa',
    en: 'goodbye',
    jp: 'さようなら',
    type: 'phrase',
  ),
  // --- Keluarga & orang (5) ---
  IndonesianWord(id: 'ayah', en: 'father', jp: 'ちち', type: 'noun'),
  IndonesianWord(id: 'ibu', en: 'mother', jp: 'はは', type: 'noun'),
  IndonesianWord(id: 'anak', en: 'child', jp: 'こども', type: 'noun'),
  IndonesianWord(id: 'teman', en: 'friend', jp: 'ともだち', type: 'noun'),
  IndonesianWord(id: 'keluarga', en: 'family', jp: 'かぞく', type: 'noun'),
  // --- Makanan & minuman (8) ---
  IndonesianWord(id: 'nasi', en: 'rice', jp: 'ごはん', type: 'noun'),
  IndonesianWord(id: 'air', en: 'water', jp: 'みず', type: 'noun'),
  IndonesianWord(id: 'kopi', en: 'coffee', jp: 'コーヒー', type: 'noun'),
  IndonesianWord(id: 'teh', en: 'tea', jp: 'おちゃ', type: 'noun'),
  IndonesianWord(id: 'roti', en: 'bread', jp: 'パン', type: 'noun'),
  IndonesianWord(id: 'buah', en: 'fruit', jp: 'くだもの', type: 'noun'),
  IndonesianWord(id: 'ayam', en: 'chicken', jp: 'とりにく', type: 'noun'),
  IndonesianWord(id: 'ikan', en: 'fish', jp: 'さかな', type: 'noun'),
  // --- Tempat (6) ---
  IndonesianWord(id: 'rumah', en: 'house', jp: 'いえ', type: 'noun'),
  IndonesianWord(id: 'sekolah', en: 'school', jp: 'がっこう', type: 'noun'),
  IndonesianWord(id: 'pasar', en: 'market', jp: 'いちば', type: 'noun'),
  IndonesianWord(id: 'jalan', en: 'street', jp: 'みち', type: 'noun'),
  IndonesianWord(id: 'kota', en: 'city', jp: 'まち', type: 'noun'),
  IndonesianWord(id: 'stasiun', en: 'station', jp: 'えき', type: 'noun'),
  // --- Kata kerja (10) ---
  IndonesianWord(id: 'makan', en: 'eat', jp: 'たべる', type: 'verb'),
  IndonesianWord(id: 'minum', en: 'drink', jp: 'のむ', type: 'verb'),
  IndonesianWord(id: 'tidur', en: 'sleep', jp: 'ねる', type: 'verb'),
  IndonesianWord(
    id: 'belajar',
    en: 'learn / study',
    jp: 'べんきょうする',
    type: 'verb',
  ),
  IndonesianWord(id: 'pergi', en: 'go', jp: 'いく', type: 'verb'),
  IndonesianWord(id: 'datang', en: 'come', jp: 'くる', type: 'verb'),
  IndonesianWord(id: 'membaca', en: 'read', jp: 'よむ', type: 'verb'),
  IndonesianWord(id: 'menulis', en: 'write', jp: 'かく', type: 'verb'),
  IndonesianWord(id: 'berbicara', en: 'speak', jp: 'はなす', type: 'verb'),
  IndonesianWord(id: 'membeli', en: 'buy', jp: 'かう', type: 'verb'),
  // --- Kata sifat (10) ---
  IndonesianWord(id: 'besar', en: 'big', jp: 'おおきい', type: 'adjective'),
  IndonesianWord(id: 'kecil', en: 'small', jp: 'ちいさい', type: 'adjective'),
  IndonesianWord(id: 'baik', en: 'good', jp: 'いい', type: 'adjective'),
  IndonesianWord(id: 'panas', en: 'hot', jp: 'あつい', type: 'adjective'),
  IndonesianWord(id: 'dingin', en: 'cold', jp: 'さむい', type: 'adjective'),
  IndonesianWord(id: 'cepat', en: 'fast', jp: 'はやい', type: 'adjective'),
  IndonesianWord(id: 'baru', en: 'new', jp: 'あたらしい', type: 'adjective'),
  IndonesianWord(id: 'mudah', en: 'easy', jp: 'かんたん', type: 'adjective'),
  IndonesianWord(id: 'senang', en: 'happy', jp: 'うれしい', type: 'adjective'),
  IndonesianWord(id: 'sulit', en: 'difficult', jp: 'むずかしい', type: 'adjective'),
  // --- Lainnya (10) ---
  IndonesianWord(id: 'pagi', en: 'morning', jp: 'あさ', type: 'noun'),
  IndonesianWord(id: 'malam', en: 'night', jp: 'よる', type: 'noun'),
  IndonesianWord(id: 'hari ini', en: 'today', jp: 'きょう', type: 'adverb'),
  IndonesianWord(id: 'besok', en: 'tomorrow', jp: 'あした', type: 'adverb'),
  IndonesianWord(id: 'kemarin', en: 'yesterday', jp: 'きのう', type: 'adverb'),
  IndonesianWord(id: 'uang', en: 'money', jp: 'おかね', type: 'noun'),
  IndonesianWord(id: 'waktu', en: 'time', jp: 'じかん', type: 'noun'),
  IndonesianWord(id: 'buku', en: 'book', jp: 'ほん', type: 'noun'),
  IndonesianWord(id: 'guru', en: 'teacher', jp: 'せんせい', type: 'noun'),
  IndonesianWord(id: 'dokter', en: 'doctor', jp: 'いしゃ', type: 'noun'),
];

/// 20 frasa sehari-hari Indonesia.
const List<IndonesianPhrase> indonesianPhrases = [
  IndonesianPhrase(id: 'Selamat pagi.', en: 'Good morning.', jp: 'おはようございます。'),
  IndonesianPhrase(id: 'Apa kabar?', en: 'How are you?', jp: 'おげんきですか。'),
  IndonesianPhrase(id: 'Nama saya...', en: 'My name is...', jp: 'わたしのなまえは…です。'),
  IndonesianPhrase(
    id: 'Senang bertemu denganmu.',
    en: 'Nice to meet you.',
    jp: 'はじめまして。',
  ),
  IndonesianPhrase(
    id: 'Saya dari Indonesia.',
    en: "I'm from Indonesia.",
    jp: 'インドネシアからきました。',
  ),
  IndonesianPhrase(
    id: 'Berapa harganya?',
    en: 'How much is this?',
    jp: 'これはいくらですか。',
  ),
  IndonesianPhrase(
    id: 'Di mana toilet?',
    en: 'Where is the toilet?',
    jp: 'トイレはどこですか。',
  ),
  IndonesianPhrase(
    id: 'Jam berapa sekarang?',
    en: 'What time is it?',
    jp: 'いまなんじですか。',
  ),
  IndonesianPhrase(
    id: 'Saya tidak mengerti.',
    en: "I don't understand.",
    jp: 'わかりません。',
  ),
  IndonesianPhrase(
    id: 'Tolong bantu saya.',
    en: 'Please help me.',
    jp: 'たすけてください。',
  ),
  IndonesianPhrase(
    id: 'Terima kasih banyak.',
    en: 'Thank you very much.',
    jp: 'どうもありがとうございます。',
  ),
  IndonesianPhrase(id: 'Sama-sama.', en: "You're welcome.", jp: 'どういたしまして。'),
  IndonesianPhrase(
    id: 'Sampai jumpa besok.',
    en: 'See you tomorrow.',
    jp: 'またあした。',
  ),
  IndonesianPhrase(id: 'Selamat malam.', en: 'Good night.', jp: 'おやすみなさい。'),
  IndonesianPhrase(id: 'Saya suka ini.', en: 'I like it.', jp: 'すきです。'),
  IndonesianPhrase(
    id: 'Saya tidak suka ini.',
    en: "I don't like it.",
    jp: 'すきじゃありません。',
  ),
  IndonesianPhrase(
    id: 'Boleh minta bonnya?',
    en: 'Can I have the bill, please?',
    jp: 'おかいけいをおねがいします。',
  ),
  IndonesianPhrase(
    id: 'Apakah kamu bisa berbahasa Inggris?',
    en: 'Do you speak English?',
    jp: 'えいごをはなせますか。',
  ),
  IndonesianPhrase(id: 'Permisi.', en: 'Excuse me.', jp: 'すみません。'),
  IndonesianPhrase(id: 'Maafkan saya.', en: "I'm sorry.", jp: 'ごめんなさい。'),
];

/// Kuis kosakata Indonesia (10 soal): arti dalam Bahasa Inggris.
const List<QuizQuestion> indonesianQuizVocab = [
  QuizQuestion(
    question: '"Nasi" dalam Bahasa Inggris?',
    options: ['Rice', 'Bread', 'Water', 'Fish'],
    answerIndex: 0,
  ),
  QuizQuestion(
    question: '"Terima kasih" dalam Bahasa Inggris?',
    options: ['Sorry', 'Please', 'Thank you', 'Hello'],
    answerIndex: 2,
  ),
  QuizQuestion(
    question: '"Rumah" dalam Bahasa Inggris?',
    options: ['School', 'House', 'Market', 'Street'],
    answerIndex: 1,
  ),
  QuizQuestion(
    question: '"Makan" dalam Bahasa Inggris?',
    options: ['Drink', 'Sleep', 'Eat', 'Read'],
    answerIndex: 2,
  ),
  QuizQuestion(
    question: '"Besar" dalam Bahasa Inggris?',
    options: ['Small', 'Big', 'Fast', 'Good'],
    answerIndex: 1,
  ),
  QuizQuestion(
    question: '"Guru" dalam Bahasa Inggris?',
    options: ['Doctor', 'Student', 'Teacher', 'Friend'],
    answerIndex: 2,
  ),
  QuizQuestion(
    question: '"Air" dalam Bahasa Inggris?',
    options: ['Water', 'Tea', 'Coffee', 'Juice'],
    answerIndex: 0,
  ),
  QuizQuestion(
    question: '"Cepat" dalam Bahasa Inggris?',
    options: ['Slow', 'Easy', 'Fast', 'New'],
    answerIndex: 2,
  ),
  QuizQuestion(
    question: '"Buku" dalam Bahasa Inggris?',
    options: ['Pen', 'Book', 'Bag', 'Table'],
    answerIndex: 1,
  ),
  QuizQuestion(
    question: '"Senang" dalam Bahasa Inggris?',
    options: ['Sad', 'Happy', 'Angry', 'Tired'],
    answerIndex: 1,
  ),
];

/// Kuis frasa Indonesia (10 soal): arti dalam Bahasa Inggris.
const List<QuizQuestion> indonesianQuizPhrases = [
  QuizQuestion(
    question: '"Selamat pagi." artinya?',
    options: ['Good night.', 'Good morning.', 'Goodbye.', 'Good luck.'],
    answerIndex: 1,
  ),
  QuizQuestion(
    question: '"Apa kabar?" artinya?',
    options: [
      'What is this?',
      'How are you?',
      'Where are you?',
      'Who are you?',
    ],
    answerIndex: 1,
  ),
  QuizQuestion(
    question: '"Berapa harganya?" artinya?',
    options: [
      'How much is this?',
      'What time is it?',
      'Where is it?',
      'How old are you?',
    ],
    answerIndex: 0,
  ),
  QuizQuestion(
    question: '"Di mana toilet?" artinya?',
    options: [
      'Where is the school?',
      'Where is the toilet?',
      'Where is the market?',
      'Where is the station?',
    ],
    answerIndex: 1,
  ),
  QuizQuestion(
    question: '"Saya tidak mengerti." artinya?',
    options: [
      "I don't like it.",
      "I don't understand.",
      "I don't know.",
      "I don't want it.",
    ],
    answerIndex: 1,
  ),
  QuizQuestion(
    question: '"Sama-sama." artinya?',
    options: ['Thank you.', "You're welcome.", 'Goodbye.', 'Excuse me.'],
    answerIndex: 1,
  ),
  QuizQuestion(
    question: '"Sampai jumpa besok." artinya?',
    options: [
      'See you tomorrow.',
      'See you today.',
      'See you later.',
      'Good night.',
    ],
    answerIndex: 0,
  ),
  QuizQuestion(
    question: '"Tolong bantu saya." artinya?',
    options: [
      'Help me, please.',
      'Thank you very much.',
      'Excuse me.',
      'I am sorry.',
    ],
    answerIndex: 0,
  ),
  QuizQuestion(
    question: '"Saya suka ini." artinya?',
    options: ['I like it.', 'I hate it.', 'I want it.', 'I see it.'],
    answerIndex: 0,
  ),
  QuizQuestion(
    question: '"Jam berapa sekarang?" artinya?',
    options: [
      'What day is it?',
      'What time is it?',
      'What is this?',
      'Where are you?',
    ],
    answerIndex: 1,
  ),
];
