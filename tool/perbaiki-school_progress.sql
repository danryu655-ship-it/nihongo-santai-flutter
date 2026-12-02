-- Perbaiki tabel school_progress — Supabase (proyek ipktwifbornanhrntvlb)
-- Masalah (dicek 3 Des 2026 ~02:30 WIB): PostgREST menjawab
--   PGRST205 "Could not find the table 'public.school_progress' in the schema cache"
-- dan OpenAPI tidak menampilkan TABEL APA PUN di skema public.
-- Akibatnya: aplikasi tidak pernah bisa kirim progres / ambil roster —
-- semua percobaan gagal diam-diam dan antrean menumpuk (nsf_school_pending).
-- Relay Google Apps Script-nya sendiri HIDUP dan meneruskan dengan benar.
-- Penyebab: tabel terhapus, ATAU hak akses anon dicabut (mis. saat lockdown
-- ACPM 17 Nov) sehingga PostgREST menganggap tabel tidak ada.
--
-- Cara pakai: buka Supabase Dashboard > proyek ipktwifbornanhrntvlb
-- > SQL Editor > New query > tempel seluruh isi file ini > Run.
-- Setelah itu PostgREST langsung mengenal tabelnya lagi; buka aplikasi
-- (flushPending saat dibuka akan mengirim antrean yang menumpuk).
-- AMAN dijalankan ulang: semua perintah memakai IF NOT EXISTS / IF EXISTS.

create table if not exists public.school_progress (
  student_key text primary key,
  display_name text not null,
  level text not null default 'N5',
  lessons_done int not null default 0,
  xp int not null default 0,
  updated_at timestamptz not null default now()
);

alter table public.school_progress enable row level security;

drop policy if exists "anon read" on public.school_progress;
create policy "anon read" on public.school_progress
  for select to anon using (true);

drop policy if exists "anon upsert" on public.school_progress;
create policy "anon upsert" on public.school_progress
  for insert to anon with check (true);

drop policy if exists "anon update" on public.school_progress;
create policy "anon update" on public.school_progress
  for update to anon using (true) with check (true);

grant select, insert, update on public.school_progress to anon;

-- Cek hasil (harus mengembalikan 1 baris berisi definisi tabel):
select table_name from information_schema.tables
where table_schema = 'public' and table_name = 'school_progress';
