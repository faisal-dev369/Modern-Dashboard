document.addEventListener('DOMContentLoaded', () => {

  // 🗓️ Date input click -> prompt
  const dateInput = document.getElementById('dateInput');
  if (dateInput) {
    dateInput.addEventListener('click', () => {
      const r = prompt('Enter date range (e.g. 2025-09-02 → 2025-10-02):', dateInput.value);
      if (r !== null) dateInput.value = r;
    });
  }

  // 📦 Small dropdown selections
  const selects = document.querySelectorAll('.small-select');
  selects.forEach(s => 
    s.addEventListener('change', e => {
      console.log('Selected:', e.target.value);
    })
  );

  // 📊 Conversion ring update function
  function setConversion(percent) {
    percent = Math.max(0, Math.min(100, percent));

    const ring = document.getElementById('convRing');
    const pct = document.getElementById('convPct');
    const amount = document.getElementById('convAmount');
    const won = document.getElementById('wonRev');

    if (!ring || !pct || !amount || !won) return;

    const deg = (percent / 100) * 360;

    // update ring gradient color dynamically
    ring.style.background = `conic-gradient(deepskyblue 0deg, deepskyblue ${deg}deg, #e8f1ff ${deg}deg 360deg)`;
    pct.textContent = percent + '%';

    // Fake demo numbers (you can replace with real data)
    const curVal = Math.round(percent * 12);
    amount.textContent = '$' + curVal.toLocaleString();
    won.textContent = '$' + Math.round(curVal * 0.6).toLocaleString();
  }

  // initialize with 0%
  setConversion(0);

  // 🧩 Responsive ring resize — adjust ring size when window resizes
  function resizeRing() {
    const ring = document.getElementById('convRing');
    if (!ring) return;

    const panel = ring.closest('.panel');
    if (panel) {
      const panelHeight = panel.clientHeight;
      const ringSize = Math.max(80, Math.min(panelHeight * 0.3, 180)); // responsive limit
      ring.style.width = ring.style.height = ringSize + 'px';
    }
  }

  // Resize ring initially and when window resizes
  resizeRing();
  window.addEventListener('resize', resizeRing);

  // 🧮 Optional: Animate conversion % (for demo)
  // setTimeout(() => setConversion(42), 1000);

});
