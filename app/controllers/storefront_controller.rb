class StorefrontController < ApplicationController
  def index
    @nav_sections = StorefrontCatalog.nav_sections
    @hero_metrics = StorefrontCatalog.hero_metrics
    @deal_strip = StorefrontCatalog.deal_strip
    @categories = StorefrontCatalog.categories
    @brands = StorefrontCatalog.brands
    @products = StorefrontCatalog.products
    @showcases = StorefrontCatalog.showcases
    @featured_showcase = StorefrontCatalog.showcase(params[:showcase])
    @showcase_products = StorefrontCatalog.products_for_showcase(@featured_showcase)
    @journal_entries = StorefrontCatalog.journal_entries
  end

  def showcase
    showcase = StorefrontCatalog.showcase(params[:slug])
    products = StorefrontCatalog.products_for_showcase(showcase)

    render partial: "showcase_frame", locals: { showcase:, products: }
  end

  def subscribe
    email = params[:email].to_s.strip

    if email.blank?
      render(
        partial: "newsletter_frame",
        locals: { subscribed: false, email: nil, error: "Add an email so the next drop has somewhere to land." },
        status: :unprocessable_entity
      )
    else
      render partial: "newsletter_frame", locals: { subscribed: true, email:, error: nil }
    end
  end
end
