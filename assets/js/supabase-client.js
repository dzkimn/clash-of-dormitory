// ============================================================
// SUPABASE CLIENT — assets/js/supabase-client.js
// ============================================================
// Import file ini PERTAMA sebelum script lain yang butuh Supabase.
// <script src="../assets/js/supabase-client.js"></script>
// ============================================================

// Konfigurasi Supabase
const SUPABASE_URL = 'https://wudotaezvgunwovknnqb.supabase.co';
const SUPABASE_ANON_KEY = 'sb_publishable_KaoUJIwKNAf0fcqSqWem1Q_pWgZa88U';

// Inisialisasi client (pakai Supabase CDN v2)
// Pastikan di HTML sudah ada:
// <script src="https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2/dist/umd/supabase.min.js"></script>
const { createClient } = supabase;
const db = createClient(SUPABASE_URL, SUPABASE_ANON_KEY);

// ──────────────────────────────────────────────────────────
// CONSTANTS
// ──────────────────────────────────────────────────────────

const BUILDINGS = [
  'Gedung 1', 'Gedung 2', 'Gedung 3', 'Gedung 4',
  'Gedung 5', 'Gedung 6', 'Gedung 7', 'Gedung 8',
  'Gedung 9', 'Gedung 10', 'Gedung 11', 'Gedung 12',
  'Gedung A', 'Gedung B', 'Gedung C', 'Gedung D',
  'Gedung E', 'Gedung F'
];

const FIELDS = ['memory', 'spatial', 'numeric', 'logic'];

const FIELD_DURATIONS = {
  memory:  30 * 60, // 30 Menit per Pilar
  spatial: 30 * 60, // 30 Menit per Pilar
  numeric: 30 * 60, // 30 Menit per Pilar
  logic:   30 * 60  // 30 Menit per Pilar
};

const FIELD_LABELS = {
  memory:  'Memory',
  spatial: 'Spatial',
  numeric: 'Numeric',
  logic:   'Logic'
};

const FIELD_COLORS = {
  memory:  'var(--color-memory)',
  spatial: 'var(--color-spatial)',
  numeric: 'var(--color-numeric)',
  logic:   'var(--color-logic)'
};

const SCORING = {
  correct: 4,
  wrong:   -1,
  empty:   0
};

// Durasi (dalam detik)
const EXAM_DURATION     = 180 * 60;  // 3 jam total
const BREAK_DURATION    = 5 * 60;    // 5 menit jeda antar bidang

// ──────────────────────────────────────────────────────────
// HELPER FUNCTIONS
// ──────────────────────────────────────────────────────────

/**
 * Generate UUID sederhana untuk token peserta
 */
function generateToken() {
  return 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, c => {
    const r = Math.random() * 16 | 0;
    const v = c === 'x' ? r : (r & 0x3 | 0x8);
    return v.toString(16);
  });
}

/**
 * Format detik ke MM:SS atau HH:MM:SS
 */
function formatTime(seconds) {
  const h = Math.floor(seconds / 3600);
  const m = Math.floor((seconds % 3600) / 60);
  const s = seconds % 60;
  if (h > 0) {
    return `${h.toString().padStart(2,'0')}:${m.toString().padStart(2,'0')}:${s.toString().padStart(2,'0')}`;
  }
  return `${m.toString().padStart(2,'0')}:${s.toString().padStart(2,'0')}`;
}

/**
 * Shuffle array dengan Fisher-Yates (seeded untuk konsistensi)
 */
function shuffleArray(array, seed) {
  const arr = [...array];
  let s = seed || Date.now();
  for (let i = arr.length - 1; i > 0; i--) {
    s = (s * 1664525 + 1013904223) & 0xffffffff;
    const j = Math.abs(s) % (i + 1);
    [arr[i], arr[j]] = [arr[j], arr[i]];
  }
  return arr;
}

/**
 * Simpan ke localStorage dengan prefix CoD
 */
