// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"

function applyTheme(theme) {
  document.documentElement.dataset.theme = theme
  localStorage.setItem("kamal-ui-theme", theme)

  document.querySelectorAll("[data-theme-toggle]").forEach((button) => {
    button.setAttribute("aria-label", theme === "dark" ? "Switch to light theme" : "Switch to dark theme")
  })
}

function showContainerStatusLoading(link) {
  link.classList.add("is-loading")
  link.setAttribute("aria-busy", "true")
  link.setAttribute("aria-label", "Checking container status")
}

function lockActionTargets() {
  document.querySelectorAll("[data-action-lock-target]").forEach((target) => {
    if ("disabled" in target) {
      target.disabled = true
    } else {
      target.classList.add("is-disabled")
      target.setAttribute("aria-disabled", "true")
      target.setAttribute("tabindex", "-1")
    }
  })
}

document.addEventListener("click", (event) => {
  const link = event.target.closest("[data-container-status-link]")

  if (!link || event.defaultPrevented || event.metaKey || event.ctrlKey || event.shiftKey || event.altKey) return

  showContainerStatusLoading(link)
  lockActionTargets()
})

document.addEventListener("submit", (event) => {
  if (!event.target.querySelector("[data-action-lock-target]") || event.defaultPrevented) return

  lockActionTargets()
})

document.addEventListener("turbo:before-stream-render", () => {
  const log = document.querySelector(".observability-log")
  const autoScroll = document.querySelector("[data-log-autoscroll]")

  if (!log || !autoScroll?.checked) return

  requestAnimationFrame(() => {
    log.scrollTop = log.scrollHeight
  })
})

document.addEventListener("turbo:load", () => {
  applyTheme(localStorage.getItem("kamal-ui-theme") || "light")

  document.querySelectorAll("[data-theme-toggle]").forEach((button) => {
    button.addEventListener("click", () => {
      const nextTheme = document.documentElement.dataset.theme === "dark" ? "light" : "dark"
      applyTheme(nextTheme)
    })
  })
})
