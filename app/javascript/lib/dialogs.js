// Replace browser-native alerts and confirms with a reusable modal tied to Rails data attributes.
export const initializeDialogs = () => {
  const dialog = buildDialogController()
  if (!dialog) return

  window.alert = (text) => {
    dialog.open({
      titleText: "Notice",
      messageText: text || "",
      confirmText: "OK",
      cancelText: null
    })
  }

  window.appConfirm = (text) => {
    return dialog.open({
      titleText: "Confirm action",
      messageText: text || "Are you sure you want to continue?",
      confirmText: "Continue",
      cancelText: "Cancel"
    })
  }

  document.addEventListener("click", async (event) => {
    const link = event.target.closest("a[data-confirm], a[data-turbo-confirm], a[data-confirm-message]")
    if (!link || link.dataset.confirmAccepted === "true") return

    const confirmText = confirmMessageFor(link)
    if (!confirmText) return

    event.preventDefault()
    const accepted = await window.appConfirm(confirmText)
    if (!accepted) return

    link.dataset.confirmAccepted = "true"
    link.click()
    delete link.dataset.confirmAccepted
  })

  document.addEventListener("submit", async (event) => {
    const form = event.target
    if (!(form instanceof HTMLFormElement) || form.dataset.confirmAccepted === "true") return

    const confirmText = confirmMessageFor(form) || confirmMessageFor(document.activeElement)
    if (!confirmText) return

    event.preventDefault()
    const accepted = await window.appConfirm(confirmText)
    if (!accepted) return

    form.dataset.confirmAccepted = "true"
    form.requestSubmit()
    delete form.dataset.confirmAccepted
  })
}

const confirmMessageFor = (element) => {
  return element?.dataset?.confirm || element?.dataset?.turboConfirm || element?.dataset?.confirmMessage
}

const buildDialogController = () => {
  const dialog = document.getElementById("app-dialog")
  const backdrop = document.getElementById("app-dialog-backdrop")
  const title = document.getElementById("app-dialog-title")
  const message = document.getElementById("app-dialog-message")
  const cancelButton = document.getElementById("app-dialog-cancel")
  const confirmButton = document.getElementById("app-dialog-confirm")

  if (!dialog || !backdrop || !title || !message || !cancelButton || !confirmButton) return null

  let activeResolver = null
  let previousFocus = null

  const close = (result) => {
    dialog.classList.add("hidden")
    dialog.classList.remove("flex")
    document.body.classList.remove("overflow-hidden")

    if (activeResolver) activeResolver(result)
    activeResolver = null

    if (previousFocus && typeof previousFocus.focus === "function") previousFocus.focus()
  }

  const open = ({ titleText, messageText, confirmText, cancelText }) => {
    previousFocus = document.activeElement
    title.textContent = titleText
    message.textContent = messageText
    confirmButton.textContent = confirmText

    if (cancelText) {
      cancelButton.textContent = cancelText
      cancelButton.classList.remove("hidden")
    } else {
      cancelButton.classList.add("hidden")
    }

    dialog.classList.remove("hidden")
    dialog.classList.add("flex")
    document.body.classList.add("overflow-hidden")
    confirmButton.focus()

    return new Promise((resolve) => {
      activeResolver = resolve
    })
  }

  confirmButton.addEventListener("click", () => close(true))
  cancelButton.addEventListener("click", () => close(false))
  backdrop.addEventListener("click", () => close(false))

  document.addEventListener("keydown", (event) => {
    if (dialog.classList.contains("hidden")) return
    if (event.key === "Escape") close(false)
  })

  return { open }
}
