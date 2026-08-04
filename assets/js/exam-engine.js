// ============================================================
// EXAM ENGINE — assets/js/exam-engine.js
// ============================================================

// State machine utama
const examState = {
  participant: null,
  sessionId: null,
  allQuestions: { memory: [], spatial: [], numeric: [], logic: [] },
  answers: {},             // { [questionId]: selectedOption }
  completedObsGroups: {},  // { [groupName]: true } -> Melacak kelompok hafalan yang sudah pernah ditayangkan 1X
  completedFields: {},     // { [fieldName]: true } -> PILAR YANG SUDAH SELESAI DIKUNCI 100%!
  currentField: 'memory',
  currentIndex: 0,
  phase: 'loading',        // 'loading'|'observation'|'answering'|'break'|'done'
  timeRemaining: EXAM_DURATION,
};

let globalTimer = null;
let currentBreakTimer = null;

/**
 * Initialize exam session
 */
async function initExam() {
  try {
    // 1. Load participant from local storage
    const participant = localLoad('participant');
    if (!participant) {
      showToast('Peserta tidak terdeteksi. Silakan login kembali di Lobby.', 'error');
      setTimeout(() => { window.location.href = 'lobby.html'; }, 2000);
      return;
    }
    examState.participant = participant;

    // Display participant metadata in UI
    const nameEl = document.getElementById('participant-name');
    const nimEl = document.getElementById('participant-nim-building');
    const photoEl = document.getElementById('participant-photo');

    if (nameEl) nameEl.textContent = participant.full_name || 'Peserta';
    if (nimEl) nimEl.textContent = `${participant.nim || '-'} • ${participant.building || '-'}`;
    if (photoEl && participant.photo_url) {
      photoEl.src = participant.photo_url;
      photoEl.onerror = () => {
        photoEl.src = "data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='40' height='40' viewBox='0 0 24 24' fill='none' stroke='%23e50914' stroke-width='2'><path d='M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2'/><circle cx='12' cy='7' r='4'/></svg>";
      };
    }

    // 2. Fetch all questions
    const questionsList = await fetchAllQuestions();
    if (!questionsList || !questionsList.length) {
      document.getElementById('exam-loader').classList.add('hidden');
      document.getElementById('exam-layout-view').classList.remove('hidden');
      document.getElementById('question-container').innerHTML = `
        <div style="text-align: center; padding: 40px; color: var(--gold);">
          <h3 style="font-size: 20px; font-weight: 700; margin-bottom: 10px;">⚠️ Bank Soal Belum Tersedia</h3>
          <p style="color: var(--text-secondary); font-size: 14px;">Belum ada soal aktif yang diinputkan oleh Admin ke dalam database Supabase.</p>
        </div>
      `;
      showToast('Bank soal belum tersedia di database.', 'warning');
      return;
    }

    // Group questions by field
    const groupedQuestions = { memory: [], spatial: [], numeric: [], logic: [] };
    questionsList.forEach(q => {
      if (groupedQuestions[q.field]) {
        groupedQuestions[q.field].push(q);
      }
    });
    
    // Sort within fields (For Memory: STRICT GROUP & SORT ORDER SEQUENTIAL — NO JUMPING)
    FIELDS.forEach(field => {
      if (field === 'memory') {
        groupedQuestions[field].sort((a, b) => {
          const grpA = a.group_name || '';
          const grpB = b.group_name || '';
          if (grpA !== grpB) return grpA.localeCompare(grpB);
          return (a.sort_order || 0) - (b.sort_order || 0);
        });
      } else {
        groupedQuestions[field].sort((a, b) => (a.sort_order || 0) - (b.sort_order || 0));
      }
    });

    // 3. Create or Resume session via RPC (SECURITY DEFINER)
    examState.allQuestions = groupedQuestions;

    const order = { memory: [], spatial: [], numeric: [], logic: [] };
    FIELDS.forEach(field => {
      order[field] = groupedQuestions[field].map(q => q.id);
    });

    const activeSession = await createExamSession(participant.id, order);
    if (!activeSession) throw new Error('Gagal membuat sesi ujian.');

    examState.sessionId = activeSession.id;
    examState.currentField = activeSession.current_field || 'memory';
    examState.currentIndex = activeSession.current_question_index || 0;

    // Load saved answers via RPC
    const dbAnswers = await fetchSessionAnswers(activeSession.id);
    if (dbAnswers && dbAnswers.length) {
      dbAnswers.forEach(ans => {
        examState.answers[ans.question_id] = ans.selected_option;
      });
    }

    // 4. Initialize navigation UI elements (Grid Soal)
    buildNavigationSidebar();

    // 5. Start per-pillar timer (30 Menit per Pilar)
    const initDuration = (typeof FIELD_DURATIONS !== 'undefined' && FIELD_DURATIONS[examState.currentField]) 
      ? FIELD_DURATIONS[examState.currentField] 
      : 30 * 60;
    
    examState.timeRemaining = initDuration;

    globalTimer = new CountdownTimer(examState.timeRemaining, {
      onTick: (s) => {
        examState.timeRemaining = s;
        updateTimerDisplay(s);
      },
      onComplete: () => {
        const currentIdx = FIELDS.indexOf(examState.currentField);
        if (currentIdx < FIELDS.length - 1) {
          startBreakPhase(FIELDS[currentIdx + 1]);
        } else {
          submitExam('timed_out');
        }
      },
      onWarning: () => {
        document.getElementById('global-timer').classList.add('timer-critical');
        showToast('Sisa waktu kurang dari 5 menit untuk pilar ini!', 'warning');
      },
      warningAt: 300 // 5 minutes warning
    });
    globalTimer.start();

    // Hide loader overlay, show layout
    document.getElementById('exam-loader').classList.add('hidden');
    document.getElementById('exam-layout-view').classList.remove('hidden');

    // 6. Load first question
    loadQuestion(examState.currentField, examState.currentIndex);

  } catch (err) {
    console.error('Initialization error:', err);
    showToast('Gagal memuat sesi ujian: ' + err.message, 'error');
  }
}

