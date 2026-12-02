import 'package:flutter/material.dart';

import '../services/school_sync.dart';
import '../services/store.dart';
import '../widgets.dart';

/// Hub admin "Kelola Sekolah" — Santai CRM tahap 1 (+58).
/// Masuk lewat Pengaturan > Sekolah > Kelola Sekolah.
/// Isi: Murid, Jadwal, Pengingat, Laporan. Semuanya dari data yang sudah
/// ada di aplikasi (daftar murid tersinkron + jadwal kelas nyata) — tanpa
/// server baru, jadi tidak kena masalah Supabase seperti fitur Sekolah.
/// Inbox & Kampanye menyusul (butuh sambungan kanal asli).
class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key, required this.state});

  final AppState state;

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

/// Jadwal kelas nyata (WIB). 1=Senin .. 7=Minggu.
const Map<int, List<({String time, String title})>> _classDays = {
  1: [
    (time: '15.00', title: 'Produksi'),
    (time: '20.00', title: 'Upload'),
  ],
  2: [
    (time: '15.00', title: 'Produksi Kuis'),
    (time: '20.00', title: 'Upload Kuis'),
  ],
  3: [
    (time: '15.00', title: 'Produksi'),
    (time: '20.00', title: 'Upload'),
  ],
  4: [
    (time: '15.00', title: 'Produksi Kuis'),
    (time: '20.00', title: 'Upload Kuis'),
  ],
  5: [
    (time: '20.00', title: 'Rapat Mingguan'),
  ],
  6: [
    (time: '15.00', title: 'Produksi'),
    (time: '20.00', title: 'Upload'),
  ],
  7: [
    (time: '15.00', title: 'Produksi Kuis'),
    (time: '20.00', title: 'Upload Kuis'),
  ],
};

/// Kegiatan harian (setiap hari).
const List<({String time, String title})> _dailyItems = [
  (time: '10.00', title: 'Balas Komentar'),
  (time: '12.00', title: 'Waktu Santai (12.00–13.00)'),
  (time: '21.00', title: 'Kaidan (Shorts)'),
  (time: '21.30', title: 'Promosi TikTok & IG'),
];

const List<String> _dayNames = [
  'Senin',
  'Selasa',
  'Rabu',
  'Kamis',
  'Jumat',
  'Sabtu',
  'Minggu',
];

/// Semua kegiatan satu hari (harian + kelas), urut jam.
List<({String time, String title})> _itemsForDay(int weekday) {
  final items = <({String time, String title})>[
    ..._dailyItems,
    ...(_classDays[weekday] ?? const []),
  ];
  items.sort((a, b) => a.time.compareTo(b.time));
  return items;
}

/// '15.00' -> '13.00' (2 jam sebelumnya). Dipakai pengingat.
String _twoHoursBefore(String time) {
  final parts = time.split('.');
  final h = (int.tryParse(parts[0]) ?? 0) - 2;
  final m = parts.length > 1 ? parts[1] : '00';
  return '${h.toString().padLeft(2, '0')}.$m';
}

class _AdminScreenState extends State<AdminScreen> {
  String _view = 'murid';

  List<SchoolStudent> _students = [];
  String? _rosterError;
  bool _loadingRoster = true;

  @override
  void initState() {
    super.initState();
    _loadRoster();
  }

