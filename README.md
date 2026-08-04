# 🏆 Clash of Dormitory Season 3 — Website Ujian Seleksi

Platform ujian online untuk seleksi massal CoD Season 3.

## 📋 Dokumen Penting

| File | Deskripsi |
|---|---|
| [`MASTER_PLAN.md`](./MASTER_PLAN.md) | **Panduan coding lengkap** — baca ini sebelum mulai! |
| [`supabase/schema.sql`](./supabase/schema.sql) | Skema database — jalankan di Supabase SQL Editor |
| [`assets/css/design-tokens.css`](./assets/css/design-tokens.css) | Design system tokens — sudah siap, jangan ubah |
| [`assets/js/supabase-client.js`](./assets/js/supabase-client.js) | Supabase client + API wrappers — sudah siap |

## 🚀 Langkah Pertama

1. Buka `MASTER_PLAN.md` dan ikuti checklist dari atas
2. Jalankan `supabase/schema.sql` di Supabase SQL Editor dulu
3. Buat bucket `exam-media` di Supabase Storage
4. Mulai coding dari `assets/css/main.css`

## 🔧 Tech Stack

- **Frontend**: HTML5 + Vanilla CSS + Vanilla JS
- **Database**: Supabase (PostgreSQL)
- **Auth**: Supabase Auth (admin) + Token unik (peserta)
- **Storage**: Supabase Storage (gambar & video soal)
- **Math**: KaTeX (formula LaTeX untuk soal Numeric)

## 🏠 18 Gedung Asrama

Gedung 1–12 dan Gedung A–F