/**
 * Load specific question into workspace
 */
function loadQuestion(field, index) {
  // CHECK IF FIELD IS ALREADY COMPLETED & LOCKED!
  if (examState.completedFields && examState.completedFields[field]) {
    showToast(`⚠️ Pilar ${FIELD_LABELS[field] || field} sudah selesai dan telah TERKUNCI! Anda tidak dapat kembali ke pilar yang telah lalu.`, 'warning');
    return;
  }

  // Update state
  examState.currentField = field;
  examState.currentIndex = index;
  examState.phase = 'loading';

  // Async update position in database via fast RPC (non-blocking)
  if (typeof updateSessionProgress === 'function') {
    updateSessionProgress(examState.sessionId, field, index).catch(e => console.warn('Save progress err:', e));
  }

  const q = examState.allQuestions[field][index];
  const container = document.getElementById('question-container');
  
  if (!q) {
    container.innerHTML = '<div class="question-text">Soal tidak ditemukan.</div>';
    return;
  }

  // Update navigation styles
  updateNavigationUI();

  // Reset split layout classes
  const examLayoutContainer = document.getElementById('exam-layout-view');
  examLayoutContainer.className = `exam-layout exam-layout-${field}`;
  
  const splitArea = document.getElementById('exam-split-area');
  splitArea.classList.remove('has-obs');
  document.getElementById('obs-inline-panel').classList.add('hidden');

  // Trigger phase specific rendering
  if (field === 'memory') {
    if (q.question_type === 'flash-sequence') {
      examState.phase = 'observation';
      setNavButtonsEnabled(false);
      container.innerHTML = '<div class="question-text" style="text-align: center; padding: 40px; color: var(--gold);">Mengamati Kilasan Informasi...</div>';
      
      // Render flash slide slideshow
      startFlashSlideshow(q.flash_slides, container, () => {
        examState.phase = 'answering';
        setNavButtonsEnabled(true);
        renderQuestion(q, container);
      });
      return;
    }
    
    // Cek apakah media hafalan grup ini SUDAH PERNAH DITAYANGKAN 1X (Tampil 1X saja selama sesi)
    const groupKey = q.group_name || q.id;
    const isAlreadyObserved = !!examState.completedObsGroups[groupKey];
    const hasObservation = (q.obs_enabled || q.obs_type || q.obs_text || q.obs_media_url) && !isAlreadyObserved;

    if (hasObservation) {
      examState.phase = 'observation';
      setNavButtonsEnabled(false);
      container.innerHTML = '<div class="question-text" style="text-align: center; padding: 40px; color: var(--gold);">Fase Hafalan Berlangsung...</div>';
      
      // Tampilkan overlay hafalan fullscreen TERLEBIH DAHULU (Tampil 1X saja)
      startObservationPhase(q, () => {
        // TANDAI BAHWA MEDIA HAFALAN GRUP INI SUDAH SELESAI DILIHAT!
        examState.completedObsGroups[groupKey] = true;

        examState.phase = 'answering';
        setNavButtonsEnabled(true);
        
        // Setelah hafalan selesai -> LANGSUNG TUTUP MEDIA & tampilkan soal murni tanpa bocoran gambar/teks!
        renderQuestion(q, container);
      });
      return;
    }
  }

  // Standard choices render (jika bukan hafalan)
  examState.phase = 'answering';
  setNavButtonsEnabled(true);
  renderQuestion(q, container);
}

