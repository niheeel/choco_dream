class ChocolateTemplate {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final String shape;
  final String baseChocolate;
  final List<String> suggestedIngredients;
  final double basePrice;
  final String category;
  double rating;

  ChocolateTemplate({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.shape,
    required this.baseChocolate,
    required this.suggestedIngredients,
    required this.basePrice,
    required this.category,
    double? rating,
  }) : rating = rating ?? 0.0;

  factory ChocolateTemplate.fromJson(Map<String, dynamic> json) {
    return ChocolateTemplate(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      description: json['description'] as String? ?? '',
      imageUrl: json['imageUrl'] as String? ?? '',
      shape: json['shape'] as String? ?? 'round',
      baseChocolate: json['baseChocolate'] as String? ?? 'dark',
      suggestedIngredients: List<String>.from(
        (json['suggestedIngredients'] as List?) ?? [],
      ),
      basePrice: (json['basePrice'] as num? ?? 0.0).toDouble(),
      category: json['category'] as String? ?? 'default',
      rating: (json['rating'] as num? ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'imageUrl': imageUrl,
      'shape': shape,
      'baseChocolate': baseChocolate,
      'suggestedIngredients': suggestedIngredients,
      'basePrice': basePrice,
      'category': category,
      'rating': rating,
    };
  }
}
