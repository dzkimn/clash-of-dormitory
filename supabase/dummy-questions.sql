-- ============================================================
-- DUMMY QUESTIONS — CoD Season 3 (untuk testing saja)
-- Masing-masing bidang 5 soal = total 20 soal dummy
-- Jalankan di Supabase SQL Editor
-- ============================================================

INSERT INTO questions (
  field, group_name, question_type,
  question_text, question_latex,
  obs_enabled, obs_type, obs_duration, obs_text,
  option_a, option_b, option_c, option_d,
  correct_answer, points, penalty,
  is_active, sort_order, notes
) VALUES

-- ──────────────────────────────────────────────────────────
-- MEMORY (5 soal) — pakai obs_text biar bisa ditest tanpa gambar
-- ──────────────────────────────────────────────────────────

(
  'memory', 'rules-text', 'multiple-choice',
  'Berdasarkan teks aturan yang ditampilkan, berapa jam batas waktu masuk asrama pada hari kerja?',
  false,
  true, 'text', 45,
  'Pasal 1: Penghuni wajib mematuhi jam malam. Batas masuk asrama pada hari kerja (Senin–Jumat) adalah pukul 22.00 WIB. Pada hari libur (Sabtu–Minggu), batas masuk adalah pukul 23.30 WIB. Pelanggaran pertama dikenai teguran tertulis. Pelanggaran kedua dikenai denda Rp50.000. Pelanggaran ketiga berakibat pemanggilan orang tua.',
  '21.00 WIB', '22.00 WIB', '23.00 WIB', '23.30 WIB',
  1, 4, 1,
  true, 1, 'Soal dummy Memory — teks aturan asrama'
),

(
  'memory', 'rules-text', 'multiple-choice',
  'Berdasarkan teks aturan, berapa denda untuk pelanggaran kedua jam malam?',
  false,
  false, null, null, null,
  'Rp25.000', 'Rp50.000', 'Rp75.000', 'Rp100.000',
  1, 4, 1,
  true, 2, 'Soal dummy Memory — lanjutan teks aturan'
),

(
  'memory', 'rules-text', 'multiple-choice',
  'Pada hari Sabtu, jam berapa batas masuk asrama menurut aturan yang ditampilkan?',
  false,
  false, null, null, null,
  '22.00 WIB', '22.30 WIB', '23.00 WIB', '23.30 WIB',
  3, 4, 1,
  true, 3, 'Soal dummy Memory — detail hari libur'
),

(
  'memory', 'rules-text', 'multiple-choice',
  'Apa konsekuensi pelanggaran ketiga jam malam berdasarkan teks aturan?',
  false,
  false, null, null, null,
  'Denda Rp100.000', 'Skorsing 1 minggu', 'Pemanggilan orang tua', 'Dikeluarkan dari asrama',
  2, 4, 1,
  true, 4, 'Soal dummy Memory — konsekuensi pelanggaran'
),

(
  'memory', 'rules-text', 'multiple-choice',
  'Berapa kali pelanggaran jam malam yang menyebabkan teguran tertulis?',
  false,
  false, null, null, null,
  'Setiap pelanggaran', 'Pertama kali', 'Kedua kali', 'Ketiga kali',
  1, 4, 1,
  true, 5, 'Soal dummy Memory — jenis teguran'
),

-- ──────────────────────────────────────────────────────────
-- SPATIAL (5 soal) — text-based untuk testing tanpa gambar
-- ──────────────────────────────────────────────────────────

(
  'spatial', 'block-count', 'multiple-choice',
  'Sebuah susunan kubus terdiri dari 3 kubus pada baris bawah dan 2 kubus di atasnya (di tengah). Berapa total kubus yang ada?',
  false,
  false, null, null, null,
  '3', '4', '5', '6',
  2, 4, 1,
  true, 1, 'Soal dummy Spatial — menghitung kubus'
),

(
  'spatial', 'block-count', 'multiple-choice',
  'Jika sebuah kubus memiliki 6 sisi dan setiap sisi berwarna berbeda, berapa sisi yang terlihat jika kubus diletakkan di sudut ruangan (menempel 3 dinding)?',
  false,
  false, null, null, null,
  '1', '2', '3', '4',
  2, 4, 1,
  true, 2, 'Soal dummy Spatial — sisi kubus di sudut'
),

(
  'spatial', 'folding', 'multiple-choice',
  'Sebuah jaring-jaring persegi panjang memiliki 6 kotak yang tersusun dalam 1 baris lurus. Ketika dilipat, bentuk 3D apa yang terbentuk?',
  false,
  false, null, null, null,
  'Kubus sempurna', 'Tidak bisa membentuk kubus', 'Prisma segitiga', 'Limas segiempat',
  1, 4, 1,
  true, 3, 'Soal dummy Spatial — jaring-jaring'
),

(
  'spatial', 'rotation', 'multiple-choice',
  'Huruf "R" dirotasi 180 derajat. Huruf apa yang paling mirip hasilnya?',
  false,
  false, null, null, null,
  'Я (R terbalik)', 'q', 'b', 'd',
  0, 4, 1,
  true, 4, 'Soal dummy Spatial — rotasi mental'
),

