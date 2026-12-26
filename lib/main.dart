import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'data/lessons.dart';
import 'data/wallpapers.dart';
import 'screens/kana_screen.dart';
import 'screens/katalog_screen.dart';
import 'screens/learn_screen.dart';
import 'screens/phrases_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/student_picker.dart';
import 'screens/translate_screen.dart';
import 'services/store.dart';
import 'services/school_sync.dart';
import 'widgets.dart';
import 'widgets/season_effects.dart';
import 'services/app_theme.dart';
import 'data/ui_strings.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Status bar senada header (brand) — tidak ada lagi garis putih di atas
  // header; jam/baterai/sinyal tampil putih di atas biru.
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: brand,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  final startedAt = DateTime.now();
  final state = await AppState.load();
  // Terapkan warna aksen tersimpan ke status bar (brand sudah diatur load()).
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: brand,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  // Sinkronisasi otomatis saat aplikasi dibuka: kirim snapshot progres
  // terbaru ke Sekolah (sekalian menghabiskan antrean yang tertunda
  // saat offline kemarin). Tanpa await: tidak menghambat aplikasi
  // dibuka, dan tidak pernah throw.
  SchoolSyncService.instance.syncNow(state);
  runApp(NihongoApp(state: state, startedAt: startedAt));
}

class NihongoApp extends StatelessWidget {
  const NihongoApp({super.key, required this.state, required this.startedAt});

  final AppState state;

