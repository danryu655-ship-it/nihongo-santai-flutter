// Relay Sekolah Nihongo Santai — Google Apps Script (gratis, akun Google user).
//
// Latar: HP user tidak bisa mencapai Supabase langsung — DNS carrier
// gagal me-resolve subdomain Supabase, dan koneksi TCP ke IP Cloudflare
// Supabase ditolak sistem HP (EPERM). Relay ini berjalan di server
// Google (script.google.com — bisa dijangkau HP) dan meneruskan
// permintaan ke Supabase PostgREST.
//
// Deploy: script.google.com > New project > tempel file ini >
// Deploy > New deployment > Web app > Execute as: Me >
// Who has access: Anyone > Deploy. Pakai URL /exec yang dihasilkan.
//
// Semua aksi lewat GET (agar redirect 302 Apps Script ke
// script.googleusercontent.com tidak menghilangkan body POST).
// Keamanan: token bersama (TOKEN) dicek tiap permintaan; kunci anon
// Supabase hanya ada di script ini (server-side), bukan di APK.
// (Anon key Supabase bersifat publishable + dibatasi RLS.)

const SUPABASE_URL = 'https://ipktwifbornanhrntvlb.supabase.co';
const ANON_KEY = 'sb_publishable_yQKdmQJ5HRM6o0mcP6ravQ_5ShHBcUm';
const TOKEN = '33e54df7486a5609745afb48326d5616';

function doGet(e) {
  const p = (e && e.parameter) || {};
  if (p.token !== TOKEN) {
    return json({ ok: false, error: 'forbidden' });
  }
  const action = p.action || 'roster';
  try {
    if (action === 'roster') {
      const res = UrlFetchApp.fetch(
        SUPABASE_URL +
          '/rest/v1/school_progress?select=student_key,display_name,level,lessons_done,xp&order=xp.desc',
        {
          method: 'get',
          headers: { apikey: ANON_KEY, Authorization: 'Bearer ' + ANON_KEY },
          muteHttpExceptions: true,
        }
      );
      // Sukses: kembalikan array roster apa adanya (agar aplikasi bisa
      // mem-parsing-nya langsung seperti jawaban Supabase).
      return json(JSON.parse(res.getContentText()));
    }
    if (action === 'upsert') {
      const key = (p.student_key || '').trim();
      const name = (p.display_name || '').trim();
      const level = (p.level || 'N5').trim();
      const lessons = parseInt(p.lessons_done || '0', 10) || 0;
      const xp = parseInt(p.xp || '0', 10) || 0;
      if (!key || !name) {
        return json({ ok: false, error: 'student_key/display_name kosong' });
      }
      if (['N5', 'N4', 'N3', 'N2', 'N1'].indexOf(level) < 0) {
        return json({ ok: false, error: 'level tidak valid' });
      }
      const res = UrlFetchApp.fetch(
        SUPABASE_URL + '/rest/v1/school_progress?on_conflict=student_key',
        {
          method: 'post',
          headers: {
            apikey: ANON_KEY,
            Authorization: 'Bearer ' + ANON_KEY,
            'Content-Type': 'application/json',
            Prefer: 'resolution=merge-duplicates',
          },
          payload: JSON.stringify([
            {
              student_key: key,
              display_name: name,
              level: level,
              lessons_done: lessons,
              xp: xp,
            },
          ]),
          muteHttpExceptions: true,
        }
      );
      const code = res.getResponseCode();
      if (code >= 200 && code < 300) return json({ ok: true });
      return json({
        ok: false,
        error: 'supabase ' + code + ': ' + res.getContentText(),
      });
    }
    return json({ ok: false, error: 'action tidak dikenal' });
  } catch (err) {
    return json({ ok: false, error: String(err) });
  }
}

function json(obj) {
  const out = ContentService.createTextOutput(JSON.stringify(obj));
  out.setMimeType(ContentService.MimeType.JSON);
  return out;
}
