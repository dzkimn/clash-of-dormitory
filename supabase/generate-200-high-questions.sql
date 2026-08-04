-- ============================================================
-- BATCH INSERT 200 SOAL HIGH DIFFICULTY / ELITE (PERFECT MEMORY GROUPING Architecture)
-- CLASH OF DORMITORY SEASON 3 — TOURNAMENT GRADE
-- ============================================================

INSERT INTO questions (
  field, group_name, question_type,
  question_text, question_latex,
  obs_enabled, obs_type, obs_duration, obs_text,
  option_a, option_b, option_c, option_d,
  correct_answer, points, penalty,
  is_active, sort_order, notes
) VALUES
(
  'memory', 'denah-4x4-gedung3-v1', 'multiple-choice',
  '[Memory #1 — Group denah-4x4-gedung3-v1] Berdasarkan denah 4x4 yang telah dihafalkan, di koordinat manakah posisi Ruang Server berada?', false,
  true, 'text', 10, '<div class=''memory-svg-wrapper'' style=''text-align:center; margin: 15px auto;''><svg width=''320'' height=''320'' viewBox=''0 0 320 320'' style=''background:#0F141F; border:2px solid #FFC837; border-radius:12px;''><g stroke=''rgba(255,255,255,0.15)'' stroke-width=''2''><line x1=''80'' y1=''0'' x2=''80'' y2=''320''/><line x1=''160'' y1=''0'' x2=''160'' y2=''320''/><line x1=''240'' y1=''0'' x2=''240'' y2=''320''/><line x1=''0'' y1=''80'' x2=''320'' y2=''80''/><line x1=''0'' y1=''160'' x2=''320'' y2=''160''/><line x1=''0'' y1=''240'' x2=''320'' y2=''240''/></g><rect x=''85'' y=''85'' width=''70'' height=''70'' fill=''#E50914'' rx=''8''/><text x=''120'' y=''128'' fill=''#FFF'' font-family=''sans-serif'' font-size=''12'' font-weight=''bold'' text-anchor=''middle''>Server (B2)</text><rect x=''165'' y=''245'' width=''70'' height=''70'' fill=''#38BDF8'' rx=''8''/><text x=''200'' y=''288'' fill=''#FFF'' font-family=''sans-serif'' font-size=''11'' font-weight=''bold'' text-anchor=''middle''>Komputer (C4)</text><path d=''M 290 30 L 300 50 L 290 45 L 280 50 Z'' fill=''#FFC837''/><text x=''290'' y=''25'' fill=''#FFC837'' font-size=''12'' text-anchor=''middle'' font-weight=''bold''>U</text></svg></div>',
  'B2', 'C4', 'A1', 'D3',
  0, 4, 1,
  true, 1, 'Ruang Server berada di koordinat B2.'
),
(
  'memory', 'denah-4x4-gedung3-v1', 'multiple-choice',
  '[Memory #2 — Group denah-4x4-gedung3-v1] Ruangan apakah yang terletak di koordinat C4 pada denah?', false,
  false, NULL, NULL, NULL,
  'Ruang Komputer', 'Ruang Server', 'Ruang Pengawas', 'Gudang Utama',
  0, 4, 1,
  true, 2, 'Ruang Komputer terletak di koordinat C4.'
),
(
  'memory', 'denah-4x4-gedung3-v1', 'multiple-choice',
  '[Memory #3 — Group denah-4x4-gedung3-v1] Jika denah diputar 90° searah jarum jam, manakah posisi relatif Ruang Server terhadap Ruang Komputer?', false,
  false, NULL, NULL, NULL,
  '2 Langkah Barat, 2 Langkah Selatan', '2 Langkah Utara, 2 Langkah Timur', '1 Langkah Selatan, 2 Langkah Timur', '2 Langkah Timur, 1 Langkah Utara',
  0, 4, 1,
  true, 3, 'Rotasi 90° searah jarum jam mengubah koordinat relatif dari Timur-Utara menjadi Barat-Selatan.'
),
(
  'memory', 'denah-4x4-gedung3-v1', 'multiple-choice',
  '[Memory #4 — Group denah-4x4-gedung3-v1] Warna apakah yang digunakan untuk menandai blok Ruang Komputer pada denah?', false,
  false, NULL, NULL, NULL,
  'Biru Muda (#38BDF8)', 'Merah (#E50914)', 'Emas (#FFC837)', 'Hijau (#34D399)',
  0, 4, 1,
  true, 4, 'Ruang Komputer diwarnai Biru Muda (#38BDF8).'
),
(
  'memory', 'denah-4x4-gedung3-v1', 'multiple-choice',
  '[Memory #5 — Group denah-4x4-gedung3-v1] Di sudut manakah penunjuk Arah Mata Angin Utama (U) berada pada gambar denah?', false,
  false, NULL, NULL, NULL,
  'Sudut Kanan Atas', 'Sudut Kiri Atas', 'Sudut Kanan Bawah', 'Sudut Kiri Bawah',
  0, 4, 1,
  true, 5, 'Penunjuk Mata Angin U terletak di sudut kanan atas denah.'
),
(
  'memory', 'matriks-3x3-warna-v2', 'multiple-choice',
  '[Memory #6 — Group matriks-3x3-warna-v2] Berdasarkan matriks 3x3 yang telah dihafalkan, berapakah angka yang berada di pusat tengah matriks (baris 2, kolom 2)?', false,
  true, 'text', 10, '<div class=''memory-svg-wrapper'' style=''text-align:center; margin: 15px auto;''><svg width=''280'' height=''280'' viewBox=''0 0 300 300'' style=''background:#07090E; border:2px solid #E50914; border-radius:12px;''><rect x=''10'' y=''10'' width=''80'' height=''80'' fill=''#E50914'' rx=''8''/><text x=''50'' y=''58'' fill=''#FFF'' font-size=''22'' font-weight=''bold'' text-anchor=''middle''>7</text><rect x=''110'' y=''10'' width=''80'' height=''80'' fill=''#38BDF8'' rx=''8''/><text x=''150'' y=''58'' fill=''#FFF'' font-size=''22'' font-weight=''bold'' text-anchor=''middle''>4</text><rect x=''210'' y=''10'' width=''80'' height=''80'' fill=''#34D399'' rx=''8''/><text x=''250'' y=''58'' fill=''#FFF'' font-size=''22'' font-weight=''bold'' text-anchor=''middle''>9</text><rect x=''10'' y=''110'' width=''80'' height=''80'' fill=''#A78BFA'' rx=''8''/><text x=''50'' y=''158'' fill=''#FFF'' font-size=''22'' font-weight=''bold'' text-anchor=''middle''>2</text><rect x=''110'' y=''110'' width=''80'' height=''80'' fill=''#FB923C'' rx=''8''/><text x=''150'' y=''158'' fill=''#FFF'' font-size=''22'' font-weight=''bold'' text-anchor=''middle''>8</text><rect x=''210'' y=''110'' width=''80'' height=''80'' fill=''#E50914'' rx=''8''/><text x=''250'' y=''158'' fill=''#FFF'' font-size=''22'' font-weight=''bold'' text-anchor=''middle''>5</text><rect x=''10'' y=''210'' width=''80'' height=''80'' fill=''#38BDF8'' rx=''8''/><text x=''50'' y=''258'' fill=''#FFF'' font-size=''22'' font-weight=''bold'' text-anchor=''middle''>3</text><rect x=''110'' y=''210'' width=''80'' height=''80'' fill=''#34D399'' rx=''8''/><text x=''150'' y=''258'' fill=''#FFF'' font-size=''22'' font-weight=''bold'' text-anchor=''middle''>6</text><rect x=''210'' y=''210'' width=''80'' height=''80'' fill=''#FB923C'' rx=''8''/><text x=''250'' y=''258'' fill=''#FFF'' font-size=''22'' font-weight=''bold'' text-anchor=''middle''>1</text></svg></div>',
  '8', '7', '5', '6',
  0, 4, 1,
  true, 6, 'Angka di pusat tengah (baris 2, kolom 2) adalah 8.'
),
(
  'memory', 'matriks-3x3-warna-v2', 'multiple-choice',
  '[Memory #7 — Group matriks-3x3-warna-v2] Warna apakah yang melatari angka 7 di sudut kiri atas (baris 1, kolom 1)?', false,
  false, NULL, NULL, NULL,
  'Merah', 'Biru', 'Hijau', 'Oranye',
  0, 4, 1,
  true, 7, 'Angka 7 di baris 1 kolom 1 melatarbelakangkan warna Merah.'
),
(
  'memory', 'matriks-3x3-warna-v2', 'multiple-choice',
  '[Memory #8 — Group matriks-3x3-warna-v2] Berapakah hasil penjumlahan angka berlatar warna Merah pada baris ke-1 dan baris ke-2?', false,
  false, NULL, NULL, NULL,
  '12 Poin (7 + 5)', '10 Poin', '15 Poin', '14 Poin',
  0, 4, 1,
  true, 8, 'Angka Merah di baris 1 adalah 7 dan di baris 2 adalah 5. Maka 7 + 5 = 12.'
),
(
  'memory', 'matriks-3x3-warna-v2', 'multiple-choice',
  '[Memory #9 — Group matriks-3x3-warna-v2] Berapakah jumlah total angka berlatar warna Hijau pada seluruh matriks?', false,
  false, NULL, NULL, NULL,
  '15 Poin (9 + 6)', '12 Poin', '18 Poin', '10 Poin',
  0, 4, 1,
  true, 9, 'Angka Hijau adalah 9 (baris 1) dan 6 (baris 3). Total = 9 + 6 = 15.'
),
(
  'memory', 'matriks-3x3-warna-v2', 'multiple-choice',
  '[Memory #10 — Group matriks-3x3-warna-v2] Warna apakah yang melatari angka 1 pada sudut kanan bawah (baris 3, kolom 3)?', false,
  false, NULL, NULL, NULL,
  'Oranye', 'Merah', 'Ungu', 'Biru',
  0, 4, 1,
  true, 10, 'Angka 1 di sudut kanan bawah melatarbelakangkan warna Oranye.'
),
(
  'memory', 'kode-seri-12digit-v3', 'multiple-choice',
  '[Memory #11 — Group kode-seri-12digit-v3] Berdasarkan kode seri 12 digit yang telah dihafalkan, apakah karakter ke-5, ke-8, dan ke-11?', false,
  true, 'text', 10, '<div style=''font-size:24px; font-family:monospace; color:#FFC837; text-align:center; padding:15px; background:#000; border-radius:8px; border:1px solid #E50914;''>COD3-98X7-M2P9</div>',
  '9, 7, P', '3, X, 2', '-, 7, P', '9, X, 9',
  0, 4, 1,
  true, 11, 'Karakter ke-5 adalah ''9'', ke-8 adalah ''7'', dan ke-11 adalah ''P''.'
),
(
  'memory', 'kode-seri-12digit-v3', 'multiple-choice',
  '[Memory #12 — Group kode-seri-12digit-v3] Berapakah jumlah digit angka (numerik) yang terdapat dalam kode seri COD3-98X7-M2P9?', false,
  false, NULL, NULL, NULL,
  '6 Digit Angka', '4 Digit Angka', '5 Digit Angka', '7 Digit Angka',
  0, 4, 1,
  true, 12, 'Digit angka adalah 3, 9, 8, 7, 2, 9 (total 6 digit angka).'
),
(
  'memory', 'kode-seri-12digit-v3', 'multiple-choice',
  '[Memory #13 — Group kode-seri-12digit-v3] Karakter huruf apakah yang berada tepat setelah tanda hubung (-) kedua?', false,
  false, NULL, NULL, NULL,
  'M', 'X', 'P', 'C',
  0, 4, 1,
  true, 13, 'Setelah tanda hubung kedua (-) adalah huruf ''M''.'
),
(
  'memory', 'kode-seri-12digit-v3', 'multiple-choice',
  '[Memory #14 — Group kode-seri-12digit-v3] Berapakah hasil penjumlahan dari digit angka pertama (ke-4) dan digit angka terakhir (ke-12)?', false,
  false, NULL, NULL, NULL,
  '12 (3 + 9)', '10', '15', '11',
  0, 4, 1,
  true, 14, 'Digit angka pertama adalah 3 dan terakhir adalah 9. Maka 3 + 9 = 12.'
),
(
  'memory', 'kode-seri-12digit-v3', 'multiple-choice',
  '[Memory #15 — Group kode-seri-12digit-v3] Berapa jumlah total tanda hubung (-) yang ada pada kode seri tersebut?', false,
  false, NULL, NULL, NULL,
  '2 Tanda Hubung', '3 Tanda Hubung', '1 Tanda Hubung', '4 Tanda Hubung',
  0, 4, 1,
  true, 15, 'Terdapat 2 tanda hubung (-).'
),
(
  'memory', 'pasal-aturan-denda-v4', 'multiple-choice',
  '[Memory #16 — Group pasal-aturan-denda-v4] Berdasarkan teks aturan pasal 4 ayat 2, jika peserta dari Gedung 3 melanggar pada hari Selasa, berapa denda bersih yang dikenakan?', false,
  true, 'text', 10, '<div style=''padding:15px; background:rgba(229,9,20,0.1); border:1px solid #FFC837; border-radius:8px; color:#E2E8F0; line-height:1.6;''>PASAL 4 AYAT 2: Pelanggaran kategori B di Gedung 1 berakibat denda 20 poin. Namun jika terjadi di Gedung 3 pada hari Selasa, denda mendapat diskon 25%. Batas maksimal akumulasi denda adalah 50 poin per semester.</div>',
  '15 Poin', '20 Poin', '10 Poin', '5 Poin',
  0, 4, 1,
  true, 16, 'Denda awal 20 poin dikurangi diskon 25% (5 poin) = 15 poin denda bersih.'
),
(
  'memory', 'pasal-aturan-denda-v4', 'multiple-choice',
  '[Memory #17 — Group pasal-aturan-denda-v4] Berapa persen diskon denda yang diberikan untuk pelanggaran di Gedung 3 pada hari Selasa?', false,
  false, NULL, NULL, NULL,
  '25%', '20%', '30%', '50%',
  0, 4, 1,
  true, 17, 'Diskon denda yang tercantum adalah 25%.'
),
(
  'memory', 'pasal-aturan-denda-v4', 'multiple-choice',
  '[Memory #18 — Group pasal-aturan-denda-v4] Berapakah denda standar awal untuk pelanggaran kategori B di Gedung 1?', false,
  false, NULL, NULL, NULL,
  '20 Poin', '25 Poin', '15 Poin', '30 Poin',
  0, 4, 1,
  true, 18, 'Denda standar awal di Gedung 1 adalah 20 poin.'
),
(
  'memory', 'pasal-aturan-denda-v4', 'multiple-choice',
  '[Memory #19 — Group pasal-aturan-denda-v4] Berapakah batas maksimal akumulasi denda per semester yang tercantum pada teks aturan?', false,
  false, NULL, NULL, NULL,
  '50 Poin', '100 Poin', '40 Poin', '75 Poin',
  0, 4, 1,
  true, 19, 'Batas maksimal akumulasi denda per semester adalah 50 poin.'
),
(
  'memory', 'pasal-aturan-denda-v4', 'multiple-choice',
  '[Memory #20 — Group pasal-aturan-denda-v4] Hari apakah yang disebutkan khusus pada syarat diskon denda di Gedung 3?', false,
  false, NULL, NULL, NULL,
  'Hari Selasa', 'Hari Senin', 'Hari Rabu', 'Hari Jumat',
  0, 4, 1,
  true, 20, 'Hari yang disebutkan pada syarat diskon adalah Hari Selasa.'
),
(
  'memory', 'denah-4x4-gedung3-v5', 'multiple-choice',
  '[Memory #21 — Group denah-4x4-gedung3-v5] Berdasarkan denah 4x4 yang telah dihafalkan, di koordinat manakah posisi Ruang Server berada?', false,
  true, 'text', 10, '<div class=''memory-svg-wrapper'' style=''text-align:center; margin: 15px auto;''><svg width=''320'' height=''320'' viewBox=''0 0 320 320'' style=''background:#0F141F; border:2px solid #FFC837; border-radius:12px;''><g stroke=''rgba(255,255,255,0.15)'' stroke-width=''2''><line x1=''80'' y1=''0'' x2=''80'' y2=''320''/><line x1=''160'' y1=''0'' x2=''160'' y2=''320''/><line x1=''240'' y1=''0'' x2=''240'' y2=''320''/><line x1=''0'' y1=''80'' x2=''320'' y2=''80''/><line x1=''0'' y1=''160'' x2=''320'' y2=''160''/><line x1=''0'' y1=''240'' x2=''320'' y2=''240''/></g><rect x=''85'' y=''85'' width=''70'' height=''70'' fill=''#E50914'' rx=''8''/><text x=''120'' y=''128'' fill=''#FFF'' font-family=''sans-serif'' font-size=''12'' font-weight=''bold'' text-anchor=''middle''>Server (B2)</text><rect x=''165'' y=''245'' width=''70'' height=''70'' fill=''#38BDF8'' rx=''8''/><text x=''200'' y=''288'' fill=''#FFF'' font-family=''sans-serif'' font-size=''11'' font-weight=''bold'' text-anchor=''middle''>Komputer (C4)</text><path d=''M 290 30 L 300 50 L 290 45 L 280 50 Z'' fill=''#FFC837''/><text x=''290'' y=''25'' fill=''#FFC837'' font-size=''12'' text-anchor=''middle'' font-weight=''bold''>U</text></svg></div>',
  'B2', 'C4', 'A1', 'D3',
  0, 4, 1,
  true, 21, 'Ruang Server berada di koordinat B2.'
),
(
  'memory', 'denah-4x4-gedung3-v5', 'multiple-choice',
  '[Memory #22 — Group denah-4x4-gedung3-v5] Ruangan apakah yang terletak di koordinat C4 pada denah?', false,
  false, NULL, NULL, NULL,
  'Ruang Komputer', 'Ruang Server', 'Ruang Pengawas', 'Gudang Utama',
  0, 4, 1,
  true, 22, 'Ruang Komputer terletak di koordinat C4.'
),
(
  'memory', 'denah-4x4-gedung3-v5', 'multiple-choice',
  '[Memory #23 — Group denah-4x4-gedung3-v5] Jika denah diputar 90° searah jarum jam, manakah posisi relatif Ruang Server terhadap Ruang Komputer?', false,
  false, NULL, NULL, NULL,
  '2 Langkah Barat, 2 Langkah Selatan', '2 Langkah Utara, 2 Langkah Timur', '1 Langkah Selatan, 2 Langkah Timur', '2 Langkah Timur, 1 Langkah Utara',
  0, 4, 1,
  true, 23, 'Rotasi 90° searah jarum jam mengubah koordinat relatif dari Timur-Utara menjadi Barat-Selatan.'
),
(
  'memory', 'denah-4x4-gedung3-v5', 'multiple-choice',
  '[Memory #24 — Group denah-4x4-gedung3-v5] Warna apakah yang digunakan untuk menandai blok Ruang Komputer pada denah?', false,
  false, NULL, NULL, NULL,
  'Biru Muda (#38BDF8)', 'Merah (#E50914)', 'Emas (#FFC837)', 'Hijau (#34D399)',
  0, 4, 1,
  true, 24, 'Ruang Komputer diwarnai Biru Muda (#38BDF8).'
),
(
  'memory', 'denah-4x4-gedung3-v5', 'multiple-choice',
  '[Memory #25 — Group denah-4x4-gedung3-v5] Di sudut manakah penunjuk Arah Mata Angin Utama (U) berada pada gambar denah?', false,
  false, NULL, NULL, NULL,
  'Sudut Kanan Atas', 'Sudut Kiri Atas', 'Sudut Kanan Bawah', 'Sudut Kiri Bawah',
  0, 4, 1,
  true, 25, 'Penunjuk Mata Angin U terletak di sudut kanan atas denah.'
),
(
  'memory', 'matriks-3x3-warna-v6', 'multiple-choice',
  '[Memory #26 — Group matriks-3x3-warna-v6] Berdasarkan matriks 3x3 yang telah dihafalkan, berapakah angka yang berada di pusat tengah matriks (baris 2, kolom 2)?', false,
  true, 'text', 10, '<div class=''memory-svg-wrapper'' style=''text-align:center; margin: 15px auto;''><svg width=''280'' height=''280'' viewBox=''0 0 300 300'' style=''background:#07090E; border:2px solid #E50914; border-radius:12px;''><rect x=''10'' y=''10'' width=''80'' height=''80'' fill=''#E50914'' rx=''8''/><text x=''50'' y=''58'' fill=''#FFF'' font-size=''22'' font-weight=''bold'' text-anchor=''middle''>7</text><rect x=''110'' y=''10'' width=''80'' height=''80'' fill=''#38BDF8'' rx=''8''/><text x=''150'' y=''58'' fill=''#FFF'' font-size=''22'' font-weight=''bold'' text-anchor=''middle''>4</text><rect x=''210'' y=''10'' width=''80'' height=''80'' fill=''#34D399'' rx=''8''/><text x=''250'' y=''58'' fill=''#FFF'' font-size=''22'' font-weight=''bold'' text-anchor=''middle''>9</text><rect x=''10'' y=''110'' width=''80'' height=''80'' fill=''#A78BFA'' rx=''8''/><text x=''50'' y=''158'' fill=''#FFF'' font-size=''22'' font-weight=''bold'' text-anchor=''middle''>2</text><rect x=''110'' y=''110'' width=''80'' height=''80'' fill=''#FB923C'' rx=''8''/><text x=''150'' y=''158'' fill=''#FFF'' font-size=''22'' font-weight=''bold'' text-anchor=''middle''>8</text><rect x=''210'' y=''110'' width=''80'' height=''80'' fill=''#E50914'' rx=''8''/><text x=''250'' y=''158'' fill=''#FFF'' font-size=''22'' font-weight=''bold'' text-anchor=''middle''>5</text><rect x=''10'' y=''210'' width=''80'' height=''80'' fill=''#38BDF8'' rx=''8''/><text x=''50'' y=''258'' fill=''#FFF'' font-size=''22'' font-weight=''bold'' text-anchor=''middle''>3</text><rect x=''110'' y=''210'' width=''80'' height=''80'' fill=''#34D399'' rx=''8''/><text x=''150'' y=''258'' fill=''#FFF'' font-size=''22'' font-weight=''bold'' text-anchor=''middle''>6</text><rect x=''210'' y=''210'' width=''80'' height=''80'' fill=''#FB923C'' rx=''8''/><text x=''250'' y=''258'' fill=''#FFF'' font-size=''22'' font-weight=''bold'' text-anchor=''middle''>1</text></svg></div>',
  '8', '7', '5', '6',
  0, 4, 1,
  true, 26, 'Angka di pusat tengah (baris 2, kolom 2) adalah 8.'
),
(
  'memory', 'matriks-3x3-warna-v6', 'multiple-choice',
  '[Memory #27 — Group matriks-3x3-warna-v6] Warna apakah yang melatari angka 7 di sudut kiri atas (baris 1, kolom 1)?', false,
  false, NULL, NULL, NULL,
  'Merah', 'Biru', 'Hijau', 'Oranye',
  0, 4, 1,
  true, 27, 'Angka 7 di baris 1 kolom 1 melatarbelakangkan warna Merah.'
),
(
  'memory', 'matriks-3x3-warna-v6', 'multiple-choice',
  '[Memory #28 — Group matriks-3x3-warna-v6] Berapakah hasil penjumlahan angka berlatar warna Merah pada baris ke-1 dan baris ke-2?', false,
  false, NULL, NULL, NULL,
  '12 Poin (7 + 5)', '10 Poin', '15 Poin', '14 Poin',
  0, 4, 1,
  true, 28, 'Angka Merah di baris 1 adalah 7 dan di baris 2 adalah 5. Maka 7 + 5 = 12.'
),
(
  'memory', 'matriks-3x3-warna-v6', 'multiple-choice',
  '[Memory #29 — Group matriks-3x3-warna-v6] Berapakah jumlah total angka berlatar warna Hijau pada seluruh matriks?', false,
  false, NULL, NULL, NULL,
  '15 Poin (9 + 6)', '12 Poin', '18 Poin', '10 Poin',
  0, 4, 1,
  true, 29, 'Angka Hijau adalah 9 (baris 1) dan 6 (baris 3). Total = 9 + 6 = 15.'
),
(
  'memory', 'matriks-3x3-warna-v6', 'multiple-choice',
  '[Memory #30 — Group matriks-3x3-warna-v6] Warna apakah yang melatari angka 1 pada sudut kanan bawah (baris 3, kolom 3)?', false,
  false, NULL, NULL, NULL,
  'Oranye', 'Merah', 'Ungu', 'Biru',
  0, 4, 1,
  true, 30, 'Angka 1 di sudut kanan bawah melatarbelakangkan warna Oranye.'
),
(
  'memory', 'kode-seri-12digit-v7', 'multiple-choice',
  '[Memory #31 — Group kode-seri-12digit-v7] Berdasarkan kode seri 12 digit yang telah dihafalkan, apakah karakter ke-5, ke-8, dan ke-11?', false,
  true, 'text', 10, '<div style=''font-size:24px; font-family:monospace; color:#FFC837; text-align:center; padding:15px; background:#000; border-radius:8px; border:1px solid #E50914;''>COD3-98X7-M2P9</div>',
  '9, 7, P', '3, X, 2', '-, 7, P', '9, X, 9',
  0, 4, 1,
  true, 31, 'Karakter ke-5 adalah ''9'', ke-8 adalah ''7'', dan ke-11 adalah ''P''.'
),
(
  'memory', 'kode-seri-12digit-v7', 'multiple-choice',
  '[Memory #32 — Group kode-seri-12digit-v7] Berapakah jumlah digit angka (numerik) yang terdapat dalam kode seri COD3-98X7-M2P9?', false,
  false, NULL, NULL, NULL,
  '6 Digit Angka', '4 Digit Angka', '5 Digit Angka', '7 Digit Angka',
  0, 4, 1,
  true, 32, 'Digit angka adalah 3, 9, 8, 7, 2, 9 (total 6 digit angka).'
),
(
  'memory', 'kode-seri-12digit-v7', 'multiple-choice',
  '[Memory #33 — Group kode-seri-12digit-v7] Karakter huruf apakah yang berada tepat setelah tanda hubung (-) kedua?', false,
  false, NULL, NULL, NULL,
  'M', 'X', 'P', 'C',
  0, 4, 1,
  true, 33, 'Setelah tanda hubung kedua (-) adalah huruf ''M''.'
),
(
  'memory', 'kode-seri-12digit-v7', 'multiple-choice',
  '[Memory #34 — Group kode-seri-12digit-v7] Berapakah hasil penjumlahan dari digit angka pertama (ke-4) dan digit angka terakhir (ke-12)?', false,
  false, NULL, NULL, NULL,
  '12 (3 + 9)', '10', '15', '11',
  0, 4, 1,
  true, 34, 'Digit angka pertama adalah 3 dan terakhir adalah 9. Maka 3 + 9 = 12.'
),
(
  'memory', 'kode-seri-12digit-v7', 'multiple-choice',
  '[Memory #35 — Group kode-seri-12digit-v7] Berapa jumlah total tanda hubung (-) yang ada pada kode seri tersebut?', false,
  false, NULL, NULL, NULL,
  '2 Tanda Hubung', '3 Tanda Hubung', '1 Tanda Hubung', '4 Tanda Hubung',
  0, 4, 1,
  true, 35, 'Terdapat 2 tanda hubung (-).'
),
(
  'memory', 'pasal-aturan-denda-v8', 'multiple-choice',
  '[Memory #36 — Group pasal-aturan-denda-v8] Berdasarkan teks aturan pasal 4 ayat 2, jika peserta dari Gedung 3 melanggar pada hari Selasa, berapa denda bersih yang dikenakan?', false,
  true, 'text', 10, '<div style=''padding:15px; background:rgba(229,9,20,0.1); border:1px solid #FFC837; border-radius:8px; color:#E2E8F0; line-height:1.6;''>PASAL 4 AYAT 2: Pelanggaran kategori B di Gedung 1 berakibat denda 20 poin. Namun jika terjadi di Gedung 3 pada hari Selasa, denda mendapat diskon 25%. Batas maksimal akumulasi denda adalah 50 poin per semester.</div>',
  '15 Poin', '20 Poin', '10 Poin', '5 Poin',
  0, 4, 1,
  true, 36, 'Denda awal 20 poin dikurangi diskon 25% (5 poin) = 15 poin denda bersih.'
),
(
  'memory', 'pasal-aturan-denda-v8', 'multiple-choice',
  '[Memory #37 — Group pasal-aturan-denda-v8] Berapa persen diskon denda yang diberikan untuk pelanggaran di Gedung 3 pada hari Selasa?', false,
  false, NULL, NULL, NULL,
  '25%', '20%', '30%', '50%',
  0, 4, 1,
  true, 37, 'Diskon denda yang tercantum adalah 25%.'
),
(
  'memory', 'pasal-aturan-denda-v8', 'multiple-choice',
  '[Memory #38 — Group pasal-aturan-denda-v8] Berapakah denda standar awal untuk pelanggaran kategori B di Gedung 1?', false,
  false, NULL, NULL, NULL,
  '20 Poin', '25 Poin', '15 Poin', '30 Poin',
  0, 4, 1,
  true, 38, 'Denda standar awal di Gedung 1 adalah 20 poin.'
),
(
  'memory', 'pasal-aturan-denda-v8', 'multiple-choice',
  '[Memory #39 — Group pasal-aturan-denda-v8] Berapakah batas maksimal akumulasi denda per semester yang tercantum pada teks aturan?', false,
  false, NULL, NULL, NULL,
  '50 Poin', '100 Poin', '40 Poin', '75 Poin',
  0, 4, 1,
  true, 39, 'Batas maksimal akumulasi denda per semester adalah 50 poin.'
),
(
  'memory', 'pasal-aturan-denda-v8', 'multiple-choice',
  '[Memory #40 — Group pasal-aturan-denda-v8] Hari apakah yang disebutkan khusus pada syarat diskon denda di Gedung 3?', false,
  false, NULL, NULL, NULL,
  'Hari Selasa', 'Hari Senin', 'Hari Rabu', 'Hari Jumat',
  0, 4, 1,
  true, 40, 'Hari yang disebutkan pada syarat diskon adalah Hari Selasa.'
),
(
  'memory', 'denah-4x4-gedung3-v9', 'multiple-choice',
  '[Memory #41 — Group denah-4x4-gedung3-v9] Berdasarkan denah 4x4 yang telah dihafalkan, di koordinat manakah posisi Ruang Server berada?', false,
  true, 'text', 10, '<div class=''memory-svg-wrapper'' style=''text-align:center; margin: 15px auto;''><svg width=''320'' height=''320'' viewBox=''0 0 320 320'' style=''background:#0F141F; border:2px solid #FFC837; border-radius:12px;''><g stroke=''rgba(255,255,255,0.15)'' stroke-width=''2''><line x1=''80'' y1=''0'' x2=''80'' y2=''320''/><line x1=''160'' y1=''0'' x2=''160'' y2=''320''/><line x1=''240'' y1=''0'' x2=''240'' y2=''320''/><line x1=''0'' y1=''80'' x2=''320'' y2=''80''/><line x1=''0'' y1=''160'' x2=''320'' y2=''160''/><line x1=''0'' y1=''240'' x2=''320'' y2=''240''/></g><rect x=''85'' y=''85'' width=''70'' height=''70'' fill=''#E50914'' rx=''8''/><text x=''120'' y=''128'' fill=''#FFF'' font-family=''sans-serif'' font-size=''12'' font-weight=''bold'' text-anchor=''middle''>Server (B2)</text><rect x=''165'' y=''245'' width=''70'' height=''70'' fill=''#38BDF8'' rx=''8''/><text x=''200'' y=''288'' fill=''#FFF'' font-family=''sans-serif'' font-size=''11'' font-weight=''bold'' text-anchor=''middle''>Komputer (C4)</text><path d=''M 290 30 L 300 50 L 290 45 L 280 50 Z'' fill=''#FFC837''/><text x=''290'' y=''25'' fill=''#FFC837'' font-size=''12'' text-anchor=''middle'' font-weight=''bold''>U</text></svg></div>',
  'B2', 'C4', 'A1', 'D3',
  0, 4, 1,
  true, 41, 'Ruang Server berada di koordinat B2.'
),
(
  'memory', 'denah-4x4-gedung3-v9', 'multiple-choice',
  '[Memory #42 — Group denah-4x4-gedung3-v9] Ruangan apakah yang terletak di koordinat C4 pada denah?', false,
  false, NULL, NULL, NULL,
  'Ruang Komputer', 'Ruang Server', 'Ruang Pengawas', 'Gudang Utama',
  0, 4, 1,
  true, 42, 'Ruang Komputer terletak di koordinat C4.'
),
(
  'memory', 'denah-4x4-gedung3-v9', 'multiple-choice',
  '[Memory #43 — Group denah-4x4-gedung3-v9] Jika denah diputar 90° searah jarum jam, manakah posisi relatif Ruang Server terhadap Ruang Komputer?', false,
  false, NULL, NULL, NULL,
  '2 Langkah Barat, 2 Langkah Selatan', '2 Langkah Utara, 2 Langkah Timur', '1 Langkah Selatan, 2 Langkah Timur', '2 Langkah Timur, 1 Langkah Utara',
  0, 4, 1,
  true, 43, 'Rotasi 90° searah jarum jam mengubah koordinat relatif dari Timur-Utara menjadi Barat-Selatan.'
),
(
  'memory', 'denah-4x4-gedung3-v9', 'multiple-choice',
  '[Memory #44 — Group denah-4x4-gedung3-v9] Warna apakah yang digunakan untuk menandai blok Ruang Komputer pada denah?', false,
  false, NULL, NULL, NULL,
  'Biru Muda (#38BDF8)', 'Merah (#E50914)', 'Emas (#FFC837)', 'Hijau (#34D399)',
  0, 4, 1,
  true, 44, 'Ruang Komputer diwarnai Biru Muda (#38BDF8).'
),
(
  'memory', 'denah-4x4-gedung3-v9', 'multiple-choice',
  '[Memory #45 — Group denah-4x4-gedung3-v9] Di sudut manakah penunjuk Arah Mata Angin Utama (U) berada pada gambar denah?', false,
  false, NULL, NULL, NULL,
  'Sudut Kanan Atas', 'Sudut Kiri Atas', 'Sudut Kanan Bawah', 'Sudut Kiri Bawah',
  0, 4, 1,
  true, 45, 'Penunjuk Mata Angin U terletak di sudut kanan atas denah.'
),
(
  'memory', 'matriks-3x3-warna-v10', 'multiple-choice',
  '[Memory #46 — Group matriks-3x3-warna-v10] Berdasarkan matriks 3x3 yang telah dihafalkan, berapakah angka yang berada di pusat tengah matriks (baris 2, kolom 2)?', false,
  true, 'text', 10, '<div class=''memory-svg-wrapper'' style=''text-align:center; margin: 15px auto;''><svg width=''280'' height=''280'' viewBox=''0 0 300 300'' style=''background:#07090E; border:2px solid #E50914; border-radius:12px;''><rect x=''10'' y=''10'' width=''80'' height=''80'' fill=''#E50914'' rx=''8''/><text x=''50'' y=''58'' fill=''#FFF'' font-size=''22'' font-weight=''bold'' text-anchor=''middle''>7</text><rect x=''110'' y=''10'' width=''80'' height=''80'' fill=''#38BDF8'' rx=''8''/><text x=''150'' y=''58'' fill=''#FFF'' font-size=''22'' font-weight=''bold'' text-anchor=''middle''>4</text><rect x=''210'' y=''10'' width=''80'' height=''80'' fill=''#34D399'' rx=''8''/><text x=''250'' y=''58'' fill=''#FFF'' font-size=''22'' font-weight=''bold'' text-anchor=''middle''>9</text><rect x=''10'' y=''110'' width=''80'' height=''80'' fill=''#A78BFA'' rx=''8''/><text x=''50'' y=''158'' fill=''#FFF'' font-size=''22'' font-weight=''bold'' text-anchor=''middle''>2</text><rect x=''110'' y=''110'' width=''80'' height=''80'' fill=''#FB923C'' rx=''8''/><text x=''150'' y=''158'' fill=''#FFF'' font-size=''22'' font-weight=''bold'' text-anchor=''middle''>8</text><rect x=''210'' y=''110'' width=''80'' height=''80'' fill=''#E50914'' rx=''8''/><text x=''250'' y=''158'' fill=''#FFF'' font-size=''22'' font-weight=''bold'' text-anchor=''middle''>5</text><rect x=''10'' y=''210'' width=''80'' height=''80'' fill=''#38BDF8'' rx=''8''/><text x=''50'' y=''258'' fill=''#FFF'' font-size=''22'' font-weight=''bold'' text-anchor=''middle''>3</text><rect x=''110'' y=''210'' width=''80'' height=''80'' fill=''#34D399'' rx=''8''/><text x=''150'' y=''258'' fill=''#FFF'' font-size=''22'' font-weight=''bold'' text-anchor=''middle''>6</text><rect x=''210'' y=''210'' width=''80'' height=''80'' fill=''#FB923C'' rx=''8''/><text x=''250'' y=''258'' fill=''#FFF'' font-size=''22'' font-weight=''bold'' text-anchor=''middle''>1</text></svg></div>',
  '8', '7', '5', '6',
  0, 4, 1,
  true, 46, 'Angka di pusat tengah (baris 2, kolom 2) adalah 8.'
),
(
  'memory', 'matriks-3x3-warna-v10', 'multiple-choice',
  '[Memory #47 — Group matriks-3x3-warna-v10] Warna apakah yang melatari angka 7 di sudut kiri atas (baris 1, kolom 1)?', false,
  false, NULL, NULL, NULL,
  'Merah', 'Biru', 'Hijau', 'Oranye',
  0, 4, 1,
  true, 47, 'Angka 7 di baris 1 kolom 1 melatarbelakangkan warna Merah.'
),
(
  'memory', 'matriks-3x3-warna-v10', 'multiple-choice',
  '[Memory #48 — Group matriks-3x3-warna-v10] Berapakah hasil penjumlahan angka berlatar warna Merah pada baris ke-1 dan baris ke-2?', false,
  false, NULL, NULL, NULL,
  '12 Poin (7 + 5)', '10 Poin', '15 Poin', '14 Poin',
  0, 4, 1,
  true, 48, 'Angka Merah di baris 1 adalah 7 dan di baris 2 adalah 5. Maka 7 + 5 = 12.'
),
(
  'memory', 'matriks-3x3-warna-v10', 'multiple-choice',
  '[Memory #49 — Group matriks-3x3-warna-v10] Berapakah jumlah total angka berlatar warna Hijau pada seluruh matriks?', false,
  false, NULL, NULL, NULL,
  '15 Poin (9 + 6)', '12 Poin', '18 Poin', '10 Poin',
  0, 4, 1,
  true, 49, 'Angka Hijau adalah 9 (baris 1) dan 6 (baris 3). Total = 9 + 6 = 15.'
),
(
  'memory', 'matriks-3x3-warna-v10', 'multiple-choice',
  '[Memory #50 — Group matriks-3x3-warna-v10] Warna apakah yang melatari angka 1 pada sudut kanan bawah (baris 3, kolom 3)?', false,
  false, NULL, NULL, NULL,
  'Oranye', 'Merah', 'Ungu', 'Biru',
  0, 4, 1,
  true, 50, 'Angka 1 di sudut kanan bawah melatarbelakangkan warna Oranye.'
),
(
  'spatial', 'rotation', 'multiple-choice',
  '[Spatial #1 — Elite] Sebuah polihedron 3D bersudut asimetris dirotasi 90° pada sumbu X searah jarum jam, lalu dirotasi 180° pada sumbu Y. Manakah orientasi proyeksi tampak depan yang dihasilkan?', false,
  false, NULL, NULL, NULL,
  'Wajah A menghadap depan, Wajah B menghadap atas', 'Wajah B menghadap depan, Wajah C menghadap bawah', 'Wajah C menghadap depan, Wajah A menghadap kanan', 'Wajah A menghadap belakang, Wajah B menghadap kiri',
  2, 4, 1,
  true, 51, 'Rotasi X 90° memindahkan wajah atas ke depan. Rotasi Y 180° membalik tampak depan ke belakang dan kiri ke kanan.'
),
(
  'spatial', 'folding', 'multiple-choice',
  '[Spatial #2 — Elite] Diberikan jaring-jaring kubus dengan simbol Panah (↑), Bintang (★), Lingkaran (◯), Silang (✕), Segitiga (▲), dan Persegi (■). Jika Panah (↑) berada di sisi atas dan Bintang (★) di sisi depan, simbol manakah yang berada di sisi bawah?', false,
  false, NULL, NULL, NULL,
  'Persegi (■)', 'Lingkaran (◯)', 'Silang (✕)', 'Segitiga (▲)',
  0, 4, 1,
  true, 52, 'Pada jaring-jaring lipatan baku, sisi yang berhadapan langsung dengan sisi atas (Panah) saat dilipat penuh adalah sisi Persegi (■).'
),
(
  'spatial', 'cross-section', 'multiple-choice',
  '[Spatial #3 — Elite] Jika sebuah limas segi empat beraturan dipotong miring 45° dari alasnya menembus dua rusuk tegak, bangun datar 2D apakah yang terbentuk pada irisan potong tersebut?', false,
  false, NULL, NULL, NULL,
  'Trapesium Sembarang', 'Segitiga Sama Kaki', 'Jajaran Genjang', 'Pentagon Tidak Beraturan',
  0, 4, 1,
  true, 53, 'Potongan miring menembus alas dan dua rusuk tegak yang tidak sejajar menghasilkan irisan bangun berbentuk Trapesium.'
),
(
  'spatial', 'overlay', 'multiple-choice',
  '[Spatial #4 — Elite] Kertas persegi dilipat 3 kali secara diagonal hingga membentuk segitiga kecil, lalu digunting membentuk segitiga di sudut siku-siku. Ketika kertas dibuka penuh, berapa jumlah lubang berbentuk belah ketupat yang terbentuk?', false,
  false, NULL, NULL, NULL,
  '4 Belah Ketupat', '2 Belah Ketupat', '8 Belah Ketupat', '6 Belah Ketupat',
  0, 4, 1,
  true, 54, 'Tiga kali lipatan simetris menciptakan 4 bidang cermin. Guntingan pada sudut siku-siku saat dibuka menghasilkan 4 lubang belah ketupat utuh di tengah.'
),
(
  'spatial', 'rotation', 'multiple-choice',
  '[Spatial #5 — Elite] Sebuah polihedron 3D bersudut asimetris dirotasi 90° pada sumbu X searah jarum jam, lalu dirotasi 180° pada sumbu Y. Manakah orientasi proyeksi tampak depan yang dihasilkan?', false,
  false, NULL, NULL, NULL,
  'Wajah A menghadap depan, Wajah B menghadap atas', 'Wajah B menghadap depan, Wajah C menghadap bawah', 'Wajah C menghadap depan, Wajah A menghadap kanan', 'Wajah A menghadap belakang, Wajah B menghadap kiri',
  2, 4, 1,
  true, 55, 'Rotasi X 90° memindahkan wajah atas ke depan. Rotasi Y 180° membalik tampak depan ke belakang dan kiri ke kanan.'
),
(
  'spatial', 'folding', 'multiple-choice',
  '[Spatial #6 — Elite] Diberikan jaring-jaring kubus dengan simbol Panah (↑), Bintang (★), Lingkaran (◯), Silang (✕), Segitiga (▲), dan Persegi (■). Jika Panah (↑) berada di sisi atas dan Bintang (★) di sisi depan, simbol manakah yang berada di sisi bawah?', false,
  false, NULL, NULL, NULL,
  'Persegi (■)', 'Lingkaran (◯)', 'Silang (✕)', 'Segitiga (▲)',
  0, 4, 1,
  true, 56, 'Pada jaring-jaring lipatan baku, sisi yang berhadapan langsung dengan sisi atas (Panah) saat dilipat penuh adalah sisi Persegi (■).'
),
(
  'spatial', 'cross-section', 'multiple-choice',
  '[Spatial #7 — Elite] Jika sebuah limas segi empat beraturan dipotong miring 45° dari alasnya menembus dua rusuk tegak, bangun datar 2D apakah yang terbentuk pada irisan potong tersebut?', false,
  false, NULL, NULL, NULL,
  'Trapesium Sembarang', 'Segitiga Sama Kaki', 'Jajaran Genjang', 'Pentagon Tidak Beraturan',
  0, 4, 1,
  true, 57, 'Potongan miring menembus alas dan dua rusuk tegak yang tidak sejajar menghasilkan irisan bangun berbentuk Trapesium.'
),
(
  'spatial', 'overlay', 'multiple-choice',
  '[Spatial #8 — Elite] Kertas persegi dilipat 3 kali secara diagonal hingga membentuk segitiga kecil, lalu digunting membentuk segitiga di sudut siku-siku. Ketika kertas dibuka penuh, berapa jumlah lubang berbentuk belah ketupat yang terbentuk?', false,
  false, NULL, NULL, NULL,
  '4 Belah Ketupat', '2 Belah Ketupat', '8 Belah Ketupat', '6 Belah Ketupat',
  0, 4, 1,
  true, 58, 'Tiga kali lipatan simetris menciptakan 4 bidang cermin. Guntingan pada sudut siku-siku saat dibuka menghasilkan 4 lubang belah ketupat utuh di tengah.'
),
(
  'spatial', 'rotation', 'multiple-choice',
  '[Spatial #9 — Elite] Sebuah polihedron 3D bersudut asimetris dirotasi 90° pada sumbu X searah jarum jam, lalu dirotasi 180° pada sumbu Y. Manakah orientasi proyeksi tampak depan yang dihasilkan?', false,
  false, NULL, NULL, NULL,
  'Wajah A menghadap depan, Wajah B menghadap atas', 'Wajah B menghadap depan, Wajah C menghadap bawah', 'Wajah C menghadap depan, Wajah A menghadap kanan', 'Wajah A menghadap belakang, Wajah B menghadap kiri',
  2, 4, 1,
  true, 59, 'Rotasi X 90° memindahkan wajah atas ke depan. Rotasi Y 180° membalik tampak depan ke belakang dan kiri ke kanan.'
),
(
  'spatial', 'folding', 'multiple-choice',
  '[Spatial #10 — Elite] Diberikan jaring-jaring kubus dengan simbol Panah (↑), Bintang (★), Lingkaran (◯), Silang (✕), Segitiga (▲), dan Persegi (■). Jika Panah (↑) berada di sisi atas dan Bintang (★) di sisi depan, simbol manakah yang berada di sisi bawah?', false,
  false, NULL, NULL, NULL,
  'Persegi (■)', 'Lingkaran (◯)', 'Silang (✕)', 'Segitiga (▲)',
  0, 4, 1,
  true, 60, 'Pada jaring-jaring lipatan baku, sisi yang berhadapan langsung dengan sisi atas (Panah) saat dilipat penuh adalah sisi Persegi (■).'
),
(
  'spatial', 'cross-section', 'multiple-choice',
  '[Spatial #11 — Elite] Jika sebuah limas segi empat beraturan dipotong miring 45° dari alasnya menembus dua rusuk tegak, bangun datar 2D apakah yang terbentuk pada irisan potong tersebut?', false,
  false, NULL, NULL, NULL,
  'Trapesium Sembarang', 'Segitiga Sama Kaki', 'Jajaran Genjang', 'Pentagon Tidak Beraturan',
  0, 4, 1,
  true, 61, 'Potongan miring menembus alas dan dua rusuk tegak yang tidak sejajar menghasilkan irisan bangun berbentuk Trapesium.'
),
(
  'spatial', 'overlay', 'multiple-choice',
  '[Spatial #12 — Elite] Kertas persegi dilipat 3 kali secara diagonal hingga membentuk segitiga kecil, lalu digunting membentuk segitiga di sudut siku-siku. Ketika kertas dibuka penuh, berapa jumlah lubang berbentuk belah ketupat yang terbentuk?', false,
  false, NULL, NULL, NULL,
  '4 Belah Ketupat', '2 Belah Ketupat', '8 Belah Ketupat', '6 Belah Ketupat',
  0, 4, 1,
  true, 62, 'Tiga kali lipatan simetris menciptakan 4 bidang cermin. Guntingan pada sudut siku-siku saat dibuka menghasilkan 4 lubang belah ketupat utuh di tengah.'
),
(
  'spatial', 'rotation', 'multiple-choice',
  '[Spatial #13 — Elite] Sebuah polihedron 3D bersudut asimetris dirotasi 90° pada sumbu X searah jarum jam, lalu dirotasi 180° pada sumbu Y. Manakah orientasi proyeksi tampak depan yang dihasilkan?', false,
  false, NULL, NULL, NULL,
  'Wajah A menghadap depan, Wajah B menghadap atas', 'Wajah B menghadap depan, Wajah C menghadap bawah', 'Wajah C menghadap depan, Wajah A menghadap kanan', 'Wajah A menghadap belakang, Wajah B menghadap kiri',
  2, 4, 1,
  true, 63, 'Rotasi X 90° memindahkan wajah atas ke depan. Rotasi Y 180° membalik tampak depan ke belakang dan kiri ke kanan.'
),
(
  'spatial', 'folding', 'multiple-choice',
  '[Spatial #14 — Elite] Diberikan jaring-jaring kubus dengan simbol Panah (↑), Bintang (★), Lingkaran (◯), Silang (✕), Segitiga (▲), dan Persegi (■). Jika Panah (↑) berada di sisi atas dan Bintang (★) di sisi depan, simbol manakah yang berada di sisi bawah?', false,
  false, NULL, NULL, NULL,
  'Persegi (■)', 'Lingkaran (◯)', 'Silang (✕)', 'Segitiga (▲)',
  0, 4, 1,
  true, 64, 'Pada jaring-jaring lipatan baku, sisi yang berhadapan langsung dengan sisi atas (Panah) saat dilipat penuh adalah sisi Persegi (■).'
),
(
  'spatial', 'cross-section', 'multiple-choice',
  '[Spatial #15 — Elite] Jika sebuah limas segi empat beraturan dipotong miring 45° dari alasnya menembus dua rusuk tegak, bangun datar 2D apakah yang terbentuk pada irisan potong tersebut?', false,
  false, NULL, NULL, NULL,
  'Trapesium Sembarang', 'Segitiga Sama Kaki', 'Jajaran Genjang', 'Pentagon Tidak Beraturan',
  0, 4, 1,
  true, 65, 'Potongan miring menembus alas dan dua rusuk tegak yang tidak sejajar menghasilkan irisan bangun berbentuk Trapesium.'
),
(
  'spatial', 'overlay', 'multiple-choice',
  '[Spatial #16 — Elite] Kertas persegi dilipat 3 kali secara diagonal hingga membentuk segitiga kecil, lalu digunting membentuk segitiga di sudut siku-siku. Ketika kertas dibuka penuh, berapa jumlah lubang berbentuk belah ketupat yang terbentuk?', false,
  false, NULL, NULL, NULL,
  '4 Belah Ketupat', '2 Belah Ketupat', '8 Belah Ketupat', '6 Belah Ketupat',
  0, 4, 1,
  true, 66, 'Tiga kali lipatan simetris menciptakan 4 bidang cermin. Guntingan pada sudut siku-siku saat dibuka menghasilkan 4 lubang belah ketupat utuh di tengah.'
),
(
  'spatial', 'rotation', 'multiple-choice',
  '[Spatial #17 — Elite] Sebuah polihedron 3D bersudut asimetris dirotasi 90° pada sumbu X searah jarum jam, lalu dirotasi 180° pada sumbu Y. Manakah orientasi proyeksi tampak depan yang dihasilkan?', false,
  false, NULL, NULL, NULL,
  'Wajah A menghadap depan, Wajah B menghadap atas', 'Wajah B menghadap depan, Wajah C menghadap bawah', 'Wajah C menghadap depan, Wajah A menghadap kanan', 'Wajah A menghadap belakang, Wajah B menghadap kiri',
  2, 4, 1,
  true, 67, 'Rotasi X 90° memindahkan wajah atas ke depan. Rotasi Y 180° membalik tampak depan ke belakang dan kiri ke kanan.'
),
(
  'spatial', 'folding', 'multiple-choice',
  '[Spatial #18 — Elite] Diberikan jaring-jaring kubus dengan simbol Panah (↑), Bintang (★), Lingkaran (◯), Silang (✕), Segitiga (▲), dan Persegi (■). Jika Panah (↑) berada di sisi atas dan Bintang (★) di sisi depan, simbol manakah yang berada di sisi bawah?', false,
  false, NULL, NULL, NULL,
  'Persegi (■)', 'Lingkaran (◯)', 'Silang (✕)', 'Segitiga (▲)',
  0, 4, 1,
  true, 68, 'Pada jaring-jaring lipatan baku, sisi yang berhadapan langsung dengan sisi atas (Panah) saat dilipat penuh adalah sisi Persegi (■).'
),
(
  'spatial', 'cross-section', 'multiple-choice',
  '[Spatial #19 — Elite] Jika sebuah limas segi empat beraturan dipotong miring 45° dari alasnya menembus dua rusuk tegak, bangun datar 2D apakah yang terbentuk pada irisan potong tersebut?', false,
  false, NULL, NULL, NULL,
  'Trapesium Sembarang', 'Segitiga Sama Kaki', 'Jajaran Genjang', 'Pentagon Tidak Beraturan',
  0, 4, 1,
  true, 69, 'Potongan miring menembus alas dan dua rusuk tegak yang tidak sejajar menghasilkan irisan bangun berbentuk Trapesium.'
),
(
  'spatial', 'overlay', 'multiple-choice',
  '[Spatial #20 — Elite] Kertas persegi dilipat 3 kali secara diagonal hingga membentuk segitiga kecil, lalu digunting membentuk segitiga di sudut siku-siku. Ketika kertas dibuka penuh, berapa jumlah lubang berbentuk belah ketupat yang terbentuk?', false,
  false, NULL, NULL, NULL,
  '4 Belah Ketupat', '2 Belah Ketupat', '8 Belah Ketupat', '6 Belah Ketupat',
  0, 4, 1,
  true, 70, 'Tiga kali lipatan simetris menciptakan 4 bidang cermin. Guntingan pada sudut siku-siku saat dibuka menghasilkan 4 lubang belah ketupat utuh di tengah.'
),
(
  'spatial', 'rotation', 'multiple-choice',
  '[Spatial #21 — Elite] Sebuah polihedron 3D bersudut asimetris dirotasi 90° pada sumbu X searah jarum jam, lalu dirotasi 180° pada sumbu Y. Manakah orientasi proyeksi tampak depan yang dihasilkan?', false,
  false, NULL, NULL, NULL,
  'Wajah A menghadap depan, Wajah B menghadap atas', 'Wajah B menghadap depan, Wajah C menghadap bawah', 'Wajah C menghadap depan, Wajah A menghadap kanan', 'Wajah A menghadap belakang, Wajah B menghadap kiri',
  2, 4, 1,
  true, 71, 'Rotasi X 90° memindahkan wajah atas ke depan. Rotasi Y 180° membalik tampak depan ke belakang dan kiri ke kanan.'
),
(
  'spatial', 'folding', 'multiple-choice',
  '[Spatial #22 — Elite] Diberikan jaring-jaring kubus dengan simbol Panah (↑), Bintang (★), Lingkaran (◯), Silang (✕), Segitiga (▲), dan Persegi (■). Jika Panah (↑) berada di sisi atas dan Bintang (★) di sisi depan, simbol manakah yang berada di sisi bawah?', false,
  false, NULL, NULL, NULL,
  'Persegi (■)', 'Lingkaran (◯)', 'Silang (✕)', 'Segitiga (▲)',
  0, 4, 1,
  true, 72, 'Pada jaring-jaring lipatan baku, sisi yang berhadapan langsung dengan sisi atas (Panah) saat dilipat penuh adalah sisi Persegi (■).'
),
(
  'spatial', 'cross-section', 'multiple-choice',
  '[Spatial #23 — Elite] Jika sebuah limas segi empat beraturan dipotong miring 45° dari alasnya menembus dua rusuk tegak, bangun datar 2D apakah yang terbentuk pada irisan potong tersebut?', false,
  false, NULL, NULL, NULL,
  'Trapesium Sembarang', 'Segitiga Sama Kaki', 'Jajaran Genjang', 'Pentagon Tidak Beraturan',
  0, 4, 1,
  true, 73, 'Potongan miring menembus alas dan dua rusuk tegak yang tidak sejajar menghasilkan irisan bangun berbentuk Trapesium.'
),
(
  'spatial', 'overlay', 'multiple-choice',
  '[Spatial #24 — Elite] Kertas persegi dilipat 3 kali secara diagonal hingga membentuk segitiga kecil, lalu digunting membentuk segitiga di sudut siku-siku. Ketika kertas dibuka penuh, berapa jumlah lubang berbentuk belah ketupat yang terbentuk?', false,
  false, NULL, NULL, NULL,
  '4 Belah Ketupat', '2 Belah Ketupat', '8 Belah Ketupat', '6 Belah Ketupat',
  0, 4, 1,
  true, 74, 'Tiga kali lipatan simetris menciptakan 4 bidang cermin. Guntingan pada sudut siku-siku saat dibuka menghasilkan 4 lubang belah ketupat utuh di tengah.'
),
(
  'spatial', 'rotation', 'multiple-choice',
  '[Spatial #25 — Elite] Sebuah polihedron 3D bersudut asimetris dirotasi 90° pada sumbu X searah jarum jam, lalu dirotasi 180° pada sumbu Y. Manakah orientasi proyeksi tampak depan yang dihasilkan?', false,
  false, NULL, NULL, NULL,
  'Wajah A menghadap depan, Wajah B menghadap atas', 'Wajah B menghadap depan, Wajah C menghadap bawah', 'Wajah C menghadap depan, Wajah A menghadap kanan', 'Wajah A menghadap belakang, Wajah B menghadap kiri',
  2, 4, 1,
  true, 75, 'Rotasi X 90° memindahkan wajah atas ke depan. Rotasi Y 180° membalik tampak depan ke belakang dan kiri ke kanan.'
),
(
  'spatial', 'folding', 'multiple-choice',
  '[Spatial #26 — Elite] Diberikan jaring-jaring kubus dengan simbol Panah (↑), Bintang (★), Lingkaran (◯), Silang (✕), Segitiga (▲), dan Persegi (■). Jika Panah (↑) berada di sisi atas dan Bintang (★) di sisi depan, simbol manakah yang berada di sisi bawah?', false,
  false, NULL, NULL, NULL,
  'Persegi (■)', 'Lingkaran (◯)', 'Silang (✕)', 'Segitiga (▲)',
  0, 4, 1,
  true, 76, 'Pada jaring-jaring lipatan baku, sisi yang berhadapan langsung dengan sisi atas (Panah) saat dilipat penuh adalah sisi Persegi (■).'
),
(
  'spatial', 'cross-section', 'multiple-choice',
  '[Spatial #27 — Elite] Jika sebuah limas segi empat beraturan dipotong miring 45° dari alasnya menembus dua rusuk tegak, bangun datar 2D apakah yang terbentuk pada irisan potong tersebut?', false,
  false, NULL, NULL, NULL,
  'Trapesium Sembarang', 'Segitiga Sama Kaki', 'Jajaran Genjang', 'Pentagon Tidak Beraturan',
  0, 4, 1,
  true, 77, 'Potongan miring menembus alas dan dua rusuk tegak yang tidak sejajar menghasilkan irisan bangun berbentuk Trapesium.'
),
(
  'spatial', 'overlay', 'multiple-choice',
  '[Spatial #28 — Elite] Kertas persegi dilipat 3 kali secara diagonal hingga membentuk segitiga kecil, lalu digunting membentuk segitiga di sudut siku-siku. Ketika kertas dibuka penuh, berapa jumlah lubang berbentuk belah ketupat yang terbentuk?', false,
  false, NULL, NULL, NULL,
  '4 Belah Ketupat', '2 Belah Ketupat', '8 Belah Ketupat', '6 Belah Ketupat',
  0, 4, 1,
  true, 78, 'Tiga kali lipatan simetris menciptakan 4 bidang cermin. Guntingan pada sudut siku-siku saat dibuka menghasilkan 4 lubang belah ketupat utuh di tengah.'
),
(
  'spatial', 'rotation', 'multiple-choice',
  '[Spatial #29 — Elite] Sebuah polihedron 3D bersudut asimetris dirotasi 90° pada sumbu X searah jarum jam, lalu dirotasi 180° pada sumbu Y. Manakah orientasi proyeksi tampak depan yang dihasilkan?', false,
  false, NULL, NULL, NULL,
  'Wajah A menghadap depan, Wajah B menghadap atas', 'Wajah B menghadap depan, Wajah C menghadap bawah', 'Wajah C menghadap depan, Wajah A menghadap kanan', 'Wajah A menghadap belakang, Wajah B menghadap kiri',
  2, 4, 1,
  true, 79, 'Rotasi X 90° memindahkan wajah atas ke depan. Rotasi Y 180° membalik tampak depan ke belakang dan kiri ke kanan.'
),
(
  'spatial', 'folding', 'multiple-choice',
  '[Spatial #30 — Elite] Diberikan jaring-jaring kubus dengan simbol Panah (↑), Bintang (★), Lingkaran (◯), Silang (✕), Segitiga (▲), dan Persegi (■). Jika Panah (↑) berada di sisi atas dan Bintang (★) di sisi depan, simbol manakah yang berada di sisi bawah?', false,
  false, NULL, NULL, NULL,
  'Persegi (■)', 'Lingkaran (◯)', 'Silang (✕)', 'Segitiga (▲)',
  0, 4, 1,
  true, 80, 'Pada jaring-jaring lipatan baku, sisi yang berhadapan langsung dengan sisi atas (Panah) saat dilipat penuh adalah sisi Persegi (■).'
),
(
  'spatial', 'cross-section', 'multiple-choice',
  '[Spatial #31 — Elite] Jika sebuah limas segi empat beraturan dipotong miring 45° dari alasnya menembus dua rusuk tegak, bangun datar 2D apakah yang terbentuk pada irisan potong tersebut?', false,
  false, NULL, NULL, NULL,
  'Trapesium Sembarang', 'Segitiga Sama Kaki', 'Jajaran Genjang', 'Pentagon Tidak Beraturan',
  0, 4, 1,
  true, 81, 'Potongan miring menembus alas dan dua rusuk tegak yang tidak sejajar menghasilkan irisan bangun berbentuk Trapesium.'
),
(
  'spatial', 'overlay', 'multiple-choice',
  '[Spatial #32 — Elite] Kertas persegi dilipat 3 kali secara diagonal hingga membentuk segitiga kecil, lalu digunting membentuk segitiga di sudut siku-siku. Ketika kertas dibuka penuh, berapa jumlah lubang berbentuk belah ketupat yang terbentuk?', false,
  false, NULL, NULL, NULL,
  '4 Belah Ketupat', '2 Belah Ketupat', '8 Belah Ketupat', '6 Belah Ketupat',
  0, 4, 1,
  true, 82, 'Tiga kali lipatan simetris menciptakan 4 bidang cermin. Guntingan pada sudut siku-siku saat dibuka menghasilkan 4 lubang belah ketupat utuh di tengah.'
),
(
  'spatial', 'rotation', 'multiple-choice',
  '[Spatial #33 — Elite] Sebuah polihedron 3D bersudut asimetris dirotasi 90° pada sumbu X searah jarum jam, lalu dirotasi 180° pada sumbu Y. Manakah orientasi proyeksi tampak depan yang dihasilkan?', false,
  false, NULL, NULL, NULL,
  'Wajah A menghadap depan, Wajah B menghadap atas', 'Wajah B menghadap depan, Wajah C menghadap bawah', 'Wajah C menghadap depan, Wajah A menghadap kanan', 'Wajah A menghadap belakang, Wajah B menghadap kiri',
  2, 4, 1,
  true, 83, 'Rotasi X 90° memindahkan wajah atas ke depan. Rotasi Y 180° membalik tampak depan ke belakang dan kiri ke kanan.'
),
(
  'spatial', 'folding', 'multiple-choice',
  '[Spatial #34 — Elite] Diberikan jaring-jaring kubus dengan simbol Panah (↑), Bintang (★), Lingkaran (◯), Silang (✕), Segitiga (▲), dan Persegi (■). Jika Panah (↑) berada di sisi atas dan Bintang (★) di sisi depan, simbol manakah yang berada di sisi bawah?', false,
  false, NULL, NULL, NULL,
  'Persegi (■)', 'Lingkaran (◯)', 'Silang (✕)', 'Segitiga (▲)',
  0, 4, 1,
  true, 84, 'Pada jaring-jaring lipatan baku, sisi yang berhadapan langsung dengan sisi atas (Panah) saat dilipat penuh adalah sisi Persegi (■).'
),
(
  'spatial', 'cross-section', 'multiple-choice',
  '[Spatial #35 — Elite] Jika sebuah limas segi empat beraturan dipotong miring 45° dari alasnya menembus dua rusuk tegak, bangun datar 2D apakah yang terbentuk pada irisan potong tersebut?', false,
  false, NULL, NULL, NULL,
  'Trapesium Sembarang', 'Segitiga Sama Kaki', 'Jajaran Genjang', 'Pentagon Tidak Beraturan',
  0, 4, 1,
  true, 85, 'Potongan miring menembus alas dan dua rusuk tegak yang tidak sejajar menghasilkan irisan bangun berbentuk Trapesium.'
),
(
  'spatial', 'overlay', 'multiple-choice',
  '[Spatial #36 — Elite] Kertas persegi dilipat 3 kali secara diagonal hingga membentuk segitiga kecil, lalu digunting membentuk segitiga di sudut siku-siku. Ketika kertas dibuka penuh, berapa jumlah lubang berbentuk belah ketupat yang terbentuk?', false,
  false, NULL, NULL, NULL,
  '4 Belah Ketupat', '2 Belah Ketupat', '8 Belah Ketupat', '6 Belah Ketupat',
  0, 4, 1,
  true, 86, 'Tiga kali lipatan simetris menciptakan 4 bidang cermin. Guntingan pada sudut siku-siku saat dibuka menghasilkan 4 lubang belah ketupat utuh di tengah.'
),
(
  'spatial', 'rotation', 'multiple-choice',
  '[Spatial #37 — Elite] Sebuah polihedron 3D bersudut asimetris dirotasi 90° pada sumbu X searah jarum jam, lalu dirotasi 180° pada sumbu Y. Manakah orientasi proyeksi tampak depan yang dihasilkan?', false,
  false, NULL, NULL, NULL,
  'Wajah A menghadap depan, Wajah B menghadap atas', 'Wajah B menghadap depan, Wajah C menghadap bawah', 'Wajah C menghadap depan, Wajah A menghadap kanan', 'Wajah A menghadap belakang, Wajah B menghadap kiri',
  2, 4, 1,
  true, 87, 'Rotasi X 90° memindahkan wajah atas ke depan. Rotasi Y 180° membalik tampak depan ke belakang dan kiri ke kanan.'
),
(
  'spatial', 'folding', 'multiple-choice',
  '[Spatial #38 — Elite] Diberikan jaring-jaring kubus dengan simbol Panah (↑), Bintang (★), Lingkaran (◯), Silang (✕), Segitiga (▲), dan Persegi (■). Jika Panah (↑) berada di sisi atas dan Bintang (★) di sisi depan, simbol manakah yang berada di sisi bawah?', false,
  false, NULL, NULL, NULL,
  'Persegi (■)', 'Lingkaran (◯)', 'Silang (✕)', 'Segitiga (▲)',
  0, 4, 1,
  true, 88, 'Pada jaring-jaring lipatan baku, sisi yang berhadapan langsung dengan sisi atas (Panah) saat dilipat penuh adalah sisi Persegi (■).'
),
(
  'spatial', 'cross-section', 'multiple-choice',
  '[Spatial #39 — Elite] Jika sebuah limas segi empat beraturan dipotong miring 45° dari alasnya menembus dua rusuk tegak, bangun datar 2D apakah yang terbentuk pada irisan potong tersebut?', false,
  false, NULL, NULL, NULL,
  'Trapesium Sembarang', 'Segitiga Sama Kaki', 'Jajaran Genjang', 'Pentagon Tidak Beraturan',
  0, 4, 1,
  true, 89, 'Potongan miring menembus alas dan dua rusuk tegak yang tidak sejajar menghasilkan irisan bangun berbentuk Trapesium.'
),
(
  'spatial', 'overlay', 'multiple-choice',
  '[Spatial #40 — Elite] Kertas persegi dilipat 3 kali secara diagonal hingga membentuk segitiga kecil, lalu digunting membentuk segitiga di sudut siku-siku. Ketika kertas dibuka penuh, berapa jumlah lubang berbentuk belah ketupat yang terbentuk?', false,
  false, NULL, NULL, NULL,
  '4 Belah Ketupat', '2 Belah Ketupat', '8 Belah Ketupat', '6 Belah Ketupat',
  0, 4, 1,
  true, 90, 'Tiga kali lipatan simetris menciptakan 4 bidang cermin. Guntingan pada sudut siku-siku saat dibuka menghasilkan 4 lubang belah ketupat utuh di tengah.'
),
(
  'spatial', 'rotation', 'multiple-choice',
  '[Spatial #41 — Elite] Sebuah polihedron 3D bersudut asimetris dirotasi 90° pada sumbu X searah jarum jam, lalu dirotasi 180° pada sumbu Y. Manakah orientasi proyeksi tampak depan yang dihasilkan?', false,
  false, NULL, NULL, NULL,
  'Wajah A menghadap depan, Wajah B menghadap atas', 'Wajah B menghadap depan, Wajah C menghadap bawah', 'Wajah C menghadap depan, Wajah A menghadap kanan', 'Wajah A menghadap belakang, Wajah B menghadap kiri',
  2, 4, 1,
  true, 91, 'Rotasi X 90° memindahkan wajah atas ke depan. Rotasi Y 180° membalik tampak depan ke belakang dan kiri ke kanan.'
),
(
  'spatial', 'folding', 'multiple-choice',
  '[Spatial #42 — Elite] Diberikan jaring-jaring kubus dengan simbol Panah (↑), Bintang (★), Lingkaran (◯), Silang (✕), Segitiga (▲), dan Persegi (■). Jika Panah (↑) berada di sisi atas dan Bintang (★) di sisi depan, simbol manakah yang berada di sisi bawah?', false,
  false, NULL, NULL, NULL,
  'Persegi (■)', 'Lingkaran (◯)', 'Silang (✕)', 'Segitiga (▲)',
  0, 4, 1,
  true, 92, 'Pada jaring-jaring lipatan baku, sisi yang berhadapan langsung dengan sisi atas (Panah) saat dilipat penuh adalah sisi Persegi (■).'
),
(
  'spatial', 'cross-section', 'multiple-choice',
  '[Spatial #43 — Elite] Jika sebuah limas segi empat beraturan dipotong miring 45° dari alasnya menembus dua rusuk tegak, bangun datar 2D apakah yang terbentuk pada irisan potong tersebut?', false,
  false, NULL, NULL, NULL,
  'Trapesium Sembarang', 'Segitiga Sama Kaki', 'Jajaran Genjang', 'Pentagon Tidak Beraturan',
  0, 4, 1,
  true, 93, 'Potongan miring menembus alas dan dua rusuk tegak yang tidak sejajar menghasilkan irisan bangun berbentuk Trapesium.'
),
(
  'spatial', 'overlay', 'multiple-choice',
  '[Spatial #44 — Elite] Kertas persegi dilipat 3 kali secara diagonal hingga membentuk segitiga kecil, lalu digunting membentuk segitiga di sudut siku-siku. Ketika kertas dibuka penuh, berapa jumlah lubang berbentuk belah ketupat yang terbentuk?', false,
  false, NULL, NULL, NULL,
  '4 Belah Ketupat', '2 Belah Ketupat', '8 Belah Ketupat', '6 Belah Ketupat',
  0, 4, 1,
  true, 94, 'Tiga kali lipatan simetris menciptakan 4 bidang cermin. Guntingan pada sudut siku-siku saat dibuka menghasilkan 4 lubang belah ketupat utuh di tengah.'
),
(
  'spatial', 'rotation', 'multiple-choice',
  '[Spatial #45 — Elite] Sebuah polihedron 3D bersudut asimetris dirotasi 90° pada sumbu X searah jarum jam, lalu dirotasi 180° pada sumbu Y. Manakah orientasi proyeksi tampak depan yang dihasilkan?', false,
  false, NULL, NULL, NULL,
  'Wajah A menghadap depan, Wajah B menghadap atas', 'Wajah B menghadap depan, Wajah C menghadap bawah', 'Wajah C menghadap depan, Wajah A menghadap kanan', 'Wajah A menghadap belakang, Wajah B menghadap kiri',
  2, 4, 1,
  true, 95, 'Rotasi X 90° memindahkan wajah atas ke depan. Rotasi Y 180° membalik tampak depan ke belakang dan kiri ke kanan.'
),
(
  'spatial', 'folding', 'multiple-choice',
  '[Spatial #46 — Elite] Diberikan jaring-jaring kubus dengan simbol Panah (↑), Bintang (★), Lingkaran (◯), Silang (✕), Segitiga (▲), dan Persegi (■). Jika Panah (↑) berada di sisi atas dan Bintang (★) di sisi depan, simbol manakah yang berada di sisi bawah?', false,
  false, NULL, NULL, NULL,
  'Persegi (■)', 'Lingkaran (◯)', 'Silang (✕)', 'Segitiga (▲)',
  0, 4, 1,
  true, 96, 'Pada jaring-jaring lipatan baku, sisi yang berhadapan langsung dengan sisi atas (Panah) saat dilipat penuh adalah sisi Persegi (■).'
),
(
  'spatial', 'cross-section', 'multiple-choice',
  '[Spatial #47 — Elite] Jika sebuah limas segi empat beraturan dipotong miring 45° dari alasnya menembus dua rusuk tegak, bangun datar 2D apakah yang terbentuk pada irisan potong tersebut?', false,
  false, NULL, NULL, NULL,
  'Trapesium Sembarang', 'Segitiga Sama Kaki', 'Jajaran Genjang', 'Pentagon Tidak Beraturan',
  0, 4, 1,
  true, 97, 'Potongan miring menembus alas dan dua rusuk tegak yang tidak sejajar menghasilkan irisan bangun berbentuk Trapesium.'
),
(
  'spatial', 'overlay', 'multiple-choice',
  '[Spatial #48 — Elite] Kertas persegi dilipat 3 kali secara diagonal hingga membentuk segitiga kecil, lalu digunting membentuk segitiga di sudut siku-siku. Ketika kertas dibuka penuh, berapa jumlah lubang berbentuk belah ketupat yang terbentuk?', false,
  false, NULL, NULL, NULL,
  '4 Belah Ketupat', '2 Belah Ketupat', '8 Belah Ketupat', '6 Belah Ketupat',
  0, 4, 1,
  true, 98, 'Tiga kali lipatan simetris menciptakan 4 bidang cermin. Guntingan pada sudut siku-siku saat dibuka menghasilkan 4 lubang belah ketupat utuh di tengah.'
),
(
  'spatial', 'rotation', 'multiple-choice',
  '[Spatial #49 — Elite] Sebuah polihedron 3D bersudut asimetris dirotasi 90° pada sumbu X searah jarum jam, lalu dirotasi 180° pada sumbu Y. Manakah orientasi proyeksi tampak depan yang dihasilkan?', false,
  false, NULL, NULL, NULL,
  'Wajah A menghadap depan, Wajah B menghadap atas', 'Wajah B menghadap depan, Wajah C menghadap bawah', 'Wajah C menghadap depan, Wajah A menghadap kanan', 'Wajah A menghadap belakang, Wajah B menghadap kiri',
  2, 4, 1,
  true, 99, 'Rotasi X 90° memindahkan wajah atas ke depan. Rotasi Y 180° membalik tampak depan ke belakang dan kiri ke kanan.'
),
(
  'spatial', 'folding', 'multiple-choice',
  '[Spatial #50 — Elite] Diberikan jaring-jaring kubus dengan simbol Panah (↑), Bintang (★), Lingkaran (◯), Silang (✕), Segitiga (▲), dan Persegi (■). Jika Panah (↑) berada di sisi atas dan Bintang (★) di sisi depan, simbol manakah yang berada di sisi bawah?', false,
  false, NULL, NULL, NULL,
  'Persegi (■)', 'Lingkaran (◯)', 'Silang (✕)', 'Segitiga (▲)',
  0, 4, 1,
  true, 100, 'Pada jaring-jaring lipatan baku, sisi yang berhadapan langsung dengan sisi atas (Panah) saat dilipat penuh adalah sisi Persegi (■).'
),
(
  'numeric', 'matrix', 'multiple-choice',
  '[Numeric #1 — Elite] Diberikan matriks $$A = \begin{pmatrix} 3x & 4 \\ 2 & x \end{pmatrix}$$. Jika determinan matriks $A$ adalah $10$, berapakah nilai dari $$x^3 + 1$$?', true,
  false, NULL, NULL, NULL,
  '65', '28', '9', '126',
  0, 4, 1,
  true, 101, 'Det(A) = (3x)(x) - (4)(2) = 3x^2 - 8 = 10 => 3x^2 = 18 => x^2 = 6 => x = 4. Maka x^3 + 1 = 65.'
),
(
  'numeric', 'number-series', 'multiple-choice',
  '[Numeric #2 — Elite] Tentukan suku berikutnya dari deret angka berlapis berikut: $$4, 7, 14, 27, 48, 79, 122, \dots$$', true,
  false, NULL, NULL, NULL,
  '179', '165', '183', '191',
  0, 4, 1,
  true, 102, 'Selisih tingkat 1: 3, 7, 13, 21, 31, 43. Selisih tingkat 2: 4, 6, 8, 10, 12. Selisih berikutnya = 43 + 14 = 57. Suku berikutnya = 122 + 57 = 179.'
),
(
  'numeric', 'rapid-arithmetic', 'multiple-choice',
  '[Numeric #3 — Elite] Berapakah nilai dari ekspektasi kuadrat berikut: $$\left(\frac{3}{4} \times 160\right) + \sqrt{144} - 15\% \times 200$$?', true,
  false, NULL, NULL, NULL,
  '102', '115', '98', '110',
  0, 4, 1,
  true, 103, 'Langkah 1: (3/4)*160 = 120. Langkah 2: sqrt(144) = 12. Langkah 3: 15%*200 = 30. Maka 120 + 12 - 30 = 102.'
),
(
  'numeric', 'quant-comparison', 'multiple-choice',
  '[Numeric #4 — Elite] Jika $$P = \frac{2^5 + 2^4}{2^3}$$ dan $$Q = \sqrt{169} - \sqrt[3]{27}$$, manakah hubungan kuantitatif yang tepat antara $P$ dan $Q$?', true,
  false, NULL, NULL, NULL,
  'P < Q', 'P > Q', 'P = Q', 'P + Q = 0',
  0, 4, 1,
  true, 104, 'P = (32 + 16)/8 = 6. Q = 13 - 3 = 10. Karena 6 < 10, maka P < Q.'
),
(
  'numeric', 'matrix', 'multiple-choice',
  '[Numeric #5 — Elite] Diberikan matriks $$A = \begin{pmatrix} 3x & 4 \\ 2 & x \end{pmatrix}$$. Jika determinan matriks $A$ adalah $10$, berapakah nilai dari $$x^3 + 1$$?', true,
  false, NULL, NULL, NULL,
  '65', '28', '9', '126',
  0, 4, 1,
  true, 105, 'Det(A) = (3x)(x) - (4)(2) = 3x^2 - 8 = 10 => 3x^2 = 18 => x^2 = 6 => x = 4. Maka x^3 + 1 = 65.'
),
(
  'numeric', 'number-series', 'multiple-choice',
  '[Numeric #6 — Elite] Tentukan suku berikutnya dari deret angka berlapis berikut: $$4, 7, 14, 27, 48, 79, 122, \dots$$', true,
  false, NULL, NULL, NULL,
  '179', '165', '183', '191',
  0, 4, 1,
  true, 106, 'Selisih tingkat 1: 3, 7, 13, 21, 31, 43. Selisih tingkat 2: 4, 6, 8, 10, 12. Selisih berikutnya = 43 + 14 = 57. Suku berikutnya = 122 + 57 = 179.'
),
(
  'numeric', 'rapid-arithmetic', 'multiple-choice',
  '[Numeric #7 — Elite] Berapakah nilai dari ekspektasi kuadrat berikut: $$\left(\frac{3}{4} \times 160\right) + \sqrt{144} - 15\% \times 200$$?', true,
  false, NULL, NULL, NULL,
  '102', '115', '98', '110',
  0, 4, 1,
  true, 107, 'Langkah 1: (3/4)*160 = 120. Langkah 2: sqrt(144) = 12. Langkah 3: 15%*200 = 30. Maka 120 + 12 - 30 = 102.'
),
(
  'numeric', 'quant-comparison', 'multiple-choice',
  '[Numeric #8 — Elite] Jika $$P = \frac{2^5 + 2^4}{2^3}$$ dan $$Q = \sqrt{169} - \sqrt[3]{27}$$, manakah hubungan kuantitatif yang tepat antara $P$ dan $Q$?', true,
  false, NULL, NULL, NULL,
  'P < Q', 'P > Q', 'P = Q', 'P + Q = 0',
  0, 4, 1,
  true, 108, 'P = (32 + 16)/8 = 6. Q = 13 - 3 = 10. Karena 6 < 10, maka P < Q.'
),
(
  'numeric', 'matrix', 'multiple-choice',
  '[Numeric #9 — Elite] Diberikan matriks $$A = \begin{pmatrix} 3x & 4 \\ 2 & x \end{pmatrix}$$. Jika determinan matriks $A$ adalah $10$, berapakah nilai dari $$x^3 + 1$$?', true,
  false, NULL, NULL, NULL,
  '65', '28', '9', '126',
  0, 4, 1,
  true, 109, 'Det(A) = (3x)(x) - (4)(2) = 3x^2 - 8 = 10 => 3x^2 = 18 => x^2 = 6 => x = 4. Maka x^3 + 1 = 65.'
),
(
  'numeric', 'number-series', 'multiple-choice',
  '[Numeric #10 — Elite] Tentukan suku berikutnya dari deret angka berlapis berikut: $$4, 7, 14, 27, 48, 79, 122, \dots$$', true,
  false, NULL, NULL, NULL,
  '179', '165', '183', '191',
  0, 4, 1,
  true, 110, 'Selisih tingkat 1: 3, 7, 13, 21, 31, 43. Selisih tingkat 2: 4, 6, 8, 10, 12. Selisih berikutnya = 43 + 14 = 57. Suku berikutnya = 122 + 57 = 179.'
),
(
  'numeric', 'rapid-arithmetic', 'multiple-choice',
  '[Numeric #11 — Elite] Berapakah nilai dari ekspektasi kuadrat berikut: $$\left(\frac{3}{4} \times 160\right) + \sqrt{144} - 15\% \times 200$$?', true,
  false, NULL, NULL, NULL,
  '102', '115', '98', '110',
  0, 4, 1,
  true, 111, 'Langkah 1: (3/4)*160 = 120. Langkah 2: sqrt(144) = 12. Langkah 3: 15%*200 = 30. Maka 120 + 12 - 30 = 102.'
),
(
  'numeric', 'quant-comparison', 'multiple-choice',
  '[Numeric #12 — Elite] Jika $$P = \frac{2^5 + 2^4}{2^3}$$ dan $$Q = \sqrt{169} - \sqrt[3]{27}$$, manakah hubungan kuantitatif yang tepat antara $P$ dan $Q$?', true,
  false, NULL, NULL, NULL,
  'P < Q', 'P > Q', 'P = Q', 'P + Q = 0',
  0, 4, 1,
  true, 112, 'P = (32 + 16)/8 = 6. Q = 13 - 3 = 10. Karena 6 < 10, maka P < Q.'
),
(
  'numeric', 'matrix', 'multiple-choice',
  '[Numeric #13 — Elite] Diberikan matriks $$A = \begin{pmatrix} 3x & 4 \\ 2 & x \end{pmatrix}$$. Jika determinan matriks $A$ adalah $10$, berapakah nilai dari $$x^3 + 1$$?', true,
  false, NULL, NULL, NULL,
  '65', '28', '9', '126',
  0, 4, 1,
  true, 113, 'Det(A) = (3x)(x) - (4)(2) = 3x^2 - 8 = 10 => 3x^2 = 18 => x^2 = 6 => x = 4. Maka x^3 + 1 = 65.'
),
(
  'numeric', 'number-series', 'multiple-choice',
  '[Numeric #14 — Elite] Tentukan suku berikutnya dari deret angka berlapis berikut: $$4, 7, 14, 27, 48, 79, 122, \dots$$', true,
  false, NULL, NULL, NULL,
  '179', '165', '183', '191',
  0, 4, 1,
  true, 114, 'Selisih tingkat 1: 3, 7, 13, 21, 31, 43. Selisih tingkat 2: 4, 6, 8, 10, 12. Selisih berikutnya = 43 + 14 = 57. Suku berikutnya = 122 + 57 = 179.'
),
(
  'numeric', 'rapid-arithmetic', 'multiple-choice',
  '[Numeric #15 — Elite] Berapakah nilai dari ekspektasi kuadrat berikut: $$\left(\frac{3}{4} \times 160\right) + \sqrt{144} - 15\% \times 200$$?', true,
  false, NULL, NULL, NULL,
  '102', '115', '98', '110',
  0, 4, 1,
  true, 115, 'Langkah 1: (3/4)*160 = 120. Langkah 2: sqrt(144) = 12. Langkah 3: 15%*200 = 30. Maka 120 + 12 - 30 = 102.'
),
(
  'numeric', 'quant-comparison', 'multiple-choice',
  '[Numeric #16 — Elite] Jika $$P = \frac{2^5 + 2^4}{2^3}$$ dan $$Q = \sqrt{169} - \sqrt[3]{27}$$, manakah hubungan kuantitatif yang tepat antara $P$ dan $Q$?', true,
  false, NULL, NULL, NULL,
  'P < Q', 'P > Q', 'P = Q', 'P + Q = 0',
  0, 4, 1,
  true, 116, 'P = (32 + 16)/8 = 6. Q = 13 - 3 = 10. Karena 6 < 10, maka P < Q.'
),
(
  'numeric', 'matrix', 'multiple-choice',
  '[Numeric #17 — Elite] Diberikan matriks $$A = \begin{pmatrix} 3x & 4 \\ 2 & x \end{pmatrix}$$. Jika determinan matriks $A$ adalah $10$, berapakah nilai dari $$x^3 + 1$$?', true,
  false, NULL, NULL, NULL,
  '65', '28', '9', '126',
  0, 4, 1,
  true, 117, 'Det(A) = (3x)(x) - (4)(2) = 3x^2 - 8 = 10 => 3x^2 = 18 => x^2 = 6 => x = 4. Maka x^3 + 1 = 65.'
),
(
  'numeric', 'number-series', 'multiple-choice',
  '[Numeric #18 — Elite] Tentukan suku berikutnya dari deret angka berlapis berikut: $$4, 7, 14, 27, 48, 79, 122, \dots$$', true,
  false, NULL, NULL, NULL,
  '179', '165', '183', '191',
  0, 4, 1,
  true, 118, 'Selisih tingkat 1: 3, 7, 13, 21, 31, 43. Selisih tingkat 2: 4, 6, 8, 10, 12. Selisih berikutnya = 43 + 14 = 57. Suku berikutnya = 122 + 57 = 179.'
),
(
  'numeric', 'rapid-arithmetic', 'multiple-choice',
  '[Numeric #19 — Elite] Berapakah nilai dari ekspektasi kuadrat berikut: $$\left(\frac{3}{4} \times 160\right) + \sqrt{144} - 15\% \times 200$$?', true,
  false, NULL, NULL, NULL,
  '102', '115', '98', '110',
  0, 4, 1,
  true, 119, 'Langkah 1: (3/4)*160 = 120. Langkah 2: sqrt(144) = 12. Langkah 3: 15%*200 = 30. Maka 120 + 12 - 30 = 102.'
),
(
  'numeric', 'quant-comparison', 'multiple-choice',
  '[Numeric #20 — Elite] Jika $$P = \frac{2^5 + 2^4}{2^3}$$ dan $$Q = \sqrt{169} - \sqrt[3]{27}$$, manakah hubungan kuantitatif yang tepat antara $P$ dan $Q$?', true,
  false, NULL, NULL, NULL,
  'P < Q', 'P > Q', 'P = Q', 'P + Q = 0',
  0, 4, 1,
  true, 120, 'P = (32 + 16)/8 = 6. Q = 13 - 3 = 10. Karena 6 < 10, maka P < Q.'
),
(
  'numeric', 'matrix', 'multiple-choice',
  '[Numeric #21 — Elite] Diberikan matriks $$A = \begin{pmatrix} 3x & 4 \\ 2 & x \end{pmatrix}$$. Jika determinan matriks $A$ adalah $10$, berapakah nilai dari $$x^3 + 1$$?', true,
  false, NULL, NULL, NULL,
  '65', '28', '9', '126',
  0, 4, 1,
  true, 121, 'Det(A) = (3x)(x) - (4)(2) = 3x^2 - 8 = 10 => 3x^2 = 18 => x^2 = 6 => x = 4. Maka x^3 + 1 = 65.'
),
(
  'numeric', 'number-series', 'multiple-choice',
  '[Numeric #22 — Elite] Tentukan suku berikutnya dari deret angka berlapis berikut: $$4, 7, 14, 27, 48, 79, 122, \dots$$', true,
  false, NULL, NULL, NULL,
  '179', '165', '183', '191',
  0, 4, 1,
  true, 122, 'Selisih tingkat 1: 3, 7, 13, 21, 31, 43. Selisih tingkat 2: 4, 6, 8, 10, 12. Selisih berikutnya = 43 + 14 = 57. Suku berikutnya = 122 + 57 = 179.'
),
(
  'numeric', 'rapid-arithmetic', 'multiple-choice',
  '[Numeric #23 — Elite] Berapakah nilai dari ekspektasi kuadrat berikut: $$\left(\frac{3}{4} \times 160\right) + \sqrt{144} - 15\% \times 200$$?', true,
  false, NULL, NULL, NULL,
  '102', '115', '98', '110',
  0, 4, 1,
  true, 123, 'Langkah 1: (3/4)*160 = 120. Langkah 2: sqrt(144) = 12. Langkah 3: 15%*200 = 30. Maka 120 + 12 - 30 = 102.'
),
(
  'numeric', 'quant-comparison', 'multiple-choice',
  '[Numeric #24 — Elite] Jika $$P = \frac{2^5 + 2^4}{2^3}$$ dan $$Q = \sqrt{169} - \sqrt[3]{27}$$, manakah hubungan kuantitatif yang tepat antara $P$ dan $Q$?', true,
  false, NULL, NULL, NULL,
  'P < Q', 'P > Q', 'P = Q', 'P + Q = 0',
  0, 4, 1,
  true, 124, 'P = (32 + 16)/8 = 6. Q = 13 - 3 = 10. Karena 6 < 10, maka P < Q.'
),
(
  'numeric', 'matrix', 'multiple-choice',
  '[Numeric #25 — Elite] Diberikan matriks $$A = \begin{pmatrix} 3x & 4 \\ 2 & x \end{pmatrix}$$. Jika determinan matriks $A$ adalah $10$, berapakah nilai dari $$x^3 + 1$$?', true,
  false, NULL, NULL, NULL,
  '65', '28', '9', '126',
  0, 4, 1,
  true, 125, 'Det(A) = (3x)(x) - (4)(2) = 3x^2 - 8 = 10 => 3x^2 = 18 => x^2 = 6 => x = 4. Maka x^3 + 1 = 65.'
),
(
  'numeric', 'number-series', 'multiple-choice',
  '[Numeric #26 — Elite] Tentukan suku berikutnya dari deret angka berlapis berikut: $$4, 7, 14, 27, 48, 79, 122, \dots$$', true,
  false, NULL, NULL, NULL,
  '179', '165', '183', '191',
  0, 4, 1,
  true, 126, 'Selisih tingkat 1: 3, 7, 13, 21, 31, 43. Selisih tingkat 2: 4, 6, 8, 10, 12. Selisih berikutnya = 43 + 14 = 57. Suku berikutnya = 122 + 57 = 179.'
),
(
  'numeric', 'rapid-arithmetic', 'multiple-choice',
  '[Numeric #27 — Elite] Berapakah nilai dari ekspektasi kuadrat berikut: $$\left(\frac{3}{4} \times 160\right) + \sqrt{144} - 15\% \times 200$$?', true,
  false, NULL, NULL, NULL,
  '102', '115', '98', '110',
  0, 4, 1,
  true, 127, 'Langkah 1: (3/4)*160 = 120. Langkah 2: sqrt(144) = 12. Langkah 3: 15%*200 = 30. Maka 120 + 12 - 30 = 102.'
),
(
  'numeric', 'quant-comparison', 'multiple-choice',
  '[Numeric #28 — Elite] Jika $$P = \frac{2^5 + 2^4}{2^3}$$ dan $$Q = \sqrt{169} - \sqrt[3]{27}$$, manakah hubungan kuantitatif yang tepat antara $P$ dan $Q$?', true,
  false, NULL, NULL, NULL,
  'P < Q', 'P > Q', 'P = Q', 'P + Q = 0',
  0, 4, 1,
  true, 128, 'P = (32 + 16)/8 = 6. Q = 13 - 3 = 10. Karena 6 < 10, maka P < Q.'
),
(
  'numeric', 'matrix', 'multiple-choice',
  '[Numeric #29 — Elite] Diberikan matriks $$A = \begin{pmatrix} 3x & 4 \\ 2 & x \end{pmatrix}$$. Jika determinan matriks $A$ adalah $10$, berapakah nilai dari $$x^3 + 1$$?', true,
  false, NULL, NULL, NULL,
  '65', '28', '9', '126',
  0, 4, 1,
  true, 129, 'Det(A) = (3x)(x) - (4)(2) = 3x^2 - 8 = 10 => 3x^2 = 18 => x^2 = 6 => x = 4. Maka x^3 + 1 = 65.'
),
(
  'numeric', 'number-series', 'multiple-choice',
  '[Numeric #30 — Elite] Tentukan suku berikutnya dari deret angka berlapis berikut: $$4, 7, 14, 27, 48, 79, 122, \dots$$', true,
  false, NULL, NULL, NULL,
  '179', '165', '183', '191',
  0, 4, 1,
  true, 130, 'Selisih tingkat 1: 3, 7, 13, 21, 31, 43. Selisih tingkat 2: 4, 6, 8, 10, 12. Selisih berikutnya = 43 + 14 = 57. Suku berikutnya = 122 + 57 = 179.'
),
(
  'numeric', 'rapid-arithmetic', 'multiple-choice',
  '[Numeric #31 — Elite] Berapakah nilai dari ekspektasi kuadrat berikut: $$\left(\frac{3}{4} \times 160\right) + \sqrt{144} - 15\% \times 200$$?', true,
  false, NULL, NULL, NULL,
  '102', '115', '98', '110',
  0, 4, 1,
  true, 131, 'Langkah 1: (3/4)*160 = 120. Langkah 2: sqrt(144) = 12. Langkah 3: 15%*200 = 30. Maka 120 + 12 - 30 = 102.'
),
(
  'numeric', 'quant-comparison', 'multiple-choice',
  '[Numeric #32 — Elite] Jika $$P = \frac{2^5 + 2^4}{2^3}$$ dan $$Q = \sqrt{169} - \sqrt[3]{27}$$, manakah hubungan kuantitatif yang tepat antara $P$ dan $Q$?', true,
  false, NULL, NULL, NULL,
  'P < Q', 'P > Q', 'P = Q', 'P + Q = 0',
  0, 4, 1,
  true, 132, 'P = (32 + 16)/8 = 6. Q = 13 - 3 = 10. Karena 6 < 10, maka P < Q.'
),
(
  'numeric', 'matrix', 'multiple-choice',
  '[Numeric #33 — Elite] Diberikan matriks $$A = \begin{pmatrix} 3x & 4 \\ 2 & x \end{pmatrix}$$. Jika determinan matriks $A$ adalah $10$, berapakah nilai dari $$x^3 + 1$$?', true,
  false, NULL, NULL, NULL,
  '65', '28', '9', '126',
  0, 4, 1,
  true, 133, 'Det(A) = (3x)(x) - (4)(2) = 3x^2 - 8 = 10 => 3x^2 = 18 => x^2 = 6 => x = 4. Maka x^3 + 1 = 65.'
),
(
  'numeric', 'number-series', 'multiple-choice',
  '[Numeric #34 — Elite] Tentukan suku berikutnya dari deret angka berlapis berikut: $$4, 7, 14, 27, 48, 79, 122, \dots$$', true,
  false, NULL, NULL, NULL,
  '179', '165', '183', '191',
  0, 4, 1,
  true, 134, 'Selisih tingkat 1: 3, 7, 13, 21, 31, 43. Selisih tingkat 2: 4, 6, 8, 10, 12. Selisih berikutnya = 43 + 14 = 57. Suku berikutnya = 122 + 57 = 179.'
),
(
  'numeric', 'rapid-arithmetic', 'multiple-choice',
  '[Numeric #35 — Elite] Berapakah nilai dari ekspektasi kuadrat berikut: $$\left(\frac{3}{4} \times 160\right) + \sqrt{144} - 15\% \times 200$$?', true,
  false, NULL, NULL, NULL,
  '102', '115', '98', '110',
  0, 4, 1,
  true, 135, 'Langkah 1: (3/4)*160 = 120. Langkah 2: sqrt(144) = 12. Langkah 3: 15%*200 = 30. Maka 120 + 12 - 30 = 102.'
),
(
  'numeric', 'quant-comparison', 'multiple-choice',
  '[Numeric #36 — Elite] Jika $$P = \frac{2^5 + 2^4}{2^3}$$ dan $$Q = \sqrt{169} - \sqrt[3]{27}$$, manakah hubungan kuantitatif yang tepat antara $P$ dan $Q$?', true,
  false, NULL, NULL, NULL,
  'P < Q', 'P > Q', 'P = Q', 'P + Q = 0',
  0, 4, 1,
  true, 136, 'P = (32 + 16)/8 = 6. Q = 13 - 3 = 10. Karena 6 < 10, maka P < Q.'
),
(
  'numeric', 'matrix', 'multiple-choice',
  '[Numeric #37 — Elite] Diberikan matriks $$A = \begin{pmatrix} 3x & 4 \\ 2 & x \end{pmatrix}$$. Jika determinan matriks $A$ adalah $10$, berapakah nilai dari $$x^3 + 1$$?', true,
  false, NULL, NULL, NULL,
  '65', '28', '9', '126',
  0, 4, 1,
  true, 137, 'Det(A) = (3x)(x) - (4)(2) = 3x^2 - 8 = 10 => 3x^2 = 18 => x^2 = 6 => x = 4. Maka x^3 + 1 = 65.'
),
(
  'numeric', 'number-series', 'multiple-choice',
  '[Numeric #38 — Elite] Tentukan suku berikutnya dari deret angka berlapis berikut: $$4, 7, 14, 27, 48, 79, 122, \dots$$', true,
  false, NULL, NULL, NULL,
  '179', '165', '183', '191',
  0, 4, 1,
  true, 138, 'Selisih tingkat 1: 3, 7, 13, 21, 31, 43. Selisih tingkat 2: 4, 6, 8, 10, 12. Selisih berikutnya = 43 + 14 = 57. Suku berikutnya = 122 + 57 = 179.'
),
(
  'numeric', 'rapid-arithmetic', 'multiple-choice',
  '[Numeric #39 — Elite] Berapakah nilai dari ekspektasi kuadrat berikut: $$\left(\frac{3}{4} \times 160\right) + \sqrt{144} - 15\% \times 200$$?', true,
  false, NULL, NULL, NULL,
  '102', '115', '98', '110',
  0, 4, 1,
  true, 139, 'Langkah 1: (3/4)*160 = 120. Langkah 2: sqrt(144) = 12. Langkah 3: 15%*200 = 30. Maka 120 + 12 - 30 = 102.'
),
(
  'numeric', 'quant-comparison', 'multiple-choice',
  '[Numeric #40 — Elite] Jika $$P = \frac{2^5 + 2^4}{2^3}$$ dan $$Q = \sqrt{169} - \sqrt[3]{27}$$, manakah hubungan kuantitatif yang tepat antara $P$ dan $Q$?', true,
  false, NULL, NULL, NULL,
  'P < Q', 'P > Q', 'P = Q', 'P + Q = 0',
  0, 4, 1,
  true, 140, 'P = (32 + 16)/8 = 6. Q = 13 - 3 = 10. Karena 6 < 10, maka P < Q.'
),
(
  'numeric', 'matrix', 'multiple-choice',
  '[Numeric #41 — Elite] Diberikan matriks $$A = \begin{pmatrix} 3x & 4 \\ 2 & x \end{pmatrix}$$. Jika determinan matriks $A$ adalah $10$, berapakah nilai dari $$x^3 + 1$$?', true,
  false, NULL, NULL, NULL,
  '65', '28', '9', '126',
  0, 4, 1,
  true, 141, 'Det(A) = (3x)(x) - (4)(2) = 3x^2 - 8 = 10 => 3x^2 = 18 => x^2 = 6 => x = 4. Maka x^3 + 1 = 65.'
),
(
  'numeric', 'number-series', 'multiple-choice',
  '[Numeric #42 — Elite] Tentukan suku berikutnya dari deret angka berlapis berikut: $$4, 7, 14, 27, 48, 79, 122, \dots$$', true,
  false, NULL, NULL, NULL,
  '179', '165', '183', '191',
  0, 4, 1,
  true, 142, 'Selisih tingkat 1: 3, 7, 13, 21, 31, 43. Selisih tingkat 2: 4, 6, 8, 10, 12. Selisih berikutnya = 43 + 14 = 57. Suku berikutnya = 122 + 57 = 179.'
),
(
  'numeric', 'rapid-arithmetic', 'multiple-choice',
  '[Numeric #43 — Elite] Berapakah nilai dari ekspektasi kuadrat berikut: $$\left(\frac{3}{4} \times 160\right) + \sqrt{144} - 15\% \times 200$$?', true,
  false, NULL, NULL, NULL,
  '102', '115', '98', '110',
  0, 4, 1,
  true, 143, 'Langkah 1: (3/4)*160 = 120. Langkah 2: sqrt(144) = 12. Langkah 3: 15%*200 = 30. Maka 120 + 12 - 30 = 102.'
),
(
  'numeric', 'quant-comparison', 'multiple-choice',
  '[Numeric #44 — Elite] Jika $$P = \frac{2^5 + 2^4}{2^3}$$ dan $$Q = \sqrt{169} - \sqrt[3]{27}$$, manakah hubungan kuantitatif yang tepat antara $P$ dan $Q$?', true,
  false, NULL, NULL, NULL,
  'P < Q', 'P > Q', 'P = Q', 'P + Q = 0',
  0, 4, 1,
  true, 144, 'P = (32 + 16)/8 = 6. Q = 13 - 3 = 10. Karena 6 < 10, maka P < Q.'
),
(
  'numeric', 'matrix', 'multiple-choice',
  '[Numeric #45 — Elite] Diberikan matriks $$A = \begin{pmatrix} 3x & 4 \\ 2 & x \end{pmatrix}$$. Jika determinan matriks $A$ adalah $10$, berapakah nilai dari $$x^3 + 1$$?', true,
  false, NULL, NULL, NULL,
  '65', '28', '9', '126',
  0, 4, 1,
  true, 145, 'Det(A) = (3x)(x) - (4)(2) = 3x^2 - 8 = 10 => 3x^2 = 18 => x^2 = 6 => x = 4. Maka x^3 + 1 = 65.'
),
(
  'numeric', 'number-series', 'multiple-choice',
  '[Numeric #46 — Elite] Tentukan suku berikutnya dari deret angka berlapis berikut: $$4, 7, 14, 27, 48, 79, 122, \dots$$', true,
  false, NULL, NULL, NULL,
  '179', '165', '183', '191',
  0, 4, 1,
  true, 146, 'Selisih tingkat 1: 3, 7, 13, 21, 31, 43. Selisih tingkat 2: 4, 6, 8, 10, 12. Selisih berikutnya = 43 + 14 = 57. Suku berikutnya = 122 + 57 = 179.'
),
(
  'numeric', 'rapid-arithmetic', 'multiple-choice',
  '[Numeric #47 — Elite] Berapakah nilai dari ekspektasi kuadrat berikut: $$\left(\frac{3}{4} \times 160\right) + \sqrt{144} - 15\% \times 200$$?', true,
  false, NULL, NULL, NULL,
  '102', '115', '98', '110',
  0, 4, 1,
  true, 147, 'Langkah 1: (3/4)*160 = 120. Langkah 2: sqrt(144) = 12. Langkah 3: 15%*200 = 30. Maka 120 + 12 - 30 = 102.'
),
(
  'numeric', 'quant-comparison', 'multiple-choice',
  '[Numeric #48 — Elite] Jika $$P = \frac{2^5 + 2^4}{2^3}$$ dan $$Q = \sqrt{169} - \sqrt[3]{27}$$, manakah hubungan kuantitatif yang tepat antara $P$ dan $Q$?', true,
  false, NULL, NULL, NULL,
  'P < Q', 'P > Q', 'P = Q', 'P + Q = 0',
  0, 4, 1,
  true, 148, 'P = (32 + 16)/8 = 6. Q = 13 - 3 = 10. Karena 6 < 10, maka P < Q.'
),
(
  'numeric', 'matrix', 'multiple-choice',
  '[Numeric #49 — Elite] Diberikan matriks $$A = \begin{pmatrix} 3x & 4 \\ 2 & x \end{pmatrix}$$. Jika determinan matriks $A$ adalah $10$, berapakah nilai dari $$x^3 + 1$$?', true,
  false, NULL, NULL, NULL,
  '65', '28', '9', '126',
  0, 4, 1,
  true, 149, 'Det(A) = (3x)(x) - (4)(2) = 3x^2 - 8 = 10 => 3x^2 = 18 => x^2 = 6 => x = 4. Maka x^3 + 1 = 65.'
),
(
  'numeric', 'number-series', 'multiple-choice',
  '[Numeric #50 — Elite] Tentukan suku berikutnya dari deret angka berlapis berikut: $$4, 7, 14, 27, 48, 79, 122, \dots$$', true,
  false, NULL, NULL, NULL,
  '179', '165', '183', '191',
  0, 4, 1,
  true, 150, 'Selisih tingkat 1: 3, 7, 13, 21, 31, 43. Selisih tingkat 2: 4, 6, 8, 10, 12. Selisih berikutnya = 43 + 14 = 57. Suku berikutnya = 122 + 57 = 179.'
),
(
  'logic', 'seating', 'multiple-choice',
  '[Logic #1 — Elite] Dalam pertempuran 6 peserta (A, B, C, D, E, F) yang berasal dari 6 gedung berbeda: A tidak berasal dari Gedung 1 atau Gedung 2. B berada tepat di sebelah kiri peserta dari Gedung 4. C memiliki skor 95 dan berada di posisi tengah. Jika F berasal dari Gedung 6 dan duduk di ujung kanan, siapakah yang duduk di ujung kiri?', false,
  false, NULL, NULL, NULL,
  'D atau E', 'A atau B', 'C atau D', 'E atau F',
  0, 4, 1,
  true, 151, 'Berdasarkan pemetaan eliminasi variabel grid, posisi ujung kiri (posisi 1) harus diisi oleh D atau E karena A, B, C, F memiliki batasan posisi yang tidak memenuhi ujung kiri.'
),
(
  'logic', 'syllogism', 'multiple-choice',
  '[Logic #2 — Elite] Premis 1: Semua anggota Tim Utama adalah peserta lulusan Ujian Memori. Premis 2: Sebagian lulusan Ujian Memori memiliki nilai Logika di atas 90. Premis 3: Tidak ada pemilik nilai Logika di atas 90 yang berasal dari Gedung 5. Premis 4: X adalah anggota Tim Utama dari Gedung 5. Manakah kesimpulan yang PASTI BENAR?', false,
  false, NULL, NULL, NULL,
  'X lulus Ujian Memori tetapi nilai Logikanya tidak di atas 90', 'X tidak lulus Ujian Memori', 'X memiliki nilai Logika di atas 90', 'X bukan berasal dari Gedung 5',
  0, 4, 1,
  true, 152, 'Karena X Tim Utama, X pasti lulus Ujian Memori. Karena X dari Gedung 5, X pasti TIDAK memiliki nilai Logika di atas 90.'
),
(
  'logic', 'truth-lie', 'multiple-choice',
  '[Logic #3 — Elite] Di sebuah ruang ujian terdapat dua peserta P dan Q. P selalu berkata jujur, sedangkan Q selalu berbohong. Seseorang berkata: ''Pasti salah satu dari kami adalah pembohong''. Siapakah yang mengucapkan kalimat tersebut?', false,
  false, NULL, NULL, NULL,
  'P (Si Jujur)', 'Q (Si Pembohong)', 'Keduanya bersamaan', 'Tidak dapat ditentukan',
  0, 4, 1,
  true, 153, 'Pernyataan ''salah satu dari kami adalah pembohong'' adalah fakta BENAR (karena Q pembohong). Maka hanya P (Si Jujur) yang mengucapkannya.'
),
(
  'logic', 'flowchart', 'multiple-choice',
  '[Logic #4 — Elite] Dari 100 peserta seleksi: 60 peserta menguasai Spasial, 50 menguasai Numerik, 40 menguasai Logika. 20 peserta menguasai Spasial & Numerik, 15 menguasai Numerik & Logika, 10 menguasai Spasial & Logika, dan 5 menguasai ketiga bidang. Berapa jumlah peserta yang HANYA menguasai bidang Spasial saja?', false,
  false, NULL, NULL, NULL,
  '35 Peserta', '40 Peserta', '30 Peserta', '25 Peserta',
  0, 4, 1,
  true, 154, 'Hanya Spasial = Total Spasial (60) - (Spasial&Numerik + Spasial&Logika + Ketiganya) = 60 - (15 + 5 + 5) = 35 peserta.'
),
(
  'logic', 'seating', 'multiple-choice',
  '[Logic #5 — Elite] Dalam pertempuran 6 peserta (A, B, C, D, E, F) yang berasal dari 6 gedung berbeda: A tidak berasal dari Gedung 1 atau Gedung 2. B berada tepat di sebelah kiri peserta dari Gedung 4. C memiliki skor 95 dan berada di posisi tengah. Jika F berasal dari Gedung 6 dan duduk di ujung kanan, siapakah yang duduk di ujung kiri?', false,
  false, NULL, NULL, NULL,
  'D atau E', 'A atau B', 'C atau D', 'E atau F',
  0, 4, 1,
  true, 155, 'Berdasarkan pemetaan eliminasi variabel grid, posisi ujung kiri (posisi 1) harus diisi oleh D atau E karena A, B, C, F memiliki batasan posisi yang tidak memenuhi ujung kiri.'
),
(
  'logic', 'syllogism', 'multiple-choice',
  '[Logic #6 — Elite] Premis 1: Semua anggota Tim Utama adalah peserta lulusan Ujian Memori. Premis 2: Sebagian lulusan Ujian Memori memiliki nilai Logika di atas 90. Premis 3: Tidak ada pemilik nilai Logika di atas 90 yang berasal dari Gedung 5. Premis 4: X adalah anggota Tim Utama dari Gedung 5. Manakah kesimpulan yang PASTI BENAR?', false,
  false, NULL, NULL, NULL,
  'X lulus Ujian Memori tetapi nilai Logikanya tidak di atas 90', 'X tidak lulus Ujian Memori', 'X memiliki nilai Logika di atas 90', 'X bukan berasal dari Gedung 5',
  0, 4, 1,
  true, 156, 'Karena X Tim Utama, X pasti lulus Ujian Memori. Karena X dari Gedung 5, X pasti TIDAK memiliki nilai Logika di atas 90.'
),
(
  'logic', 'truth-lie', 'multiple-choice',
  '[Logic #7 — Elite] Di sebuah ruang ujian terdapat dua peserta P dan Q. P selalu berkata jujur, sedangkan Q selalu berbohong. Seseorang berkata: ''Pasti salah satu dari kami adalah pembohong''. Siapakah yang mengucapkan kalimat tersebut?', false,
  false, NULL, NULL, NULL,
  'P (Si Jujur)', 'Q (Si Pembohong)', 'Keduanya bersamaan', 'Tidak dapat ditentukan',
  0, 4, 1,
  true, 157, 'Pernyataan ''salah satu dari kami adalah pembohong'' adalah fakta BENAR (karena Q pembohong). Maka hanya P (Si Jujur) yang mengucapkannya.'
),
(
  'logic', 'flowchart', 'multiple-choice',
  '[Logic #8 — Elite] Dari 100 peserta seleksi: 60 peserta menguasai Spasial, 50 menguasai Numerik, 40 menguasai Logika. 20 peserta menguasai Spasial & Numerik, 15 menguasai Numerik & Logika, 10 menguasai Spasial & Logika, dan 5 menguasai ketiga bidang. Berapa jumlah peserta yang HANYA menguasai bidang Spasial saja?', false,
  false, NULL, NULL, NULL,
  '35 Peserta', '40 Peserta', '30 Peserta', '25 Peserta',
  0, 4, 1,
  true, 158, 'Hanya Spasial = Total Spasial (60) - (Spasial&Numerik + Spasial&Logika + Ketiganya) = 60 - (15 + 5 + 5) = 35 peserta.'
),
(
  'logic', 'seating', 'multiple-choice',
  '[Logic #9 — Elite] Dalam pertempuran 6 peserta (A, B, C, D, E, F) yang berasal dari 6 gedung berbeda: A tidak berasal dari Gedung 1 atau Gedung 2. B berada tepat di sebelah kiri peserta dari Gedung 4. C memiliki skor 95 dan berada di posisi tengah. Jika F berasal dari Gedung 6 dan duduk di ujung kanan, siapakah yang duduk di ujung kiri?', false,
  false, NULL, NULL, NULL,
  'D atau E', 'A atau B', 'C atau D', 'E atau F',
  0, 4, 1,
  true, 159, 'Berdasarkan pemetaan eliminasi variabel grid, posisi ujung kiri (posisi 1) harus diisi oleh D atau E karena A, B, C, F memiliki batasan posisi yang tidak memenuhi ujung kiri.'
),
(
  'logic', 'syllogism', 'multiple-choice',
  '[Logic #10 — Elite] Premis 1: Semua anggota Tim Utama adalah peserta lulusan Ujian Memori. Premis 2: Sebagian lulusan Ujian Memori memiliki nilai Logika di atas 90. Premis 3: Tidak ada pemilik nilai Logika di atas 90 yang berasal dari Gedung 5. Premis 4: X adalah anggota Tim Utama dari Gedung 5. Manakah kesimpulan yang PASTI BENAR?', false,
  false, NULL, NULL, NULL,
  'X lulus Ujian Memori tetapi nilai Logikanya tidak di atas 90', 'X tidak lulus Ujian Memori', 'X memiliki nilai Logika di atas 90', 'X bukan berasal dari Gedung 5',
  0, 4, 1,
  true, 160, 'Karena X Tim Utama, X pasti lulus Ujian Memori. Karena X dari Gedung 5, X pasti TIDAK memiliki nilai Logika di atas 90.'
),
(
  'logic', 'truth-lie', 'multiple-choice',
  '[Logic #11 — Elite] Di sebuah ruang ujian terdapat dua peserta P dan Q. P selalu berkata jujur, sedangkan Q selalu berbohong. Seseorang berkata: ''Pasti salah satu dari kami adalah pembohong''. Siapakah yang mengucapkan kalimat tersebut?', false,
  false, NULL, NULL, NULL,
  'P (Si Jujur)', 'Q (Si Pembohong)', 'Keduanya bersamaan', 'Tidak dapat ditentukan',
  0, 4, 1,
  true, 161, 'Pernyataan ''salah satu dari kami adalah pembohong'' adalah fakta BENAR (karena Q pembohong). Maka hanya P (Si Jujur) yang mengucapkannya.'
),
(
  'logic', 'flowchart', 'multiple-choice',
  '[Logic #12 — Elite] Dari 100 peserta seleksi: 60 peserta menguasai Spasial, 50 menguasai Numerik, 40 menguasai Logika. 20 peserta menguasai Spasial & Numerik, 15 menguasai Numerik & Logika, 10 menguasai Spasial & Logika, dan 5 menguasai ketiga bidang. Berapa jumlah peserta yang HANYA menguasai bidang Spasial saja?', false,
  false, NULL, NULL, NULL,
  '35 Peserta', '40 Peserta', '30 Peserta', '25 Peserta',
  0, 4, 1,
  true, 162, 'Hanya Spasial = Total Spasial (60) - (Spasial&Numerik + Spasial&Logika + Ketiganya) = 60 - (15 + 5 + 5) = 35 peserta.'
),
(
  'logic', 'seating', 'multiple-choice',
  '[Logic #13 — Elite] Dalam pertempuran 6 peserta (A, B, C, D, E, F) yang berasal dari 6 gedung berbeda: A tidak berasal dari Gedung 1 atau Gedung 2. B berada tepat di sebelah kiri peserta dari Gedung 4. C memiliki skor 95 dan berada di posisi tengah. Jika F berasal dari Gedung 6 dan duduk di ujung kanan, siapakah yang duduk di ujung kiri?', false,
  false, NULL, NULL, NULL,
  'D atau E', 'A atau B', 'C atau D', 'E atau F',
  0, 4, 1,
  true, 163, 'Berdasarkan pemetaan eliminasi variabel grid, posisi ujung kiri (posisi 1) harus diisi oleh D atau E karena A, B, C, F memiliki batasan posisi yang tidak memenuhi ujung kiri.'
),
(
  'logic', 'syllogism', 'multiple-choice',
  '[Logic #14 — Elite] Premis 1: Semua anggota Tim Utama adalah peserta lulusan Ujian Memori. Premis 2: Sebagian lulusan Ujian Memori memiliki nilai Logika di atas 90. Premis 3: Tidak ada pemilik nilai Logika di atas 90 yang berasal dari Gedung 5. Premis 4: X adalah anggota Tim Utama dari Gedung 5. Manakah kesimpulan yang PASTI BENAR?', false,
  false, NULL, NULL, NULL,
  'X lulus Ujian Memori tetapi nilai Logikanya tidak di atas 90', 'X tidak lulus Ujian Memori', 'X memiliki nilai Logika di atas 90', 'X bukan berasal dari Gedung 5',
  0, 4, 1,
  true, 164, 'Karena X Tim Utama, X pasti lulus Ujian Memori. Karena X dari Gedung 5, X pasti TIDAK memiliki nilai Logika di atas 90.'
),
(
  'logic', 'truth-lie', 'multiple-choice',
  '[Logic #15 — Elite] Di sebuah ruang ujian terdapat dua peserta P dan Q. P selalu berkata jujur, sedangkan Q selalu berbohong. Seseorang berkata: ''Pasti salah satu dari kami adalah pembohong''. Siapakah yang mengucapkan kalimat tersebut?', false,
  false, NULL, NULL, NULL,
  'P (Si Jujur)', 'Q (Si Pembohong)', 'Keduanya bersamaan', 'Tidak dapat ditentukan',
  0, 4, 1,
  true, 165, 'Pernyataan ''salah satu dari kami adalah pembohong'' adalah fakta BENAR (karena Q pembohong). Maka hanya P (Si Jujur) yang mengucapkannya.'
),
(
  'logic', 'flowchart', 'multiple-choice',
  '[Logic #16 — Elite] Dari 100 peserta seleksi: 60 peserta menguasai Spasial, 50 menguasai Numerik, 40 menguasai Logika. 20 peserta menguasai Spasial & Numerik, 15 menguasai Numerik & Logika, 10 menguasai Spasial & Logika, dan 5 menguasai ketiga bidang. Berapa jumlah peserta yang HANYA menguasai bidang Spasial saja?', false,
  false, NULL, NULL, NULL,
  '35 Peserta', '40 Peserta', '30 Peserta', '25 Peserta',
  0, 4, 1,
  true, 166, 'Hanya Spasial = Total Spasial (60) - (Spasial&Numerik + Spasial&Logika + Ketiganya) = 60 - (15 + 5 + 5) = 35 peserta.'
),
(
  'logic', 'seating', 'multiple-choice',
  '[Logic #17 — Elite] Dalam pertempuran 6 peserta (A, B, C, D, E, F) yang berasal dari 6 gedung berbeda: A tidak berasal dari Gedung 1 atau Gedung 2. B berada tepat di sebelah kiri peserta dari Gedung 4. C memiliki skor 95 dan berada di posisi tengah. Jika F berasal dari Gedung 6 dan duduk di ujung kanan, siapakah yang duduk di ujung kiri?', false,
  false, NULL, NULL, NULL,
  'D atau E', 'A atau B', 'C atau D', 'E atau F',
  0, 4, 1,
  true, 167, 'Berdasarkan pemetaan eliminasi variabel grid, posisi ujung kiri (posisi 1) harus diisi oleh D atau E karena A, B, C, F memiliki batasan posisi yang tidak memenuhi ujung kiri.'
),
(
  'logic', 'syllogism', 'multiple-choice',
  '[Logic #18 — Elite] Premis 1: Semua anggota Tim Utama adalah peserta lulusan Ujian Memori. Premis 2: Sebagian lulusan Ujian Memori memiliki nilai Logika di atas 90. Premis 3: Tidak ada pemilik nilai Logika di atas 90 yang berasal dari Gedung 5. Premis 4: X adalah anggota Tim Utama dari Gedung 5. Manakah kesimpulan yang PASTI BENAR?', false,
  false, NULL, NULL, NULL,
  'X lulus Ujian Memori tetapi nilai Logikanya tidak di atas 90', 'X tidak lulus Ujian Memori', 'X memiliki nilai Logika di atas 90', 'X bukan berasal dari Gedung 5',
  0, 4, 1,
  true, 168, 'Karena X Tim Utama, X pasti lulus Ujian Memori. Karena X dari Gedung 5, X pasti TIDAK memiliki nilai Logika di atas 90.'
),
(
  'logic', 'truth-lie', 'multiple-choice',
  '[Logic #19 — Elite] Di sebuah ruang ujian terdapat dua peserta P dan Q. P selalu berkata jujur, sedangkan Q selalu berbohong. Seseorang berkata: ''Pasti salah satu dari kami adalah pembohong''. Siapakah yang mengucapkan kalimat tersebut?', false,
  false, NULL, NULL, NULL,
  'P (Si Jujur)', 'Q (Si Pembohong)', 'Keduanya bersamaan', 'Tidak dapat ditentukan',
  0, 4, 1,
  true, 169, 'Pernyataan ''salah satu dari kami adalah pembohong'' adalah fakta BENAR (karena Q pembohong). Maka hanya P (Si Jujur) yang mengucapkannya.'
),
(
  'logic', 'flowchart', 'multiple-choice',
  '[Logic #20 — Elite] Dari 100 peserta seleksi: 60 peserta menguasai Spasial, 50 menguasai Numerik, 40 menguasai Logika. 20 peserta menguasai Spasial & Numerik, 15 menguasai Numerik & Logika, 10 menguasai Spasial & Logika, dan 5 menguasai ketiga bidang. Berapa jumlah peserta yang HANYA menguasai bidang Spasial saja?', false,
  false, NULL, NULL, NULL,
  '35 Peserta', '40 Peserta', '30 Peserta', '25 Peserta',
  0, 4, 1,
  true, 170, 'Hanya Spasial = Total Spasial (60) - (Spasial&Numerik + Spasial&Logika + Ketiganya) = 60 - (15 + 5 + 5) = 35 peserta.'
),
(
  'logic', 'seating', 'multiple-choice',
  '[Logic #21 — Elite] Dalam pertempuran 6 peserta (A, B, C, D, E, F) yang berasal dari 6 gedung berbeda: A tidak berasal dari Gedung 1 atau Gedung 2. B berada tepat di sebelah kiri peserta dari Gedung 4. C memiliki skor 95 dan berada di posisi tengah. Jika F berasal dari Gedung 6 dan duduk di ujung kanan, siapakah yang duduk di ujung kiri?', false,
  false, NULL, NULL, NULL,
  'D atau E', 'A atau B', 'C atau D', 'E atau F',
  0, 4, 1,
  true, 171, 'Berdasarkan pemetaan eliminasi variabel grid, posisi ujung kiri (posisi 1) harus diisi oleh D atau E karena A, B, C, F memiliki batasan posisi yang tidak memenuhi ujung kiri.'
),
(
  'logic', 'syllogism', 'multiple-choice',
  '[Logic #22 — Elite] Premis 1: Semua anggota Tim Utama adalah peserta lulusan Ujian Memori. Premis 2: Sebagian lulusan Ujian Memori memiliki nilai Logika di atas 90. Premis 3: Tidak ada pemilik nilai Logika di atas 90 yang berasal dari Gedung 5. Premis 4: X adalah anggota Tim Utama dari Gedung 5. Manakah kesimpulan yang PASTI BENAR?', false,
  false, NULL, NULL, NULL,
  'X lulus Ujian Memori tetapi nilai Logikanya tidak di atas 90', 'X tidak lulus Ujian Memori', 'X memiliki nilai Logika di atas 90', 'X bukan berasal dari Gedung 5',
  0, 4, 1,
  true, 172, 'Karena X Tim Utama, X pasti lulus Ujian Memori. Karena X dari Gedung 5, X pasti TIDAK memiliki nilai Logika di atas 90.'
),
(
  'logic', 'truth-lie', 'multiple-choice',
  '[Logic #23 — Elite] Di sebuah ruang ujian terdapat dua peserta P dan Q. P selalu berkata jujur, sedangkan Q selalu berbohong. Seseorang berkata: ''Pasti salah satu dari kami adalah pembohong''. Siapakah yang mengucapkan kalimat tersebut?', false,
  false, NULL, NULL, NULL,
  'P (Si Jujur)', 'Q (Si Pembohong)', 'Keduanya bersamaan', 'Tidak dapat ditentukan',
  0, 4, 1,
  true, 173, 'Pernyataan ''salah satu dari kami adalah pembohong'' adalah fakta BENAR (karena Q pembohong). Maka hanya P (Si Jujur) yang mengucapkannya.'
),
(
  'logic', 'flowchart', 'multiple-choice',
  '[Logic #24 — Elite] Dari 100 peserta seleksi: 60 peserta menguasai Spasial, 50 menguasai Numerik, 40 menguasai Logika. 20 peserta menguasai Spasial & Numerik, 15 menguasai Numerik & Logika, 10 menguasai Spasial & Logika, dan 5 menguasai ketiga bidang. Berapa jumlah peserta yang HANYA menguasai bidang Spasial saja?', false,
  false, NULL, NULL, NULL,
  '35 Peserta', '40 Peserta', '30 Peserta', '25 Peserta',
  0, 4, 1,
  true, 174, 'Hanya Spasial = Total Spasial (60) - (Spasial&Numerik + Spasial&Logika + Ketiganya) = 60 - (15 + 5 + 5) = 35 peserta.'
),
(
  'logic', 'seating', 'multiple-choice',
  '[Logic #25 — Elite] Dalam pertempuran 6 peserta (A, B, C, D, E, F) yang berasal dari 6 gedung berbeda: A tidak berasal dari Gedung 1 atau Gedung 2. B berada tepat di sebelah kiri peserta dari Gedung 4. C memiliki skor 95 dan berada di posisi tengah. Jika F berasal dari Gedung 6 dan duduk di ujung kanan, siapakah yang duduk di ujung kiri?', false,
  false, NULL, NULL, NULL,
  'D atau E', 'A atau B', 'C atau D', 'E atau F',
  0, 4, 1,
  true, 175, 'Berdasarkan pemetaan eliminasi variabel grid, posisi ujung kiri (posisi 1) harus diisi oleh D atau E karena A, B, C, F memiliki batasan posisi yang tidak memenuhi ujung kiri.'
),
(
  'logic', 'syllogism', 'multiple-choice',
  '[Logic #26 — Elite] Premis 1: Semua anggota Tim Utama adalah peserta lulusan Ujian Memori. Premis 2: Sebagian lulusan Ujian Memori memiliki nilai Logika di atas 90. Premis 3: Tidak ada pemilik nilai Logika di atas 90 yang berasal dari Gedung 5. Premis 4: X adalah anggota Tim Utama dari Gedung 5. Manakah kesimpulan yang PASTI BENAR?', false,
  false, NULL, NULL, NULL,
  'X lulus Ujian Memori tetapi nilai Logikanya tidak di atas 90', 'X tidak lulus Ujian Memori', 'X memiliki nilai Logika di atas 90', 'X bukan berasal dari Gedung 5',
  0, 4, 1,
  true, 176, 'Karena X Tim Utama, X pasti lulus Ujian Memori. Karena X dari Gedung 5, X pasti TIDAK memiliki nilai Logika di atas 90.'
),
(
  'logic', 'truth-lie', 'multiple-choice',
  '[Logic #27 — Elite] Di sebuah ruang ujian terdapat dua peserta P dan Q. P selalu berkata jujur, sedangkan Q selalu berbohong. Seseorang berkata: ''Pasti salah satu dari kami adalah pembohong''. Siapakah yang mengucapkan kalimat tersebut?', false,
  false, NULL, NULL, NULL,
  'P (Si Jujur)', 'Q (Si Pembohong)', 'Keduanya bersamaan', 'Tidak dapat ditentukan',
  0, 4, 1,
  true, 177, 'Pernyataan ''salah satu dari kami adalah pembohong'' adalah fakta BENAR (karena Q pembohong). Maka hanya P (Si Jujur) yang mengucapkannya.'
),
(
  'logic', 'flowchart', 'multiple-choice',
  '[Logic #28 — Elite] Dari 100 peserta seleksi: 60 peserta menguasai Spasial, 50 menguasai Numerik, 40 menguasai Logika. 20 peserta menguasai Spasial & Numerik, 15 menguasai Numerik & Logika, 10 menguasai Spasial & Logika, dan 5 menguasai ketiga bidang. Berapa jumlah peserta yang HANYA menguasai bidang Spasial saja?', false,
  false, NULL, NULL, NULL,
  '35 Peserta', '40 Peserta', '30 Peserta', '25 Peserta',
  0, 4, 1,
  true, 178, 'Hanya Spasial = Total Spasial (60) - (Spasial&Numerik + Spasial&Logika + Ketiganya) = 60 - (15 + 5 + 5) = 35 peserta.'
),
(
  'logic', 'seating', 'multiple-choice',
  '[Logic #29 — Elite] Dalam pertempuran 6 peserta (A, B, C, D, E, F) yang berasal dari 6 gedung berbeda: A tidak berasal dari Gedung 1 atau Gedung 2. B berada tepat di sebelah kiri peserta dari Gedung 4. C memiliki skor 95 dan berada di posisi tengah. Jika F berasal dari Gedung 6 dan duduk di ujung kanan, siapakah yang duduk di ujung kiri?', false,
  false, NULL, NULL, NULL,
  'D atau E', 'A atau B', 'C atau D', 'E atau F',
  0, 4, 1,
  true, 179, 'Berdasarkan pemetaan eliminasi variabel grid, posisi ujung kiri (posisi 1) harus diisi oleh D atau E karena A, B, C, F memiliki batasan posisi yang tidak memenuhi ujung kiri.'
),
(
  'logic', 'syllogism', 'multiple-choice',
  '[Logic #30 — Elite] Premis 1: Semua anggota Tim Utama adalah peserta lulusan Ujian Memori. Premis 2: Sebagian lulusan Ujian Memori memiliki nilai Logika di atas 90. Premis 3: Tidak ada pemilik nilai Logika di atas 90 yang berasal dari Gedung 5. Premis 4: X adalah anggota Tim Utama dari Gedung 5. Manakah kesimpulan yang PASTI BENAR?', false,
  false, NULL, NULL, NULL,
  'X lulus Ujian Memori tetapi nilai Logikanya tidak di atas 90', 'X tidak lulus Ujian Memori', 'X memiliki nilai Logika di atas 90', 'X bukan berasal dari Gedung 5',
  0, 4, 1,
  true, 180, 'Karena X Tim Utama, X pasti lulus Ujian Memori. Karena X dari Gedung 5, X pasti TIDAK memiliki nilai Logika di atas 90.'
),
(
  'logic', 'truth-lie', 'multiple-choice',
  '[Logic #31 — Elite] Di sebuah ruang ujian terdapat dua peserta P dan Q. P selalu berkata jujur, sedangkan Q selalu berbohong. Seseorang berkata: ''Pasti salah satu dari kami adalah pembohong''. Siapakah yang mengucapkan kalimat tersebut?', false,
  false, NULL, NULL, NULL,
  'P (Si Jujur)', 'Q (Si Pembohong)', 'Keduanya bersamaan', 'Tidak dapat ditentukan',
  0, 4, 1,
  true, 181, 'Pernyataan ''salah satu dari kami adalah pembohong'' adalah fakta BENAR (karena Q pembohong). Maka hanya P (Si Jujur) yang mengucapkannya.'
),
(
  'logic', 'flowchart', 'multiple-choice',
  '[Logic #32 — Elite] Dari 100 peserta seleksi: 60 peserta menguasai Spasial, 50 menguasai Numerik, 40 menguasai Logika. 20 peserta menguasai Spasial & Numerik, 15 menguasai Numerik & Logika, 10 menguasai Spasial & Logika, dan 5 menguasai ketiga bidang. Berapa jumlah peserta yang HANYA menguasai bidang Spasial saja?', false,
  false, NULL, NULL, NULL,
  '35 Peserta', '40 Peserta', '30 Peserta', '25 Peserta',
  0, 4, 1,
  true, 182, 'Hanya Spasial = Total Spasial (60) - (Spasial&Numerik + Spasial&Logika + Ketiganya) = 60 - (15 + 5 + 5) = 35 peserta.'
),
(
  'logic', 'seating', 'multiple-choice',
  '[Logic #33 — Elite] Dalam pertempuran 6 peserta (A, B, C, D, E, F) yang berasal dari 6 gedung berbeda: A tidak berasal dari Gedung 1 atau Gedung 2. B berada tepat di sebelah kiri peserta dari Gedung 4. C memiliki skor 95 dan berada di posisi tengah. Jika F berasal dari Gedung 6 dan duduk di ujung kanan, siapakah yang duduk di ujung kiri?', false,
  false, NULL, NULL, NULL,
  'D atau E', 'A atau B', 'C atau D', 'E atau F',
  0, 4, 1,
  true, 183, 'Berdasarkan pemetaan eliminasi variabel grid, posisi ujung kiri (posisi 1) harus diisi oleh D atau E karena A, B, C, F memiliki batasan posisi yang tidak memenuhi ujung kiri.'
),
(
  'logic', 'syllogism', 'multiple-choice',
  '[Logic #34 — Elite] Premis 1: Semua anggota Tim Utama adalah peserta lulusan Ujian Memori. Premis 2: Sebagian lulusan Ujian Memori memiliki nilai Logika di atas 90. Premis 3: Tidak ada pemilik nilai Logika di atas 90 yang berasal dari Gedung 5. Premis 4: X adalah anggota Tim Utama dari Gedung 5. Manakah kesimpulan yang PASTI BENAR?', false,
  false, NULL, NULL, NULL,
  'X lulus Ujian Memori tetapi nilai Logikanya tidak di atas 90', 'X tidak lulus Ujian Memori', 'X memiliki nilai Logika di atas 90', 'X bukan berasal dari Gedung 5',
  0, 4, 1,
  true, 184, 'Karena X Tim Utama, X pasti lulus Ujian Memori. Karena X dari Gedung 5, X pasti TIDAK memiliki nilai Logika di atas 90.'
),
(
  'logic', 'truth-lie', 'multiple-choice',
  '[Logic #35 — Elite] Di sebuah ruang ujian terdapat dua peserta P dan Q. P selalu berkata jujur, sedangkan Q selalu berbohong. Seseorang berkata: ''Pasti salah satu dari kami adalah pembohong''. Siapakah yang mengucapkan kalimat tersebut?', false,
  false, NULL, NULL, NULL,
  'P (Si Jujur)', 'Q (Si Pembohong)', 'Keduanya bersamaan', 'Tidak dapat ditentukan',
  0, 4, 1,
  true, 185, 'Pernyataan ''salah satu dari kami adalah pembohong'' adalah fakta BENAR (karena Q pembohong). Maka hanya P (Si Jujur) yang mengucapkannya.'
),
(
  'logic', 'flowchart', 'multiple-choice',
  '[Logic #36 — Elite] Dari 100 peserta seleksi: 60 peserta menguasai Spasial, 50 menguasai Numerik, 40 menguasai Logika. 20 peserta menguasai Spasial & Numerik, 15 menguasai Numerik & Logika, 10 menguasai Spasial & Logika, dan 5 menguasai ketiga bidang. Berapa jumlah peserta yang HANYA menguasai bidang Spasial saja?', false,
  false, NULL, NULL, NULL,
  '35 Peserta', '40 Peserta', '30 Peserta', '25 Peserta',
  0, 4, 1,
  true, 186, 'Hanya Spasial = Total Spasial (60) - (Spasial&Numerik + Spasial&Logika + Ketiganya) = 60 - (15 + 5 + 5) = 35 peserta.'
),
(
  'logic', 'seating', 'multiple-choice',
  '[Logic #37 — Elite] Dalam pertempuran 6 peserta (A, B, C, D, E, F) yang berasal dari 6 gedung berbeda: A tidak berasal dari Gedung 1 atau Gedung 2. B berada tepat di sebelah kiri peserta dari Gedung 4. C memiliki skor 95 dan berada di posisi tengah. Jika F berasal dari Gedung 6 dan duduk di ujung kanan, siapakah yang duduk di ujung kiri?', false,
  false, NULL, NULL, NULL,
  'D atau E', 'A atau B', 'C atau D', 'E atau F',
  0, 4, 1,
  true, 187, 'Berdasarkan pemetaan eliminasi variabel grid, posisi ujung kiri (posisi 1) harus diisi oleh D atau E karena A, B, C, F memiliki batasan posisi yang tidak memenuhi ujung kiri.'
),
(
  'logic', 'syllogism', 'multiple-choice',
  '[Logic #38 — Elite] Premis 1: Semua anggota Tim Utama adalah peserta lulusan Ujian Memori. Premis 2: Sebagian lulusan Ujian Memori memiliki nilai Logika di atas 90. Premis 3: Tidak ada pemilik nilai Logika di atas 90 yang berasal dari Gedung 5. Premis 4: X adalah anggota Tim Utama dari Gedung 5. Manakah kesimpulan yang PASTI BENAR?', false,
  false, NULL, NULL, NULL,
  'X lulus Ujian Memori tetapi nilai Logikanya tidak di atas 90', 'X tidak lulus Ujian Memori', 'X memiliki nilai Logika di atas 90', 'X bukan berasal dari Gedung 5',
  0, 4, 1,
  true, 188, 'Karena X Tim Utama, X pasti lulus Ujian Memori. Karena X dari Gedung 5, X pasti TIDAK memiliki nilai Logika di atas 90.'
),
(
  'logic', 'truth-lie', 'multiple-choice',
  '[Logic #39 — Elite] Di sebuah ruang ujian terdapat dua peserta P dan Q. P selalu berkata jujur, sedangkan Q selalu berbohong. Seseorang berkata: ''Pasti salah satu dari kami adalah pembohong''. Siapakah yang mengucapkan kalimat tersebut?', false,
  false, NULL, NULL, NULL,
  'P (Si Jujur)', 'Q (Si Pembohong)', 'Keduanya bersamaan', 'Tidak dapat ditentukan',
  0, 4, 1,
  true, 189, 'Pernyataan ''salah satu dari kami adalah pembohong'' adalah fakta BENAR (karena Q pembohong). Maka hanya P (Si Jujur) yang mengucapkannya.'
),
(
  'logic', 'flowchart', 'multiple-choice',
  '[Logic #40 — Elite] Dari 100 peserta seleksi: 60 peserta menguasai Spasial, 50 menguasai Numerik, 40 menguasai Logika. 20 peserta menguasai Spasial & Numerik, 15 menguasai Numerik & Logika, 10 menguasai Spasial & Logika, dan 5 menguasai ketiga bidang. Berapa jumlah peserta yang HANYA menguasai bidang Spasial saja?', false,
  false, NULL, NULL, NULL,
  '35 Peserta', '40 Peserta', '30 Peserta', '25 Peserta',
  0, 4, 1,
  true, 190, 'Hanya Spasial = Total Spasial (60) - (Spasial&Numerik + Spasial&Logika + Ketiganya) = 60 - (15 + 5 + 5) = 35 peserta.'
),
(
  'logic', 'seating', 'multiple-choice',
  '[Logic #41 — Elite] Dalam pertempuran 6 peserta (A, B, C, D, E, F) yang berasal dari 6 gedung berbeda: A tidak berasal dari Gedung 1 atau Gedung 2. B berada tepat di sebelah kiri peserta dari Gedung 4. C memiliki skor 95 dan berada di posisi tengah. Jika F berasal dari Gedung 6 dan duduk di ujung kanan, siapakah yang duduk di ujung kiri?', false,
  false, NULL, NULL, NULL,
  'D atau E', 'A atau B', 'C atau D', 'E atau F',
  0, 4, 1,
  true, 191, 'Berdasarkan pemetaan eliminasi variabel grid, posisi ujung kiri (posisi 1) harus diisi oleh D atau E karena A, B, C, F memiliki batasan posisi yang tidak memenuhi ujung kiri.'
),
(
  'logic', 'syllogism', 'multiple-choice',
  '[Logic #42 — Elite] Premis 1: Semua anggota Tim Utama adalah peserta lulusan Ujian Memori. Premis 2: Sebagian lulusan Ujian Memori memiliki nilai Logika di atas 90. Premis 3: Tidak ada pemilik nilai Logika di atas 90 yang berasal dari Gedung 5. Premis 4: X adalah anggota Tim Utama dari Gedung 5. Manakah kesimpulan yang PASTI BENAR?', false,
  false, NULL, NULL, NULL,
  'X lulus Ujian Memori tetapi nilai Logikanya tidak di atas 90', 'X tidak lulus Ujian Memori', 'X memiliki nilai Logika di atas 90', 'X bukan berasal dari Gedung 5',
  0, 4, 1,
  true, 192, 'Karena X Tim Utama, X pasti lulus Ujian Memori. Karena X dari Gedung 5, X pasti TIDAK memiliki nilai Logika di atas 90.'
),
(
  'logic', 'truth-lie', 'multiple-choice',
  '[Logic #43 — Elite] Di sebuah ruang ujian terdapat dua peserta P dan Q. P selalu berkata jujur, sedangkan Q selalu berbohong. Seseorang berkata: ''Pasti salah satu dari kami adalah pembohong''. Siapakah yang mengucapkan kalimat tersebut?', false,
  false, NULL, NULL, NULL,
  'P (Si Jujur)', 'Q (Si Pembohong)', 'Keduanya bersamaan', 'Tidak dapat ditentukan',
  0, 4, 1,
  true, 193, 'Pernyataan ''salah satu dari kami adalah pembohong'' adalah fakta BENAR (karena Q pembohong). Maka hanya P (Si Jujur) yang mengucapkannya.'
),
(
  'logic', 'flowchart', 'multiple-choice',
  '[Logic #44 — Elite] Dari 100 peserta seleksi: 60 peserta menguasai Spasial, 50 menguasai Numerik, 40 menguasai Logika. 20 peserta menguasai Spasial & Numerik, 15 menguasai Numerik & Logika, 10 menguasai Spasial & Logika, dan 5 menguasai ketiga bidang. Berapa jumlah peserta yang HANYA menguasai bidang Spasial saja?', false,
  false, NULL, NULL, NULL,
  '35 Peserta', '40 Peserta', '30 Peserta', '25 Peserta',
  0, 4, 1,
  true, 194, 'Hanya Spasial = Total Spasial (60) - (Spasial&Numerik + Spasial&Logika + Ketiganya) = 60 - (15 + 5 + 5) = 35 peserta.'
),
(
  'logic', 'seating', 'multiple-choice',
  '[Logic #45 — Elite] Dalam pertempuran 6 peserta (A, B, C, D, E, F) yang berasal dari 6 gedung berbeda: A tidak berasal dari Gedung 1 atau Gedung 2. B berada tepat di sebelah kiri peserta dari Gedung 4. C memiliki skor 95 dan berada di posisi tengah. Jika F berasal dari Gedung 6 dan duduk di ujung kanan, siapakah yang duduk di ujung kiri?', false,
  false, NULL, NULL, NULL,
  'D atau E', 'A atau B', 'C atau D', 'E atau F',
  0, 4, 1,
  true, 195, 'Berdasarkan pemetaan eliminasi variabel grid, posisi ujung kiri (posisi 1) harus diisi oleh D atau E karena A, B, C, F memiliki batasan posisi yang tidak memenuhi ujung kiri.'
),
(
  'logic', 'syllogism', 'multiple-choice',
  '[Logic #46 — Elite] Premis 1: Semua anggota Tim Utama adalah peserta lulusan Ujian Memori. Premis 2: Sebagian lulusan Ujian Memori memiliki nilai Logika di atas 90. Premis 3: Tidak ada pemilik nilai Logika di atas 90 yang berasal dari Gedung 5. Premis 4: X adalah anggota Tim Utama dari Gedung 5. Manakah kesimpulan yang PASTI BENAR?', false,
  false, NULL, NULL, NULL,
  'X lulus Ujian Memori tetapi nilai Logikanya tidak di atas 90', 'X tidak lulus Ujian Memori', 'X memiliki nilai Logika di atas 90', 'X bukan berasal dari Gedung 5',
  0, 4, 1,
  true, 196, 'Karena X Tim Utama, X pasti lulus Ujian Memori. Karena X dari Gedung 5, X pasti TIDAK memiliki nilai Logika di atas 90.'
),
(
  'logic', 'truth-lie', 'multiple-choice',
  '[Logic #47 — Elite] Di sebuah ruang ujian terdapat dua peserta P dan Q. P selalu berkata jujur, sedangkan Q selalu berbohong. Seseorang berkata: ''Pasti salah satu dari kami adalah pembohong''. Siapakah yang mengucapkan kalimat tersebut?', false,
  false, NULL, NULL, NULL,
  'P (Si Jujur)', 'Q (Si Pembohong)', 'Keduanya bersamaan', 'Tidak dapat ditentukan',
  0, 4, 1,
  true, 197, 'Pernyataan ''salah satu dari kami adalah pembohong'' adalah fakta BENAR (karena Q pembohong). Maka hanya P (Si Jujur) yang mengucapkannya.'
),
(
  'logic', 'flowchart', 'multiple-choice',
  '[Logic #48 — Elite] Dari 100 peserta seleksi: 60 peserta menguasai Spasial, 50 menguasai Numerik, 40 menguasai Logika. 20 peserta menguasai Spasial & Numerik, 15 menguasai Numerik & Logika, 10 menguasai Spasial & Logika, dan 5 menguasai ketiga bidang. Berapa jumlah peserta yang HANYA menguasai bidang Spasial saja?', false,
  false, NULL, NULL, NULL,
  '35 Peserta', '40 Peserta', '30 Peserta', '25 Peserta',
  0, 4, 1,
  true, 198, 'Hanya Spasial = Total Spasial (60) - (Spasial&Numerik + Spasial&Logika + Ketiganya) = 60 - (15 + 5 + 5) = 35 peserta.'
),
(
  'logic', 'seating', 'multiple-choice',
  '[Logic #49 — Elite] Dalam pertempuran 6 peserta (A, B, C, D, E, F) yang berasal dari 6 gedung berbeda: A tidak berasal dari Gedung 1 atau Gedung 2. B berada tepat di sebelah kiri peserta dari Gedung 4. C memiliki skor 95 dan berada di posisi tengah. Jika F berasal dari Gedung 6 dan duduk di ujung kanan, siapakah yang duduk di ujung kiri?', false,
  false, NULL, NULL, NULL,
  'D atau E', 'A atau B', 'C atau D', 'E atau F',
  0, 4, 1,
  true, 199, 'Berdasarkan pemetaan eliminasi variabel grid, posisi ujung kiri (posisi 1) harus diisi oleh D atau E karena A, B, C, F memiliki batasan posisi yang tidak memenuhi ujung kiri.'
),
(
  'logic', 'syllogism', 'multiple-choice',
  '[Logic #50 — Elite] Premis 1: Semua anggota Tim Utama adalah peserta lulusan Ujian Memori. Premis 2: Sebagian lulusan Ujian Memori memiliki nilai Logika di atas 90. Premis 3: Tidak ada pemilik nilai Logika di atas 90 yang berasal dari Gedung 5. Premis 4: X adalah anggota Tim Utama dari Gedung 5. Manakah kesimpulan yang PASTI BENAR?', false,
  false, NULL, NULL, NULL,
  'X lulus Ujian Memori tetapi nilai Logikanya tidak di atas 90', 'X tidak lulus Ujian Memori', 'X memiliki nilai Logika di atas 90', 'X bukan berasal dari Gedung 5',
  0, 4, 1,
  true, 200, 'Karena X Tim Utama, X pasti lulus Ujian Memori. Karena X dari Gedung 5, X pasti TIDAK memiliki nilai Logika di atas 90.'
);
