module ApplicationHelper
  def meta_title
    content_for(:title) || "Cozinha Clara"
  end

  def meta_description
    content_for(:meta_description) || "Receitas praticas, dicas gastronomicas e inspiracao para cozinhar melhor no dia a dia."
  end

  def meta_image
    content_for(:meta_image) || "https://images.unsplash.com/photo-1495521821757-a1efb6729352?auto=format&fit=crop&w=1200&q=80"
  end

  def active_nav?(path)
    current_page?(path) ? "is-active" : nil
  end
end