  /// Waktu aplikasi mulai dibuka (untuk menghitung durasi splash 30 detik).
  final DateTime startedAt;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        return MaterialApp(
          title: 'Nihongo Santai',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.buildTheme(state.softDark),
          builder: (context, child) {
            return MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler: TextScaler.linear(state.textScale),
              ),
              // Jaga tombol bawah tidak ketutupan navigasi sistem HP
              // (edge-to-edge): semua layar dapat inset bawah aman.
              child: SafeArea(top: false, child: child!),
            );
          },
          home: HomePage(state: state, startedAt: startedAt),
        );
      },
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.state, required this.startedAt});

  final AppState state;
  final DateTime startedAt;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _tab = 0;
  bool _showSplash = true;
  Timer? _splashTimer;

  /// Splash tampil total 30 detik sejak aplikasi dibuka (termasuk waktu
  /// native splash), bisa di-skip dengan ketukan.
  static const _splashTotal = Duration(seconds: 30);

  @override
  void initState() {
    super.initState();
    final elapsed = DateTime.now().difference(widget.startedAt);
    final remaining = _splashTotal - elapsed;
    if (remaining <= Duration.zero) {
      _showSplash = false;
    } else {
      _splashTimer = Timer(remaining, () {
        if (mounted) setState(() => _showSplash = false);
      });
    }
  }

  @override
  void dispose() {
    _splashTimer?.cancel();
    super.dispose();
  }

  void _skipSplash() {
    _splashTimer?.cancel();
    if (_showSplash) setState(() => _showSplash = false);
  }

  @override
  Widget build(BuildContext context) {
    if (_showSplash) return _buildSplash();
    // Wajib isi nama dulu (v1.0.0+63): setiap pemilik APK memilih nama
    // supaya muncul di Sekolah Nihongo Santai. Layar ini tidak bisa
    // dilewati — tanpa nama, tab tidak bisa dibuka.
    if (widget.state.studentKey == null) {
      return StudentPickerScreen(
        state: widget.state,
        onSaved: () {
          if (mounted) setState(() {});
        },
      );
    }
    // Tab Sekolah dihapus 16 Nov 2026 (v1.0.0+24): HP user tidak bisa
    // mencapai Supabase maupun relay Google — tab hanya menampilkan error.
    // Sinkronisasi progres tetap jalan diam-diam di latar (tanpa error
    // di layar), jadi bila jaringan HP membaik datanya tetap tersimpan.
    final pages = <Widget>[
      LearnScreen(state: widget.state),
      PhrasesScreen(state: widget.state),
      TranslateScreen(state: widget.state),
      KanaScreen(state: widget.state),
      KatalogScreen(),
    ];
    final wpImage = wallpaperImage(
      wallpaperId: widget.state.wallpaper,
      customPath: widget.state.customWallpaperPath,
    );
    return Scaffold(
      extendBody: true,
      // Wallpaper aktif -> Scaffold transparan supaya gambar terlihat;
      // tanpa wallpaper, latar ikut tema seperti biasa.
      backgroundColor: wpImage == null ? null : Colors.transparent,
      // Header dibungkus container brand dengan padding atas setinggi status
      // bar, jadi biru header nyambung sampai ke ujung atas layar (Android
      // 15+ mengabaikan statusBarColor, jadi warna harus digambar di sini).
      body: Stack(
        children: [
          wallpaperBackdrop(
            image: wpImage,
            dark: widget.state.softDark,
            child: Column(
              children: [
                Container(
                  color: brand,
                  padding:
                      EdgeInsets.only(top: MediaQuery.of(context).padding.top),
                  child: _buildHeader(),
                ),
                Expanded(
                  child: IndexedStack(
                    index: _tab,
                    children: pages,
                  ),
                ),
              ],
            ),
          ),
          // Efek partikel hanya di dashboard (tab Belajar):
          // wallpaper Fuji -> salju, selain itu kelopak sakura.
          // Sentuhan tidak terganggu (IgnorePointer di overlay).
          if (_tab == 0 && widget.state.effectsEnabled)
            Positioned.fill(
              child: DashboardEffectsOverlay(
                effect: widget.state.wallpaper == 'fuji'
                    ? DashboardEffect.snow
                    : DashboardEffect.sakura,
                dark: widget.state.softDark,
              ),
            ),
        ],
      ),
      bottomNavigationBar: _buildFloatingNav(),
    );
  }

  /// Navbar mengambang ala Goukaku: pil bulat dengan bayangan,
  /// tab aktif berpil warna aksen. Melayang di atas konten (extendBody).
  Widget _buildFloatingNav() {
    final dark = widget.state.softDark;
    final bg = dark ? const Color(0xFF282624) : Colors.white;
    final idle = dark ? Colors.grey.shade400 : Colors.grey.shade600;
    final activeBg = brand;
    final labels = [tr('nav_learn'), tr('nav_phrases'), tr('nav_translate'), tr('nav_kana'), tr('nav_catalog')];
    return SafeArea(
      top: false,
      child: Container(
        // Margin bawah 28 (bukan 20): user minta navbar dinaikkan di +52
        // ("mentok di bawah") — jangan turunkan lagi (Rias, +57).
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 28),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color: dark
                ? Colors.white.withValues(alpha: 0.08)
                : Colors.black.withValues(alpha: 0.04),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: dark ? 0.30 : 0.16),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            for (var i = 0; i < labels.length; i++)
              Expanded(
                child: InkWell(
                  onTap: () => setState(() => _tab = i),
                  borderRadius: BorderRadius.circular(20),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: _tab == i ? activeBg : Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (i == 3)
                          Text(
                            'あ',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: _tab == i ? Colors.white : idle,
                            ),
                          )
                        else
                          Icon(
                            i == 0
                                ? Icons.school
                                : i == 1
                                ? Icons.chat_bubble_outline
                                : i == 2
                                ? Icons.translate
                                : Icons.grid_view,
                            color: _tab == i ? Colors.white : idle,
                          ),
                        const SizedBox(height: 2),
                        Text(
                          labels[i],
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: _tab == i ? Colors.white : idle,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// Layar splash Flutter: logo besar + judul + subtitle di atas latar
  /// ungu brand. Muncul setelah native splash hilang, total 30 detik
  /// sejak aplikasi dibuka. Ketuk di mana saja untuk lanjut lebih cepat.
  Widget _buildSplash() {
    return GestureDetector(
      onTap: _skipSplash,
      child: Scaffold(
        backgroundColor: brand,
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(80),
                  child: Image.asset(
                    'assets/logo.jpg',
                    width: 160,
                    height: 160,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => CircleAvatar(
                      radius: 80,
                      backgroundColor: Colors.white,
                      child: Text(
                        '日',
                        style: TextStyle(fontSize: 80, color: brand),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Nihongo Santai',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  tr('header_sub'),
                  style: TextStyle(color: Colors.white70, fontSize: 17),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 64),
                Text(
                  tr('tap_continue'),
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return ListenableBuilder(
      listenable: widget.state,
      builder: (context, _) {
        final s = widget.state;
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          decoration: BoxDecoration(
            color: brand,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20),
            ),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Image.asset(
                      'assets/logo.jpg',
                      width: 48,
                      height: 48,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => CircleAvatar(
                        backgroundColor: Colors.white,
                        child: Text(
                          '日',
                          style: TextStyle(fontSize: 24, color: brand),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Nihongo Santai',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          tr('header_sub'),
                          style: TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                  PopupMenuButton<String>(
                    tooltip: tr('ui_lang'),
                    onSelected: (v) => s.setUiLang(v),
                    itemBuilder: (context) => [
                      for (final lang in const ['id', 'en', 'jp'])
                        PopupMenuItem<String>(
                          value: lang,
                          child: Row(
                            children: [
                              Text(tr('lang_$lang')),
                              if (s.uiLang == lang) ...[
                                const SizedBox(width: 8),
                                const Icon(Icons.check, size: 18),
                              ],
                            ],
                          ),
                        ),
                    ],
                    child: Text(
                      s.uiLang == 'en'
                          ? '🇬🇧'
                          : s.uiLang == 'jp'
                              ? '🇯🇵'
                              : '🇮🇩',
                      style: const TextStyle(fontSize: 24),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.settings_outlined,
                      color: Colors.white,
                    ),
                    tooltip: tr('settings'),
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SettingsScreen(state: s),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _stat('⭐ ${s.xp}', 'XP'),
                    _stat(
                      '🎖️ Lv ${s.level}',
                      'Level ${s.xpIntoLevel}/100',
                      progress: s.xpIntoLevel / 100,
                    ),
                    _stat('🔥 ${s.streak}', tr('streak_days')),
                    _stat('📚 ${s.lessonsDone}/${lessons.length}', tr('lessons')),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _stat(String big, String small, {double? progress}) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 3),
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              big,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 2),
            Text(
              small,
              style: const TextStyle(color: Colors.white70, fontSize: 11),
              textAlign: TextAlign.center,
            ),
            if (progress != null) ...[
              const SizedBox(height: 5),
              ClipRRect(
                borderRadius: BorderRadius.circular(3),
                child: LinearProgressIndicator(
                  value: progress.clamp(0.0, 1.0),
                  minHeight: 3,
                  backgroundColor: Colors.white.withValues(alpha: 0.22),
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