/**
 * Show observation content inline alongside question for reference
 */
function showInlineObservation(q) {
  const inlinePanel = document.getElementById('obs-inline-panel');
  const inlineMedia = document.getElementById('obs-inline-media');
  
  if (!inlinePanel || !inlineMedia) return;
  
  inlinePanel.classList.remove('hidden');
  document.getElementById('exam-split-area').classList.add('has-obs');
  
  inlineMedia.innerHTML = '';
  if (q.obs_type === 'image') {
    inlineMedia.innerHTML = `<img src="${q.obs_media_url}" alt="Referensi">`;
  } else if (q.obs_type === 'video') {
    inlineMedia.innerHTML = `<video controls muted playsinline src="${q.obs_media_url}"></video>`;
  } else if (q.obs_type === 'text') {
    inlineMedia.innerHTML = `<div class="obs-text-wrapper">${q.obs_text}</div>`;
  }
}

/**
 * Select answer option
 */
function selectAnswer(optionIndex) {
  if (examState.phase !== 'answering') return;
  
  const q = examState.allQuestions[examState.currentField][examState.currentIndex];
  if (!q) return;
  
  // Save locally
  examState.answers[q.id] = optionIndex;
  localSave('answers_backup', examState.answers);
  
  // Save to DB (async, no wait)
  saveAnswer(examState.sessionId, q.id, optionIndex);
  
  // Update UI node indicator
  const navBtn = document.getElementById(`nav-btn-${examState.currentField}-${examState.currentIndex}`);
  if (navBtn) {
    navBtn.classList.add('answered');
  }
}

/**
 * Navigate to next question
 */
function nextQuestion() {
  if (examState.phase === 'observation') return;

  const currentQuestions = examState.allQuestions[examState.currentField];
  
  if (examState.currentIndex < currentQuestions.length - 1) {
    // Move to next question in same field
    loadQuestion(examState.currentField, examState.currentIndex + 1);
  } else {
    // End of field reached
    const currentFieldIndex = FIELDS.indexOf(examState.currentField);
    
    if (currentFieldIndex < FIELDS.length - 1) {
      // Transition to next field via confirmation modal first!
      const nextField = FIELDS[currentFieldIndex + 1];
      confirmEndPillar(nextField);
    } else {
      // Absolute last question submitted
      showConfirmSubmitModal();
    }
  }
}