function localSave(key, value) {
  localStorage.setItem(`cod_s3_${key}`, JSON.stringify(value));
}

/**
 * Ambil dari localStorage
 */
function localLoad(key) {
  const val = localStorage.getItem(`cod_s3_${key}`);
  return val ? JSON.parse(val) : null;
}

/**
 * Hapus dari localStorage
 */
function localRemove(key) {
  localStorage.removeItem(`cod_s3_${key}`);
}

/**
 * Tampilkan notifikasi toast
 * @param {string} message
 * @param {'success'|'error'|'warning'|'info'} type
 */
function showToast(message, type = 'info') {
  const toast = document.createElement('div');
  toast.className = `toast toast-${type}`;
  toast.innerHTML = `<span>${message}</span>`;
  
  // Styling inline (bisa dipindah ke CSS)
  Object.assign(toast.style, {
    position: 'fixed',
    bottom: '24px',
    right: '24px',
    padding: '12px 20px',
    borderRadius: 'var(--radius-lg)',
    background: type === 'error' ? 'var(--color-danger)' : 
                type === 'success' ? 'var(--color-success)' : 
                type === 'warning' ? 'var(--color-warning)' : 'var(--bg-elevated)',
    color: 'var(--text-primary)',
    zIndex: 'var(--z-toast)',
    animation: 'slideInRight 0.3s ease'
  });

  document.body.appendChild(toast);
  setTimeout(() => toast.remove(), 3500);
}

// ──────────────────────────────────────────────────────────
// API WRAPPERS — PARTICIPANTS
// ──────────────────────────────────────────────────────────

/**
 * Daftar peserta baru via RPC function (SECURITY DEFINER)
 * Bypass RLS sepenuhnya — token di-generate di server (Postgres function).
 */
async function registerParticipant(data) {
  const { data: result, error } = await db.rpc('register_participant', {
    p_full_name:    data.fullName,
    p_nim:          data.nim,
    p_building:     data.building,
    p_room_number:  data.roomNumber,
    p_major:        data.major,
    p_photo_url:    data.photoUrl || null,
    p_email:        data.email || null,
    p_achievements: data.achievements || []
  });

  if (error) {
    if (error.message && error.message.includes('NIM_ALREADY_EXISTS')) {
      throw new Error('NIM ini sudah terdaftar. Gunakan NIM Anda sendiri.');
    }
    throw error;
  }

  return result; // { id, full_name, nim, building, room_number, major, email, achievements, token, status }
}

/**
 * Login peserta dengan token via RPC (bypass RLS)
 */
async function loginWithToken(token) {
  const { data, error } = await db.rpc('login_with_token', {
    p_token: token.trim()
  });

  if (error) {
    if (error.message && error.message.includes('TOKEN_NOT_FOUND')) {
      throw new Error('Token tidak valid! Pastikan token sudah benar.');
    }
    throw error;
  }

  return data; // { id, full_name, nim, building, room_number, major, token, status, ... }
}

/**
 * Cek apakah NIM sudah terdaftar via RPC (bypass RLS)
 */
async function checkNIMExists(nim) {
  const { data, error } = await db.rpc('check_nim_exists', {
    p_nim: nim.trim()
  });

  if (error) {
    console.warn('checkNIMExists error:', error.message);
    return false; // Anggap belum ada jika error
  }

  return data === true;
}

// ──────────────────────────────────────────────────────────
// API WRAPPERS — QUESTIONS
// ──────────────────────────────────────────────────────────

/**
 * Ambil semua soal aktif (semua bidang) via RPC
 */
async function fetchAllQuestions() {
  try {
    const { data, error } = await db.rpc('fetch_all_questions');
    if (!error && Array.isArray(data) && data.length > 0) {
      return data;
    }
  } catch (e) {
    console.warn('RPC fetch_all_questions error, trying fallback:', e);
  }

  try {
    const { data, error } = await db
      .from('questions')
      .select('*')
      .eq('is_active', true)
      .order('sort_order', { ascending: true });

    if (!error && Array.isArray(data)) {
      return data;
    }
  } catch (e) {
    console.warn('Direct questions fetch error:', e);
  }

  return [];
}

