// Keep boot code small and delegate behavior to focused modules.
import { initializeClipboard } from "lib/clipboard"
import { initializeDialogs } from "lib/dialogs"
import { initializeTheme } from "lib/theme"

const boot = () => {
  initializeTheme()
  initializeClipboard()
  initializeDialogs()
}

document.addEventListener("DOMContentLoaded", boot)
