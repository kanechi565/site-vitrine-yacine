import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["modal", "image", "caption"]

  open(event) {
    const imageUrl = event.currentTarget.dataset.imageUrl
    const altText = event.currentTarget.alt

    this.imageTarget.src = imageUrl
    this.captionTarget.textContent = altText
    this.modalTarget.classList.remove("hidden")
    document.body.style.overflow = "hidden"
  }

  close() {
    this.modalTarget.classList.add("hidden")
    document.body.style.overflow = "auto"
  }
}
