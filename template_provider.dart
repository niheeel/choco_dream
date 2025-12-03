import 'package:flutter/material.dart';
import '../models/template_model.dart';

class TemplateProvider extends ChangeNotifier {
  final List<ChocolateTemplate> _templates = [
    ChocolateTemplate(
      id: 'template_1',
      name: 'Romance Luxury',
      description: 'Cœur en chocolat noir 70% avec fruits rouges',
      imageUrl: '/placeholder.svg?height=200&width=200',
      shape: 'heart',
      baseChocolate: 'dark',
      suggestedIngredients: ['Fraise', 'Framboise', 'Cerise'],
      basePrice: 35.0,
      category: 'romantic',
      rating: 4.8,
    ),
    ChocolateTemplate(
      id: 'template_2',
      name: 'Gold Prestige',
      description: 'Carré d\'or blanc avec pistache et miel',
      imageUrl: '/placeholder.svg?height=200&width=200',
      shape: 'square',
      baseChocolate: 'white',
      suggestedIngredients: ['Pistache', 'Miel', 'Vanille'],
      basePrice: 45.0,
      category: 'premium',
      rating: 4.9,
    ),
    ChocolateTemplate(
      id: 'template_3',
      name: 'Tropical Dream',
      description: 'Rond chocolat au lait avec fruits tropicaux',
      imageUrl: '/placeholder.svg?height=200&width=200',
      shape: 'round',
      baseChocolate: 'milk',
      suggestedIngredients: ['Mangue', 'Coco', 'Passion'],
      basePrice: 32.0,
      category: 'tropical',
      rating: 4.6,
    ),
  ];

  List<ChocolateTemplate> get templates => _templates;

  List<ChocolateTemplate> getTemplatesByCategory(String category) {
    return _templates.where((t) => t.category == category).toList();
  }

  ChocolateTemplate? getTemplateById(String id) {
    try {
      return _templates.firstWhere((t) => t.id == id);
    } catch (e) {
      return null;
    }
  }

  List<String> get categories =>
      ['romantic', 'premium', 'tropical', 'seasonal'];

  void updateTemplateRating(String templateId, double newRating) {
    final index = _templates.indexWhere((t) => t.id == templateId);
    if (index != -1) {
      _templates[index].rating = newRating;
      notifyListeners();
    }
  }
}
