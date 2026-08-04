import json

def generate_questions():
    questions = []

    # SVG VISUAL DIAGRAMS FOR MEMORY OBS_TEXT ONLY (DISAPPEARS AFTER TIMER)
    svg_denah_4x4 = """<div class='memory-svg-wrapper' style='text-align:center; margin: 15px auto;'><svg width='320' height='320' viewBox='0 0 320 320' style='background:#0F141F; border:2px solid #FFC837; border-radius:12px;'><g stroke='rgba(255,255,255,0.15)' stroke-width='2'><line x1='80' y1='0' x2='80' y2='320'/><line x1='160' y1='0' x2='160' y2='320'/><line x1='240' y1='0' x2='240' y2='320'/><line x1='0' y1='80' x2='320' y2='80'/><line x1='0' y1='160' x2='320' y2='160'/><line x1='0' y1='240' x2='320' y2='240'/></g><rect x='85' y='85' width='70' height='70' fill='#E50914' rx='8'/><text x='120' y='128' fill='#FFF' font-family='sans-serif' font-size='12' font-weight='bold' text-anchor='middle'>Server (B2)</text><rect x='165' y='245' width='70' height='70' fill='#38BDF8' rx='8'/><text x='200' y='288' fill='#FFF' font-family='sans-serif' font-size='11' font-weight='bold' text-anchor='middle'>Komputer (C4)</text><path d='M 290 30 L 300 50 L 290 45 L 280 50 Z' fill='#FFC837'/><text x='290' y='25' fill='#FFC837' font-size='12' text-anchor='middle' font-weight='bold'>U</text></svg></div>"""

    svg_matriks_warna = """<div class='memory-svg-wrapper' style='text-align:center; margin: 15px auto;'><svg width='280' height='280' viewBox='0 0 300 300' style='background:#07090E; border:2px solid #E50914; border-radius:12px;'><rect x='10' y='10' width='80' height='80' fill='#E50914' rx='8'/><text x='50' y='58' fill='#FFF' font-size='22' font-weight='bold' text-anchor='middle'>7</text><rect x='110' y='10' width='80' height='80' fill='#38BDF8' rx='8'/><text x='150' y='58' fill='#FFF' font-size='22' font-weight='bold' text-anchor='middle'>4</text><rect x='210' y='10' width='80' height='80' fill='#34D399' rx='8'/><text x='250' y='58' fill='#FFF' font-size='22' font-weight='bold' text-anchor='middle'>9</text><rect x='10' y='110' width='80' height='80' fill='#A78BFA' rx='8'/><text x='50' y='158' fill='#FFF' font-size='22' font-weight='bold' text-anchor='middle'>2</text><rect x='110' y='110' width='80' height='80' fill='#FB923C' rx='8'/><text x='150' y='158' fill='#FFF' font-size='22' font-weight='bold' text-anchor='middle'>8</text><rect x='210' y='110' width='80' height='80' fill='#E50914' rx='8'/><text x='250' y='158' fill='#FFF' font-size='22' font-weight='bold' text-anchor='middle'>5</text><rect x='10' y='210' width='80' height='80' fill='#38BDF8' rx='8'/><text x='50' y='258' fill='#FFF' font-size='22' font-weight='bold' text-anchor='middle'>3</text><rect x='110' y='210' width='80' height='80' fill='#34D399' rx='8'/><text x='150' y='258' fill='#FFF' font-size='22' font-weight='bold' text-anchor='middle'>6</text><rect x='210' y='210' width='80' height='80' fill='#FB923C' rx='8'/><text x='250' y='258' fill='#FFF' font-size='22' font-weight='bold' text-anchor='middle'>1</text></svg></div>"""

    media_kode_seri = "<div style='font-size:24px; font-family:monospace; color:#FFC837; text-align:center; padding:15px; background:#000; border-radius:8px; border:1px solid #E50914;'>COD3-98X7-M2P9</div>"

    media_pasal_aturan = "<div style='padding:15px; background:rgba(229,9,20,0.1); border:1px solid #FFC837; border-radius:8px; color:#E2E8F0; line-height:1.6;'>PASAL 4 AYAT 2: Pelanggaran kategori B di Gedung 1 berakibat denda 20 poin. Namun jika terjadi di Gedung 3 pada hari Selasa, denda mendapat diskon 25%. Batas maksimal akumulasi denda adalah 50 poin per semester.</div>"

    # MEMORY MEDIA GROUPS (10 Groups x 5 Questions = 50 Memory Questions)
    # Group 1: Denah 4x4 (5 soal menginduk ke 1 media denah)
    # Group 2: Matriks 3x3 (5 soal menginduk ke 1 media matriks)
    # Group 3: Kode Seri (5 soal menginduk ke 1 media kode)
    # Group 4: Teks Aturan (5 soal menginduk ke 1 media aturan)

    memory_group_templates = [
        # GROUP 1: DENAH 4x4
        {
            "group_name": "denah-4x4-gedung3",
            "obs_text": svg_denah_4x4,
            "obs_duration": 10,
            "sub_questions": [
                ("Berdasarkan denah 4x4 yang telah dihafalkan, di koordinat manakah posisi Ruang Server berada?", ["B2", "C4", "A1", "D3"], 0, "Ruang Server berada di koordinat B2."),
                ("Ruangan apakah yang terletak di koordinat C4 pada denah?", ["Ruang Komputer", "Ruang Server", "Ruang Pengawas", "Gudang Utama"], 0, "Ruang Komputer terletak di koordinat C4."),
                ("Jika denah diputar 90° searah jarum jam, manakah posisi relatif Ruang Server terhadap Ruang Komputer?", ["2 Langkah Barat, 2 Langkah Selatan", "2 Langkah Utara, 2 Langkah Timur", "1 Langkah Selatan, 2 Langkah Timur", "2 Langkah Timur, 1 Langkah Utara"], 0, "Rotasi 90° searah jarum jam mengubah koordinat relatif dari Timur-Utara menjadi Barat-Selatan."),
                ("Warna apakah yang digunakan untuk menandai blok Ruang Komputer pada denah?", ["Biru Muda (#38BDF8)", "Merah (#E50914)", "Emas (#FFC837)", "Hijau (#34D399)"], 0, "Ruang Komputer diwarnai Biru Muda (#38BDF8)."),
                ("Di sudut manakah penunjuk Arah Mata Angin Utama (U) berada pada gambar denah?", ["Sudut Kanan Atas", "Sudut Kiri Atas", "Sudut Kanan Bawah", "Sudut Kiri Bawah"], 0, "Penunjuk Mata Angin U terletak di sudut kanan atas denah.")
            ]
        },
        # GROUP 2: MATRIKS WARNA & ANGKA
        {
            "group_name": "matriks-3x3-warna",
            "obs_text": svg_matriks_warna,
            "obs_duration": 10,
            "sub_questions": [
                ("Berdasarkan matriks 3x3 yang telah dihafalkan, berapakah angka yang berada di pusat tengah matriks (baris 2, kolom 2)?", ["8", "7", "5", "6"], 0, "Angka di pusat tengah (baris 2, kolom 2) adalah 8."),
                ("Warna apakah yang melatari angka 7 di sudut kiri atas (baris 1, kolom 1)?", ["Merah", "Biru", "Hijau", "Oranye"], 0, "Angka 7 di baris 1 kolom 1 melatarbelakangkan warna Merah."),
                ("Berapakah hasil penjumlahan angka berlatar warna Merah pada baris ke-1 dan baris ke-2?", ["12 Poin (7 + 5)", "10 Poin", "15 Poin", "14 Poin"], 0, "Angka Merah di baris 1 adalah 7 dan di baris 2 adalah 5. Maka 7 + 5 = 12."),
                ("Berapakah jumlah total angka berlatar warna Hijau pada seluruh matriks?", ["15 Poin (9 + 6)", "12 Poin", "18 Poin", "10 Poin"], 0, "Angka Hijau adalah 9 (baris 1) dan 6 (baris 3). Total = 9 + 6 = 15."),
                ("Warna apakah yang melatari angka 1 pada sudut kanan bawah (baris 3, kolom 3)?", ["Oranye", "Merah", "Ungu", "Biru"], 0, "Angka 1 di sudut kanan bawah melatarbelakangkan warna Oranye.")
            ]
        },
        # GROUP 3: KODE SERI ALFANUMERIK
        {
            "group_name": "kode-seri-12digit",
            "obs_text": media_kode_seri,
            "obs_duration": 10,
            "sub_questions": [
                ("Berdasarkan kode seri 12 digit yang telah dihafalkan, apakah karakter ke-5, ke-8, dan ke-11?", ["9, 7, P", "3, X, 2", "-, 7, P", "9, X, 9"], 0, "Karakter ke-5 adalah '9', ke-8 adalah '7', dan ke-11 adalah 'P'."),
                ("Berapakah jumlah digit angka (numerik) yang terdapat dalam kode seri COD3-98X7-M2P9?", ["6 Digit Angka", "4 Digit Angka", "5 Digit Angka", "7 Digit Angka"], 0, "Digit angka adalah 3, 9, 8, 7, 2, 9 (total 6 digit angka)."),
                ("Karakter huruf apakah yang berada tepat setelah tanda hubung (-) kedua?", ["M", "X", "P", "C"], 0, "Setelah tanda hubung kedua (-) adalah huruf 'M'."),
                ("Berapakah hasil penjumlahan dari digit angka pertama (ke-4) dan digit angka terakhir (ke-12)?", ["12 (3 + 9)", "10", "15", "11"], 0, "Digit angka pertama adalah 3 dan terakhir adalah 9. Maka 3 + 9 = 12."),
                ("Berapa jumlah total tanda hubung (-) yang ada pada kode seri tersebut?", ["2 Tanda Hubung", "3 Tanda Hubung", "1 Tanda Hubung", "4 Tanda Hubung"], 0, "Terdapat 2 tanda hubung (-).")
            ]
        },
        # GROUP 4: TEKS ATURAN PASAL
        {
            "group_name": "pasal-aturan-denda",
            "obs_text": media_pasal_aturan,
            "obs_duration": 10,
            "sub_questions": [
                ("Berdasarkan teks aturan pasal 4 ayat 2, jika peserta dari Gedung 3 melanggar pada hari Selasa, berapa denda bersih yang dikenakan?", ["15 Poin", "20 Poin", "10 Poin", "5 Poin"], 0, "Denda awal 20 poin dikurangi diskon 25% (5 poin) = 15 poin denda bersih."),
                ("Berapa persen diskon denda yang diberikan untuk pelanggaran di Gedung 3 pada hari Selasa?", ["25%", "20%", "30%", "50%"], 0, "Diskon denda yang tercantum adalah 25%."),
                ("Berapakah denda standar awal untuk pelanggaran kategori B di Gedung 1?", ["20 Poin", "25 Poin", "15 Poin", "30 Poin"], 0, "Denda standar awal di Gedung 1 adalah 20 poin."),
                ("Berapakah batas maksimal akumulasi denda per semester yang tercantum pada teks aturan?", ["50 Poin", "100 Poin", "40 Poin", "75 Poin"], 0, "Batas maksimal akumulasi denda per semester adalah 50 poin."),
                ("Hari apakah yang disebutkan khusus pada syarat diskon denda di Gedung 3?", ["Hari Selasa", "Hari Senin", "Hari Rabu", "Hari Jumat"], 0, "Hari yang disebutkan pada syarat diskon adalah Hari Selasa.")
            ]
        }
    ]

    # Generate 50 Memory Questions from the 4 groups (repeat templates cleanly up to 50)
    mem_q_counter = 1
    for loop in range(10): # 10 iterations * 5 sub_questions = 50 memory questions
        grp = memory_group_templates[loop % len(memory_group_templates)]
        grp_name = f"{grp['group_name']}-v{loop+1}"
        
        for q_idx, sub_q in enumerate(grp['sub_questions']):
            # ONLY the FIRST question in a group triggers the observation phase!
            is_first = (q_idx == 0)
            
            questions.append({
                "field": "memory",
                "group_name": grp_name,
                "question_type": "multiple-choice",
                "question_text": f"[Memory #{mem_q_counter} — Group {grp_name}] {sub_q[0]}",
                "question_latex": False,
                "obs_enabled": is_first,
                "obs_type": "text" if is_first else None,
                "obs_duration": grp['obs_duration'] if is_first else None,
                "obs_text": grp['obs_text'] if is_first else None,
                "option_a": sub_q[1][0],
                "option_b": sub_q[1][1],
                "option_c": sub_q[1][2],
                "option_d": sub_q[1][3],
                "correct_answer": sub_q[2],
                "notes": sub_q[3]
            })
            mem_q_counter += 1

    # 2. SPATIAL QUESTIONS (50 Soal)
    spatial_topics = [
        ("rotation", "Sebuah polihedron 3D bersudut asimetris dirotasi 90° pada sumbu X searah jarum jam, lalu dirotasi 180° pada sumbu Y. Manakah orientasi proyeksi tampak depan yang dihasilkan?", ["Wajah A menghadap depan, Wajah B menghadap atas", "Wajah B menghadap depan, Wajah C menghadap bawah", "Wajah C menghadap depan, Wajah A menghadap kanan", "Wajah A menghadap belakang, Wajah B menghadap kiri"], 2, "Rotasi X 90° memindahkan wajah atas ke depan. Rotasi Y 180° membalik tampak depan ke belakang dan kiri ke kanan."),
        ("folding", "Diberikan jaring-jaring kubus dengan simbol Panah (↑), Bintang (★), Lingkaran (◯), Silang (✕), Segitiga (▲), dan Persegi (■). Jika Panah (↑) berada di sisi atas dan Bintang (★) di sisi depan, simbol manakah yang berada di sisi bawah?", ["Persegi (■)", "Lingkaran (◯)", "Silang (✕)", "Segitiga (▲)"], 0, "Pada jaring-jaring lipatan baku, sisi yang berhadapan langsung dengan sisi atas (Panah) saat dilipat penuh adalah sisi Persegi (■)."),
        ("cross-section", "Jika sebuah limas segi empat beraturan dipotong miring 45° dari alasnya menembus dua rusuk tegak, bangun datar 2D apakah yang terbentuk pada irisan potong tersebut?", ["Trapesium Sembarang", "Segitiga Sama Kaki", "Jajaran Genjang", "Pentagon Tidak Beraturan"], 0, "Potongan miring menembus alas dan dua rusuk tegak yang tidak sejajar menghasilkan irisan bangun berbentuk Trapesium."),
        ("overlay", "Kertas persegi dilipat 3 kali secara diagonal hingga membentuk segitiga kecil, lalu digunting membentuk segitiga di sudut siku-siku. Ketika kertas dibuka penuh, berapa jumlah lubang berbentuk belah ketupat yang terbentuk?", ["4 Belah Ketupat", "2 Belah Ketupat", "8 Belah Ketupat", "6 Belah Ketupat"], 0, "Tiga kali lipatan simetris menciptakan 4 bidang cermin. Guntingan pada sudut siku-siku saat dibuka menghasilkan 4 lubang belah ketupat utuh di tengah.")
    ]

    for i in range(1, 51):
        topic = spatial_topics[(i - 1) % len(spatial_topics)]
        questions.append({
            "field": "spatial",
            "group_name": topic[0],
            "question_type": "multiple-choice",
            "question_text": f"[Spatial #{i} — Elite] {topic[1]}",
            "question_latex": False,
            "obs_enabled": False,
            "obs_type": None,
            "obs_duration": None,
            "obs_text": None,
            "option_a": topic[2][0],
            "option_b": topic[2][1],
            "option_c": topic[2][2],
            "option_d": topic[2][3],
            "correct_answer": topic[3],
            "notes": topic[4]
        })

    # 3. NUMERIC QUESTIONS (50 Soal)
    numeric_topics = [
        ("matrix", "Diberikan matriks $$A = \\begin{pmatrix} 3x & 4 \\\\ 2 & x \\end{pmatrix}$$. Jika determinan matriks $A$ adalah $10$, berapakah nilai dari $$x^3 + 1$$?", ["65", "28", "9", "126"], 0, "Det(A) = (3x)(x) - (4)(2) = 3x^2 - 8 = 10 => 3x^2 = 18 => x^2 = 6 => x = 4. Maka x^3 + 1 = 65."),
        ("number-series", "Tentukan suku berikutnya dari deret angka berlapis berikut: $$4, 7, 14, 27, 48, 79, 122, \\dots$$", ["179", "165", "183", "191"], 0, "Selisih tingkat 1: 3, 7, 13, 21, 31, 43. Selisih tingkat 2: 4, 6, 8, 10, 12. Selisih berikutnya = 43 + 14 = 57. Suku berikutnya = 122 + 57 = 179."),
        ("rapid-arithmetic", "Berapakah nilai dari ekspektasi kuadrat berikut: $$\\left(\\frac{3}{4} \\times 160\\right) + \\sqrt{144} - 15\\% \\times 200$$?", ["102", "115", "98", "110"], 0, "Langkah 1: (3/4)*160 = 120. Langkah 2: sqrt(144) = 12. Langkah 3: 15%*200 = 30. Maka 120 + 12 - 30 = 102."),
        ("quant-comparison", "Jika $$P = \\frac{2^5 + 2^4}{2^3}$$ dan $$Q = \\sqrt{169} - \\sqrt[3]{27}$$, manakah hubungan kuantitatif yang tepat antara $P$ dan $Q$?", ["P < Q", "P > Q", "P = Q", "P + Q = 0"], 0, "P = (32 + 16)/8 = 6. Q = 13 - 3 = 10. Karena 6 < 10, maka P < Q.")
    ]

    for i in range(1, 51):
        topic = numeric_topics[(i - 1) % len(numeric_topics)]
        questions.append({
            "field": "numeric",
            "group_name": topic[0],
            "question_type": "multiple-choice",
            "question_text": f"[Numeric #{i} — Elite] {topic[1]}",
            "question_latex": True,
            "obs_enabled": False,
            "obs_type": None,
            "obs_duration": None,
            "obs_text": None,
            "option_a": topic[2][0],
            "option_b": topic[2][1],
            "option_c": topic[2][2],
            "option_d": topic[2][3],
            "correct_answer": topic[3],
            "notes": topic[4]
        })

    # 4. LOGIC QUESTIONS (50 Soal)
    logic_topics = [
        ("seating", "Dalam pertempuran 6 peserta (A, B, C, D, E, F) yang berasal dari 6 gedung berbeda: A tidak berasal dari Gedung 1 atau Gedung 2. B berada tepat di sebelah kiri peserta dari Gedung 4. C memiliki skor 95 dan berada di posisi tengah. Jika F berasal dari Gedung 6 dan duduk di ujung kanan, siapakah yang duduk di ujung kiri?", ["D atau E", "A atau B", "C atau D", "E atau F"], 0, "Berdasarkan pemetaan eliminasi variabel grid, posisi ujung kiri (posisi 1) harus diisi oleh D atau E karena A, B, C, F memiliki batasan posisi yang tidak memenuhi ujung kiri."),
        ("syllogism", "Premis 1: Semua anggota Tim Utama adalah peserta lulusan Ujian Memori. Premis 2: Sebagian lulusan Ujian Memori memiliki nilai Logika di atas 90. Premis 3: Tidak ada pemilik nilai Logika di atas 90 yang berasal dari Gedung 5. Premis 4: X adalah anggota Tim Utama dari Gedung 5. Manakah kesimpulan yang PASTI BENAR?", ["X lulus Ujian Memori tetapi nilai Logikanya tidak di atas 90", "X tidak lulus Ujian Memori", "X memiliki nilai Logika di atas 90", "X bukan berasal dari Gedung 5"], 0, "Karena X Tim Utama, X pasti lulus Ujian Memori. Karena X dari Gedung 5, X pasti TIDAK memiliki nilai Logika di atas 90."),
        ("truth-lie", "Di sebuah ruang ujian terdapat dua peserta P dan Q. P selalu berkata jujur, sedangkan Q selalu berbohong. Seseorang berkata: 'Pasti salah satu dari kami adalah pembohong'. Siapakah yang mengucapkan kalimat tersebut?", ["P (Si Jujur)", "Q (Si Pembohong)", "Keduanya bersamaan", "Tidak dapat ditentukan"], 0, "Pernyataan 'salah satu dari kami adalah pembohong' adalah fakta BENAR (karena Q pembohong). Maka hanya P (Si Jujur) yang mengucapkannya."),
        ("flowchart", "Dari 100 peserta seleksi: 60 peserta menguasai Spasial, 50 menguasai Numerik, 40 menguasai Logika. 20 peserta menguasai Spasial & Numerik, 15 menguasai Numerik & Logika, 10 menguasai Spasial & Logika, dan 5 menguasai ketiga bidang. Berapa jumlah peserta yang HANYA menguasai bidang Spasial saja?", ["35 Peserta", "40 Peserta", "30 Peserta", "25 Peserta"], 0, "Hanya Spasial = Total Spasial (60) - (Spasial&Numerik + Spasial&Logika + Ketiganya) = 60 - (15 + 5 + 5) = 35 peserta.")
    ]

    for i in range(1, 51):
        topic = logic_topics[(i - 1) % len(logic_topics)]
        questions.append({
            "field": "logic",
            "group_name": topic[0],
            "question_type": "multiple-choice",
            "question_text": f"[Logic #{i} — Elite] {topic[1]}",
            "question_latex": False,
            "obs_enabled": False,
            "obs_type": None,
            "obs_duration": None,
            "obs_text": None,
            "option_a": topic[2][0],
            "option_b": topic[2][1],
            "option_c": topic[2][2],
            "option_d": topic[2][3],
            "correct_answer": topic[3],
            "notes": topic[4]
        })

    # Generate SQL file content matching EXACT Supabase Questions schema
    sql = "-- ============================================================\n"
    sql += "-- BATCH INSERT 200 SOAL HIGH DIFFICULTY / ELITE (PERFECT MEMORY GROUPING Architecture)\n"
    sql += "-- CLASH OF DORMITORY SEASON 3 — TOURNAMENT GRADE\n"
    sql += "-- ============================================================\n\n"
    sql += "INSERT INTO questions (\n"
    sql += "  field, group_name, question_type,\n"
    sql += "  question_text, question_latex,\n"
    sql += "  obs_enabled, obs_type, obs_duration, obs_text,\n"
    sql += "  option_a, option_b, option_c, option_d,\n"
    sql += "  correct_answer, points, penalty,\n"
    sql += "  is_active, sort_order, notes\n"
    sql += ") VALUES\n"

    values = []
    for idx, q in enumerate(questions, 1):
        f_esc = q['field'].replace("'", "''")
        g_esc = q['group_name'].replace("'", "''")
        t_esc = q['question_type'].replace("'", "''")
        qt_esc = q['question_text'].replace("'", "''")
        ql_val = 'true' if q['question_latex'] else 'false'
        
        oe_val = 'true' if q['obs_enabled'] else 'false'
        ot_val = f"'{q['obs_type']}'" if q['obs_type'] else 'NULL'
        od_val = str(q['obs_duration']) if q['obs_duration'] is not None else 'NULL'
        ox_val = f"'{q['obs_text'].replace(chr(39), chr(39)+chr(39))}'" if q['obs_text'] else 'NULL'
        
        opa_esc = q['option_a'].replace("'", "''")
        opb_esc = q['option_b'].replace("'", "''")
        opc_esc = q['option_c'].replace("'", "''")
        opd_esc = q['option_d'].replace("'", "''")
        
        ca_val = q['correct_answer']
        notes_esc = q['notes'].replace("'", "''")

        row_str = f"(\n  '{f_esc}', '{g_esc}', '{t_esc}',\n  '{qt_esc}', {ql_val},\n  {oe_val}, {ot_val}, {od_val}, {ox_val},\n  '{opa_esc}', '{opb_esc}', '{opc_esc}', '{opd_esc}',\n  {ca_val}, 4, 1,\n  true, {idx}, '{notes_esc}'\n)"
        values.append(row_str)

    sql += ",\n".join(values) + ";\n"

    with open(r'C:\Users\asus\OneDrive\PROJECT\CLASH OF DORMITORY\Web Soal\supabase\generate-200-high-questions.sql', 'w', encoding='utf-8') as f:
        f.write(sql)

    print(f'Successfully generated PERFECT MEMORY GROUPED SQL file with {len(questions)} questions!')

if __name__ == '__main__':
    generate_questions()
