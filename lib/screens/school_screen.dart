import 'package:flutter/material.dart';

import '../services/school_sync.dart';
import '../services/store.dart';
import '../widgets.dart';
import '../data/ui_strings.dart';

/// Tab Sekolah: daftar siswa Sekolah Nihongo Santai LIVE dari Supabase.
/// Tiap kartu = avatar (huruf awal nama) + gelar (N5–N1) + progres.
/// Siswa baru yang daftar lewat aplikasi langsung muncul di sini setelah
/// tersimpan di Supabase (tarik ke bawah untuk refresh).
class SchoolScreen extends StatefulWidget {
  const SchoolScreen({super.key, required this.state});

  final AppState state;

  @override
  State<SchoolScreen> createState() => _SchoolScreenState();
}

class _SchoolScreenState extends State<SchoolScreen> {
  List<SchoolStudent> _students = [];
  bool _offline = false;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _offline = false;
    });
    final res = await SchoolSyncService.instance.fetchRoster();
    if (!mounted) return;
    setState(() {
      if (res.students.isNotEmpty) {
        _students = res.students;
        _offline = false;
      } else if (res.error != null) {
        // Gagal terhubung (offline / tabel belum ada): tampilkan daftar
        // tersimpan (mulai kosong — hanya pemakai APK yang sudah daftar).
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
        _offline = true;
      } else {
        _students = const [];
        _offline = false;
      }
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    return RefreshIndicator(
      onRefresh: _load,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Sekolah Nihongo Santai',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            '${_students.length} siswa • tarik ke bawah untuk refresh',
            style: const TextStyle(fontSize: 13, color: Colors.black54),
          ),
          if (_offline && _students.isNotEmpty)
            Padding(
              padding: EdgeInsets.only(top: 8),
              child: Text(
                tr('showing_saved_offline'),
                style: TextStyle(fontSize: 12, color: Colors.black54),
              ),
            ),
          const SizedBox(height: 16),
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
                  subtitle: Text(
                      'Kelas Sakura • ${s.level} • UID ${SchoolSyncService.uidFor(s.key)}'),
                  trailing: Text(
                    '${s.lessonsDone} pelajaran\n${s.xp} XP',
                    textAlign: TextAlign.right,
                    style:
                        const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ),
              ),
            ),
          ),
          if (_students.isEmpty)
            Padding(
              padding: EdgeInsets.only(top: 24),
              child: Text(
                tr('no_students'),
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black54),
              ),
            ),
        ],
      ),
    );
  }
}
