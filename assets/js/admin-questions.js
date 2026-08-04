// ============================================================
// ADMIN QUESTIONS LOGIC — assets/js/admin-questions.js
// ============================================================

let allQuestionsList = [];

/**
 * Fetch and load questions with filters
 */
async function loadQuestionsData() {
  try {
    const filterField = document.getElementById('filter-field').value;
    const filterType = document.getElementById('filter-type').value;
    const filterGroup = document.getElementById('filter-group')?.value || '';
    const sortBy = document.getElementById('sort-questions')?.value || 'group_asc';
    const searchVal = document.getElementById('search-questions').value.toLowerCase().trim();

    let query = db.from('questions').select('*');

    if (filterField) {
      query = query.eq('field', filterField);
    }
    if (filterType) {
      query = query.eq('question_type', filterType);
    }
    if (filterGroup) {
      query = query.eq('group_name', filterGroup);
    }

    // Apply Dynamic Sorting
    if (sortBy === 'group_asc') {
      query = query.order('group_name', { ascending: true }).order('sort_order', { ascending: true });
    } else if (sortBy === 'field_asc') {
      query = query.order('field', { ascending: true }).order('sort_order', { ascending: true });
    } else if (sortBy === 'created_desc') {
      query = query.order('created_at', { ascending: false });
    } else {
      query = query.order('sort_order', { ascending: true });
    }

    const { data, error } = await query;
    if (error) throw error;

    allQuestionsList = data || [];

    // Filter locally by search keywords
    let filtered = allQuestionsList;
    if (searchVal) {
      filtered = allQuestionsList.filter(q => 
        (q.question_text && q.question_text.toLowerCase().includes(searchVal)) ||
        (q.group_name && q.group_name.toLowerCase().includes(searchVal)) ||
        (q.notes && q.notes.toLowerCase().includes(searchVal))
      );
    }

    renderQuestionsTable(filtered);
    populateMemoryGroupDropdown();

  } catch (err) {
    console.error('Error fetching questions:', err);
    showToast('Gagal memuat bank soal: ' + err.message, 'error');
  }
}

/**
 * Render Sub-Group Quick Chips Manager
 */
function renderSubGroupChips() {
  const container = document.getElementById('subgroup-chips-container');
  const badge = document.getElementById('subgroup-count-badge');
  const groupFilterSelect = document.getElementById('filter-group');
  if (!container) return;

  const groupStats = {};
  allQuestionsList.forEach(q => {
    if (q.group_name) {
      if (!groupStats[q.group_name]) {
        groupStats[q.group_name] = { field: q.field, count: 0, hasObs: false };
      }
      groupStats[q.group_name].count += 1;
      if (q.obs_enabled) groupStats[q.group_name].hasObs = true;
    }
  });

  const groupKeys = Object.keys(groupStats).sort();
  if (badge) badge.textContent = `${groupKeys.length} Sub-Grup Terdaftar`;

  // Update filter-group dropdown if empty
  if (groupFilterSelect && groupFilterSelect.options.length <= 1) {
    groupFilterSelect.innerHTML = '<option value="">📁 Semua Sub-Grup</option>';
    groupKeys.forEach(grp => {
      const opt = document.createElement('option');
      opt.value = grp;
      opt.textContent = `📁 ${grp} (${groupStats[grp].count} Soal)`;
      groupFilterSelect.appendChild(opt);
    });
  }

  container.innerHTML = '';
  if (!groupKeys.length) {
    container.innerHTML = '<span style="font-size: 12px; color: var(--text-muted);">Belum ada sub-grup terdaftar.</span>';
    return;
  }

  groupKeys.forEach(grp => {
    const info = groupStats[grp];
    const chip = document.createElement('div');
    chip.style.cssText = 'display: inline-flex; align-items: center; gap: 6px; padding: 5px 10px; background: rgba(255, 200, 55, 0.08); border: 1px solid var(--border-gold); border-radius: 6px; font-size: 12px; font-family: var(--font-secondary); color: #E2E8F0;';
    
    const obsBadge = info.hasObs ? '👁️ ' : '';
    chip.innerHTML = `
      <span>${obsBadge}<strong>${grp}</strong> <small style="color: var(--metallic-gold);">(${info.count} Soal)</small></span>
      <button class="btn btn-primary" style="padding: 2px 6px; font-size: 10px; border-radius: 4px; line-height: 1;" title="Tambah Soal Ke Sub-Grup Ini" onclick="quickAddQuestionToGroup('${grp}', '${info.field}')">
        + Soal
      </button>
    `;
    container.appendChild(chip);
  });
}

