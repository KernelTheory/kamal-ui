// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"

function applyTheme(theme) {
  document.documentElement.dataset.theme = theme
  localStorage.setItem("kamal-ui-theme", theme)

  document.querySelectorAll("[data-theme-toggle]").forEach((button) => {
    button.setAttribute("aria-label", theme === "dark" ? "Switch to light theme" : "Switch to dark theme")
  })
}

document.addEventListener("turbo:load", () => {
  applyTheme(localStorage.getItem("kamal-ui-theme") || "light")

  document.querySelectorAll("[data-theme-toggle]").forEach((button) => {
    button.addEventListener("click", () => {
      const nextTheme = document.documentElement.dataset.theme === "dark" ? "light" : "dark"
      applyTheme(nextTheme)
    })
  })
})
