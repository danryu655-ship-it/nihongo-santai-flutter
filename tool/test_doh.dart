// Uji manual jalur fallback DoH (TIDAK dicommit — verifikasi sekali jalan).
// Jalankan dari root proyek: dart tool/test_doh.dart
// Catatan VM: egress langsung diblokir; query DoH lewat proxy VM kadang
// timeout (quirk proxy, curl ke dns.google/cloudflare-dns.com justru
// cepat) — karena itu bagian DoH di sini best-effort (print, bukan assert).
// Yang di-assert: parser respons + wrapper langsung. Sisi server dari
// koneksi IP+SNI sudah dibuktikan curl --resolve (HTTP 200, 4 siswa).
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:http/io_client.dart';
import 'package:translateoffline/services/doh_http.dart';

const _key = 'sb_publishable_yQKdmQJ5HRM6o0mcP6ravQ_5ShHBcUm';
const _base = 'https://ipktwifbornanhrntvlb.supabase.co';
const _host = 'ipktwifbornanhrntvlb.supabase.co';

/// Klien HTTP lewat proxy VM (dari env https_proxy). Hanya untuk tes ini.
http.Client _proxyClient() {
  final proxyUrl =
      Platform.environment['https_proxy'] ?? Platform.environment['HTTPS_PROXY'];
  if (proxyUrl == null || proxyUrl.isEmpty) return http.Client();
  final u = Uri.parse(proxyUrl);
  final hc = HttpClient()..findProxy = (_) => 'PROXY ${u.host}:${u.port}';
  if (u.userInfo.isNotEmpty) {
    final parts = u.userInfo.split(':');
    final user = Uri.decodeComponent(parts[0]);
    final pass = parts.length > 1
        ? Uri.decodeComponent(parts.sublist(1).join(':'))
        : '';
    hc.authenticateProxy = (host, port, scheme, realm) async {
      hc.addProxyCredentials(
        host,
        port,
        realm ?? '',
        HttpClientBasicCredentials(user, pass),
      );
      return true;
    };
  }
  return IOClient(hc);
}

List<int> _chunked(String body) {
  final raw = utf8.encode(body);
  final head = utf8.encode(
    'HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nTransfer-Encoding: chunked\r\n\r\n',
  );
  final size = utf8.encode('${raw.length.toRadixString(16)}\r\n');
  final tail = utf8.encode('\r\n0\r\n\r\n');
  return [...head, ...size, ...raw, ...tail];
}

List<int> _contentLength(String body) {
  final raw = utf8.encode(body);
  final head = utf8.encode(
    'HTTP/1.1 201 Created\r\nContent-Type: application/json\r\nContent-Length: ${raw.length}\r\n\r\n',
  );
  return [...head, ...raw];
}

Future<void> main() async {
  final client = _proxyClient();

  // B. Parser respons: chunked + content-length (tanpa jaringan).
  final chunked = parseHttpResponse(_chunked('[{"a":1}]'));
  print('B1. chunked -> ${chunked.statusCode} ${chunked.body}');
  assert(chunked.statusCode == 200 && chunked.body == '[{"a":1}]');
  final cl = parseHttpResponse(_contentLength('{"ok":true}'));
  print('B2. content-length -> ${cl.statusCode} ${cl.body}');
  assert(cl.statusCode == 201 && cl.body == '{"ok":true}');

  // A. Resolve lewat DoH — best-effort di VM (quirk proxy, lihat atas).
  try {
    final ips = await resolveIpViaDoh(_host, client: client)
        .timeout(const Duration(seconds: 30));
    print('A. resolveIpViaDoh -> $ips');
  } catch (e) {
    print('A. resolveIpViaDoh gagal di VM (best-effort, abaikan): $e');
  }

  // C. Jalur fallback penuh — best-effort di VM (TCP langsung diblokir).
  try {
    final get = await requestViaDoh(
      method: 'GET',
      uri: Uri.parse(
        '$_base/rest/v1/school_progress?select=student_key&order=xp.desc',
      ),
      headers: {'apikey': _key, 'Authorization': 'Bearer $_key'},
      client: client,
    ).timeout(const Duration(seconds: 60));
    print('C. requestViaDoh -> ${get.statusCode}: ${get.body}');
  } catch (e) {
    print('C. requestViaDoh gagal di VM (best-effort, abaikan): $e');
  }

  // D. Wrapper (jalur langsung; di VM lewat proxy, harus 200).
  final wrapped = await requestWithDohFallback(
    method: 'GET',
    uri: Uri.parse(
      '$_base/rest/v1/school_progress?select=student_key&order=xp.desc',
    ),
    headers: {'apikey': _key, 'Authorization': 'Bearer $_key'},
    client: client,
  );
  print('D. wrapper -> ${wrapped.statusCode}');
  assert(wrapped.statusCode == 200, 'wrapper gagal');

  client.close();
  print('UJI DOH SELESAI (assert parser + wrapper lolos)');
}
