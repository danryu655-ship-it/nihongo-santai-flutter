import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../app_version.dart';
import '../data/ui_strings.dart';
import '../data/wallpapers.dart';
import '../services/app_theme.dart';
import '../services/school_sync.dart';
import '../services/store.dart';
import '../widgets.dart';
import '../widgets/theme_switch.dart';
import 'school_3d_screen.dart';
import 'school_screen.dart';
import 'student_picker.dart';

/// Layar Pengaturan ala video demo Settings Flutter (Muhammad Anees):
/// Mode Gelap dengan animasi reveal lingkaran dari titik ketuk, ukuran
/// teks, dan bahasa belajar — dikelompokkan ala iOS.
///
/// Yang (sengaja) belum ada seperti di video: warna aksen (warna brand
/// masih konstanta di banyak file — butuh refactor besar) dan bahasa
/// tampilan penuh (teks UI masih Bahasa Indonesia).
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key, required this.state});

  final AppState state;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen>
    with SingleTickerProviderStateMixin {
  bool _revealing = false;
  Offset? _lastTap;

  /// Ganti mode gelap dengan lingkaran yang mengembang dari titik ketuk:
  /// lingkaran warna latar tema baru menutupi layar, tema diganti saat
  /// tertutup penuh, lalu overlay dilepas (tema baru sudah di bawahnya).
  Future<void> _toggleDark() async {
    if (_revealing) return;
    _revealing = true;
    final newDark = !widget.state.softDark;
    final size = MediaQuery.of(context).size;
    final center = _lastTap ?? Offset(size.width / 2, size.height / 2);
    final maxRadius = [
      center.distance,
      (center - Offset(size.width, 0)).distance,
      (center - Offset(0, size.height)).distance,
      (center - Offset(size.width, size.height)).distance,
    ].reduce(math.max);
    final color = AppTheme.bg(newDark);
    final controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 550),
    );
    final entry = OverlayEntry(
      builder: (ctx) => AnimatedBuilder(
        animation: controller,
        builder: (_, __) => CustomPaint(
          size: size,
          painter: _RevealPainter(
            center: center,
            radius: maxRadius * controller.value,
            color: color,
          ),
        ),
      ),
    );
    Overlay.of(context).insert(entry);
    await controller.forward();
    widget.state.setSoftDark(newDark);
    entry.remove();
    controller.dispose();
    _revealing = false;
  }

  /// Nama tampil siswa untuk baris Nama Saya.
  String _myNameSubtitle() {
    final s = widget.state;
    if (s.studentKey == null) return tr('no_name_yet');
    if (s.studentName?.trim().isNotEmpty ?? false) {
      return s.studentName!.trim();
    }
    return SchoolSyncService.displayNameFor(s.studentKey!);
  }

  /// Ketuk Nama Saya: belum ada nama -> layar pilih nama (bisa kembali);
  /// sudah ada -> dialog ganti nama (kunci siswa tetap, hanya nama
  /// tampil yang berubah, lalu dikirim ulang ke Sekolah).
  void _editName() {
    if (widget.state.studentKey == null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => StudentPickerScreen(
            state: widget.state,
            allowBack: true,
            onSaved: () {
              Navigator.pop(context);
              setState(() {});
            },
          ),
        ),
      );
      return;
    }
    final ctrl = TextEditingController(text: _myNameSubtitle());
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(tr('my_name')),
        content: TextField(
          controller: ctrl,
          maxLength: 30,
          decoration: InputDecoration(
            labelText: tr('name_in_school'),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(tr('cancel')),
          ),
          FilledButton(
            onPressed: () {
              final name = ctrl.text.trim();
              if (name.isEmpty) return;
              widget.state.setStudentName(name);
              SchoolSyncService.instance.syncNow(widget.state);
              Navigator.pop(ctx);
              setState(() {});
            },
            child: Text(tr('save')),
          ),
        ],
      ),
    );
  }

  /// Status sinkronisasi progres ke Supabase (untuk baris Sinkronisasi).
  /// Aplikasi memang offline-first: belajar/kuis/XP selalu jalan tanpa
  /// internet; progres yang gagal terkirim hanya mengantre di HP
  /// (nsf_school_pending) dan dikirim ulang saat aplikasi dibuka.
  String _syncSubtitle() {
    final s = widget.state;
    if (s.studentKey == null) {
      return tr('no_student_name');
    }
    if (s.forceOffline) return tr('offline_active');
    if (s.schoolPending) {
      return tr('waiting_send');
    }
    return tr('sent_school');
  }

  /// Ketuk baris Sinkronisasi: coba kirim ulang progres sekarang.
  void _retrySync() {
    if (widget.state.studentKey == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(tr('pick_student_first'))),
      );
      return;
    }
    SchoolSyncService.instance.syncNow(widget.state);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(tr('trying_send'))),
    );
    setState(() {});
  }

  Future<void> _openApkPure() async {
    final uri = Uri.parse('https://apkpure.com/p/com.danryu.nihongosantai');
    final ok = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );
    if (!ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(tr('apkpure_fail')),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final dark = widget.state.softDark;
    final bg = AppTheme.bg(dark);
    final surface = AppTheme.surface(dark);
    final ink = AppTheme.text(dark);
    final sub = AppTheme.muted(dark);
    final wpImage = wallpaperImage(
      wallpaperId: widget.state.wallpaper,
      customPath: widget.state.customWallpaperPath,
    );
    return Scaffold(
      backgroundColor: wpImage == null ? bg : Colors.transparent,
      appBar: AppBar(
        backgroundColor: brand,
        foregroundColor: Colors.white,
        title: Text(tr('settings')),
      ),
      body: wallpaperBackdrop(
        image: wpImage,
        dark: dark,
        child: ListView(
        // Bawah: 24 + inset bilah navigasi sistem, supaya baris terakhir
        // (Download di APKPure) tidak tertutup bilah navigasi HP.
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          MediaQuery.of(context).padding.bottom + 24,
        ),
        children: [
          _sectionTitle(tr('appearance'), sub),
          _group(surface, [
            GestureDetector(
              onTapDown: (d) => _lastTap = d.globalPosition,
              onTap: _toggleDark,
              behavior: HitTestBehavior.opaque,
              child: _row(
                emoji: '🌙',
                title: tr('dark_mode'),
                subtitle: tr('dark_mode_desc'),
                ink: ink,
                sub: sub,
                trailing: ThemeSwitch(isDark: dark),
              ),
            ),
            _divider(),
            _row(
              emoji: '🔠',
              title: tr('text_size'),
              subtitle: tr('text_size_desc'),
              ink: ink,
              sub: sub,
              trailing: null,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
              child: SegmentedButton<double>(
                segments: [
                  ButtonSegment(
                    value: 0.85,
                    label: Text(tr('size_small'), style: TextStyle(fontSize: 13)),
                  ),
                  ButtonSegment(
                    value: 1.0,
                    label: Text(tr('size_normal'), style: TextStyle(fontSize: 13)),
                  ),
                  ButtonSegment(
                    value: 1.15,
                    label: Text(tr('size_large'), style: TextStyle(fontSize: 13)),
                  ),
                  ButtonSegment(
                    value: 1.25,
                    label: Text('XL', style: TextStyle(fontSize: 13)),
                  ),
                ],
                selected: {widget.state.textScale},
                onSelectionChanged: (v) =>
                    widget.state.setTextScale(v.first),
                // Tanpa ikon centang + huruf lebih kecil: 'Normal' tidak
                // lagi terpotong jadi dua baris ('Nor mal').
                showSelectedIcon: false,
                style: ButtonStyle(
                  visualDensity: VisualDensity.compact,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
            ),
          ]),
          _sectionTitle(tr('wallpaper'), sub),
          _group(surface, [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tr('wallpaper_desc'),
                    style: TextStyle(fontSize: 13, color: sub),
                  ),
                  const SizedBox(height: 14),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.72,
                    children: [
                      _wallpaperTileNone(surface, ink, sub),
                      for (final w in wallpaperOptions) _wallpaperTile(w),
                      _wallpaperTileCustom(surface, ink, sub),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: _pickCustomWallpaper,
                      icon: const Icon(Icons.photo_library, size: 18),
                      label: Text(tr('pick_gallery')),
                    ),
                  ),
                ],
              ),
            ),
          ]),
          _sectionTitle(tr('accent'), sub),
          _group(surface, [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tr('accent_desc'),
                    style: TextStyle(fontSize: 13, color: sub),
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: accentPresets
                        .map((p) => _accentDot(p, ink))
                        .toList(),
                  ),
                ],
              ),
            ),
          ]),
          _sectionTitle(tr('nav_learn'), sub),
          _group(surface, [
            _row(
              emoji: '🌐',
              title: tr('learn_lang'),
              subtitle: tr('learn_lang_desc'),
              ink: ink,
              sub: sub,
              trailing: null,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
              child: SegmentedButton<String>(
                segments: [
                  ButtonSegment(value: 'jp', label: Text(tr('lang_jp'))),
                  ButtonSegment(value: 'en', label: Text(tr('lang_en'))),
                  ButtonSegment(value: 'id', label: Text(tr('lang_id'))),
                ],
                selected: {widget.state.learnLang},
                onSelectionChanged: (v) =>
                    widget.state.setLearnLang(v.first),
                style: ButtonStyle(
                  visualDensity: VisualDensity.compact,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
            ),
            _row(
              emoji: '🈯',
              title: tr('ui_lang'),
              subtitle: tr('ui_lang_desc'),
              ink: ink,
              sub: sub,
              trailing: null,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
              child: SegmentedButton<String>(
                segments: [
                  ButtonSegment(value: 'id', label: Text(tr('lang_id'))),
                  ButtonSegment(value: 'en', label: Text(tr('lang_en'))),
                  ButtonSegment(value: 'jp', label: Text(tr('lang_jp'))),
                ],
                selected: {widget.state.uiLang},
                onSelectionChanged: (v) => widget.state.setUiLang(v.first),
                style: ButtonStyle(
                  visualDensity: VisualDensity.compact,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
            ),
          ]),
          _sectionTitle(tr('school'), sub),
          _group(surface, [
            GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const School3DScreen(),
                ),
              ),
              behavior: HitTestBehavior.opaque,
              child: _row(
                emoji: '🏫',
                title: tr('view_school_3d'),
                subtitle: tr('view_school_3d_desc'),
                ink: ink,
                sub: sub,
                trailing: Icon(Icons.chevron_right, size: 20, color: sub),
              ),
            ),
            _divider(),
            GestureDetector(
              onTap: _editName,
              behavior: HitTestBehavior.opaque,
              child: _row(
                emoji: '🙋',
                title: tr('my_name'),
                subtitle: _myNameSubtitle(),
                ink: ink,
                sub: sub,
                trailing: Icon(Icons.chevron_right, size: 20, color: sub),
              ),
            ),
            _divider(),
            GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Scaffold(
                    appBar: AppBar(
                      title: Text(tr('student_list')),
                      backgroundColor: brand,
                      foregroundColor: Colors.white,
                    ),
                    body: SchoolScreen(state: widget.state),
                  ),
                ),
              ),
              behavior: HitTestBehavior.opaque,
              child: _row(
                emoji: '📋',
                title: tr('student_list'),
                subtitle: tr('student_list_desc'),
                ink: ink,
                sub: sub,
                trailing: Icon(Icons.chevron_right, size: 20, color: sub),
              ),
            ),
          ]),
          _sectionTitle(tr('about'), sub),
          _group(surface, [
            _row(
              emoji: '🎌',
              title: 'Nihongo Santai',
              subtitle: tr('about_desc'),
              ink: ink,
              sub: sub,
              trailing: null,
            ),
            _divider(),
            _row(
              emoji: '🏷️',
              title: tr('version'),
              subtitle: kAppVersion,
              ink: ink,
              sub: sub,
              trailing: null,
            ),
            _divider(),
            GestureDetector(
              onTap: _retrySync,
              behavior: HitTestBehavior.opaque,
              child: _row(
                emoji: '🔄',
                title: tr('sync'),
                subtitle: _syncSubtitle(),
                ink: ink,
                sub: sub,
                trailing: Icon(Icons.refresh, size: 18, color: sub),
              ),
            ),
            _divider(),
            GestureDetector(
              onTap: _openApkPure,
              behavior: HitTestBehavior.opaque,
              child: _row(
                icon: Icons.download_rounded,
                title: tr('download_apkpure'),
                subtitle: tr('download_apkpure_desc'),
                ink: ink,
                sub: sub,
                trailing: Icon(Icons.open_in_new, size: 18, color: sub),
              ),
            ),
          ]),
        ],
      ),
      ),
    );
  }

  Widget _wallpaperTile(WallpaperOption w) {
    final selected = widget.state.wallpaper == w.id;
    return GestureDetector(
      onTap: () => widget.state.setWallpaper(w.id),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? brand : Colors.grey.shade300,
            width: selected ? 2.5 : 1,
          ),
          image: DecorationImage(
            image: AssetImage(w.asset),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.45),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(11),
                    bottomRight: Radius.circular(11),
                  ),
                ),
                child: Text(
                  '${w.emoji} ${w.name}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            if (selected)
              const Positioned(
                top: 8,
                right: 8,
                child: CircleAvatar(
                  radius: 12,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.check, size: 16, color: Colors.green),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _wallpaperTileNone(Color surface, Color ink, Color sub) {
    final selected = widget.state.wallpaper == 'none';
    return GestureDetector(
      onTap: () => widget.state.setWallpaper('none'),
      child: Container(
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? brand : Colors.grey.shade300,
            width: selected ? 2.5 : 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('🚫', style: TextStyle(fontSize: 28, color: sub)),
            const SizedBox(height: 8),
            Text(
              tr('no_wallpaper'),
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: ink,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _wallpaperTileCustom(Color surface, Color ink, Color sub) {
    File? customFile;
    final path = widget.state.customWallpaperPath;
    if (path != null && path.isNotEmpty) {
      final f = File(path);
      if (f.existsSync()) customFile = f;
    }
    final hasImage = customFile != null;
    final selected = widget.state.wallpaper == customWallpaperId;
    return GestureDetector(
      onTap: () {
        if (hasImage) {
          widget.state.setWallpaper(customWallpaperId);
        } else {
          _pickCustomWallpaper();
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: hasImage ? null : surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? brand : Colors.grey.shade300,
            width: selected ? 2.5 : 1,
          ),
          image: customFile == null
              ? null
              : DecorationImage(
                  image: FileImage(customFile),
                  fit: BoxFit.cover,
                ),
        ),
        child: Stack(
          children: [
            if (!hasImage)
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('🖼️', style: TextStyle(fontSize: 28, color: sub)),
                    const SizedBox(height: 8),
                    Text(
                      tr('custom'),
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: ink,
                      ),
                    ),
                    Text(
                      tr('tap_to_pick'),
                      style: TextStyle(fontSize: 11, color: sub),
                    ),
                  ],
                ),
              )
            else
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.45),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(11),
                      bottomRight: Radius.circular(11),
                    ),
                  ),
                  child: Text(
                    tr('custom_tile'),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            if (selected)
              const Positioned(
                top: 8,
                right: 8,
                child: CircleAvatar(
                  radius: 12,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.check, size: 16, color: Colors.green),
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// Pilih gambar dari galeri HP sebagai wallpaper custom: salinan
  /// disimpan di dokumen aplikasi (custom-wallpaper.jpg) supaya tidak
  /// hilang saat cache galeri dibersihkan, lalu langsung dipakai.
  Future<void> _pickCustomWallpaper() async {
    try {
      final file = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: 1440,
        imageQuality: 85,
      );
      if (file == null) return;
      final dir = await getApplicationDocumentsDirectory();
      final target = File('${dir.path}/custom-wallpaper.jpg');
      await File(file.path).copy(target.path);
      widget.state.setCustomWallpaper(target.path);
      if (mounted) setState(() {});
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(tr('gallery_fail')),
        ),
      );
    }
  }

  Widget _accentDot(({String name, int value}) preset, Color ink) {
    final selected = widget.state.accentValue == preset.value;
    return Tooltip(
      message: preset.name,
      child: GestureDetector(
        onTap: () => widget.state.setAccent(preset.value),
        child: Container(
          width: 46,
          height: 46,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Color(preset.value),
            shape: BoxShape.circle,
            border: selected
                ? Border.all(color: ink, width: 2.5)
                : Border.all(color: Colors.grey.shade300, width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.15),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: selected
              ? const Icon(Icons.check, color: Colors.white, size: 22)
              : null,
        ),
      ),
    );
  }

  Widget _sectionTitle(String text, Color sub) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 18, 4, 8),
      child: Text(
        text.toUpperCase(),
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: sub,
        ),
      ),
    );
  }

  Widget _group(Color surface, List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }

  Widget _divider() {
    return const Divider(height: 1, indent: 60, endIndent: 16);
  }

  Widget _row({
    String? emoji,
    IconData? icon,
    required String title,
    required String subtitle,
    required Color ink,
    required Color sub,
    required Widget? trailing,
  }) {
    assert(emoji != null || icon != null);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: brand.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(9),
            ),
            child: icon != null
                ? Icon(icon, color: brand, size: 20)
                : Text(emoji!, style: const TextStyle(fontSize: 20)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: ink,
                  ),
                ),
                Text(subtitle, style: TextStyle(fontSize: 13, color: sub)),
              ],
            ),
          ),
          if (trailing != null) trailing,
        ],
      ),
    );
  }
}

class _RevealPainter extends CustomPainter {
  const _RevealPainter({
    required this.center,
    required this.radius,
    required this.color,
  });

  final Offset center;
  final double radius;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawCircle(center, radius, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_RevealPainter old) =>
      old.radius != radius || old.center != center || old.color != color;
}
