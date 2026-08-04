// ============================================================
// QUESTION RENDERER — assets/js/question-renderer.js
// ============================================================

/**
 * Render a question to the specified container element
 * @param {Object} question - The question object from database
 * @param {HTMLElement} containerEl - The container element to render into
 */
function renderQuestion(question, containerEl) {
  containerEl.innerHTML = '';
  
  if (!question) {
    containerEl.innerHTML = '<div class="question-text">Tidak ada soal.</div>';
    return;
  }
  
  // Render teks pertanyaan
  const qText = document.createElement('div');
  qText.className = 'question-text animate-fade-in';
  
  if (question.question_latex) {
    try {
      // Check if it has text mixed with math, or just math.
      // If it's a display equation, wrap in displayMode.
      katex.render(question.question_text, qText, { 
        throwOnError: false,
        displayMode: true
      });
    } catch (e) {
      console.error('KaTeX rendering error:', e);
      qText.textContent = question.question_text;
    }
  } else {
    qText.textContent = question.question_text;
  }
  containerEl.appendChild(qText);
  
  // Render pilihan jawaban
  const opts = [question.option_a, question.option_b, question.option_c, question.option_d];
  const optContainer = document.createElement('div');
  optContainer.className = question.options_are_images ? 'options-grid-image' : 'options-list';
  
  // Get active selected answer if exists in global state
  const selectedOption = (typeof examState !== 'undefined' && examState.answers) 
    ? examState.answers[question.id] 
    : null;
  
  opts.forEach((opt, i) => {
    const btn = document.createElement('button');
    btn.className = 'option-btn animate-fade-in';
    btn.dataset.index = i;
    
    // Add selected class if this option matches selected answer
    if (selectedOption !== null && selectedOption !== undefined && Number(selectedOption) === i) {
      btn.classList.add('selected');
    }
    
    if (question.options_are_images) {
      btn.innerHTML = `<img src="${opt}" alt="Pilihan ${String.fromCharCode(65+i)}">`;
    } else {
      btn.innerHTML = `<span class="opt-label">${String.fromCharCode(65+i)}</span> ${opt}`;
    }
    
    // Listen for option click
    btn.addEventListener('click', () => {
      // Remove selected class from other options in this container
      optContainer.querySelectorAll('.option-btn').forEach(b => b.classList.remove('selected'));
      btn.classList.add('selected');
      
      // Trigger global state answer selection
      if (typeof selectAnswer === 'function') {
        selectAnswer(i);
      }
    });
    
    optContainer.appendChild(btn);
  });
  
  containerEl.appendChild(optContainer);
}
