import 'package:flutter/material.dart';
import '../models/coffee_recipe.dart';
import '../theme/app_theme.dart';

class RecipeDetailScreen extends StatelessWidget {
  final CoffeeRecipe recipe;

  const RecipeDetailScreen({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(recipe.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              background: Hero(
                tag: recipe.imageUrl, // Liste ekranındakiyle tam aynı etiket!
                child: Image.network(
                  recipe.imageUrl,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Malzemeler", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.accentColor)),
                  const SizedBox(height: 10),
                  ...recipe.ingredients.map((item) => ListTile(
                        leading: const Icon(Icons.check_circle_outline, color: AppTheme.espresso),
                        title: Text(item),
                      )),
                  const Divider(height: 40),
                  const Text("Hazırlanışı", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.accentColor)),
                  const SizedBox(height: 10),
                  ...recipe.steps.asMap().entries.map((entry) => ListTile(
                        leading: CircleAvatar(
                          backgroundColor: AppTheme.espresso,
                          child: Text("${entry.key + 1}", style: const TextStyle(color: Colors.white)),
                        ),
                        title: Text(entry.value),
                      )),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}