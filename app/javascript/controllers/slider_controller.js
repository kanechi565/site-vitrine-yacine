import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["slide", "item"]

  connect() {
    this.index = 0
    this.startAutoplay()
  }

  disconnect() {
    this.stopAutoplay()
  }

  startAutoplay() {
    this.interval = setInterval(() => {
      this.next()
    }, 4000)
  }

  stopAutoplay() {
    if (this.interval) {
      clearInterval(this.interval)
    }
  }

  next() {
    this.slideTargets[this.index].classList.remove('active')
    this.itemTargets[this.index].classList.remove('active')

    this.index = (this.index + 1) % this.slideTargets.length

    this.slideTargets[this.index].classList.add('active')
    this.itemTargets[this.index].classList.add('active')
  }
}
