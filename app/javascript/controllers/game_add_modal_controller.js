import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [
    "modal",
    "form",
    "stepUrl",
    "stepDetails",
    "nextButton",
    "urlField",
    "titleField",
    "descriptionField",
    "previewImage",
    "previewImg",
    "autoFillImageUrlField",
    "playtimeContainer",
    "playtimeField",
  ]

  connect() {
    this.resetAll()
  }

  open() {
    this.modalTarget.classList.remove("hidden")
    this.resetAll()
    this.urlFieldTarget?.focus()
  }

  close() {
    this.modalTarget.classList.add("hidden")
    this.resetAll()
  }

  async next() {
    const url = this.urlFieldTarget.value.trim()
    if (!url) {
      alert("URLを入力してください")
      return
    }

    this.setNextButtonLoading(true)

    try {
      const response = await fetch("/games/auto_fill_from_url", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          "X-CSRF-Token": document
            .querySelector('meta[name="csrf-token"]')
            ?.getAttribute("content"),
        },
        body: JSON.stringify({ url }),
      })

      const data = await response.json()

      if (!data?.success) {
        alert(data?.error || "情報を取得できませんでした")
        return
      }

      if (data.title) this.titleFieldTarget.value = data.title
      if (data.description) this.descriptionFieldTarget.value = data.description

      if (data.image_url) {
        this.previewImgTarget.src = data.image_url
        this.autoFillImageUrlFieldTarget.value = data.image_url
        this.previewImageTarget.classList.remove("hidden")
      } else {
        this.autoFillImageUrlFieldTarget.value = ""
        this.previewImageTarget.classList.add("hidden")
        this.previewImgTarget.removeAttribute("src")
      }

      this.stepUrlTarget.classList.add("hidden")
      this.stepDetailsTarget.classList.remove("hidden")
      this.togglePlaytime()
      this.titleFieldTarget?.focus()
    } catch (e) {
      console.error(e)
      alert("エラーが発生しました")
    } finally {
      this.setNextButtonLoading(false)
    }
  }

  resetAll() {
    if (this.hasFormTarget) this.formTarget.reset()
    if (this.hasAutoFillImageUrlFieldTarget) this.autoFillImageUrlFieldTarget.value = ""
    if (this.hasPreviewImageTarget) this.previewImageTarget.classList.add("hidden")
    if (this.hasPreviewImgTarget) this.previewImgTarget.removeAttribute("src")
    if (this.hasPlaytimeFieldTarget) this.playtimeFieldTarget.value = ""
    if (this.hasPlaytimeContainerTarget) this.playtimeContainerTarget.classList.add("hidden")
    if (this.hasStepDetailsTarget) this.stepDetailsTarget.classList.add("hidden")
    if (this.hasStepUrlTarget) this.stepUrlTarget.classList.remove("hidden")
    this.setNextButtonLoading(false)
  }

  togglePlaytime() {
    if (!this.hasFormTarget || !this.hasPlaytimeContainerTarget) return

    const statusInput = this.formTarget.querySelector('input[name="game[status]"]:checked')
    const isPlayed = statusInput?.value === "played"

    if (isPlayed) {
      this.playtimeContainerTarget.classList.remove("hidden")
      this.playtimeFieldTarget?.focus()
    } else {
      if (this.hasPlaytimeFieldTarget) this.playtimeFieldTarget.value = ""
      this.playtimeContainerTarget.classList.add("hidden")
    }
  }

  setNextButtonLoading(isLoading) {
    if (!this.hasNextButtonTarget) return
    this.nextButtonTarget.disabled = isLoading
    this.nextButtonTarget.textContent = isLoading ? "取得中..." : "次へ"
  }
}
