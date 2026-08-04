// ============================================================
// MEMORY ENGINE — assets/js/memory-engine.js
// ============================================================

/**
 * Start the fullscreen observation overlay phase for Memory field questions
 * @param {Object} question - The question containing observation metadata
 * @param {Function} onComplete - Callback when the observation timer runs out
 */
let currentObsTimer = null;
let currentObsCallback = null;

function startObservationPhase(question, onComplete) {
  const overlay = document.getElementById('observation-overlay');
  if (!overlay) {
    onComplete();
    return;
  }
  
  currentObsCallback = onComplete;
  overlay.classList.remove('hidden');
  
  const media = document.getElementById('obs-media');
  if (media) {
    media.innerHTML = '';
    if (question.obs_type === 'image') {
      media.innerHTML = `<img src="${question.obs_media_url}" alt="Observasi">`;
    } else if (question.obs_type === 'video') {
      media.innerHTML = `<video autoplay muted playsinline src="${question.obs_media_url}"></video>`;
    } else if (question.obs_type === 'text') {
      media.innerHTML = `<div class="obs-text">${question.obs_text}</div>`;
    } else {
      media.innerHTML = `<div class="obs-text">${question.obs_text || 'Hafalkan materi di atas.'}</div>`;
    }
  }
  
  const duration = question.obs_duration || 10;
  updateObsTimerDisplay(duration);
  
  if (currentObsTimer) {
    currentObsTimer.destroy();
  }
  
  currentObsTimer = new CountdownTimer(duration, {
    onTick: (s) => updateObsTimerDisplay(s),
    onComplete: () => {
      finishObservationEarly();
    }
  });
  currentObsTimer.start();
}

/**
 * Manually end observation early (when user clicks 'Selesai Hafal & Mulai Jawab Soal')
 */
function finishObservationEarly() {
  const overlay = document.getElementById('observation-overlay');
  if (overlay) overlay.classList.add('hidden');
  
  if (currentObsTimer) {
    currentObsTimer.destroy();
    currentObsTimer = null;
  }
  
  if (typeof currentObsCallback === 'function') {
    const cb = currentObsCallback;
    currentObsCallback = null;
    cb();
  }
}

/**
 * Update the timer text inside the observation overlay
 * @param {number} seconds
 */
function updateObsTimerDisplay(seconds) {
  const timerEl = document.getElementById('obs-timer');
  if (timerEl) {
    if (typeof formatTime === 'function') {
      timerEl.textContent = formatTime(seconds);
    } else {
      timerEl.textContent = seconds;
    }
  }
}

/**
 * Flash slideshow for flash-type questions (e.g. Memory Q41-Q50)
 * @param {Array} slides - Array of slide objects: [{url: "...", duration: 3}, ...]
 * @param {HTMLElement} questionEl - The container element to render slideshow inside
 * @param {Function} onAllComplete - Callback when all slides finished showing
 */
function startFlashSlideshow(slides, questionEl, onAllComplete) {
  if (!slides || !slides.length) {
    onAllComplete();
    return;
  }
  
  let slideIndex = 0;
  
  function showSlide() {
    if (slideIndex >= slides.length) {
      onAllComplete();
      return;
    }
    const slide = slides[slideIndex];
    questionEl.innerHTML = `
      <div class="flash-slide-container" style="text-align: center; display: flex; align-items: center; justify-content: center; height: 300px;">
        <img src="${slide.url}" class="flash-slide" style="max-height: 100%; max-width: 100%; object-fit: contain; animation: flashIn ${slide.duration}s forwards">
      </div>
    `;
    
    setTimeout(() => {
      slideIndex++;
      showSlide();
    }, slide.duration * 1000);
  }
  
  showSlide();
}
