// ============================================================
// EMBER PARTICLES SYSTEM — assets/js/ember-particles.js
// Fable AAA Game Inspired Floating Ember Sparks Canvas System
// ============================================================

(function initEmberParticles() {
  const canvas = document.createElement('canvas');
  canvas.id = 'ember-particles-canvas';
  canvas.style.position = 'fixed';
  canvas.style.top = '0';
  canvas.style.left = '0';
  canvas.style.width = '100%';
  canvas.style.height = '100%';
  canvas.style.pointerEvents = 'none';
  canvas.style.zIndex = '0';
  canvas.style.opacity = '0.7';

  document.body.prepend(canvas);

  const ctx = canvas.getContext('2d');
  let width, height;
  let particles = [];

  function resize() {
    width = canvas.width = window.innerWidth;
    height = canvas.height = window.innerHeight;
  }

  window.addEventListener('resize', resize);
  resize();

  class Ember {
    constructor() {
      this.reset(true);
    }

    reset(initial = false) {
      this.x = Math.random() * width;
      this.y = initial ? Math.random() * height : height + 10;
      this.size = Math.random() * 2.5 + 0.5;
      this.speedY = Math.random() * 0.8 + 0.3;
      this.speedX = (Math.random() - 0.5) * 0.4;
      this.alpha = Math.random() * 0.8 + 0.2;
      this.fade = Math.random() * 0.005 + 0.002;
      // Red Crimson & Gold spark colors
      const isGold = Math.random() > 0.4;
      this.color = isGold 
        ? `rgba(255, 200, 55, ${this.alpha})`
        : `rgba(229, 9, 20, ${this.alpha})`;
    }

    update() {
      this.y -= this.speedY;
      this.x += this.speedX + Math.sin(this.y * 0.01) * 0.3;
      this.alpha -= this.fade;

      if (this.y < -10 || this.alpha <= 0) {
        this.reset();
      }
    }

    draw() {
      ctx.beginPath();
      ctx.arc(this.x, this.y, this.size, 0, Math.PI * 2);
      ctx.fillStyle = this.color.replace(/[\d\.]+\)$/, `${Math.max(0, this.alpha)})`);
      ctx.shadowBlur = 10;
      ctx.shadowColor = '#e50914';
      ctx.fill();
    }
  }

  // Create 60 floating embers
  for (let i = 0; i < 65; i++) {
    particles.push(new Ember());
  }

  function animate() {
    ctx.clearRect(0, 0, width, height);
    particles.forEach(p => {
      p.update();
      p.draw();
    });
    requestAnimationFrame(animate);
  }

  animate();
})();
