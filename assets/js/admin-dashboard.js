// ============================================================
// ADMIN DASHBOARD LOGIC — assets/js/admin-dashboard.js
// ============================================================

/**
 * Fetch and update dashboard metrics and sessions list
 */
async function loadDashboardData() {
  try {
    // Panggil RPC get_admin_dashboard_data (SECURITY DEFINER)
    const { data, error } = await db.rpc('get_admin_dashboard_data');
    if (error) throw error;

    const stats = data || {};

    document.getElementById('stat-total-registered').textContent = stats.total_registered || 0;
    document.getElementById('stat-active-exam').textContent       = stats.active_exam       || 0;
    document.getElementById('stat-completed-exam').textContent    = stats.completed_exam    || 0;
    document.getElementById('stat-tab-switches').textContent      = stats.total_switches    || 0;

    renderSessionsTable(stats.sessions || []);

  } catch (err) {
    console.error('Load dashboard error:', err);
    showToast('Gagal memuat data dashboard: ' + err.message, 'error');
  }
}

/**
 * Render the session rows inside the monitoring table
 */
function renderSessionsTable(sessions) {
  const tbody = document.getElementById('live-sessions-tbody');
  if (!tbody) return;
  
  tbody.innerHTML = '';
  
  if (!sessions || !sessions.length) {
    tbody.innerHTML = `<tr><td colspan="8" style="text-align: center; color: var(--text-muted);">Tidak ada sesi ujian aktif.</td></tr>`;
    return;
  }
  
  sessions.forEach(session => {
    const p = session.participant;
    if (!p) return; // Skip if participant data missing
    
    const row = document.createElement('tr');
    
    // Status color pill
    let statusClass = 'status-registered';
    let statusText = session.status.toUpperCase();
    
    if (p.status === 'disqualified') {
      statusClass = 'status-disqualified';
      statusText = 'DISQUALIFIED';
    } else if (session.status === 'in_progress') {
      statusClass = 'status-inexam';
      statusText = 'ON EXAM';
    } else if (session.status === 'submitted' || session.status === 'timed_out') {
      statusClass = 'status-submitted';
      statusText = session.status === 'timed_out' ? 'TIMED OUT' : 'SUBMITTED';
    }
    
    // Started time format
    const startTimeStr = session.started_at 
      ? new Date(session.started_at).toLocaleTimeString('id-ID', { hour: '2-digit', minute: '2-digit', second: '2-digit' })
      : '-';

    // Highlight row if high tab switch counter (>= 5)
    if (session.tab_switch_count >= 5 && p.status !== 'disqualified') {
      row.style.backgroundColor = 'rgba(218, 54, 51, 0.05)';
      row.style.borderLeft = '3px solid var(--color-danger)';
    }

    row.innerHTML = `
      <td><strong>${p.full_name}</strong></td>
      <td>${p.nim}</td>
      <td>${p.building}</td>
      <td><span class="status-pill ${statusClass}">${statusText}</span></td>
      <td style="font-family: var(--font-mono); font-size: 12px;">
        M:${session.memory_progress}% | S:${session.spatial_progress}% | N:${session.numeric_progress}% | L:${session.logic_progress}%
      </td>
      <td style="text-align: center; font-weight: bold; ${session.tab_switch_count > 0 ? 'color: var(--color-danger-text);' : ''}">
        ${session.tab_switch_count}
      </td>
      <td>${startTimeStr}</td>
      <td>
        ${p.status !== 'disqualified' ? `
          <button class="btn btn-danger" style="padding: 4px 8px; font-size: 11px;" onclick="disqualifyCandidate('${p.id}', '${p.full_name}')">
            Diskualifikasi
          </button>
        ` : `<span style="color: var(--text-muted); font-size: 11px;">No Action</span>`}
      </td>
    `;
    
    tbody.appendChild(row);
  });
}

/**
 * Perform disqualification action on a participant
 */
async function disqualifyCandidate(participantId, name) {
  if (!confirm(`Apakah Anda yakin ingin mendiskualifikasi ${name}? Aksi ini akan mengubah status peserta secara permanen.`)) {
    return;
  }
  
  try {
    // 1. Update status to disqualified
    const { error: updErr } = await db
      .from('participants')
      .update({ status: 'disqualified' })
      .eq('id', participantId);
      
    if (updErr) throw updErr;

    // 2. Terminate active sessions (if any)
    const { error: sessErr } = await db
      .from('exam_sessions')
      .update({ status: 'timed_out' })
      .eq('participant_id', participantId)
      .eq('status', 'in_progress');
      
    if (sessErr) throw sessErr;
    
    showToast(`${name} telah didiskualifikasi!`, 'success');
    loadDashboardData(); // Refresh lists

  } catch (err) {
    console.error('Disqualify error:', err);
    showToast('Gagal mendiskualifikasi peserta: ' + err.message, 'error');
  }
}

// Bind realtime subscriptions
function initRealtimeUpdates() {
  const channel = db
    .channel('live-sessions')
    .on('postgres_changes', {
      event: '*', schema: 'public', table: 'exam_sessions'
    }, (payload) => {
      // Fast refresh on any exam sessions updates
      loadDashboardData();
    })
    .subscribe();
}