function quickAddQuestionToGroup(groupName, fieldName) {
  openCreateQuestionModal();
  
  if (fieldName) {
    document.getElementById('q-field').value = fieldName;
    onFieldChange();
  }

  const grpSelect = document.getElementById('q-group-select');
  if (grpSelect) {
    // Check if option exists in dropdown
    let found = false;
    for (let i = 0; i < grpSelect.options.length; i++) {
      if (grpSelect.options[i].value === groupName) {
        grpSelect.selectedIndex = i;
        found = true;
        break;
      }
    }
    if (!found) {
      const opt = document.createElement('option');
      opt.value = groupName;
      opt.textContent = `📁 ${groupName}`;
      grpSelect.appendChild(opt);
      grpSelect.value = groupName;
    }
    onGroupSelectChange();
  }
}

/**
 * Populate Memory Group Dropdown from existing database questions
 */
function populateMemoryGroupDropdown() {
  const sel = document.getElementById('q-group-select');
  if (!sel) return;

  sel.innerHTML = '<option value="__NEW__">➕ [Buat Kelompok Hafalan Baru]</option>';

  const memoryGroups = {};
  allQuestionsList.forEach(q => {
    if (q.field === 'memory' && q.group_name) {
      if (!memoryGroups[q.group_name]) {
        memoryGroups[q.group_name] = { count: 0, hasObs: false };
      }
      memoryGroups[q.group_name].count += 1;
      if (q.obs_enabled) memoryGroups[q.group_name].hasObs = true;
    }
  });

  Object.keys(memoryGroups).sort().forEach(grp => {
    const opt = document.createElement('option');
    opt.value = grp;
    opt.textContent = `📁 ${grp} (${memoryGroups[grp].count} Soal Tersambung)`;
    sel.appendChild(opt);
  });
}

function onFieldChange() {
  const field = document.getElementById('q-field').value;
  const grpSelectBox = document.getElementById('q-group-select')?.parentElement;
  
  if (field === 'memory') {
    if (grpSelectBox) grpSelectBox.classList.remove('hidden');
  } else {
    if (grpSelectBox) grpSelectBox.classList.add('hidden');
  }
}

function onGroupSelectChange() {
  const selVal = document.getElementById('q-group-select').value;
  const grpInput = document.getElementById('q-group');
  const banner = document.getElementById('memory-group-smart-banner');
  const bannerText = document.getElementById('memory-group-banner-text');
  const obsCheck = document.getElementById('q-obs-enabled');

  if (selVal === '__NEW__') {
    grpInput.value = '';
    grpInput.removeAttribute('readonly');
    obsCheck.checked = true;
    if (banner) banner.classList.add('hidden');
    toggleObsSection();
  } else {
    grpInput.value = selVal;
    grpInput.setAttribute('readonly', 'true');

    // Count existing questions in this group
    const existing = allQuestionsList.filter(q => q.field === 'memory' && q.group_name === selVal);
    const hasPrimaryObs = existing.some(q => q.obs_enabled);

    if (hasPrimaryObs) {
      // Uncheck observation for subsequent questions in the same group!
      obsCheck.checked = false;
      toggleObsSection();

      if (banner && bannerText) {
        banner.classList.remove('hidden');
        bannerText.innerHTML = `🔗 <strong>Tersambung ke Kelompok Hafalan "${selVal}"</strong><br>Soal ini akan menjadi <strong>Soal Ke-${existing.length + 1}</strong> dalam kelompok ini. Media hafalan tayang 1X pada soal pertama, sehingga soal ini otomatis tanpa tayangan ulang media hafalan.`;
      }
    } else {
      obsCheck.checked = true;
      toggleObsSection();
      if (banner) banner.classList.add('hidden');
    }
  }
}

/**
 * Render list rows
 */
