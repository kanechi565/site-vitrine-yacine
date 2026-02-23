import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    this.setupFilters()
    this.applyInitialFilter() 
  }

  applyInitialFilter() {
    const galleryItems = this.element.querySelectorAll('.gallery-item')

    // Cache toutes les photos sauf Paysage
    galleryItems.forEach(item => {
      if (item.dataset.category === 'gallery_paysage') {
        item.classList.remove('hidden')
      } else {
        item.classList.add('hidden')
      }
    })
  }

  setupFilters() {
    const filterBtns = document.querySelectorAll('.filter-btn')
    const galleryItems = this.element.querySelectorAll('.gallery-item')

    filterBtns.forEach(btn => {
      btn.addEventListener('click', () => {
        const filter = btn.dataset.filter

        // Activer le bouton cliqué
        filterBtns.forEach(b => b.classList.remove('active'))
        btn.classList.add('active')

        // Filtrer les items avec animation
        galleryItems.forEach(item => {
          if (item.dataset.category === filter) {
            item.classList.remove('hidden')
            item.style.opacity = '0'
            setTimeout(() => {
              item.style.opacity = '1'
            }, 50)
          } else {
            item.classList.add('hidden')
          }
        })
      })
    })
  }
}
