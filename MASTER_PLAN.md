# 📋 MASTER CODING PLAN
## Clash of Dormitory Season 3 — Website Ujian

> File ini adalah panduan coding utama. Baca sebelum mulai coding.  
> File yang sudah ✅ disiapkan bisa langsung dipakai sebagai starter.

---

## 🗂️ Struktur Folder Lengkap

```
CLASH OF DORMITORY/
│
├── 📄 index.html                     ← Landing page utama
│
├── 📁 register/
│   └── 📄 index.html                 ← Form pendaftaran peserta
│
├── 📁 exam/
│   ├── 📄 lobby.html                 ← Masuk dengan token + briefing
│   └── 📄 session.html               ← Halaman ujian 200 soal
│
├── 📁 admin/
│   ├── 📄 login.html                 ← Login admin
│   ├── 📄 dashboard.html             ← Monitor real-time
│   ├── 📄 questions.html             ← CRUD bank soal
│   ├── 📄 participants.html          ← Manajemen peserta & token
│   ├── 📄 results.html               ← Ranking & hasil
│   └── 📄 cast-reveal.html           ← Animasi cast reveal
│
├── 📁 assets/
│   ├── 📁 css/
│   │   ├── ✅ design-tokens.css      ← SUDAH ADA
│   │   ├── 📄 main.css               ← Style global + landing
│   │   ├── 📄 exam.css               ← Style halaman ujian
│   │   └── 📄 admin.css              ← Style dashboard admin
│   │
│   ├── 📁 js/
│   │   ├── ✅ supabase-client.js     ← SUDAH ADA — API wrapper Supabase
│   │   ├── 📄 timer.js               ← Multi-layer timer engine
│   │   ├── 📄 exam-engine.js         ← State machine ujian utama
│   │   ├── 📄 question-renderer.js   ← Render setiap tipe soal
│   │   ├── 📄 memory-engine.js       ← Logic khusus Memory
│   │   ├── 📄 admin-questions.js     ← CRUD soal untuk admin
│   │   └── 📄 admin-dashboard.js     ← Monitor & ranking
│   │
│   └── 📁 images/ui/                 ← Logo, background, dll.
│
└── 📁 supabase/
    └── ✅ schema.sql                 ← SUDAH ADA — jalankan di SQL Editor
```

---

## 🚀 URUTAN PENGERJAAN

### [ ] STEP 0 — Setup Database Supabase
> **LAKUKAN INI PERTAMA sebelum coding apapun**