function renderQuestionsTable(questions) {
  const tbody = document.getElementById('questions-tbody');
  if (!tbody) return;

  tbody.innerHTML = '';

  if (!questions || !questions.length) {
    tbody.innerHTML = `<tr><td colspan="7" style="text-align: center; color: var(--text-muted);">Tidak ada soal ditemukan.</td></tr>`;
    return;
  }

  questions.forEach(q => {
    const tr = document.createElement('tr');
    
    // Status text label
    const statusText = q.is_active ? 'AKTIF' : 'DRAFT';
    const statusStyle = q.is_active ? 'color: var(--color-logic);' : 'color: var(--text-muted);';
    
    // Snip question text to prevent table bloat
    let textSnippet = q.question_text || '';
    if (textSnippet.length > 50) textSnippet = textSnippet.substring(0, 50) + '...';
    if (q.question_latex) textSnippet = `<code style="color: var(--gold);">${textSnippet}</code>`;

    tr.innerHTML = `
      <td><span class="badge badge-${q.field}">${q.field.toUpperCase()}</span></td>
      <td><code>${q.group_name}</code></td>
      <td><span style="font-size: 12px; color: var(--text-secondary);">${q.question_type}</span></td>
      <td>${textSnippet}</td>
      <td style="font-family: var(--font-mono); font-size: 12px;">+${q.points} / -${q.penalty}</td>
      <td style="${statusStyle} font-weight: bold; font-size: 12px;">${statusText}</td>
      <td>
        <div style="display: flex; gap: 5px;">
          <button class="btn btn-secondary" style="padding: 4px 8px; font-size: 11px;" onclick="openEditQuestionModal('${q.id}')">Edit</button>
          <button class="btn btn-danger" style="padding: 4px 8px; font-size: 11px;" onclick="deleteQuestion('${q.id}')">Hapus</button>
        </div>
      </td>
    `;
    
    tbody.appendChild(tr);
  });
}

/**
 * Modal handlers
 */
function openCreateQuestionModal() {
  document.getElementById('modal-title-text').textContent = 'Tambah Soal Baru';
  document.getElementById('question-form').reset();
  document.getElementById('question-id').value = '';
  
  // Set default values
  document.getElementById('q-points').value = 4;
  document.getElementById('q-penalty').value = 1;
  document.getElementById('q-sort').value = 0;
  document.getElementById('q-active').checked = true;

  onQuestionTypeChange();
  toggleObsSection();
  onFieldChange();
  populateMemoryGroupDropdown();

  const modal = document.getElementById('question-modal');
  if (modal) {
    modal.classList.add('active');
    modal.classList.remove('hidden');
  }
}

function openQuestionModal(q) {
  document.getElementById('question-id').value = q.id || '';
  document.getElementById('q-field').value = q.field || 'memory';
  document.getElementById('q-group').value = q.group_name || '';
  document.getElementById('q-type').value = q.question_type || 'multiple-choice';
  document.getElementById('q-latex').checked = !!q.question_latex;
  document.getElementById('q-text').value = q.question_text || '';
  
  // Observation values
  document.getElementById('q-obs-enabled').checked = !!q.obs_enabled;
  document.getElementById('q-obs-type').value = q.obs_type || 'image';
  document.getElementById('q-obs-duration').value = q.obs_duration || '';
  document.getElementById('q-obs-media-url').value = q.obs_media_url || '';
  document.getElementById('q-obs-text').value = q.obs_text || '';
  
  // Flash slides JSON
  document.getElementById('q-flash-slides').value = q.flash_slides ? JSON.stringify(q.flash_slides) : '';

  // Options A-D
  document.getElementById('q-opt-a').value = q.option_a || '';
  document.getElementById('q-opt-b').value = q.option_b || '';
  document.getElementById('q-opt-c').value = q.option_c || '';
  document.getElementById('q-opt-d').value = q.option_d || '';
  
  document.getElementById('q-correct').value = q.correct_answer !== undefined ? q.correct_answer : 0;
  document.getElementById('q-points').value = q.points !== undefined ? q.points : 4;
  document.getElementById('q-penalty').value = q.penalty !== undefined ? q.penalty : 1;
  document.getElementById('q-sort').value = q.sort_order || 0;
  document.getElementById('q-active').checked = !!q.is_active;
  document.getElementById('q-notes').value = q.notes || '';

  onQuestionTypeChange();
  toggleObsSection();
  toggleObsMediaFields();

  const modal = document.getElementById('question-modal');
  if (modal) {
    modal.classList.add('active');
    modal.classList.remove('hidden');
  }
}

function openEditQuestionModal(questionId) {
  const q = allQuestionsList.find(x => x.id === questionId);
  if (q) {
    document.getElementById('modal-title-text').textContent = 'Edit Soal';
    openQuestionModal(q);
  }
}

