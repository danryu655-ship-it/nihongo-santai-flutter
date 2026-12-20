import 'grammar.dart';

export 'grammar.dart' show GrammarQuestion;

/// Grup soal tata bahasa tambahan (g25..g30) untuk pelajaran inti
/// N5/N4 yang ditambahkan 20 Des 2026. File terpisah karena
/// grammar.dart hasil ekstrak otomatis dan tidak boleh diedit manual.
///
/// Pakai [allGrammarQuestions] di semua layar supaya grup lama dan
/// baru sama-sama terbaca.
const Map<String, List<GrammarQuestion>> grammarQuestionsExtra = {
  // N5 — あります / います (ada)
  "g25": [
    GrammarQuestion(type: "mc", question: "Apa arti “机の上に本があります”?", options: ["Di atas meja ada buku", "Buku ada di bawah meja", "Saya membaca buku di meja", "Meja ini besar"], answerIndex: 0, note: "あります = ada, untuk benda mati. 本 = buku, 机の上 = atas meja."),
    GrammarQuestion(type: "fill", sentence: "部屋に猫が ___。", options: ["あります", "います", "です", "します"], answerIndex: 1, note: "います = ada, untuk makhluk hidup (orang/hewan). 猫 = kucing."),
    GrammarQuestion(type: "fill", sentence: "公園に木が ___。", options: ["います", "です", "あります", "なります"], answerIndex: 2, note: "木 (pohon) benda mati/tumbuhan → あります."),
    GrammarQuestion(type: "mc", question: "Apa beda あります dan います?", options: ["あります untuk benda, います untuk makhluk hidup", "あります untuk orang, います untuk benda", "Keduanya sama persis", "います hanya untuk masa lalu"], answerIndex: 0, note: "Benda/tumbuhan: あります. Orang/hewan: います."),
    GrammarQuestion(type: "arrange", words: ["本", "は", "机", "の", "上", "に", "あります"], note: "Pola: benda + は + tempat + に + あります."),
    GrammarQuestion(type: "fill", sentence: "先生は教室に ___か。", options: ["あります", "います", "ます", "でした"], answerIndex: 1, note: "先生 (guru) orang → います. 〜いますか = apakah ada?"),
    GrammarQuestion(type: "mc", question: "Apa arti “お金がありません”?", options: ["Saya punya uang", "Tidak ada uang", "Uangnya banyak", "Ini uang"], answerIndex: 1, note: "ありません = bentuk negatif あります (tidak ada)."),
    GrammarQuestion(type: "fill", sentence: "冷蔵庫に牛乳が ___。", options: ["います", "あります", "いますか", "でした"], answerIndex: 1, note: "牛乳 (susu) benda → あります. 冷蔵庫 = kulkas."),
    GrammarQuestion(type: "arrange", words: ["庭", "に", "猫", "が", "います"], note: "Pola: tempat + に + makhluk + が + います."),
    GrammarQuestion(type: "fill", sentence: "あそこに誰が ___か。", options: ["あります", "います", "です", "します"], answerIndex: 1, note: "誰 (siapa) orang → います."),
  ],
  // N5 — Partikel へ・も・から・まで
  "g26": [
    GrammarQuestion(type: "fill", sentence: "学校 ___ 行きます。", options: ["を", "へ", "が", "も"], answerIndex: 1, note: "へ (dibaca “e”) = ke, arah tujuan. 学校へ行きます = pergi ke sekolah."),
    GrammarQuestion(type: "mc", question: "Apa arti partikel も pada “わたしも学生です”?", options: ["Juga", "Hanya", "Tetapi", "Karena"], answerIndex: 0, note: "も = juga. わたしも学生です = saya juga pelajar."),
    GrammarQuestion(type: "fill", sentence: "9時 ___ 5時まで働きます。", options: ["まで", "から", "へ", "も"], answerIndex: 1, note: "から = dari (titik awal), まで = sampai. 9時から5時まで = dari jam 9 sampai jam 5."),
    GrammarQuestion(type: "fill", sentence: "家から駅 ___ 歩きます。", options: ["から", "まで", "を", "が"], answerIndex: 1, note: "駅まで = sampai stasiun. 歩きます = berjalan kaki."),
    GrammarQuestion(type: "arrange", words: ["わたし", "も", "学生", "です"], note: "も menggantikan は: わたしも = saya juga."),
    GrammarQuestion(type: "mc", question: "Partikel へ dibaca bagaimana dan artinya apa?", options: ["Dibaca “e”, artinya ke (arah)", "Dibaca “he”, artinya di", "Dibaca “wa”, artinya topik", "Dibaca “o”, artinya objek"], answerIndex: 0, note: "へ sebagai partikel dibaca “e”: 日本へ = ke Jepang."),
    GrammarQuestion(type: "fill", sentence: "友達 ___ 手紙をもらいました。", options: ["まで", "へ", "から", "も"], answerIndex: 2, note: "から = dari (orang). 友達から = dari teman. もらいました = menerima."),
    GrammarQuestion(type: "fill", sentence: "明日 ___ 休みです。", options: ["も", "を", "へ", "から"], answerIndex: 0, note: "明日も = besok juga. 休み = libur."),
    GrammarQuestion(type: "arrange", words: ["9時", "から", "勉強", "します"], note: "から = mulai dari. 9時から勉強します = belajar mulai jam 9."),
    GrammarQuestion(type: "mc", question: "Apa arti まで pada “東京まで行きます”?", options: ["Dari Tokyo", "Sampai Tokyo", "Di Tokyo", "Tentang Tokyo"], answerIndex: 1, note: "まで = sampai (batas akhir tujuan/waktu)."),
  ],
  // N5 — Kata sifat-na & bentuk lampau
  "g27": [
    GrammarQuestion(type: "mc", question: "Kata mana yang termasuk kata sifat-na?", options: ["静か (tenang)", "暑い (panas)", "大きい (besar)", "新しい (baru)"], answerIndex: 0, note: "Sifat-na tidak berakhiran い: 静か, 親切, きれい, 有名."),
    GrammarQuestion(type: "fill", sentence: "この町は静か ___。", options: ["です", "ます", "いです", "でしたか"], answerIndex: 0, note: "Sifat-na + です: 静かです = tenang."),
    GrammarQuestion(type: "mc", question: "Apa arti “昨日、映画は面白かったです”?", options: ["Kemarin filmnya menarik", "Besok filmnya menarik", "Film ini tidak menarik", "Saya menonton film besok"], answerIndex: 0, note: "面白かったです = bentuk lampau sifat-i (面白い → 面白かった)."),
    GrammarQuestion(type: "fill", sentence: "先週、京都に行き ___。", options: ["ます", "ました", "ません", "です"], answerIndex: 1, note: "ました = bentuk lampau sopan. 先週 = minggu lalu."),
    GrammarQuestion(type: "mc", question: "Bentuk lampau dari です adalah…", options: ["でした", "ます", "だ", "でしょう"], answerIndex: 0, note: "です → でした (lampau). Contoh: 学生でした = dulu pelajar."),
    GrammarQuestion(type: "arrange", words: ["昨日", "は", "日曜日", "でした"], note: "昨日は日曜日でした = kemarin hari Minggu."),
    GrammarQuestion(type: "fill", sentence: "彼は親切 ___ 人です。", options: ["い", "な", "の", "に"], answerIndex: 1, note: "Sifat-na + な + kata benda: 親切な人 = orang yang baik hati."),
    GrammarQuestion(type: "mc", question: "Bentuk negatif sopan dari 静かです adalah…", options: ["静かじゃありません", "静かくないです", "静かます", "静かでした"], answerIndex: 0, note: "Sifat-na negatif: 〜じゃありません (atau 〜ではありません)."),
    GrammarQuestion(type: "fill", sentence: "昨日、ご飯を食べ ___か。", options: ["ます", "ました", "ません", "です"], answerIndex: 1, note: "Pertanyaan lampau: 〜ましたか = apakah sudah …?"),
    GrammarQuestion(type: "arrange", words: ["この", "部屋", "は", "きれい", "です"], note: "きれい sifat-na (meski berakhiran い): きれいです = bersih/cantik."),
  ],
  // N4 — Bentuk biasa (plain form)
  "g28": [
    GrammarQuestion(type: "mc", question: "Bentuk biasa dari 食べます adalah…", options: ["食べる", "食べた", "食べない", "食べて"], answerIndex: 0, note: "Bentuk biasa (kamus) golongan 2: 食べます → 食べる."),
    GrammarQuestion(type: "fill", sentence: "行きます → bentuk biasa: ___", options: ["行く", "行った", "行かない", "行って"], answerIndex: 0, note: "Golongan 1: 行きます → 行く."),
    GrammarQuestion(type: "mc", question: "Bentuk biasa dari 学生です adalah…", options: ["学生だ", "学生でした", "学生ます", "学生な"], answerIndex: 0, note: "です → だ dalam bentuk biasa."),
    GrammarQuestion(type: "fill", sentence: "暑いです → bentuk biasa: ___", options: ["暑い", "暑かった", "暑くない", "暑く"], answerIndex: 0, note: "Sifat-i bentuk biasa cukup buang です: 暑い."),
    GrammarQuestion(type: "arrange", words: ["明日", "映画", "を", "見る"], note: "Kalimat biasa: 明日映画を見る = besok nonton film."),
    GrammarQuestion(type: "mc", question: "Bentuk biasa negatif dari 食べます adalah…", options: ["食べない", "食べません", "食べなかった", "食べなくて"], answerIndex: 0, note: "Negatif biasa: 食べない. Lampau negatifnya 食べなかった."),
    GrammarQuestion(type: "fill", sentence: "飲みます → bentuk biasa: ___", options: ["飲む", "飲んだ", "飲まない", "飲んで"], answerIndex: 0, note: "飲みます → 飲む (golongan 1)."),
    GrammarQuestion(type: "mc", question: "Bentuk biasa lampau dari 行きます adalah…", options: ["行った", "行く", "行かない", "行きました"], answerIndex: 0, note: "Lampau biasa = bentuk ta: 行った."),
    GrammarQuestion(type: "fill", sentence: "高くないです → bentuk biasa: ___", options: ["高くない", "高い", "高かった", "高く"], answerIndex: 0, note: "Sifat-i negatif biasa: 高くない (tidak mahal/tinggi)."),
    GrammarQuestion(type: "arrange", words: ["彼", "は", "先生", "だ"], note: "彼は先生だ = dia guru (bentuk biasa dari 先生です)."),
  ],
  // N4 — 〜ことができる & 〜たことがある
  "g29": [
    GrammarQuestion(type: "mc", question: "Apa arti “泳ぐことができます”?", options: ["Bisa berenang", "Pernah berenang", "Ingin berenang", "Sedang berenang"], answerIndex: 0, note: "Bentuk kamus + ことができます = bisa melakukan."),
    GrammarQuestion(type: "fill", sentence: "日本語を話す ___ ができます。", options: ["こと", "もの", "とき", "ため"], answerIndex: 0, note: "Pola: kata kerja kamus + ことができます."),
    GrammarQuestion(type: "mc", question: "Pola 〜たことがある menyatakan…", options: ["Pengalaman (pernah)", "Kemampuan (bisa)", "Keinginan (ingin)", "Kewajiban (harus)"], answerIndex: 0, note: "Bentuk ta + ことがある = pernah melakukan."),
    GrammarQuestion(type: "fill", sentence: "富士山に登っ ___ ことがあります。", options: ["た", "て", "る", "ない"], answerIndex: 0, note: "登ったことがあります = pernah mendaki Gunung Fuji."),
    GrammarQuestion(type: "arrange", words: ["ピアノ", "を", "弾く", "こと", "が", "できます"], note: "ピアノを弾くことができます = bisa bermain piano."),
    GrammarQuestion(type: "fill", sentence: "漢字を読むことが ___。", options: ["できます", "あります", "します", "なります"], answerIndex: 0, note: "〜ことができます = bisa. 漢字 = kanji."),
    GrammarQuestion(type: "mc", question: "Apa arti “日本へ行ったことがありません”?", options: ["Belum pernah ke Jepang", "Tidak bisa ke Jepang", "Tidak mau ke Jepang", "Sedang di Jepang"], answerIndex: 0, note: "〜たことがありません = belum pernah."),
    GrammarQuestion(type: "fill", sentence: "寿司を食べたことが ___か。", options: ["あります", "できます", "います", "します"], answerIndex: 0, note: "〜たことがありますか = apakah pernah …?"),
    GrammarQuestion(type: "arrange", words: ["日本へ", "行った", "ことが", "あります"], note: "日本へ行ったことがあります = pernah pergi ke Jepang."),
    GrammarQuestion(type: "mc", question: "Kalimat mana yang menyatakan kemampuan?", options: ["車を運転することができます", "車を運転したことがあります", "車を運転したいです", "車を運転しています"], answerIndex: 0, note: "ことができます = bisa. たことがある = pernah."),
  ],
  // N4 — 〜たり〜たり & 〜ながら
  "g30": [
    GrammarQuestion(type: "mc", question: "Pola 〜たり〜たりする menyatakan…", options: ["Melakukan ini-itu (contoh kegiatan)", "Harus melakukan", "Boleh melakukan", "Sedang melakukan"], answerIndex: 0, note: "Contoh: 本を読んだり、音楽を聞いたりします."),
    GrammarQuestion(type: "fill", sentence: "本を読ん ___、音楽を聞いたりします。", options: ["だり", "たり", "ながら", "て"], answerIndex: 0, note: "読んだ → 読んだり (bentuk ta + り)."),
    GrammarQuestion(type: "mc", question: "Apa arti 〜ながら pada “聞きながら勉強します”?", options: ["Sambil mendengarkan, belajar", "Setelah mendengarkan, belajar", "Karena mendengarkan, belajar", "Kalau mendengarkan, belajar"], answerIndex: 0, note: "Bentuk ます tanpa ます + ながら = sambil."),
    GrammarQuestion(type: "fill", sentence: "音楽を聞き ___ 勉強します。", options: ["ながら", "たり", "て", "たい"], answerIndex: 0, note: "聞きながら = sambil mendengarkan."),
    GrammarQuestion(type: "arrange", words: ["歌ったり", "踊ったり", "します"], note: "歌ったり踊ったりします = bernyanyi, menari, dan sebagainya."),
    GrammarQuestion(type: "fill", sentence: "休みの日は映画を見 ___、買い物をしたりします。", options: ["たり", "だり", "ながら", "て"], answerIndex: 0, note: "見た → 見たり. 休みの日 = hari libur."),
    GrammarQuestion(type: "mc", question: "Pola 〜たり dibentuk dari…", options: ["Bentuk ta + り", "Bentuk te + り", "Bentuk nai + り", "Bentuk ます + り"], answerIndex: 0, note: "行った → 行ったり, 読んだ → 読んだり."),
    GrammarQuestion(type: "fill", sentence: "歩き ___ 話します。", options: ["ながら", "たり", "たい", "て"], answerIndex: 0, note: "歩きながら話します = berbicara sambil berjalan."),
    GrammarQuestion(type: "arrange", words: ["ご飯", "を", "食べながら", "テレビ", "を", "見ます"], note: "食べながら = sambil makan."),
    GrammarQuestion(type: "mc", question: "Kalimat mana yang BENAR?", options: ["週末は掃除したり、洗濯したりします", "週末は掃除ながら、洗濯します", "週末は掃除たり、洗濯たりします", "週末は掃除して、洗濯たりします"], answerIndex: 0, note: "掃除した → 掃除したり, 洗濯した → 洗濯したり."),
  ],
};

/// Semua grup soal tata bahasa: 24 grup lama + 6 grup tambahan.
const Map<String, List<GrammarQuestion>> allGrammarQuestions = {
  ...grammarQuestions,
  ...grammarQuestionsExtra,
};