/**
 * Ambil soal per bidang (filter dari hasil fetchAllQuestions)
 */
async function fetchQuestionsByField(field) {
  const all = await fetchAllQuestions();
  return all.filter(q => q.field === field);
}

/**
 * Ambil jawaban peserta yang sudah tersimpan dalam sesi via RPC
 */
async function fetchSessionAnswers(sessionId) {
  try {
    const { data, error } = await db.rpc('fetch_session_answers', {
      p_session_id: sessionId
    });
    if (error) return [];
    return data || [];
  } catch (e) {
    console.warn('fetchSessionAnswers error:', e);
    return [];
  }
}

// ──────────────────────────────────────────────────────────
// API WRAPPERS — EXAM SESSION
// ──────────────────────────────────────────────────────────

/**
 * Buat sesi ujian baru via RPC (bypass RLS)
 */
async function createExamSession(participantId, questionOrder) {
  const { data, error } = await db.rpc('create_exam_session', {
    p_participant_id:  participantId,
    p_question_order:  questionOrder || null
  });

  if (error) {
    if (error.message && error.message.includes('SESSION_ALREADY_SUBMITTED')) {
      throw new Error('Kamu sudah mengerjakan ujian sebelumnya.');
    }
    throw error;
  }

  return data; // { id, participant_id, status, started_at, ... }
}

/**
 * Auto-save jawaban peserta via RPC (bypass RLS)
 */
async function saveAnswer(sessionId, questionId, selectedOption) {
  const { error } = await db.rpc('save_answer', {
    p_session_id:      sessionId,
    p_question_id:     questionId,
    p_selected_option: selectedOption ?? null
  });

  if (error) console.error('Auto-save error:', error.message);
}

/**
 * Submit ujian & hitung skor via RPC (bypass RLS)
 */
async function apiSubmitExam(sessionId, participantId) {
  const { data, error } = await db.rpc('submit_exam', {
    p_session_id:     sessionId,
    p_participant_id: participantId
  });

  if (error) throw error;
  return data; // { score_memory, score_spatial, score_numeric, score_logic, score_total }
}

/**
 * Update progress posisi soal saat ini
 */
async function updateSessionProgress(sessionId, field, index, progress = {}) {
  await db.rpc('update_session_progress', {
    p_session_id:             sessionId,
    p_current_field:          field,
    p_current_question_index: index,
    p_memory_progress:        progress.memory  ?? null,
    p_spatial_progress:       progress.spatial ?? null,
    p_numeric_progress:       progress.numeric ?? null,
    p_logic_progress:         progress.logic   ?? null
  });
}

// ──────────────────────────────────────────────────────────
// API WRAPPERS — EXAM CONFIG
// ──────────────────────────────────────────────────────────

/**
 * Ambil konfigurasi ujian via RPC (bypass RLS)
 * SELALU return object — tidak pernah null.
 */
async function getExamConfig() {
  const DEFAULT_CONFIG = {
    exam_open:              false,
    registration_open:      true,
    total_duration_minutes: 180,
    break_duration_minutes: 5,
    exam_start_time:        null,
    exam_end_time:          null,
    announcement:           null
  };

  try {
    const { data, error } = await db.rpc('get_exam_config');
    if (error) {
      console.warn('getExamConfig RPC error (pakai default):', error.message);
      return DEFAULT_CONFIG;
    }
    return data || DEFAULT_CONFIG;
  } catch (err) {
    console.warn('getExamConfig exception (pakai default):', err.message);
    return DEFAULT_CONFIG;
  }
}

// Export semua fungsi (jika pakai module system)
// Jika pakai script tag biasa, fungsi-fungsi ini sudah global
