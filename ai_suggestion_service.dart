class AISuggestionService {
  static List<String> getSuggestedIngredients(
    String chocolateType,
    String occasion,
  ) {
    final Map<String, List<String>> suggestions = {
      'dark_romantic': ['Fraise', 'Vanille', 'Caramel'],
      'dark_business': ['Café', 'Noisette', 'Gingembre'],
      'dark_celebration': ['Or comestible', 'Cannelle', 'Miel'],
      'dark_luxury': ['Or comestible', 'Menthe', 'Pistache'],
      'dark_gift': ['Framboise', 'Vanille', 'Cannelle'],
      'milk_romantic': ['Fraise', 'Caramel', 'Vanille'],
      'milk_business': ['Noisette', 'Coco', 'Café'],
      'milk_celebration': ['Miel', 'Cannelle', 'Coco'],
      'milk_luxury': ['Pistache', 'Or comestible', 'Miel Acacia'],
      'milk_gift': ['Caramel', 'Vanille', 'Framboise'],
      'white_romantic': ['Framboise', 'Menthe', 'Vanille'],
      'white_business': ['Coco', 'Vanille', 'Gingembre'],
      'white_celebration': ['Fraise', 'Coco', 'Miel'],
      'white_luxury': ['Pistache', 'Menthe', 'Or comestible'],
      'white_gift': ['Vanille', 'Fraise', 'Coco'],
    };

    final key = '${chocolateType}_$occasion';
    return suggestions[key] ?? ['Vanille', 'Caramel'];
  }

  static String getSuggestedShape(String occasion) {
    final Map<String, String> shapes = {
      'romantic': 'heart',
      'business': 'square',
      'celebration': 'star',
      'luxury': 'hexagon',
      'gift': 'round',
    };
    return shapes[occasion] ?? 'round';
  }

  static String getSuggestedPackaging(String occasion, String level) {
    if (level == 'luxury') {
      return 'luxury_box';
    }

    final Map<String, String> packages = {
      'romantic': 'elegant_box',
      'business': 'premium_box',
      'celebration': 'gift_box',
      'luxury': 'luxury_box',
      'gift': 'premium_box',
    };
    return packages[occasion] ?? 'elegant_box';
  }

  static double calculateSuggestedPrice(
    String chocolateType,
    int ingredientCount,
    bool isPremium,
    bool isSpecialShape,
  ) {
    double basePrice = 15.0;

    // Price by chocolate type
    if (chocolateType == 'white') basePrice += 2.0;
    if (chocolateType == 'milk') basePrice += 1.0;

    // Price by ingredients
    basePrice += (ingredientCount * 1.5);

    // Premium multiplier
    if (isPremium) basePrice *= 1.5;

    // Special shape
    if (isSpecialShape) basePrice += 5.0;

    return basePrice;
  }
}