function closeQuestionModal() {
  const modal = document.getElementById('question-modal');
  if (modal) {
    modal.classList.remove('active');
    modal.classList.add('hidden');
  }
}

/**
 * Handle HTML form interactive element displays
 */
function onQuestionTypeChange() {
  const type = document.getElementById('q-type').value;
  const infoLabel = document.getElementById('choices-uploader-info');
  const flashSection = document.getElementById('flash-slides-section');

  if (type === 'image-choice') {
    infoLabel.classList.remove('hidden');
    // Change options placeholder to URL hints
    document.getElementById('q-opt-a').placeholder = 'URL Gambar Opsi A';
    document.getElementById('q-opt-b').placeholder = 'URL Gambar Opsi B';
    document.getElementById('q-opt-c').placeholder = 'URL Gambar Opsi C';
    document.getElementById('q-opt-d').placeholder = 'URL Gambar Opsi D';
  } else {
    infoLabel.classList.add('hidden');
    document.getElementById('q-opt-a').placeholder = '';
    document.getElementById('q-opt-b').placeholder = '';
    document.getElementById('q-opt-c').placeholder = '';
    document.getElementById('q-opt-d').placeholder = '';
  }

  if (type === 'flash-sequence') {
    flashSection.classList.remove('hidden');
  } else {
    flashSection.classList.add('hidden');
  }
}

function toggleObsSection() {
  const isEnabled = document.getElementById('q-obs-enabled').checked;
  const fields = document.getElementById('obs-form-fields');
  
  if (isEnabled) {
    fields.classList.remove('hidden');
    toggleObsMediaFields();
  } else {
    fields.classList.add('hidden');
  }
}

function toggleObsMediaFields() {
  const type = document.getElementById('q-obs-type').value;
  const uploader = document.getElementById('obs-media-uploader-box');
  const textBox = document.getElementById('obs-text-box');

  if (type === 'text') {
    uploader.classList.add('hidden');
    textBox.classList.remove('hidden');
  } else {
    uploader.classList.remove('hidden');
    textBox.classList.add('hidden');
  }
}

/**
 * Upload media file directly to Supabase storage
 */
async function uploadMediaFile(file, field, group) {
  const fileExt = file.name.split('.').pop();
  const fileName = `${Date.now()}_${Math.random().toString(36).substring(2, 10)}.${fileExt}`;
  
  // Build target folder e.g. memory/floor-plan/file.png
  const filePath = `${field}/${group}/${fileName}`;
  
  const { data, error } = await db.storage.from('exam-media').upload(filePath, file);
  if (error) throw error;
  
  const { data: { publicUrl } } = db.storage.from('exam-media').getPublicUrl(filePath);
  return publicUrl;
}

/**
 * Handle form submit
 */
