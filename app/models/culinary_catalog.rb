# frozen_string_literal: true

class CulinaryCatalog
  RECIPES = [
    {
      slug: "risoto-limao-siciliano",
      title: "Risoto de limao siciliano",
      description: "Cremoso, fresco e pronto para um jantar especial sem complicacao.",
      cover_image_url: "https://images.unsplash.com/photo-1476124369491-e7addf5db371?auto=format&fit=crop&w=1200&q=80",
      category: "Massas e graos",
      meal_type: "Jantar",
      prep_time_minutes: 15,
      cook_time_minutes: 25,
      servings: "4 porcoes",
      difficulty: "Media",
      ingredients: [
        "2 xicaras de arroz arboreo",
        "1 cebola pequena picada",
        "1/2 xicara de vinho branco seco",
        "1,2 litro de caldo de legumes quente",
        "Raspas e suco de 1 limao siciliano",
        "1/2 xicara de parmesao ralado",
        "2 colheres de sopa de manteiga"
      ],
      steps: [
        "Refogue a cebola em uma colher de manteiga ate ficar transparente.",
        "Adicione o arroz e misture por dois minutos para envolver bem os graos.",
        "Junte o vinho e mexa ate evaporar quase por completo.",
        "Acrescente o caldo aos poucos, mexendo sempre, ate o arroz ficar al dente.",
        "Finalize com limao, parmesao e manteiga. Ajuste o sal e sirva imediatamente."
      ],
      tags: [ "conforto", "vegetariana", "sem carne" ],
      tips: [ "Use caldo sempre quente para preservar a textura do arroz." ],
      published_on: Date.new(2026, 5, 28)
    },
    {
      slug: "frango-assado-ervas",
      title: "Frango assado com ervas",
      description: "Dourado por fora, suculento por dentro e perfumado com alecrim.",
      cover_image_url: "https://images.unsplash.com/photo-1532550907401-a500c9a57435?auto=format&fit=crop&w=1200&q=80",
      category: "Carnes",
      meal_type: "Almoco",
      prep_time_minutes: 20,
      cook_time_minutes: 50,
      servings: "6 porcoes",
      difficulty: "Facil",
      ingredients: [
        "1 frango inteiro ou cortes com pele",
        "3 dentes de alho amassados",
        "2 colheres de sopa de azeite",
        "1 colher de sopa de manteiga",
        "Alecrim, tomilho e salsinha",
        "Suco de 1 limao",
        "Sal e pimenta-do-reino"
      ],
      steps: [
        "Misture alho, azeite, ervas, limao, sal e pimenta para formar uma marinada.",
        "Esfregue a marinada no frango e deixe descansar por pelo menos 20 minutos.",
        "Distribua a manteiga sobre a pele e leve ao forno preaquecido a 200 graus.",
        "Asse ate dourar e os sucos sairem claros, regando com o proprio caldo.",
        "Descanse por 10 minutos antes de cortar."
      ],
      tags: [ "assado", "familia", "classico" ],
      tips: [ "Se puder, marine de vespera para um sabor mais profundo." ],
      published_on: Date.new(2026, 5, 22)
    },
    {
      slug: "salada-grao-de-bico",
      title: "Salada de grao-de-bico",
      description: "Uma salada colorida, proteica e perfeita para marmitas leves.",
      cover_image_url: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=1200&q=80",
      category: "Saladas",
      meal_type: "Almoco",
      prep_time_minutes: 25,
      cook_time_minutes: 0,
      servings: "4 porcoes",
      difficulty: "Facil",
      ingredients: [
        "2 xicaras de grao-de-bico cozido",
        "1 pepino em cubos",
        "1 tomate em cubos",
        "1/2 cebola roxa fatiada",
        "1/2 xicara de salsinha",
        "Azeite, limao e sal",
        "Queijo feta opcional"
      ],
      steps: [
        "Misture o grao-de-bico com pepino, tomate, cebola e salsinha.",
        "Tempere com azeite, limao e sal.",
        "Finalize com queijo feta, se desejar.",
        "Leve a geladeira por 15 minutos antes de servir."
      ],
      tags: [ "marmita", "rapida", "vegetariana" ],
      tips: [ "Seque bem o grao-de-bico para o tempero aderir melhor." ],
      published_on: Date.new(2026, 5, 18)
    },
    {
      slug: "panqueca-banana-aveia",
      title: "Panqueca de banana e aveia",
      description: "Cafe da manha rapido com poucos ingredientes e textura macia.",
      cover_image_url: "https://images.unsplash.com/photo-1528207776546-365bb710ee93?auto=format&fit=crop&w=1200&q=80",
      category: "Cafe da manha",
      meal_type: "Cafe da manha",
      prep_time_minutes: 10,
      cook_time_minutes: 8,
      servings: "2 porcoes",
      difficulty: "Facil",
      ingredients: [
        "2 bananas maduras",
        "2 ovos",
        "1/2 xicara de aveia em flocos",
        "1 pitada de canela",
        "Manteiga ou oleo para untar"
      ],
      steps: [
        "Amasse as bananas e misture com ovos, aveia e canela.",
        "Aqueca uma frigideira untada em fogo medio.",
        "Coloque pequenas porcoes da massa e doure dos dois lados.",
        "Sirva com frutas, mel ou iogurte."
      ],
      tags: [ "rapida", "sem farinha", "doce" ],
      tips: [ "Panquecas pequenas viram com mais facilidade." ],
      published_on: Date.new(2026, 5, 14)
    },
    {
      slug: "sopa-abobora-gengibre",
      title: "Sopa de abobora com gengibre",
      description: "Aveludada, levemente picante e ideal para noites mais tranquilas.",
      cover_image_url: "https://images.unsplash.com/photo-1476718406336-bb5a9690ee2a?auto=format&fit=crop&w=1200&q=80",
      category: "Sopas",
      meal_type: "Jantar",
      prep_time_minutes: 15,
      cook_time_minutes: 30,
      servings: "5 porcoes",
      difficulty: "Facil",
      ingredients: [
        "800 g de abobora em cubos",
        "1 cebola picada",
        "1 colher de cha de gengibre ralado",
        "700 ml de caldo de legumes",
        "2 colheres de sopa de azeite",
        "Sal e pimenta",
        "Sementes tostadas para finalizar"
      ],
      steps: [
        "Refogue a cebola no azeite ate murchar.",
        "Junte abobora e gengibre, mexendo por alguns minutos.",
        "Cubra com caldo e cozinhe ate a abobora ficar macia.",
        "Bata ate obter creme liso e ajuste o tempero.",
        "Sirva com sementes tostadas."
      ],
      tags: [ "conforto", "vegana", "leve" ],
      tips: [ "Um fio de leite de coco deixa a sopa ainda mais cremosa." ],
      published_on: Date.new(2026, 5, 8)
    },
    {
      slug: "brownie-chocolate",
      title: "Brownie de chocolate",
      description: "Casquinha fina, interior umido e sabor intenso de cacau.",
      cover_image_url: "https://images.unsplash.com/photo-1606313564200-e75d5e30476c?auto=format&fit=crop&w=1200&q=80",
      category: "Sobremesas",
      meal_type: "Sobremesa",
      prep_time_minutes: 15,
      cook_time_minutes: 25,
      servings: "9 pedacos",
      difficulty: "Media",
      ingredients: [
        "180 g de chocolate meio amargo",
        "120 g de manteiga",
        "1 xicara de acucar",
        "3 ovos",
        "3/4 xicara de farinha de trigo",
        "2 colheres de sopa de cacau",
        "1 pitada de sal"
      ],
      steps: [
        "Derreta chocolate e manteiga em banho-maria.",
        "Misture acucar e ovos ate incorporar.",
        "Adicione a mistura de chocolate e depois farinha, cacau e sal.",
        "Espalhe em forma forrada e asse a 180 graus ate o centro ainda ficar levemente umido.",
        "Espere esfriar antes de cortar."
      ],
      tags: [ "doce", "chocolate", "forno" ],
      tips: [ "Nao asse demais: o brownie firma enquanto esfria." ],
      published_on: Date.new(2026, 5, 2)
    }
  ].freeze

  TIPS = [
    {
      slug: "mise-en-place",
      title: "Prepare tudo antes de ligar o fogo",
      summary: "Separar ingredientes evita correria e melhora o ritmo da receita.",
      body: "Leia a receita, pese ou meca os ingredientes e deixe utensilios por perto. Esse cuidado simples reduz erros, especialmente em preparos rapidos.",
      category: "Organizacao",
      published_on: Date.new(2026, 5, 30)
    },
    {
      slug: "caldo-caseiro",
      title: "Caldo caseiro muda o resultado",
      summary: "Aproveite aparas de legumes para criar uma base saborosa.",
      body: "Cascas limpas, talos e ervas podem cozinhar em agua por 30 minutos. Coe, congele em porcoes e use em risotos, sopas e molhos.",
      category: "Tecnica",
      published_on: Date.new(2026, 5, 24)
    },
    {
      slug: "descanso-carnes",
      title: "Deixe carnes descansarem",
      summary: "Alguns minutos fora do forno ajudam a preservar suculencia.",
      body: "Depois de assar ou grelhar, espere antes de cortar. O descanso redistribui os sucos e deixa a textura mais agradavel.",
      category: "Tecnica",
      published_on: Date.new(2026, 5, 17)
    },
    {
      slug: "ervas-frescas",
      title: "Use ervas frescas no final",
      summary: "Salsinha, coentro e manjericao ficam melhores longe do calor intenso.",
      body: "Adicione ervas delicadas nos minutos finais ou ja fora do fogo. Assim elas mantem aroma, cor e frescor.",
      category: "Ingredientes",
      published_on: Date.new(2026, 5, 10)
    }
  ].freeze

  class << self
    def recipes
      Recipe.published_catalog.recent_first.to_a
    end

    def tips
      TIPS.map { |attributes| GastronomicTip.new(attributes) }
    end

    def categories
      recipes.map(&:category).uniq.sort
    end

    def meal_types
      recipes.map(&:meal_type).uniq.sort
    end

    def difficulties
      recipes.map(&:difficulty).uniq.sort
    end

    def ingredients
      recipes.flat_map(&:ingredients).map { |ingredient| ingredient.split(/[,\d]/).first.strip }.uniq.sort
    end

    def tags
      recipes.flat_map(&:tags).uniq.sort
    end
  end
end
