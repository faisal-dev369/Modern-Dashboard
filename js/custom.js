// IIFE to avoid global scope pollution
(() => {
  const toggleBtn = document.getElementById('togglePass');
  const passInput = document.getElementById('password');
  const form = document.getElementById('signin-form');
  const googleBtn = document.getElementById('googleSign');

  // Show/hide password functionality
  toggleBtn?.addEventListener('click', () => {
    if (!passInput) return;
    const isPassword = passInput.type === 'password';
    passInput.type = isPassword ? 'text' : 'password';
    toggleBtn.textContent = isPassword ? 'Hide' : 'Show';
    toggleBtn.setAttribute('aria-pressed', isPassword ? 'true' : 'false');
  });

  // Form submission handler
  form?.addEventListener('submit', (e) => {
    e.preventDefault();

    const email = form.email.value.trim();
    const password = form.password.value;

    if (!email || !password) {
      alert('Please fill in both email and password.');
      return;
    }

    const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!emailPattern.test(email)) {
      alert('Please enter a valid email address.');
      return;
    }

    // Clear password field for security
    form.password.value = '';

    // Demo alert; replace with actual authentication logic
    alert(`Signed in with email: ${email} (demo).`);
  });

  // Google sign-in demo
  googleBtn?.addEventListener('click', (e) => {
    e.preventDefault();
    alert('Google sign-in pressed (demo). Implement OAuth flow here.');
  });
})();