(
  'spatial', 'block-count', 'multiple-choice',
  'Tampak atas sebuah bangunan balok menunjukkan susunan 4×3 kotak. Jika tinggi maksimalnya 2 lantai, berapa jumlah MAKSIMUM kubus yang bisa ada?',
  false,
  false, null, null, null,
  '12', '18', '24', '36',
  2, 4, 1,
  true, 5, 'Soal dummy Spatial — block counting lanjutan'
),

-- ──────────────────────────────────────────────────────────
-- NUMERIC (5 soal)
-- ──────────────────────────────────────────────────────────

(
  'numeric', 'number-series', 'multiple-choice',
  'Lanjutkan deret berikut: 2, 4, 8, 16, 32, __',
  false,
  false, null, null, null,
  '48', '60', '64', '72',
  2, 4, 1,
  true, 1, 'Soal dummy Numeric — deret geometri'
),

(
  'numeric', 'number-series', 'multiple-choice',
  'Lanjutkan deret berikut: 1, 1, 2, 3, 5, 8, 13, __',
  false,
  false, null, null, null,
  '18', '20', '21', '26',
  2, 4, 1,
  true, 2, 'Soal dummy Numeric — Fibonacci'
),

(
  'numeric', 'custom-operator', 'multiple-choice',
  'Jika a ★ b = 2a + b, maka berapakah nilai 3 ★ 4?',
  false,
  false, null, null, null,
  '7', '9', '10', '14',
  2, 4, 1,
  true, 3, 'Soal dummy Numeric — operator kustom'
),

(
  'numeric', 'quant-comparison', 'multiple-choice',
  'Nilai P = 15² dan Nilai Q = 14 × 16. Manakah pernyataan yang benar?',
  false,
  false, null, null, null,
  'P > Q', 'P < Q', 'P = Q', 'Tidak dapat ditentukan',
  0, 4, 1,
  true, 4, 'Soal dummy Numeric — perbandingan kuantitatif (225 vs 224)'
),

(
  'numeric', 'rapid-arithmetic', 'multiple-choice',
  'Sebuah kereta melaju 60 km/jam selama 2,5 jam. Jika dilanjutkan 90 km/jam selama 1 jam, berapa total jarak tempuh?',
  false,
  false, null, null, null,
  '210 km', '225 km', '240 km', '270 km',
  1, 4, 1,
  true, 5, 'Soal dummy Numeric — soal cerita jarak'
),

-- ──────────────────────────────────────────────────────────
-- LOGIC (5 soal)
-- ──────────────────────────────────────────────────────────

(
  'logic', 'syllogism', 'multiple-choice',
  'Premis 1: Semua mahasiswa asrama wajib mengikuti CoD. Premis 2: Budi adalah mahasiswa asrama. Kesimpulan yang valid adalah...',
  false,
  false, null, null, null,
  'Budi mungkin mengikuti CoD', 'Budi tidak mengikuti CoD', 'Budi wajib mengikuti CoD', 'Tidak dapat disimpulkan',
  2, 4, 1,
  true, 1, 'Soal dummy Logic — silogisme dasar'
),

(
  'logic', 'truth-lie', 'multiple-choice',
  'Ada 3 orang: Ani, Budi, Cici. Salah satunya mencuri. Ani: "Budi yang mencuri." Budi: "Saya tidak mencuri." Cici: "Ani berbohong." Jika hanya 1 orang jujur, siapa pencurinya?',
  false,
  false, null, null, null,
  'Ani', 'Budi', 'Cici', 'Tidak dapat ditentukan',
  0, 4, 1,
  true, 2, 'Soal dummy Logic — truth & lie puzzle'
),

(
  'logic', 'seating', 'multiple-choice',
  '5 orang (A, B, C, D, E) duduk melingkar. A bersebelahan dengan B dan C. D tidak bersebelahan dengan A. Siapa yang duduk tepat di seberang A?',
  false,
  false, null, null, null,
  'B', 'C', 'D', 'E',
  2, 4, 1,
  true, 3, 'Soal dummy Logic — posisi duduk melingkar'
),

(
  'logic', 'flowchart', 'multiple-choice',
  'Sebuah algoritma: mulai dengan X=10. Jika X>5, kurangi X dengan 3. Ulangi sampai X≤5. Berapa nilai akhir X?',
  false,
  false, null, null, null,
  '1', '2', '4', '5',
  2, 4, 1,
  true, 4, 'Soal dummy Logic — flowchart/algoritma'
),

(
  'logic', 'cipher', 'multiple-choice',
  'Dalam suatu kode: ASRAMA = BTSBOB, GEDUNG = HFEVOH. Kode untuk kata UJIAN adalah?',
  false,
  false, null, null, null,
  'VKJBO', 'TKIBO', 'VKIBO', 'TKJBO',
  0, 4, 1,
  true, 5, 'Soal dummy Logic — cipher +1 per huruf'
);

-- Verifikasi jumlah soal yang berhasil diinsert
SELECT field, COUNT(*) as jumlah_soal
FROM questions
WHERE is_active = true
GROUP BY field
ORDER BY field;