/**
 * Show confirmation modal before ending a pillar test
 */
function confirmEndPillar(nextField) {
  const modal = document.getElementById('confirm-pillar-modal');
  const textEl = document.getElementById('confirm-pillar-text');
  const proceedBtn = document.getElementById('btn-proceed-end-pillar');
  
  const currentLabel = (typeof FIELD_LABELS !== 'undefined' && FIELD_LABELS[examState.currentField]) 
    ? FIELD_LABELS[examState.currentField] 
    : examState.currentField.toUpperCase();
    
  const nextLabel = (typeof FIELD_LABELS !== 'undefined' && FIELD_LABELS[nextField]) 
    ? FIELD_LABELS[nextField] 
    : nextField.toUpperCase();

  // Count answered questions in current pillar
  const currentQuestions = examState.allQuestions[examState.currentField] || [];
  let answeredCount = 0;
  currentQuestions.forEach(q => {
    if (examState.answers[q.id] !== undefined) answeredCount++;
  });

  if (textEl) {
    textEl.innerHTML = `Apakah Anda yakin ingin mengakhiri <strong>Pilar ${currentLabel}</strong> dan lanjut ke Pilar ${nextLabel}?<br><br><span style="color: var(--metallic-gold); font-weight: bold;">Status Jawaban: Terjawab ${answeredCount} dari ${currentQuestions.length} Soal.</span>`;
  }

  if (proceedBtn) {
    proceedBtn.onclick = () => {
      closeConfirmPillarModal();
      startBreakPhase(nextField);
    };
  }

  if (modal) {
    modal.classList.add('active');
    modal.classList.remove('hidden');
  }
}

function closeConfirmPillarModal() {
  const modal = document.getElementById('confirm-pillar-modal');
  if (modal) {
    modal.classList.remove('active');
    modal.classList.add('hidden');
  }
}

/**
 * Navigate to previous question
 */
function prevQuestion() {
  if (examState.phase === 'observation' || examState.phase === 'break') return;
  
  if (examState.currentIndex > 0) {
    loadQuestion(examState.currentField, examState.currentIndex - 1);
  } else {
    showToast('Ini adalah soal pertama dalam pilar ini (pilar sebelumnya telah terkunci).', 'info');
  }
}

/**
 * Enter break phase between fields
 */
function startBreakPhase(nextField) {
  // Lock the completed field so student CANNOT return to it!
  if (examState.currentField) {
    examState.completedFields[examState.currentField] = true;
  }

  examState.phase = 'break';
  
  // Pause global timer
  if (globalTimer) globalTimer.pause();
  
  // Hide main view, show break view
  document.getElementById('exam-layout-view').classList.add('hidden');
  const breakScreen = document.getElementById('break-screen-view');
  breakScreen.classList.remove('hidden');
  
  document.getElementById('next-field-title').textContent = FIELD_LABELS[nextField];
  
  // Setup break timer (5 mins)
  if (currentBreakTimer) {
    currentBreakTimer.destroy();
  }
  
  currentBreakTimer = new CountdownTimer(BREAK_DURATION, {
    onTick: (s) => {
      document.getElementById('break-timer-display').textContent = formatTime(s);
    },
    onComplete: () => {
      endBreakPhase(nextField);
    }
  });
  currentBreakTimer.start();
  
  // Setup Skip button action
  const skipBtn = document.getElementById('btn-skip-break');
  skipBtn.onclick = () => {
    endBreakPhase(nextField);
  };
}

/**
 * End break phase and resume exam
 */
