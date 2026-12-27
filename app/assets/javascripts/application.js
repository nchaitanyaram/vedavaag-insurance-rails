"use strict";

const icons = {
  "chevron": "<path d=\"m6 9 6 6 6-6\"/>",
  "phone": "<path d=\"M22 16.9v3a2 2 0 0 1-2.2 2A18 18 0 0 1 4.1 6.2 2 2 0 0 1 6.1 4h3a2 2 0 0 1 2 1.7l.6 3a2 2 0 0 1-.6 2.1l-1.3 1.3a14 14 0 0 0 5.1 5.1l1.3-1.3a2 2 0 0 1 2.1-.6l3 .6a2 2 0 0 1 1.7 2z\"/>",
  "mail": "<rect x=\"3\" y=\"5\" width=\"18\" height=\"14\" rx=\"2\"/><path d=\"m3 7 9 6 9-6\"/>"
};

function icon(name) {
  return '<svg class="icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" width="24" height="24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">' + (icons[name] || "") + '</svg>';
}

function initialiseWebsite() {
  const nav = document.getElementById("navigation");
  const toggle = document.querySelector(".menu-toggle");
  const insuranceToggle = document.querySelector(".nav-toggle");
  const insuranceMenu = document.getElementById("insurance-menu");
  function closeMenus() {
    nav.classList.remove("open");
    toggle.setAttribute("aria-expanded", "false");
    insuranceMenu.hidden = true;
    insuranceToggle.setAttribute("aria-expanded", "false");
  }
  toggle.addEventListener("click", () => {
    const open = !nav.classList.contains("open");
    nav.classList.toggle("open", open);
    toggle.setAttribute("aria-expanded", String(open));
  });
  insuranceToggle.addEventListener("click", () => {
    insuranceMenu.hidden = !insuranceMenu.hidden;
    insuranceToggle.setAttribute("aria-expanded", String(!insuranceMenu.hidden));
  });
  document.addEventListener("click", event => {
    if (!event.target.closest(".nav-group")) {
      insuranceMenu.hidden = true;
      insuranceToggle.setAttribute("aria-expanded", "false");
    }
  });
  nav.addEventListener("click", event => {
    if (event.target.closest("a")) closeMenus();
  });
  document.addEventListener("keydown", event => {
    if (event.key === "Escape") closeMenus();
  });
  document.querySelectorAll("[data-icon]").forEach(el => { el.innerHTML = icon(el.dataset.icon); });
  document.querySelectorAll("[data-quote]").forEach(link => {
    link.addEventListener("click", event => {
      const form = document.getElementById("quote-form");
      if (!form) return;
      event.preventDefault();
      form.scrollIntoView({ block: "center", behavior: "smooth" });
      document.getElementById("name")?.focus({ preventScroll: true });
    });
  });
  const calculator = document.getElementById("calculator");
  if (calculator) {
    calculator.addEventListener("submit", event => {
      event.preventDefault();
      const value = id => Number(document.getElementById(id).value);
      const gap = Math.max(0, value("expenses") * value("years") + value("liabilities") - value("resources"));
      document.getElementById("calc-value").textContent = new Intl.NumberFormat("en-IN", {
        style: "currency", currency: "INR", maximumFractionDigits: 0
      }).format(gap);
    });
  }
  const checks = document.querySelectorAll(".launch-check");
  const status = document.getElementById("check-status");
  checks.forEach(check => check.addEventListener("change", () => {
    if (status) status.textContent = Array.from(checks).filter(c => c.checked).length + " of " + checks.length + " items marked complete.";
  }));
}

if (document.readyState === "loading") {
  document.addEventListener("DOMContentLoaded", initialiseWebsite, { once: true });
} else {
  initialiseWebsite();
}
