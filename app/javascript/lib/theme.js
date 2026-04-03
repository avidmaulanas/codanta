// Persist the preferred theme and keep toggle controls synchronized across the page.
export const initializeTheme = () => {
  applyStoredTheme()
  updateThemeToggleButtons()

  document.addEventListener("click", handleThemeToggle)
}

const handleThemeToggle = (event) => {
  const button = event.target.closest("[data-theme-toggle]")
  if (!button) return

  const root = document.documentElement
  const nextTheme = root.classList.contains("dark") ? "light" : "dark"

  applyTheme(nextTheme)
  updateThemeToggleButtons()
}

const applyStoredTheme = () => {
  const storedTheme = window.localStorage?.getItem("theme") || "light"
  applyTheme(storedTheme)
}

const applyTheme = (theme) => {
  const root = document.documentElement
  const isDark = theme === "dark"

  root.classList.toggle("dark", isDark)
  root.dataset.theme = isDark ? "dark" : "light"
  window.localStorage?.setItem("theme", isDark ? "dark" : "light")
}

const updateThemeToggleButtons = () => {
  const isDark = document.documentElement.classList.contains("dark")

  document.querySelectorAll("[data-theme-toggle]").forEach((button) => {
    const sunIcon = button.querySelector(".theme-icon-sun")
    const moonIcon = button.querySelector(".theme-icon-moon")
    const lightTitle = button.dataset.themeTitleLight || "Switch to dark theme"
    const darkTitle = button.dataset.themeTitleDark || "Switch to light theme"

    button.setAttribute("aria-pressed", isDark ? "true" : "false")
    button.setAttribute("title", isDark ? darkTitle : lightTitle)

    if (sunIcon) sunIcon.classList.toggle("hidden", !isDark)
    if (moonIcon) moonIcon.classList.toggle("hidden", isDark)
  })
}
