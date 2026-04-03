// Manage copy interactions in one place so button behavior stays consistent across views.
export const initializeClipboard = () => {
  document.addEventListener("click", handleCopyClick)
}

const handleCopyClick = (event) => {
  const button = event.target.closest("[data-copy-text]")
  if (!button) return

  navigator.clipboard.writeText(button.dataset.copyText || "")
  button.dataset.copied = "true"
  button.textContent = "Copied"

  window.setTimeout(() => {
    button.textContent = button.dataset.copyLabel || "Copy"
  }, 1200)
}
