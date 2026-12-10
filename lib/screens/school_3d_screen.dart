import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../widgets.dart';
import '../data/ui_strings.dart';

/// Sekolah 3D — halaman web Sekolah Nihongo Santai (Space) yang
/// menampilkan para siswa di dalam sekolah 3D. Dibuka di WebView dalam
/// aplikasi, jadi ketuk Sekolah langsung masuk ke sekolahnya.
///
/// Daftar siswa di halaman itu dimuat langsung dari Sekolah (relay),
/// jadi siapa pun yang pasang APK lalu mengisi nama akan muncul di sini.
class School3DScreen extends StatefulWidget {
  const School3DScreen({super.key});

  /// Tautan publik Space "Sekolah Nihongo Santai" (sudah dibagikan).
  static const String url =
      'https://muse.ai/s/sekolah-nihongo-santai-yxi6xcxpijxuxaxek/Pd4TYq6NUOz27dvIO3WAwPfEewi3nGKD4xJdTAAr2Fo';

  @override
  State<School3DScreen> createState() => _School3DScreenState();
}

class _School3DScreenState extends State<School3DScreen> {
  late final WebViewController _controller;
  bool _loading = true;
  bool _error = false;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (_) {
            if (mounted) setState(() => _loading = false);
          },
          onWebResourceError: (_) {
            if (mounted) {
              setState(() {
                _loading = false;
                _error = true;
              });
            }
          },
        ),
      )
      ..loadRequest(Uri.parse(School3DScreen.url));
  }

  void _retry() {
    setState(() {
      _error = false;
      _loading = true;
    });
    _controller.loadRequest(Uri.parse(School3DScreen.url));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(tr('school_3d_title')),
        backgroundColor: brand,
        foregroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          if (!_error) WebViewWidget(controller: _controller),
          if (_error)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.cloud_off,
                      size: 48,
                      color: Colors.black38,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      tr('school_3d_fail1') +
                      tr('school_3d_fail2'),
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.black54),
                    ),
                    const SizedBox(height: 12),
                    PrimaryButton(label: tr('try_again'), onPressed: _retry),
                  ],
                ),
              ),
            ),
          if (_loading && !_error)
            const Center(child: CircularProgressIndicator()),
        ],
      ),
    );
  }
}
