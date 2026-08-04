// ============================================================
// TIMER ENGINE — assets/js/timer.js
// ============================================================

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
  
  start() {
    if (this.interval) return;
    this.interval = setInterval(() => this._tick(), 1000);
  }
  
  pause() {
    clearInterval(this.interval);
    this.interval = null;
  }
  
  resume() {
    this.start();
  }
  
  destroy() {
    clearInterval(this.interval);
    this.interval = null;
  }
  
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