// Load & save exam countdown target datetime
async function loadExamTargetDate() {
  const dtInput = document.getElementById('admin-exam-datetime');
  if (!dtInput) return;

  try {
    const { data, error } = await db.rpc('get_system_setting', { p_key: 'exam_target_date' });
    let dateStr = data;

    if (!dateStr || error) {
      dateStr = localStorage.getItem('cod_exam_target_date') || new Date(Date.now() + 3*24*60*60*1000).toISOString();
    }

    const d = new Date(dateStr);
    if (!isNaN(d.getTime())) {
      // Format to YYYY-MM-THH:mm for datetime-local input
      const iso = new Date(d.getTime() - d.getTimezoneOffset() * 60000).toISOString().slice(0, 16);
      dtInput.value = iso;
    }
  } catch (err) {
    console.warn('Could not load target date from RPC:', err);
    const local = localStorage.getItem('cod_exam_target_date');
    if (local && dtInput) {
      const d = new Date(local);
      if (!isNaN(d.getTime())) {
        dtInput.value = new Date(d.getTime() - d.getTimezoneOffset() * 60000).toISOString().slice(0, 16);
      }
    }
  }
}

async function saveExamTargetDate() {
  const dtInput = document.getElementById('admin-exam-datetime');
  if (!dtInput || !dtInput.value) {
    showToast('Harap pilih tanggal dan jam yang valid!', 'error');
    return;
  }

  const selectedDate = new Date(dtInput.value);
  const isoStr = selectedDate.toISOString();

  // Save to local storage as instant backup
  localStorage.setItem('cod_exam_target_date', isoStr);

  try {
    const { data, error } = await db.rpc('update_system_setting', { p_key: 'exam_target_date', p_value: isoStr });
    if (error) throw error;
    showToast('Waktu Gerbang Seleksi Ujian berhasil disimpan!', 'success');
  } catch (err) {
    console.warn('RPC save error, saved locally:', err);
    showToast('Waktu Ujian berhasil disimpan di penyimpanan lokal!', 'success');
  }
}

// Load & save Gate Access Statuses (registration_open & exam_open)
let currentGateStates = {
  registration_open: 'true',
  exam_open: 'true'
};

async function loadGateStatuses() {
  const regBtn = document.getElementById('gate-reg-btn');
  const examBtn = document.getElementById('gate-exam-btn');
  if (!regBtn || !examBtn) return;

  try {
    const { data: regVal } = await db.rpc('get_system_setting', { p_key: 'registration_open' });
    const { data: examVal } = await db.rpc('get_system_setting', { p_key: 'exam_open' });

    currentGateStates.registration_open = regVal !== null && regVal !== undefined ? String(regVal) : 'true';
    currentGateStates.exam_open = examVal !== null && examVal !== undefined ? String(examVal) : 'true';

    updateGateButtonUI('gate-reg-btn', currentGateStates.registration_open, 'Pendaftaran');
    updateGateButtonUI('gate-exam-btn', currentGateStates.exam_open, 'Ujian');

  } catch (err) {
    console.warn('Could not load gate status via RPC, fallback to defaults:', err);
    updateGateButtonUI('gate-reg-btn', currentGateStates.registration_open, 'Pendaftaran');
    updateGateButtonUI('gate-exam-btn', currentGateStates.exam_open, 'Ujian');
  }
}

function updateGateButtonUI(btnId, isOpenStr, labelText) {
  const btn = document.getElementById(btnId);
  if (!btn) return;

  const isOpen = isOpenStr === 'true' || isOpenStr === true;
  if (isOpen) {
    btn.className = 'btn btn-success';
    btn.innerHTML = `🟢 TERBUKA (Klik u/ Tutup)`;
  } else {
    btn.className = 'btn btn-danger';
    btn.innerHTML = `🔴 TERTUTUP (Klik u/ Buka)`;
  }
}

async function toggleGate(key) {
  const currentVal = currentGateStates[key];
  const newVal = (currentVal === 'true' || currentVal === true) ? 'false' : 'true';
  const labelText = key === 'registration_open' ? 'Pendaftaran' : 'Ujian';

  currentGateStates[key] = newVal;
  updateGateButtonUI(key === 'registration_open' ? 'gate-reg-btn' : 'gate-exam-btn', newVal, labelText);

  try {
    const { error } = await db.rpc('update_system_setting', { p_key: key, p_value: newVal });
    if (error) throw error;
    showToast(`Gerbang ${labelText} berhasil diubah menjadi ${newVal === 'true' ? 'TERBUKA 🟢' : 'TERTUTUP 🔴'}!`, 'success');
  } catch (err) {
    console.error('Toggle gate error:', err);
    showToast(`Gagal merubah status Gerbang ${labelText}: ` + err.message, 'error');
  }
}

// Initial triggers
window.addEventListener('DOMContentLoaded', () => {
  loadDashboardData();
  initRealtimeUpdates();
  loadExamTargetDate();
  loadGateStatuses();
  
  const saveBtn = document.getElementById('save-exam-datetime-btn');
  if (saveBtn) {
    saveBtn.addEventListener('click', saveExamTargetDate);
  }

  // Auto refresh statistics card values every 15 seconds
  setInterval(loadDashboardData, 15000);
});
