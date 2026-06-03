import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = { url: String }

  copy(event) {
    navigator.clipboard?.writeText(this.urlValue)
    event.currentTarget.classList.add("is-copied")
    window.setTimeout(() => event.currentTarget.classList.remove("is-copied"), 1200)
  }
}
