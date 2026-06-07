// Growth Rate Line Chart
const ctx = document.getElementById("growthChart").getContext("2d");
new Chart(ctx, {
  type: "line",
  data: {
    labels: ["May", "June", "July", "August", "September", "October"],
    datasets: [
      {
        label: "New Customers",
        data: [0, 1, 5, 2, 4, 0],
        borderColor: "#007aff",
        tension: 0.4,
      },
      {
        label: "MRR",
        data: [0, 3, 4, 5, 7, 5],
        borderColor: "#9b4dff",
        tension: 0.4,
      },
      {
        label: "Total Revenue Last Month",
        data: [0, 4, 6, 5, 8, 0],
        borderColor: "#5e5ce6",
        tension: 0.4,
      },
    ],
  },
  options: {
    responsive: true,
    plugins: { legend: { labels: { color: "#555" } } },
    scales: {
      x: { ticks: { color: "#777" }, grid: { display: false } },
      y: { ticks: { color: "#777" }, grid: { color: "#eee" } },
    },
  },
});

// Revenue Distribution Pie Chart
const ctx2 = document.getElementById("revenueChart").getContext("2d");
new Chart(ctx2, {
  type: "doughnut",
  data: {
    labels: ["Business (32.7%)", "Growth (28.8%)", "Fundamental (26.9%)", "Essential (11.5%)"],
    datasets: [
      {
        data: [32.7, 28.8, 26.9, 11.5],
        backgroundColor: ["#007aff", "#5e5ce6", "#7d7aff", "#b3b3ff"],
        borderWidth: 1,
      },
    ],
  },
  options: {
    plugins: {
      legend: { position: "right", labels: { color: "#555" } },
    },
  },
});



const menuToggle = document.querySelector('.menu-toggle');
const sidebar = document.querySelector('.sidebar');

menuToggle.addEventListener('click', () => {
  sidebar.classList.toggle('show');
});


// icon  JS

// সব আইকন সিলেক্ট করা
const icons = document.querySelectorAll('.icon');

// প্রতিটা আইকনে ক্লিক ইভেন্ট যোগ করা
icons.forEach(icon => {
  icon.addEventListener('click', () => {
    // আগে যেটা active ছিল সেটা রিমুভ করা
    icons.forEach(i => i.classList.remove('active'));

    // এখন যেটা ক্লিক করা হলো সেটাকে active করা
    icon.classList.add('active');
  });
});

// click here to switch
// Select the button
const switchBtn = document.querySelector('.switch-btn');

// Add click event
switchBtn.addEventListener('click', () => {
  // Toggle a class on the body (for example, light/dark mode)
  document.body.classList.toggle('dark-mode');

  // Optional: change button text when switched
  if(document.body.classList.contains('dark-mode')) {
    switchBtn.innerHTML = '<i class="fa-solid fa-arrows-rotate"></i> Switched ON';
  } else {
    switchBtn.innerHTML = '<i class="fa-solid fa-arrows-rotate"></i> Click here to switch';
  }
});

// click here to switch