function endBreakPhase(nextField) {
  if (currentBreakTimer) {
    currentBreakTimer.destroy();
    currentBreakTimer = null;
  }
  
  document.getElementById('break-screen-view').classList.add('hidden');
  document.getElementById('exam-layout-view').classList.remove('hidden');
  
  // Set new 30-minute timer for the next pillar
  const newDuration = (typeof FIELD_DURATIONS !== 'undefined' && FIELD_DURATIONS[nextField]) 
    ? FIELD_DURATIONS[nextField] 
    : 30 * 60;
    
  examState.timeRemaining = newDuration;
  
  if (globalTimer) {
    globalTimer.destroy();
  }
  
  globalTimer = new CountdownTimer(examState.timeRemaining, {
    onTick: (s) => {
      examState.timeRemaining = s;
      updateTimerDisplay(s);
    },
    onComplete: () => {
      const currentIdx = FIELDS.indexOf(examState.currentField);
      if (currentIdx < FIELDS.length - 1) {
        startBreakPhase(FIELDS[currentIdx + 1]);
      } else {
        submitExam('timed_out');
      }
    },
    onWarning: () => {
      document.getElementById('global-timer').classList.add('timer-critical');
      showToast('Sisa waktu kurang dari 5 menit untuk pilar ini!', 'warning');
    },
    warningAt: 300
  });
  globalTimer.start();

  // Load next section
  loadQuestion(nextField, 0);
}

/**
 * Submit exam session and redirect
 */
async function submitExam(reason = 'manual') {
  try {
    examState.phase = 'done';
    
    // Stop timers
    if (globalTimer) globalTimer.destroy();
    if (currentBreakTimer) currentBreakTimer.destroy();
    
    // Show overlay loading
    document.getElementById('exam-loader').classList.remove('hidden');
    document.getElementById('loader-text').textContent = 'Menghitung skor dan mengirim hasil...';
    
    // Panggil RPC submitExam yang berjalan cepat di server (SECURITY DEFINER)
    // Menghitung skor, update exam_sessions, insert results, update participants sekaligus.
    const res = await apiSubmitExam(examState.sessionId, examState.participant.id);

    const scores = {
      memory:  res.score_memory  || 0,
      spatial: res.score_spatial || 0,
      numeric: res.score_numeric || 0,
      logic:   res.score_logic   || 0
    };
    const totalScore = res.score_total || 0;
      
    // Clear local storage backups
    localRemove('answers_backup');
    localRemove('time_remaining');
    localRemove('participant');
    
    // Show final submit success screen (skor disembunyikan dari peserta, disimpan khusus untuk Admin)
    document.getElementById('exam-layout-view').classList.add('hidden');
    document.getElementById('exam-loader').classList.add('hidden');
    document.getElementById('exam-finished-view').classList.remove('hidden');
    
    document.getElementById('result-summary').innerHTML = `
      <div style="text-align: center; padding: 20px 10px;">
        <div style="font-size: 48px; margin-bottom: 10px;">🏆✨</div>
        <h2 style="font-size: 24px; color: var(--gold); margin-bottom: 12px; font-weight: 700;">
          Terima Kasih, Dormitizen of Champions!
        </h2>
        <p style="font-size: 15px; color: var(--text-secondary); line-height: 1.6; max-width: 500px; margin: 0 auto 20px;">
          Seluruh jawaban Anda telah berhasil tersimpan dengan aman ke dalam sistem seleksi <strong>Clash of Dormitory Season 3</strong>.
        </p>
        <div style="background: rgba(255,255,255,0.04); border: 1px dashed var(--border-subtle); border-radius: var(--radius-lg); padding: 18px; max-width: 480px; margin: 0 auto 24px;">
          <p style="font-size: 14px; color: var(--text-primary); margin-bottom: 6px; font-weight: 600;">
            📢 Pengumuman Hasil & Cast Reveal
          </p>
          <p style="font-size: 13px; color: var(--text-muted); margin: 0;">
            Nilai akhir dan perwakilan 4 peserta terpilih dari gedung Anda akan diumumkan secara resmi saat <strong>Cast Reveal Semester Baru</strong>.
          </p>
        </div>
        <p style="font-size: 14px; color: var(--color-success-text); font-weight: 500;">
          Semoga beruntung dan sampai jumpa di arena pertempuran! 🔥
        </p>
      </div>
    `;

  } catch (err) {
    console.error('Submission error:', err);
    showToast('Terjadi kesalahan submit: ' + err.message, 'error');
  }
}

