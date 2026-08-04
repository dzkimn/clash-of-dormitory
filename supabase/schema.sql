-- ============================================================
-- CLASH OF DORMITORY SEASON 3 — SUPABASE DATABASE SCHEMA
-- ============================================================
-- Cara pakai: Copy-paste seluruh file ini ke
-- Supabase Dashboard → SQL Editor → New Query → Run
-- ============================================================

-- ──────────────────────────────────────────────────────────
-- 1. TABEL PESERTA (participants)
-- ──────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS participants (
  id          UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  created_at  TIMESTAMPTZ DEFAULT now(),

  -- Data diri
  full_name   TEXT NOT NULL,
  nim         TEXT NOT NULL UNIQUE,
  building    TEXT NOT NULL,         -- Gedung 1-12 atau Gedung A-F
  room_number TEXT NOT NULL,
  major       TEXT NOT NULL,
  photo_url   TEXT,                  -- URL dari Supabase Storage

  -- Akses ujian
  token       TEXT NOT NULL UNIQUE,  -- UUID token untuk masuk ujian
  token_used  BOOLEAN DEFAULT FALSE,

  -- Status
  status      TEXT DEFAULT 'registered'
              CHECK (status IN ('registered', 'in_exam', 'submitted', 'disqualified'))
);

-- Index untuk pencarian cepat
CREATE INDEX IF NOT EXISTS idx_participants_nim      ON participants(nim);
CREATE INDEX IF NOT EXISTS idx_participants_token    ON participants(token);
CREATE INDEX IF NOT EXISTS idx_participants_building ON participants(building);


-- ──────────────────────────────────────────────────────────
-- 2. TABEL SOAL (questions)
-- ──────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS questions (
  id              UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  created_at      TIMESTAMPTZ DEFAULT now(),
  updated_at      TIMESTAMPTZ DEFAULT now(),

  -- Klasifikasi soal
  field           TEXT NOT NULL CHECK (field IN ('memory', 'spatial', 'numeric', 'logic')),
  group_name      TEXT NOT NULL,
  -- memory: floor-plan | card-id | rules-text | sequence-video | flash
  -- spatial: folding | rotation | cross-section | overlay | block-count
  -- numeric: number-series | matrix | custom-operator | quant-comparison | rapid-arithmetic
  -- logic: syllogism | seating | truth-lie | flowchart | cipher
  
  question_type   TEXT NOT NULL CHECK (question_type IN (
    'multiple-choice',   -- Pilihan ganda biasa
    'flash-sequence',    -- Flash memory (1 pertanyaan per slide)
    'image-choice'       -- Pilihan ganda berbasis gambar (Spatial)
  )),

  -- Konten soal
  question_text   TEXT,              -- Pertanyaan utama (plain text atau LaTeX)
  question_latex  BOOLEAN DEFAULT FALSE,  -- TRUE jika question_text pakai LaTeX

  -- Media observasi (Memory)
  obs_enabled     BOOLEAN DEFAULT FALSE,
  obs_type        TEXT CHECK (obs_type IN ('image', 'text', 'video', 'flash')),
  obs_duration    INT,               -- Detik (45, 30, 60, atau durasi video)
  obs_media_url   TEXT,             -- URL gambar/video dari Supabase Storage
  obs_text        TEXT,             -- Teks panjang (Memory soal 21-30)

  -- Flash slides (Memory soal 41-50, stored as JSON array)
  -- Format: [{"url": "...", "duration": 3}, ...]
  flash_slides    JSONB,

  -- Pilihan jawaban (4 pilihan)
  option_a        TEXT NOT NULL,
  option_b        TEXT NOT NULL,
  option_c        TEXT NOT NULL,
  option_d        TEXT NOT NULL,
  -- Untuk image-choice, option berisi URL gambar
  options_are_images BOOLEAN DEFAULT FALSE,

  -- Jawaban benar (0=A, 1=B, 2=C, 3=D)
  correct_answer  INT NOT NULL CHECK (correct_answer BETWEEN 0 AND 3),

  -- Poin
  points          INT DEFAULT 4,
  penalty         INT DEFAULT 1,    -- Nilai penalti (positif = dikurangi)

  -- Status soal
  is_active       BOOLEAN DEFAULT TRUE,  -- FALSE = draft, tidak muncul di ujian
  sort_order      INT DEFAULT 0,          -- Urutan tampil dalam grup

  -- Metadata admin
  notes           TEXT               -- Catatan internal admin (tidak terlihat peserta)
);