1. Buka [supabase.com](https://supabase.com) → masuk ke project
2. **SQL Editor** → New Query → paste isi `supabase/schema.sql` → Run
3. **Storage** → Create Bucket:
   - Nama: `exam-media` | Public: **YES**
   - Allowed MIME: `image/jpeg, image/png, image/webp, video/mp4, video/webm`
4. Buat folder di bucket: `memory/floor-plan/`, `memory/card-id/`, `memory/sequence/`, `memory/flash/`, `spatial/folding/`, `spatial/rotation/`, `spatial/cross-section/`, `spatial/overlay/`, `spatial/block-count/`, `participants/`
5. **Authentication → Users → Add User** → buat akun admin (email + password)

---

### [ ] STEP 1 — Design System (`main.css`)

**File:** `assets/css/main.css`

```css
@import url('./design-tokens.css');

/* CSS Reset */
*, *::before, *::after { box-sizing: border-box; }
html { scroll-behavior: smooth; }
body { margin: 0; font-family: var(--font-body); background: var(--bg-base); color: var(--text-primary); min-height: 100vh; }
```

**Komponen CSS yang harus ada:**

| Komponen | Class CSS | Deskripsi |
|---|---|---|
| Button utama | `.btn` `.btn-primary` `.btn-secondary` `.btn-danger` `.btn-ghost` | Berbagai varian tombol |
| Card | `.card` | `background: var(--glass-bg); backdrop-filter: blur(16px); border: 1px solid var(--border-subtle);` |
| Badge bidang | `.badge` `.badge-memory` `.badge-spatial` `.badge-numeric` `.badge-logic` | Label warna per bidang |
| Form input | `.input-field` `.select-field` | Styled input & select |
| Modal | `.modal-overlay` `.modal` `.modal-header` `.modal-body` `.modal-footer` | Dialog popup |
| Loading | `.spinner` | Animasi putar |
| Toast | `.toast` `.toast-success` `.toast-error` `.toast-warning` | Notifikasi pop-up (posisi fixed bottom-right) |
| Gradient text | `.text-gradient` | Teks dengan gradien gold |
| Section | `.section` `.container` | Layout wrapper |

**Animasi penting:**
```css
@keyframes timer-pulse {
  0%, 100% { opacity: 1; }
  50%       { opacity: 0.4; }
}
@keyframes slideInRight {
  from { transform: translateX(60px); opacity: 0; }
  to   { transform: translateX(0);    opacity: 1; }
}
@keyframes fadeIn {
  from { opacity: 0; transform: translateY(16px); }
  to   { opacity: 1; transform: translateY(0); }
}
@keyframes flashIn {
  0%   { opacity: 0; transform: scale(1.04); }
  8%   { opacity: 1; transform: scale(1); }
  92%  { opacity: 1; }
  100% { opacity: 0; }
}
@keyframes glow-pulse {
  0%, 100% { box-shadow: var(--glow-gold); }
  50%       { box-shadow: none; }
}
```

---

### [ ] STEP 2 — Landing Page (`index.html`)

**Sections yang harus ada:**

1. **Hero** — Background gradien animasi, logo CoD S3, tagline, 2 CTA button
2. **Countdown** — Timer ke tanggal ujian (ambil dari `exam_config.exam_start_time`)
3. **Bidang Ujian** — 4 card dengan warna masing-masing (Memory/Spatial/Numeric/Logic)
4. **Alur CoD S3** — Timeline visual
5. **Footer**

**CDN yang diperlukan di semua halaman:**
```html
<!-- Di <head> -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/katex@0.16.9/dist/katex.min.css">
<link rel="stylesheet" href="/assets/css/design-tokens.css">
<link rel="stylesheet" href="/assets/css/main.css">

<!-- Sebelum </body> -->
<script src="https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2/dist/umd/supabase.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/katex@0.16.9/dist/katex.min.js"></script>
<script src="/assets/js/supabase-client.js"></script>
```

---

### [ ] STEP 3 — Form Pendaftaran (`register/index.html`)

**Logic JS:**
1. Populate dropdown gedung: loop array `BUILDINGS` dari `supabase-client.js`
2. Submit → validasi → cek NIM unik (`checkNIMExists`) → upload foto → `registerParticipant()`
3. Tampilkan token hasil pendaftaran dengan tombol copy

---

### [ ] STEP 4 — Lobby Ujian (`exam/lobby.html`)

**Alur:**
1. Input token → `loginWithToken(token)` → tampilkan data peserta
2. Cek `status === 'submitted'` → pesan sudah mengerjakan
3. Cek `exam_config.exam_open` → jika false → pesan ujian belum dibuka
4. Tampilkan halaman briefing (aturan ujian)
5. Tombol "MULAI UJIAN" → `localSave('participant', data)` → redirect ke `session.html`

---

### [ ] STEP 5 — Timer (`assets/js/timer.js`)

**Buat class:**
```js
class CountdownTimer {
  constructor(totalSeconds, { onTick, onComplete, onWarning, warningAt = 300 }) {
    this.total = totalSeconds;
    this.remaining = totalSeconds;
    this.interval = null;
    this.onTick = onTick;        // Dipanggil setiap detik
    this.onComplete = onComplete; // Dipanggil saat timer = 0
    this.onWarning = onWarning;   // Dipanggil saat remaining = warningAt
    this.warningAt = warningAt;
    this.warningFired = false;
  }
  start() { this.interval = setInterval(() => this._tick(), 1000); }
  pause() { clearInterval(this.interval); }
  resume() { this.start(); }
  destroy() { clearInterval(this.interval); }
  _tick() {
    this.remaining--;
    this.onTick?.(this.remaining);
    if (!this.warningFired && this.remaining <= this.warningAt) {
      this.warningFired = true;
      this.onWarning?.();
    }
    if (this.remaining <= 0) {
      this.destroy();
      this.onComplete?.();
    }
  }
}
```

**Instance yang dibuat di `exam-engine.js`:**
```js
// Timer global 3 jam
const globalTimer = new CountdownTimer(EXAM_DURATION, {
  onTick: (s) => updateTimerDisplay(s),
  onComplete: () => submitExam('timed_out'),
  onWarning: () => document.getElementById('global-timer').classList.add('timer-critical'),
  warningAt: 300 // 5 menit
});
```

---

### [ ] STEP 6 — Exam Engine (`assets/js/exam-engine.js`)

**State machine utama:**

```js
const examState = {
  participant: null,
  sessionId: null,
  allQuestions: { memory: [], spatial: [], numeric: [], logic: [] },
  answers: {},             // { [questionId]: selectedOption }
  currentField: 'memory',
  currentIndex: 0,
  phase: 'loading',        // 'loading'|'observation'|'answering'|'break'|'done'
};

// Init: fetch soal → buat sesi → mulai timer global → load soal pertama
async function initExam() { ... }

// Load soal ke layar
function loadQuestion(field, index) {
  const q = examState.allQuestions[field][index];
  // Jika ada observasi → startObservationPhase(q, () => showQuestionUI(q))
  // Jika tidak → langsung showQuestionUI(q)
}

// User pilih jawaban
function selectAnswer(optionIndex) {
  const q = getCurrentQuestion();
  examState.answers[q.id] = optionIndex;
  saveAnswer(examState.sessionId, q.id, optionIndex); // async, no await
  localSave('answers_backup', examState.answers);
  updateAnswerUI(optionIndex);
}

// Navigasi
function nextQuestion() { ... }  // Perlu cek pindah bidang → break
function prevQuestion() { ... }  // Disabled saat observation phase

// Submit
async function submitExam(reason = 'manual') { ... }
```

---

### [ ] STEP 7 — Question Renderer (`assets/js/question-renderer.js`)

```js
function renderQuestion(question, containerEl) {
  containerEl.innerHTML = '';
  
  // Render teks pertanyaan
  const qText = document.createElement('div');
  qText.className = 'question-text';
  if (question.question_latex) {
    katex.render(question.question_text, qText, { throwOnError: false });
  } else {
    qText.textContent = question.question_text;
  }
  containerEl.appendChild(qText);
  
  // Render pilihan jawaban
  const opts = [question.option_a, question.option_b, question.option_c, question.option_d];
  const optContainer = document.createElement('div');
  optContainer.className = question.options_are_images ? 'options-grid-image' : 'options-list';
  
  opts.forEach((opt, i) => {
    const btn = document.createElement('button');
    btn.className = 'option-btn';
    btn.dataset.index = i;
    if (question.options_are_images) {
      btn.innerHTML = `<img src="${opt}" alt="Pilihan ${String.fromCharCode(65+i)}">`;
    } else {
      btn.innerHTML = `<span class="opt-label">${String.fromCharCode(65+i)}</span> ${opt}`;
    }
    btn.addEventListener('click', () => selectAnswer(i));
    optContainer.appendChild(btn);
  });
  
  containerEl.appendChild(optContainer);
}
```

---

### [ ] STEP 8 — Memory Engine (`assets/js/memory-engine.js`)

```js
// Tampilkan fase observasi fullscreen
function startObservationPhase(question, onComplete) {
  const overlay = document.getElementById('observation-overlay');
  overlay.classList.remove('hidden');
  
  const media = document.getElementById('obs-media');
  if (question.obs_type === 'image') {
    media.innerHTML = `<img src="${question.obs_media_url}" alt="Observasi">`;
  } else if (question.obs_type === 'video') {
    media.innerHTML = `<video autoplay muted playsinline src="${question.obs_media_url}"></video>`;
  } else if (question.obs_type === 'text') {
    media.innerHTML = `<div class="obs-text">${question.obs_text}</div>`;
  }
  
  const obsTimer = new CountdownTimer(question.obs_duration, {
    onTick: (s) => updateObsTimerDisplay(s),
    onComplete: () => {
      overlay.classList.add('hidden');
      onComplete();
    }
  });
  obsTimer.start();
}

// Flash slideshow untuk soal 41-50
function startFlashSlideshow(slides, questionEl, onAllComplete) {
  let slideIndex = 0;
  
  function showSlide() {
    if (slideIndex >= slides.length) { onAllComplete(); return; }
    const slide = slides[slideIndex];
    questionEl.innerHTML = `<img src="${slide.url}" class="flash-slide" style="animation: flashIn ${slide.duration}s forwards">`;
    
    setTimeout(() => {
      slideIndex++;
      showSlide();
    }, slide.duration * 1000);
  }
  
  showSlide();
}
```

---

### [ ] STEP 9 — Admin Panel

#### `admin/login.html`
```js
async function adminLogin(email, password) {
  const { data, error } = await db.auth.signInWithPassword({ email, password });
  if (error) { showToast('Login gagal: ' + error.message, 'error'); return; }
  window.location.href = 'dashboard.html';
}

// Cek auth di setiap halaman admin
async function checkAdminAuth() {
  const { data: { session } } = await db.auth.getSession();
  if (!session) window.location.href = 'login.html';
}
```

#### `admin/questions.html` + `admin-questions.js`
- Form tambah/edit soal (lihat spesifikasi di atas)
- Upload media ke Supabase Storage → dapat public URL → simpan ke `obs_media_url`
- Tabel soal dengan kolom: Bidang | Grup | Pertanyaan | Status | Aksi (Edit/Hapus/Preview)

#### `admin/results.html`
- Fetch `results` join `participants`
- Group by gedung → sort by score_total DESC → ambil Top 4
- Highlight row dengan class `is-cast` jika rank <= 4 dalam gedungnya
- Tombol export CSV

#### `admin/cast-reveal.html`
```js
// Animasi reveal dramatis
async function revealCast(building) {
  const cast = await getTop4ByBuilding(building);
  // Animasi: gelap → spotlight → nama ke-1 muncul → applause → nama ke-2 → dst.
  // Gunakan CSS keyframes + setTimeout untuk sequencing
}
```

---

## 📡 SUPABASE REALTIME (Live Dashboard)

```js
// Di admin/dashboard.html
const channel = db
  .channel('live-sessions')
  .on('postgres_changes', {
    event: '*', schema: 'public', table: 'exam_sessions'
  }, payload => updateDashboardRow(payload.new))
  .subscribe();
```

---

## 🔒 ANTI-CHEAT (di `exam/session.html`)

```js
// Tab switching detection
document.addEventListener('visibilitychange', async () => {
  if (document.hidden) {
    // Increment counter di database
    await db.rpc('increment_tab_switch', { p_session_id: examState.sessionId });
    // Tampilkan warning
    document.getElementById('tab-warning-modal').classList.remove('hidden');
  }
});

// Disable copy/paste/contextmenu
['copy','cut','paste','contextmenu'].forEach(ev =>
  document.addEventListener(ev, e => e.preventDefault())
);

// Auto-save backup setiap 10 detik
setInterval(() => {
  localSave('answers_backup', examState.answers);
  localSave('time_remaining', examState.timeRemaining);
}, 10000);
```

---

## 📦 TEMPLATE HTML DASAR

Gunakan template ini sebagai boilerplate setiap file HTML:

```html
<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>CoD Season 3 — [Nama Halaman]</title>
  <meta name="description" content="Clash of Dormitory Season 3 — Seleksi Massal Asrama">
  
  <!-- KaTeX -->
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/katex@0.16.9/dist/katex.min.css">
  
  <!-- Styles -->
  <link rel="stylesheet" href="/assets/css/design-tokens.css">
  <link rel="stylesheet" href="/assets/css/main.css">
  <!-- <link rel="stylesheet" href="/assets/css/exam.css"> (hanya di halaman ujian) -->
</head>
<body>

  <!-- KONTEN HALAMAN DI SINI -->

  <!-- Scripts (urutan PENTING!) -->
  <script src="https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2/dist/umd/supabase.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/katex@0.16.9/dist/katex.min.js"></script>
  <script src="/assets/js/supabase-client.js"></script>
  <!-- Script halaman spesifik di sini -->
</body>
</html>
```

---

## ✅ CHECKLIST PENGERJAAN

### Phase 0 — Setup Database
- [ ] Jalankan `schema.sql` di Supabase SQL Editor
- [ ] Buat bucket `exam-media` + semua subfolder
- [ ] Buat akun admin di Supabase Auth

### Phase 1 — Design System
- [ ] `assets/css/main.css` — semua komponen global + animasi

### Phase 2 — Landing & Register  
- [ ] `index.html` — hero, countdown, info bidang, timeline
- [ ] `register/index.html` — form + generate token

### Phase 3 — Exam Flow
- [ ] `exam/lobby.html` — login token + briefing
- [ ] `assets/js/timer.js` — class CountdownTimer
- [ ] `assets/js/memory-engine.js` — observation + flash
- [ ] `assets/js/question-renderer.js` — render soal
- [ ] `assets/js/exam-engine.js` — state machine
- [ ] `exam/session.html` — halaman ujian utama + anti-cheat

### Phase 4 — Admin Panel
- [ ] `admin/login.html`
- [ ] `admin/questions.html` + `assets/js/admin-questions.js`
- [ ] `admin/participants.html`
- [ ] `admin/dashboard.html` + `assets/js/admin-dashboard.js`
- [ ] `admin/results.html`
- [ ] `admin/cast-reveal.html`

### Phase 5 — Polish & Testing
- [ ] Test semua tipe soal
- [ ] Test submit & scoring
- [ ] Responsive mobile check
- [ ] Cross-browser test

---

## 🗒️ CATATAN PENTING

> **Video soal Memory 31-40:** Upload ke `exam-media/memory/sequence/`. Di database set `obs_type='video'`, `obs_media_url` = URL public dari Storage.

> **Spatial image choices:** Set `options_are_images=true`. Options A-D berisi URL gambar, bukan teks.

> **LaTeX di soal Numeric:** Set `question_latex=true`. Render dengan `katex.render(text, element)`.

> **Panel rahasia spesialis:** Kolom `is_specialist_pick` & `specialist_field` di tabel `results`. Hanya tampil di admin — tidak pernah ke peserta.

> **Supabase RPC `increment_tab_switch`:** Buat di SQL Editor:
> ```sql
> CREATE OR REPLACE FUNCTION increment_tab_switch(p_session_id UUID)
> RETURNS void AS $$
>   UPDATE exam_sessions SET tab_switch_count = tab_switch_count + 1 WHERE id = p_session_id;
> $$ LANGUAGE sql;
> ```