/* ============================================================
   UI HELPERS & SIDEBAR GENERATION
   ============================================================ */

/**
 * Display global time remaining
 */
function updateTimerDisplay(seconds) {
  const el = document.getElementById('global-timer');
  if (el) {
    el.textContent = formatTime(seconds);
  }
}

/**
 * Build the questions list navigation grid inside the sidebar
 */
function buildNavigationSidebar() {
  const container = document.getElementById('nav-grid-container');
  if (!container) return;
  
  container.innerHTML = '';
  container.style.display = 'flex';
  container.style.flexDirection = 'column';
  container.style.gap = '15px';
  container.style.width = '100%';
  
  FIELDS.forEach(field => {
    const questions = examState.allQuestions[field];
    if (!questions || !questions.length) return;

    const section = document.createElement('div');
    section.className = `nav-field-section nav-field-${field}`;
    section.style.width = '100%';

    const header = document.createElement('h4');
    header.className = 'nav-field-header';
    header.style.marginBottom = '8px';
    header.style.fontSize = '12px';
    header.style.fontWeight = '700';
    header.style.textTransform = 'uppercase';
    header.style.color = 'var(--gold)';
    header.style.borderBottom = '1px solid var(--border-subtle)';
    header.style.paddingBottom = '4px';
    header.textContent = `${FIELD_LABELS[field]} (${questions.length} Soal)`;
    section.appendChild(header);

    const grid = document.createElement('div');
    grid.style.display = 'grid';
    grid.style.gridTemplateColumns = 'repeat(10, 1fr)';
    grid.style.gap = '8px';
    grid.style.width = '100%';

    questions.forEach((q, idx) => {
      const btn = document.createElement('button');
      btn.id = `nav-btn-${field}-${idx}`;
      btn.textContent = idx + 1;
      btn.className = 'nav-grid-btn';
      if (examState.answers[q.id] !== undefined) {
        btn.classList.add('answered');
      }
      
      btn.addEventListener('click', () => {
        if (examState.phase === 'observation') {
          showToast('Selesaikan observasi terlebih dahulu!', 'warning');
          return;
        }
        if (examState.phase === 'break') return;
        
        loadQuestion(field, idx);

        if (typeof toggleNavGridModal === 'function') {
          toggleNavGridModal();
        } else {
          const modal = document.getElementById('nav-grid-modal');
          if (modal) {
            modal.classList.add('hidden');
            modal.classList.remove('active');
            modal.style.display = 'none';
          }
        }
      });
      
      grid.appendChild(btn);
    });

    section.appendChild(grid);
    container.appendChild(section);
  });
}

/**
 * Update visual active/highlight state of active sidebar node
 */
function updateNavigationUI() {
  // Remove active highlight from all
  document.querySelectorAll('.nav-grid-btn').forEach(btn => {
    btn.classList.remove('active');
  });
  
  // Add active class to current
  const activeBtn = document.getElementById(`nav-btn-${examState.currentField}-${examState.currentIndex}`);
  if (activeBtn) {
    activeBtn.classList.add('active');
    activeBtn.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
  }

  // Update Field tabs header styles
  document.querySelectorAll('.field-tab').forEach(tab => {
    tab.classList.remove('active');
  });
  const activeTab = document.getElementById(`tab-${examState.currentField}`);
  if (activeTab) {
    activeTab.classList.add('active');
  }

  // Disable/enable previous button
  const prevBtn = document.getElementById('btn-prev');
  if (prevBtn) {
    if (examState.currentField === 'memory' && examState.currentIndex === 0) {
      prevBtn.disabled = true;
    } else {
      prevBtn.disabled = false;
    }
  }

  // Next / Submit button text
  const nextBtn = document.getElementById('btn-next');
  if (nextBtn) {
    const isLastField = examState.currentField === 'logic';
    const isLastQuestion = examState.currentIndex === examState.allQuestions[examState.currentField].length - 1;
    
    if (isLastField && isLastQuestion) {
      nextBtn.textContent = 'Submit Ujian';
      nextBtn.className = 'btn btn-primary';
    } else {
      nextBtn.textContent = 'Selanjutnya';
      nextBtn.className = 'btn btn-secondary';
    }
  }
}

