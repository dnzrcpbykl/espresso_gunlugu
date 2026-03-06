class CoffeeRecipe {
  final String name;
  final String description;
  final String imageUrl;
  final List<String> ingredients;
  final List<String> steps;

  CoffeeRecipe({
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.ingredients,
    required this.steps,
  });
}

final List<CoffeeRecipe> sampleRecipes = [
  CoffeeRecipe(
    name: "Espresso",
    description: "Yoğun ve zengin aromalı klasik İtalyan kahvesi.",
    imageUrl: "https://images.unsplash.com/photo-1510591509098-f4fdc6d0ff04?q=80&w=600&auto=format&fit=crop",
    ingredients: ["7-9 gr İnce Öğütülmüş Kahve", "30 ml Sıcak Su"],
    steps: ["Kahveyi portafiltreye koyun.", "Eşit şekilde sıkıştırın.", "9 bar basınçla 25-30 saniye demleyin."],
  ),
  CoffeeRecipe(
    name: "Cappuccino",
    description: "Espresso, sıcak süt ve yoğun süt köpüğünün mükemmel uyumu.",
    imageUrl: "https://images.unsplash.com/photo-1534778101976-62847782c213?q=80&w=600&auto=format&fit=crop",
    ingredients: ["1 Shot Espresso", "60 ml Sıcak Süt", "60 ml Süt Köpüğü"],
    steps: ["Espressoyu hazırlayın.", "Sütü buharla köpürtün.", "Sütü espressoya ekleyin."],
  ),
];