-- Index untuk performa fetch soal
CREATE INDEX IF NOT EXISTS idx_questions_field  ON questions(field, is_active, sort_order);
CREATE INDEX IF NOT EXISTS idx_questions_group  ON questions(field, group_name);


-- ──────────────────────────────────────────────────────────
-- 3. TABEL SESI UJIAN (exam_sessions)
-- ──────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS exam_sessions (
  id              UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  created_at      TIMESTAMPTZ DEFAULT now(),

  participant_id  UUID NOT NULL REFERENCES participants(id) ON DELETE CASCADE,

  -- Waktu ujian
  started_at      TIMESTAMPTZ,
  submitted_at    TIMESTAMPTZ,
  duration_seconds INT,             -- Total detik yang digunakan

  -- Status sesi
  status          TEXT DEFAULT 'not_started'
                  CHECK (status IN ('not_started', 'in_progress', 'submitted', 'timed_out')),

  -- Posisi terakhir (untuk resume jika crash)
  current_field   TEXT DEFAULT 'memory',
  current_question_index INT DEFAULT 0,

  -- Anti-cheat log
  tab_switch_count INT DEFAULT 0,
  last_active_at   TIMESTAMPTZ,

  -- Soal teracak (JSON array of question IDs sesuai urutan peserta)
  question_order  JSONB,

  -- Progress per bidang (persentase 0-100)
  memory_progress   INT DEFAULT 0,
  spatial_progress  INT DEFAULT 0,
  numeric_progress  INT DEFAULT 0,
  logic_progress    INT DEFAULT 0
);

CREATE INDEX IF NOT EXISTS idx_sessions_participant ON exam_sessions(participant_id);
CREATE INDEX IF NOT EXISTS idx_sessions_status      ON exam_sessions(status);


-- ──────────────────────────────────────────────────────────
-- 4. TABEL JAWABAN (answers)
-- ──────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS answers (
  id              UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  created_at      TIMESTAMPTZ DEFAULT now(),

  session_id      UUID NOT NULL REFERENCES exam_sessions(id) ON DELETE CASCADE,
  question_id     UUID NOT NULL REFERENCES questions(id),

  -- Jawaban peserta (0=A, 1=B, 2=C, 3=D, NULL=tidak dijawab)
  selected_option INT CHECK (selected_option BETWEEN 0 AND 3),
  answered_at     TIMESTAMPTZ,

  -- Scoring (dihitung saat submit)
  is_correct      BOOLEAN,
  score           INT DEFAULT 0,   -- +4 benar, -1 salah, 0 kosong

  UNIQUE(session_id, question_id)  -- Satu jawaban per soal per sesi
);

CREATE INDEX IF NOT EXISTS idx_answers_session ON answers(session_id);


-- ──────────────────────────────────────────────────────────
-- 5. TABEL HASIL (results) — dihitung setelah submit
-- ──────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS results (
  id              UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  created_at      TIMESTAMPTZ DEFAULT now(),

  participant_id  UUID NOT NULL UNIQUE REFERENCES participants(id),
  session_id      UUID NOT NULL REFERENCES exam_sessions(id),

  -- Skor per bidang
  score_memory    INT DEFAULT 0,
  score_spatial   INT DEFAULT 0,
  score_numeric   INT DEFAULT 0,
  score_logic     INT DEFAULT 0,
  score_total     INT DEFAULT 0,     -- Jumlah keempat bidang

  -- Ranking per gedung
  rank_in_building INT,              -- Posisi di gedungnya (diisi setelah semua submit)
  is_cast_selected BOOLEAN DEFAULT FALSE,  -- TRUE jika masuk Top 4 gedung

  -- Ranking per bidang (skor tertinggi lintas peserta)
  rank_memory     INT,
  rank_spatial    INT,
  rank_numeric    INT,
  rank_logic      INT,

  -- Flag rahasia (untuk kejutan)
  is_specialist_pick BOOLEAN DEFAULT FALSE,  -- TRUE jika terpilih sebagai spesialis bidang rahasia
  specialist_field   TEXT                    -- Bidang spesialisasinya
);