async function submitQuestionForm() {
  const btnSave = document.getElementById('btn-save-question');
  
  // Read form values
  const questionId = document.getElementById('question-id').value;
  const field = document.getElementById('q-field').value;
  const group = document.getElementById('q-group').value.trim();
  const type = document.getElementById('q-type').value;
  const isLatex = document.getElementById('q-latex').checked;
  const text = document.getElementById('q-text').value.trim();

  const obsEnabled = document.getElementById('q-obs-enabled').checked;
  const obsType = document.getElementById('q-obs-type').value;
  const obsDuration = document.getElementById('q-obs-duration').value;
  let obsMediaUrl = document.getElementById('q-obs-media-url').value.trim();
  const obsText = document.getElementById('q-obs-text').value.trim();
  
  let flashSlides = null;
  const flashText = document.getElementById('q-flash-slides').value.trim();
  if (type === 'flash-sequence' && flashText) {
    try {
      flashSlides = JSON.parse(flashText);
    } catch (e) {
      showToast('Format JSON Flash Slides salah!', 'error');
      return;
    }
  }

  const optionA = document.getElementById('q-opt-a').value.trim();
  const optionB = document.getElementById('q-opt-b').value.trim();
  const optionC = document.getElementById('q-opt-c').value.trim();
  const optionD = document.getElementById('q-opt-d').value.trim();

  const correct = parseInt(document.getElementById('q-correct').value);
  const points = parseInt(document.getElementById('q-points').value);
  const penalty = parseInt(document.getElementById('q-penalty').value);
  const sortOrder = parseInt(document.getElementById('q-sort').value);
  const isActive = document.getElementById('q-active').checked;
  const notes = document.getElementById('q-notes').value.trim();

  if (!group || !text || !optionA || !optionB || !optionC || !optionD) {
    showToast('Harap isi semua kolom wajib!', 'warning');
    return;
  }

  btnSave.disabled = true;
  btnSave.textContent = 'Menyimpan...';

  try {
    // 1. Upload files first if selected
    const obsFileInput = document.getElementById('obs-media-file');
    const file = obsFileInput.files[0];
    
    if (obsEnabled && file && obsType !== 'text') {
      showToast('Mengupload file media observasi...', 'info');
      obsMediaUrl = await uploadMediaFile(file, field, group);
    }

    const payload = {
      field: field,
      group_name: group,
      question_type: type,
      question_text: text,
      question_latex: isLatex,
      obs_enabled: obsEnabled,
      obs_type: obsEnabled ? obsType : null,
      obs_duration: obsEnabled ? parseInt(obsDuration) || null : null,
      obs_media_url: obsEnabled && obsType !== 'text' ? obsMediaUrl : null,
      obs_text: obsEnabled && obsType === 'text' ? obsText : null,
      flash_slides: flashSlides,
      option_a: optionA,
      option_b: optionB,
      option_c: optionC,
      option_d: optionD,
      options_are_images: type === 'image-choice',
      correct_answer: correct,
      points: points,
      penalty: penalty,
      sort_order: sortOrder,
      is_active: isActive,
      notes: notes,
      updated_at: new Date().toISOString()
    };

    if (questionId) {
      // Edit mode
      const { error } = await db
        .from('questions')
        .update(payload)
        .eq('id', questionId);
      
      if (error) throw error;
      showToast('Soal berhasil diperbarui!', 'success');
    } else {
      // Create mode
      const { error } = await db
        .from('questions')
        .insert([payload]);
        
      if (error) throw error;
      showToast('Soal baru berhasil ditambahkan!', 'success');
    }

    closeQuestionModal();
    loadQuestionsData();

  } catch (err) {
    console.error('CRUD Save error:', err);
    showToast('Gagal menyimpan soal: ' + err.message, 'error');
  } finally {
    btnSave.disabled = false;
    btnSave.textContent = 'Simpan Soal';
  }
}

/**
 * Delete question from database
 */
async function deleteQuestion(questionId) {
  if (!confirm('Apakah Anda yakin ingin menghapus soal ini? Tindakan ini tidak dapat dibatalkan.')) {
    return;
  }

  try {
    // Delete associated answers first to prevent foreign key error
    await db.from('answers').delete().eq('question_id', questionId);

    // Delete question
    const { error } = await db
      .from('questions')
      .delete()
      .eq('id', questionId);

    if (error) throw error;
    showToast('Soal berhasil dihapus!', 'success');
    loadQuestionsData();

  } catch (err) {
    console.error('Delete question error:', err);
    showToast('Gagal menghapus soal: ' + err.message, 'error');
  }
}

/**
 * Sub-Group Order Sequence Manager
 */
function openGroupOrderModal() {
  const modal = document.getElementById('group-order-modal');
  const container = document.getElementById('group-order-list-container');
  if (!modal || !container) return;

  // Group questions by sub-group and find min sort_order
  const groupMap = {};
  allQuestionsList.forEach(q => {
    if (q.group_name) {
      if (!groupMap[q.group_name]) {
        groupMap[q.group_name] = {
          group_name: q.group_name,
          field: q.field,
          minSort: q.sort_order || 999,
          count: 0
        };
      }
      groupMap[q.group_name].count += 1;
      if ((q.sort_order || 0) < groupMap[q.group_name].minSort) {
        groupMap[q.group_name].minSort = q.sort_order || 0;
      }
    }
  });

  const groups = Object.values(groupMap).sort((a, b) => a.minSort - b.minSort);
  container.innerHTML = '';

  if (!groups.length) {
    container.innerHTML = '<span style="font-size: 12px; color: var(--text-muted);">Belum ada sub-grup di database.</span>';
  } else {
    groups.forEach((g, idx) => {
      const row = document.createElement('div');
      row.style.cssText = 'display: flex; justify-content: space-between; align-items: center; padding: 10px 14px; background: rgba(15, 20, 31, 0.8); border: 1px solid var(--border-subtle); border-radius: 8px;';
      
      row.innerHTML = `
        <div style="display: flex; align-items: center; gap: 10px;">
          <span class="badge badge-${g.field}">${g.field.toUpperCase()}</span>
          <strong style="color: #FFF; font-family: var(--font-secondary); font-size: 14px;">${g.group_name}</strong>
          <small style="color: var(--metallic-gold);">(${g.count} Soal)</small>
        </div>
        <div style="display: flex; align-items: center; gap: 8px;">
          <label style="font-size: 12px; color: var(--text-secondary);">Posisi Urutan:</label>
          <input type="number" class="group-seq-input input-field" data-group="${g.group_name}" value="${idx + 1}" min="1" style="width: 70px; padding: 4px 8px; text-align: center;">
          <button class="btn btn-danger" style="padding: 4px 8px; font-size: 11px; margin-left: 6px;" title="Hapus Seluruh Soal Dalam Sub-Grup Ini" onclick="deleteEntireSubGroup('${g.group_name}', ${g.count})">🗑️ Hapus</button>
        </div>
      `;
      container.appendChild(row);
    });
  }

  modal.classList.remove('hidden');
  modal.classList.add('active');
}

