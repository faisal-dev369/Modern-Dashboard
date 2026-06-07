// Click event demo
document.querySelectorAll('.circle').forEach(btn => {
  btn.addEventListener('click', () => {
    alert(btn.title + ' clicked!');
  });
});