/**
 * Enable/Disable action buttons during observation to prevent skipping
 */
function setNavButtonsEnabled(enabled) {
  const prevBtn = document.getElementById('btn-prev');
  const nextBtn = document.getElementById('btn-next');
  
  if (prevBtn) prevBtn.disabled = !enabled || (examState.currentField === 'memory' && examState.currentIndex === 0);
  if (nextBtn) nextBtn.disabled = !enabled;
  
  // Disable sidebar grid clickables
  document.querySelectorAll('.nav-grid-btn').forEach(btn => {
    btn.disabled = !enabled;
  });
}

/**
 * Confirmation dialog to prevent premature submissions
 */
function showConfirmSubmitModal() {
  const modal = document.getElementById('confirm-submit-modal');
  if (modal) {
    modal.classList.add('active');
    
    // Count answered vs total questions
    let answered = 0;
    let total = 0;
    FIELDS.forEach(f => {
      total += examState.allQuestions[f].length;
      examState.allQuestions[f].forEach(q => {
        if (examState.answers[q.id] !== undefined) answered++;
      });
    });
    
    document.getElementById('submit-modal-stats').textContent = `Anda telah menjawab ${answered} dari ${total} soal.`;
  }
}

function closeConfirmSubmitModal() {
  const modal = document.getElementById('confirm-submit-modal');
  if (modal) modal.classList.remove('active');
}

/* ============================================================
   ANTI-CHEAT SYSTEM & SAVE BACKUPS
   ============================================================ */

function setupAntiCheat() {
  // Tab switching detection
  document.addEventListener('visibilitychange', async () => {
    if (document.hidden && examState.phase === 'answering') {
      try {
        // Increment count in DB
        await db.rpc('increment_tab_switch', { p_session_id: examState.sessionId });
        
        // Show overlay modal alert
        const cheatModal = document.getElementById('tab-warning-modal');
        if (cheatModal) cheatModal.classList.remove('hidden');
      } catch (e) {
        console.error('Error incrementing tab switch counter:', e);
      }
    }
  });

  // Block cut copy paste contextmenu
  ['copy', 'cut', 'paste', 'contextmenu'].forEach(ev => {
    document.addEventListener(ev, e => e.preventDefault());
  });
  
  // Close cheat modal handler
  const btnCloseWarning = document.getElementById('btn-close-warning');
  if (btnCloseWarning) {
    btnCloseWarning.addEventListener('click', () => {
      document.getElementById('tab-warning-modal').classList.add('hidden');
    });
  }

  // Auto save backups to local storage every 10 seconds
  setInterval(() => {
    if (examState.phase === 'answering') {
      localSave('answers_backup', examState.answers);
      localSave('time_remaining', examState.timeRemaining);
    }
  }, 10000);
}

// Bind load event
window.addEventListener('DOMContentLoaded', () => {
  // Bind actions
  const prevBtn = document.getElementById('btn-prev');
  if (prevBtn) prevBtn.addEventListener('click', prevQuestion);
  
  const nextBtn = document.getElementById('btn-next');
  if (nextBtn) nextBtn.addEventListener('click', nextQuestion);
  
  const confirmBtn = document.getElementById('btn-confirm-submit');
  if (confirmBtn) {
    confirmBtn.addEventListener('click', () => {
      closeConfirmSubmitModal();
      submitExam('manual');
    });
  }
  
  const cancelBtn = document.getElementById('btn-cancel-submit');
  if (cancelBtn) cancelBtn.addEventListener('click', closeConfirmSubmitModal);

  // Setup security policies
  setupAntiCheat();

  // Run initializer
  initExam();
});