function closeGroupOrderModal() {
  const modal = document.getElementById('group-order-modal');
  if (modal) {
    modal.classList.remove('active');
    modal.classList.add('hidden');
  }
}

/**
 * Delete ALL questions in an entire Sub-Group at once with cascade handling
 */
async function deleteEntireSubGroup(groupName, count) {
  if (!confirm(`⚠️ PERINGATAN: SELURUH ${count} SOAL DALAM SUB-GRUP "${groupName}" AKAN DIHAPUS TOTAL DARI DATABASE!\n\nApakah Anda yakin ingin menghapus seluruh sub-grup ini?`)) {
    return;
  }

  try {
    // 1. Delete associated answers first
    const { data: qIds } = await db.from('questions').select('id').eq('group_name', groupName);
    if (qIds && qIds.length) {
      const ids = qIds.map(x => x.id);
      await db.from('answers').delete().in('question_id', ids);
    }

    // 2. Delete questions in group
    const { error } = await db.from('questions').delete().eq('group_name', groupName);
    if (error) throw error;

    showToast(`Seluruh ${count} soal dalam sub-grup "${groupName}" berhasil dihapus!`, 'success');
    loadQuestionsData(); // Refresh main table
    
    setTimeout(() => {
      openGroupOrderModal();
    }, 200);
  } catch (err) {
    console.error('Delete sub-group error:', err);
    showToast('Gagal menghapus sub-grup: ' + err.message, 'error');
  }
}

async function saveGroupOrderSequence() {
  const inputs = document.querySelectorAll('.group-seq-input');
  if (!inputs || !inputs.length) return;

  const btnSave = document.getElementById('btn-save-group-order');
  if (btnSave) btnSave.disabled = true;

  try {
    const updates = [];
    inputs.forEach(inp => {
      const groupName = inp.getAttribute('data-group');
      const seqIndex = parseInt(inp.value) || 1;
      
      // Get all questions in this group
      const questionsInGroup = allQuestionsList
        .filter(q => q.group_name === groupName)
        .sort((a, b) => (a.sort_order || 0) - (b.sort_order || 0));

      // Re-assign sort_order based on group position (e.g. seq 1 -> sort_order 1..5)
      const baseSortOrder = (seqIndex - 1) * 10;
      questionsInGroup.forEach((q, subIdx) => {
        const newSortOrder = baseSortOrder + (subIdx + 1);
        updates.push(
          db.from('questions').update({ sort_order: newSortOrder }).eq('id', q.id)
        );
      });
    });

    await Promise.all(updates);
    showToast('Urutan tampil sub-grup berhasil diperbarui!', 'success');
    closeGroupOrderModal();
    loadQuestionsData(); // Refresh list

  } catch (err) {
    console.error('Save group order error:', err);
    showToast('Gagal menyimpan urutan sub-grup: ' + err.message, 'error');
  } finally {
    if (btnSave) btnSave.disabled = false;
  }
}

// Bind file label changes
window.addEventListener('DOMContentLoaded', () => {
  loadQuestionsData();
  
  const fileInput = document.getElementById('obs-media-file');
  const label = document.getElementById('obs-file-label');
  
  if (fileInput && label) {
    fileInput.addEventListener('change', () => {
      const file = fileInput.files[0];
      if (file) {
        label.textContent = `File dipilih: ${file.name} (${Math.round(file.size / 1024)} KB)`;
      } else {
        label.textContent = 'Seret atau klik untuk pilih file media';
      }
    });
  }
});