CREATE INDEX IF NOT EXISTS idx_results_building ON results(participant_id);
CREATE INDEX IF NOT EXISTS idx_results_total    ON results(score_total DESC);


-- ──────────────────────────────────────────────────────────
-- 6. TABEL PENGATURAN UJIAN (exam_config) — singleton
-- ──────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS exam_config (
  id              INT DEFAULT 1 PRIMARY KEY CHECK (id = 1),  -- Hanya 1 baris
  updated_at      TIMESTAMPTZ DEFAULT now(),

  -- Status sesi global
  exam_open       BOOLEAN DEFAULT FALSE,  -- FALSE = ujian belum/sudah ditutup
  registration_open BOOLEAN DEFAULT TRUE,

  -- Durasi (menit)
  total_duration_minutes INT DEFAULT 180,  -- 3 jam total
  break_duration_minutes INT DEFAULT 5,    -- Jeda antar bidang

  -- Waktu ujian
  exam_start_time TIMESTAMPTZ,
  exam_end_time   TIMESTAMPTZ,

  -- Pesan broadcast ke peserta
  announcement    TEXT
);

-- Insert default config
INSERT INTO exam_config (id) VALUES (1) ON CONFLICT DO NOTHING;


-- ──────────────────────────────────────────────────────────
-- 7. ROW LEVEL SECURITY (RLS)
-- ──────────────────────────────────────────────────────────
-- Aktifkan RLS pada semua tabel penting
ALTER TABLE participants    ENABLE ROW LEVEL SECURITY;
ALTER TABLE questions       ENABLE ROW LEVEL SECURITY;
ALTER TABLE exam_sessions   ENABLE ROW LEVEL SECURITY;
ALTER TABLE answers         ENABLE ROW LEVEL SECURITY;
ALTER TABLE results         ENABLE ROW LEVEL SECURITY;
ALTER TABLE exam_config     ENABLE ROW LEVEL SECURITY;

-- POLICY: Soal bisa dibaca semua orang (anon) — hanya yang aktif
CREATE POLICY "questions_read_active" ON questions
  FOR SELECT TO anon
  USING (is_active = TRUE);

-- POLICY: Config ujian bisa dibaca semua orang
CREATE POLICY "config_read_all" ON exam_config
  FOR SELECT TO anon
  USING (TRUE);

-- POLICY: Pendaftaran — siapa saja bisa insert participant baru
CREATE POLICY "participants_insert" ON participants
  FOR INSERT TO anon
  WITH CHECK (TRUE);

-- POLICY: Peserta hanya bisa baca data diri sendiri (berdasarkan token)
-- (Implementasi via fungsi RPC — lihat catatan di MASTER_PLAN.md)

-- ──────────────────────────────────────────────────────────
-- 8. SUPABASE STORAGE BUCKETS
-- ──────────────────────────────────────────────────────────
-- Buat bucket ini manual di Supabase Dashboard → Storage:
--
-- Bucket: "exam-media"
--   - Public: YES (agar gambar/video bisa diakses langsung)
--   - Allowed MIME types: image/jpeg, image/png, image/webp, video/mp4, video/webm
--   - Max file size: 50MB
--
-- Folder struktur di dalam bucket:
--   exam-media/
--   ├── memory/
--   │   ├── floor-plan/     → gambar denah (soal 1-10)
--   │   ├── card-id/        → gambar kartu penghuni (soal 11-20)
--   │   ├── sequence/       → video pola urutan (soal 31-40)
--   │   └── flash/          → gambar flash (soal 41-50)
--   ├── spatial/
--   │   ├── folding/        → gambar jaring-jaring (soal 1-10)
--   │   ├── rotation/       → gambar rotasi (soal 11-20)
--   │   ├── cross-section/  → gambar irisan (soal 21-30)
--   │   ├── overlay/        → gambar overlay (soal 31-40)
--   │   └── block-count/    → gambar kubus isometrik (soal 41-50)
--   └── participants/       → foto profil peserta

-- ──────────────────────────────────────────────────────────
-- SELESAI! Jalankan script ini di SQL Editor Supabase.
-- ──────────────────────────────────────────────────────────
