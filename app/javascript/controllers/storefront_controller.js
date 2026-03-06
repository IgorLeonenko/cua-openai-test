import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [
    "basketEmpty",
    "basketItems",
    "basketSubtotal",
    "basketSummary",
    "cartCount",
    "filterButton",
    "noResults",
    "product",
    "resultsSummary",
    "searchInput",
    "showcaseButton",
    "visibleCount"
  ]
  static values = { cartCount: Number, defaultFilter: String }

  connect() {
    this.activeFilter = this.defaultFilterValue || "all"
    this.searchQuery = this.hasSearchInputTarget ? this.searchInputTarget.value.trim().toLowerCase() : ""
    this.basket = this.loadBasket()

    this.applyFilters()
    this.renderBasket()
  }

  activateShowcase(event) {
    const activeSlug = event.currentTarget.dataset.showcaseSlug

    this.showcaseButtonTargets.forEach((button) => {
      const isActive = button.dataset.showcaseSlug === activeSlug
      button.classList.toggle("is-active", isActive)
      button.setAttribute("aria-pressed", isActive)
    })
  }

  search(event) {
    this.searchQuery = event.currentTarget.value.trim().toLowerCase()
    this.applyFilters()
  }

  filter(event) {
    this.activeFilter = event.currentTarget.dataset.filter
    this.applyFilters()
  }

  addToCart(event) {
    const product = this.productDataFrom(event.currentTarget)
    const basketItem = this.basket.get(product.slug) || product

    basketItem.quantity = (basketItem.quantity || 0) + 1
    this.basket.set(product.slug, basketItem)

    this.persistBasket()
    this.renderBasket()
    this.flashButton(event.currentTarget)
  }

  incrementItem(event) {
    const item = this.basket.get(event.currentTarget.dataset.slug)
    if (!item) return

    item.quantity += 1
    this.persistBasket()
    this.renderBasket()
  }

  decrementItem(event) {
    const item = this.basket.get(event.currentTarget.dataset.slug)
    if (!item) return

    if (item.quantity <= 1) {
      this.basket.delete(item.slug)
    } else {
      item.quantity -= 1
      this.basket.set(item.slug, item)
    }

    this.persistBasket()
    this.renderBasket()
  }

  removeItem(event) {
    this.basket.delete(event.currentTarget.dataset.slug)
    this.persistBasket()
    this.renderBasket()
  }

  applyFilters() {
    let visible = 0

    this.productTargets.forEach((product) => {
      const matchesFilter = this.activeFilter === "all" || product.dataset.category === this.activeFilter
      const matchesSearch = this.searchQuery.length === 0 || product.dataset.search.includes(this.searchQuery)
      const matches = matchesFilter && matchesSearch

      product.hidden = !matches
      if (matches) visible += 1
    })

    this.filterButtonTargets.forEach((button) => {
      const isActive = button.dataset.filter === this.activeFilter
      button.classList.toggle("is-active", isActive)
      button.setAttribute("aria-pressed", isActive)
    })

    if (this.hasVisibleCountTarget) {
      this.visibleCountTarget.textContent = visible
    }

    if (this.hasResultsSummaryTarget) {
      const label = this.currentFilterLabel()
      if (this.searchQuery.length > 0) {
        this.resultsSummaryTarget.textContent = `Showing ${visible} result${visible === 1 ? "" : "s"} in ${label} for "${this.searchQuery}".`
      } else {
        this.resultsSummaryTarget.textContent = `Showing ${visible} plugin${visible === 1 ? "" : "s"} in ${label}.`
      }
    }

    if (this.hasNoResultsTarget) {
      this.noResultsTarget.hidden = visible > 0
    }
  }

  syncCartCount() {
    this.cartCountTargets.forEach((target) => {
      target.textContent = this.cartCountValue
    })
  }

  renderBasket() {
    const items = Array.from(this.basket.values()).sort((left, right) => left.name.localeCompare(right.name))
    const totalCount = items.reduce((sum, item) => sum + item.quantity, 0)
    const subtotalCents = items.reduce((sum, item) => sum + item.quantity * item.priceCents, 0)

    this.cartCountValue = totalCount
    this.syncCartCount()

    if (this.hasBasketSummaryTarget) {
      if (items.length === 0) {
        this.basketSummaryTarget.textContent = "No plugins selected yet."
      } else {
        this.basketSummaryTarget.textContent = `${totalCount} item${totalCount === 1 ? "" : "s"} across ${items.length} plugin${items.length === 1 ? "" : "s"}.`
      }
    }

    if (this.hasBasketSubtotalTarget) {
      this.basketSubtotalTarget.textContent = this.formatCurrency(subtotalCents)
    }

    if (this.hasBasketEmptyTarget) {
      this.basketEmptyTarget.hidden = items.length > 0
    }

    if (this.hasBasketItemsTarget) {
      this.basketItemsTarget.hidden = items.length === 0
      this.basketItemsTarget.innerHTML = items.map((item) => this.basketItemMarkup(item)).join("")
    }
  }

  basketItemMarkup(item) {
    return `
      <article class="basket-row">
        <div class="flex items-start justify-between gap-3">
          <div>
            <p class="text-sm font-bold text-[var(--ink)]">${this.escapeHtml(item.name)}</p>
            <p class="mt-1 text-[0.72rem] font-bold uppercase tracking-[0.18em] text-[var(--ink-soft)]">${this.escapeHtml(item.brand)}</p>
          </div>
          <button type="button" class="basket-remove" data-slug="${item.slug}" data-action="click->storefront#removeItem">Remove</button>
        </div>
        <div class="mt-4 flex items-center justify-between gap-3">
          <div class="basket-stepper">
            <button type="button" aria-label="Decrease quantity for ${this.escapeHtml(item.name)}" data-slug="${item.slug}" data-action="click->storefront#decrementItem">-</button>
            <span>${item.quantity}</span>
            <button type="button" aria-label="Increase quantity for ${this.escapeHtml(item.name)}" data-slug="${item.slug}" data-action="click->storefront#incrementItem">+</button>
          </div>
          <p class="text-lg font-bold tracking-tight text-[var(--ink)]">${this.formatCurrency(item.priceCents * item.quantity)}</p>
        </div>
      </article>
    `
  }

  productDataFrom(element) {
    return {
      slug: element.dataset.productSlug,
      name: element.dataset.productName,
      brand: element.dataset.productBrand,
      priceCents: Number(element.dataset.productPriceCents),
      quantity: 0
    }
  }

  currentFilterLabel() {
    const button = this.filterButtonTargets.find((candidate) => candidate.dataset.filter === this.activeFilter)
    return button ? button.textContent.trim() : "All shelves"
  }

  flashButton(button) {
    const defaultLabel = button.dataset.defaultLabel || "Add to basket"

    if (button.flashTimeout) {
      clearTimeout(button.flashTimeout)
    }

    button.textContent = "Added"
    button.disabled = true
    button.flashTimeout = setTimeout(() => {
      button.textContent = defaultLabel
      button.disabled = false
    }, 800)
  }

  formatCurrency(cents) {
    return new Intl.NumberFormat("en-US", {
      style: "currency",
      currency: "USD"
    }).format(cents / 100)
  }

  loadBasket() {
    try {
      const raw = window.localStorage.getItem("signal-foundry-basket")
      if (!raw) return new Map()

      const items = JSON.parse(raw)
      return new Map(items.map((item) => [item.slug, item]))
    } catch (_error) {
      return new Map()
    }
  }

  persistBasket() {
    try {
      window.localStorage.setItem(
        "signal-foundry-basket",
        JSON.stringify(Array.from(this.basket.values()))
      )
    } catch (_error) {
      // Keep the basket functional even when storage is unavailable.
    }
  }

  escapeHtml(value) {
    return value
      .replaceAll("&", "&amp;")
      .replaceAll("<", "&lt;")
      .replaceAll(">", "&gt;")
      .replaceAll('"', "&quot;")
      .replaceAll("'", "&#39;")
  }
}