  Future<void> _loadRoster() async {
    final res = await SchoolSyncService.instance.fetchRoster();
    if (!mounted) return;
    setState(() {
      if (res.students.isNotEmpty) {
        _students = res.students;
        _rosterError = null;
      } else {
        // Gagal terhubung: pakai 4 murid Kelas Sakura yang tersimpan
        // di aplikasi, supaya halaman tetap berguna saat offline.
        _students = SchoolSyncService.students
            .map(
              (s) => SchoolStudent(
                key: s.$1,
                name: s.$2,
                level: 'N5',
                lessonsDone: 0,
                xp: 0,
              ),
            )
            .toList();
        _rosterError = res.error ?? 'Tidak terhubung ke Sekolah.';
      }
      _loadingRoster = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final dark = widget.state.softDark;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final muted = onSurface.withValues(alpha: 0.6);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kelola Sekolah'),
        backgroundColor: brand,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Row(
              children: [
                _chip('Murid', 'murid'),
                _chip('Jadwal', 'jadwal'),
                _chip('Pengingat', 'pengingat'),
                _chip('Laporan', 'laporan'),
              ],
            ),
          ),
          Expanded(
            child: _loadingRoster && _view != 'jadwal' && _view != 'pengingat'
                ? const Center(child: CircularProgressIndicator())
                : ListView(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    children: [
                      if (_view == 'murid') ..._muridView(muted),
                      if (_view == 'jadwal') ..._jadwalView(muted),
                      if (_view == 'pengingat') ..._pengingatView(muted),
                      if (_view == 'laporan') ..._laporanView(muted),
                      const SizedBox(height: 16),
                      Text(
                        'Mode Admin — khusus Kepala Sekolah. '
                        'Inbox & Kampanye menyusul (butuh sambungan kanal asli).',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 12, color: muted),
                      ),
                      if (dark) const SizedBox(height: 0),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _chip(String label, String view) {
    final active = _view == view;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 3),
        child: InkWell(
          onTap: () => setState(() => _view = view),
          borderRadius: BorderRadius.circular(12),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutCubic,
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: active ? brand : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: active
                      ? Colors.white
                      : Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ---------- Murid ----------
  List<Widget> _muridView(Color muted) {
    final totalXp = _students.fold<int>(0, (sum, s) => sum + s.xp);
    final totalLessons =
        _students.fold<int>(0, (sum, s) => sum + s.lessonsDone);
    return [
      AppCard(
        child: Row(
          children: [
            _summary('${_students.length}', 'Murid'),
            _summary('$totalXp', 'Total XP'),
            _summary('$totalLessons', 'Pelajaran'),
          ],
        ),
      ),
      const SizedBox(height: 12),
      if (_rosterError != null)
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text(
            'Menampilkan daftar murid yang tersimpan (offline).',
            style: TextStyle(fontSize: 12, color: muted),
          ),
        ),
      ..._students.map(
        (s) => Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: AppCard(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: brand,
                foregroundColor: Colors.white,
                child: Text(
                  s.name.isNotEmpty ? s.name[0].toUpperCase() : '?',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              title: Text(
                s.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Kelas Sakura • ${s.level}'),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(3),
                    child: LinearProgressIndicator(
                      value: (s.lessonsDone / 48).clamp(0.0, 1.0),
                      minHeight: 4,
                      backgroundColor: brand.withValues(alpha: 0.15),
                      valueColor: AlwaysStoppedAnimation<Color>(brand),
                    ),
                  ),
                ],
              ),
              trailing: Text(
                '${s.lessonsDone}/48\n${s.xp} XP',
                textAlign: TextAlign.right,
                style: TextStyle(fontSize: 12, color: muted),
              ),
            ),
          ),
        ),
      ),
    ];
  }

  Widget _summary(String big, String small) {
    return Expanded(
      child: Column(
        children: [
          Text(
            big,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Text(small, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  // ---------- Jadwal ----------
  List<Widget> _jadwalView(Color muted) {
    final today = DateTime.now().weekday;
    final widgets = <Widget>[];
    // Mulai dari hari ini, lalu 6 hari berikutnya.
    for (var i = 0; i < 7; i++) {
      final day = ((today - 1 + i) % 7) + 1;
      final isToday = i == 0;
      widgets.add(
        SectionTitle(
          isToday ? '${_dayNames[day - 1]} (hari ini)' : _dayNames[day - 1],
          icon: isToday ? '📍' : '📅',
        ),
      );
      for (final item in _itemsForDay(day)) {
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: AppCard(
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: brand.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      item.time,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: brand,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      item.title,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }
      widgets.add(const SizedBox(height: 8));
    }
    return widgets;
  }

  // ---------- Pengingat ----------
  List<Widget> _pengingatView(Color muted) {
    final today = DateTime.now().weekday;
    final tomorrow = (today % 7) + 1;
    return [
      SectionTitle('Hari ini — ${_dayNames[today - 1]}', icon: '⏰'),
      ..._itemsForDay(today).map(
        (item) => Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: AppCard(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Kelas ${item.time} • ingatkan ${_twoHoursBefore(item.time)}',
                        style: TextStyle(fontSize: 12, color: muted),
                      ),
                    ],
                  ),
                ),
                Text(
                  item.time,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: brand,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      const SizedBox(height: 8),
      SectionTitle('Besok — ${_dayNames[tomorrow - 1]} (H-1)', icon: '📩'),
      ..._itemsForDay(tomorrow).map(
        (item) => Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: AppCard(
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    item.title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                Text(
                  item.time,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: brand,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      const SizedBox(height: 8),
      Text(
        'Pengingat di sini berupa daftar — notifikasi otomatis belum ada.',
        style: TextStyle(fontSize: 12, color: muted),
      ),
    ];
  }

  // ---------- Laporan ----------
  List<Widget> _laporanView(Color muted) {
    final totalXp = _students.fold<int>(0, (sum, s) => sum + s.xp);
    final totalLessons =
        _students.fold<int>(0, (sum, s) => sum + s.lessonsDone);
    final avgXp =
        _students.isEmpty ? 0 : (totalXp / _students.length).round();
    final levels = <String, int>{};
    for (final s in _students) {
      levels[s.level] = (levels[s.level] ?? 0) + 1;
    }
    return [
      AppCard(
        child: Row(
          children: [
            _summary('${_students.length}', 'Murid'),
            _summary('$totalXp', 'Total XP'),
            _summary('$avgXp', 'Rata-rata XP'),
          ],
        ),
      ),
      const SizedBox(height: 12),
      SectionTitle('Progres N5', icon: '📚'),
      AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$totalLessons dari ${_students.length * 48} pelajaran (semua murid)',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: _students.isEmpty
                    ? 0
                    : (totalLessons / (_students.length * 48)).clamp(0.0, 1.0),
                minHeight: 6,
                backgroundColor: brand.withValues(alpha: 0.15),
                valueColor: AlwaysStoppedAnimation<Color>(brand),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Target N5: 19 pelajaran per murid (2026-10-27 s.d. 2027-01-26).',
              style: TextStyle(fontSize: 12, color: muted),
            ),
          ],
        ),
      ),
      const SizedBox(height: 12),
      SectionTitle('Sebaran Level', icon: '🎖️'),
      AppCard(
        child: Column(
          children: levels.entries.map((e) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  SizedBox(
                    width: 40,
                    child: Text(
                      e.key,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(3),
                      child: LinearProgressIndicator(
                        value: _students.isEmpty
                            ? 0
                            : e.value / _students.length,
                        minHeight: 6,
                        backgroundColor: brand.withValues(alpha: 0.15),
                        valueColor: AlwaysStoppedAnimation<Color>(brand),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text('${e.value} murid'),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    ];
  }
}
