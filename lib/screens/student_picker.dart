import 'package:flutter/material.dart';

import '../services/school_sync.dart';
import '../services/store.dart';
import '../widgets.dart';
import '../data/ui_strings.dart';

/// Pemilih identitas siswa — tampil sekali saat pertama pakai aplikasi,
/// sebelum masuk tab. Siswa menulis namanya sendiri supaya progres
/// terkirim atas nama yang benar ke Sekolah Nihongo Santai.
///
/// Dipanggil dari lib/main.dart (_HomePageState.build) bila
/// state.studentKey == null. Setelah disimpan, kirim snapshot awal
/// (0 pelajaran, N5) supaya baris siswa langsung muncul di Supabase.
class StudentPickerScreen extends StatefulWidget {
  const StudentPickerScreen({
    super.key,
    required this.state,
    required this.onSaved,
    this.allowBack = false,
  });

  final AppState state;
  final VoidCallback onSaved;

  /// true bila dibuka dari Pengaturan (ganti nama): tampilkan AppBar
  /// supaya bisa kembali tanpa menyimpan. false = pemakaian pertama
  /// (wajib isi nama, tidak bisa dilewati).
  final bool allowBack;

  @override
  State<StudentPickerScreen> createState() => _StudentPickerScreenState();
}

class _StudentPickerScreenState extends State<StudentPickerScreen> {
  final _nameCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _nameCtrl.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: widget.allowBack
          ? AppBar(
              title: Text(tr('my_name')),
              backgroundColor: brand,
              foregroundColor: Colors.white,
            )
          : null,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 24),
            const Text(
              '🎌',
              style: TextStyle(fontSize: 48),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              tr('who_learning'),
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              tr('picker_desc1') +
              tr('picker_desc2'),
              style: TextStyle(fontSize: 14, color: Colors.black54),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            AppCard(
              child: TextField(
                controller: _nameCtrl,
                maxLength: 30,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  labelText: tr('write_name'),
                  hintText: tr('name_example'),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              tr('name_saved_desc1') +
              tr('name_saved_desc2'),
              style: TextStyle(fontSize: 12, color: Colors.black45),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            PrimaryButton(
              label: tr('save_start'),
              onPressed: _nameCtrl.text.trim().isEmpty
                  ? null
                  : () {
                      final typed = _nameCtrl.text.trim();
                      // Buat kunci unik dari nama ketikan.
                      final key = SchoolSyncService.newStudentKey(typed);
                      widget.state.setStudentKey(key);
                      widget.state.setStudentName(typed);
                      // Kirim baris awal (0 pelajaran, N5) ke Supabase.
                      SchoolSyncService.instance.syncNow(widget.state);
                      widget.onSaved();
                    },
            ),
            const SizedBox(height: 12),
            Text(
              tr('one_phone1') +
              tr('one_phone2'),
              style: TextStyle(fontSize: 12, color: Colors.black45),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
