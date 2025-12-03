import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../providers/chocolate_provider.dart';
import '../../providers/cart_provider.dart';
import '../../services/ai_suggestion_service.dart';
import '../../models/chocolate_model.dart';

class EnhancedCustomizeScreen extends StatefulWidget {
  final String? templateId;

  const EnhancedCustomizeScreen({Key? key, this.templateId}) : super(key: key);

  @override
  State<EnhancedCustomizeScreen> createState() =>
      _EnhancedCustomizeScreenState();
}

class _EnhancedCustomizeScreenState extends State<EnhancedCustomizeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  String _selectedChocolateType = 'dark';
  String _selectedShape = 'heart';
  String _selectedOccasion = 'romantic';
  List<String> _selectedIngredients = [];
  String _customMessage = '';
  String _selectedPackaging = 'elegant_box';
  bool _isPremium = false;

  late List<String> _suggestedIngredients;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
    _updateSuggestions();
  }

  void _updateSuggestions() {
    setState(() {
      _suggestedIngredients = AISuggestionService.getSuggestedIngredients(
        _selectedChocolateType,
        _selectedOccasion,
      );
      _selectedShape = AISuggestionService.getSuggestedShape(_selectedOccasion);
      _selectedPackaging = AISuggestionService.getSuggestedPackaging(
        _selectedOccasion,
        _isPremium ? 'luxury' : 'standard',
      );
    });
  }

  double _calculatePrice() {
    return AISuggestionService.calculateSuggestedPrice(
      _selectedChocolateType,
      _selectedIngredients.length,
      _isPremium,
      _selectedShape != 'round',
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.pureWhite,
      appBar: AppBar(
        title: Text(
          'Créer votre Masterpiece',
          style: GoogleFonts.playfairDisplay(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: AppTheme.darkPrimary,
          ),
        ),
        backgroundColor: AppTheme.pureWhite,
        elevation: 0,
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppTheme.premiumGold,
          labelColor: AppTheme.darkPrimary,
          unselectedLabelColor: Color(0xFF999999),
          tabs: const [
            Tab(text: 'Type'),
            Tab(text: 'Forme'),
            Tab(text: 'Ingrédients'),
            Tab(text: 'Occasion'),
            Tab(text: 'Résumé'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildTypeTab(),
          // Onglet Forme
          _buildShapeTab(),
          // Onglet Ingrédients
          _buildIngredientsTab(),
          // Onglet Occasion
          _buildOccasionTab(),
          // Onglet Résumé et confirmation
          _buildSummaryTab(),
        ],
      ),
    );
  }

  Widget _buildTypeTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Sélectionnez votre type de chocolat',
            style: GoogleFonts.playfairDisplay(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: AppTheme.darkPrimary,
            ),
          ),
          const SizedBox(height: 24),
          ...[
            ('dark', 'Chocolat Noir', 'Intense et raffiné', '🍫'),
            ('milk', 'Chocolat Au Lait', 'Doux et sucré', '🤎'),
            ('white', 'Chocolat Blanc', 'Délicat et crémeux', '🤍'),
          ].map((item) {
            final (type, name, desc, emoji) = item;
            final isSelected = _selectedChocolateType == type;
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: GestureDetector(
                onTap: () {
                  setState(() => _selectedChocolateType = type);
                  _updateSuggestions();
                },
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: isSelected
                          ? AppTheme.premiumGold
                          : AppTheme.mediumGray,
                      width: isSelected ? 2 : 1,
                    ),
                    borderRadius: AppTheme.largeRadius,
                    color: isSelected
                        ? AppTheme.premiumGold.withOpacity(0.1)
                        : AppTheme.lightGray,
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Text(emoji, style: const TextStyle(fontSize: 40)),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              name,
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.darkPrimary,
                              ),
                            ),
                            Text(
                              desc,
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: Color(0xFF999999),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (isSelected)
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: AppTheme.premiumGold,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.check,
                              color: Colors.white, size: 16),
                        ),
                    ],
                  ),
                ),
              ),
            );
          }),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.lightGray,
              borderRadius: AppTheme.mediumRadius,
            ),
            child: Row(
              children: [
                const Icon(Icons.info_outline, color: AppTheme.premiumGold),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Les suggestions d\'ingrédients changeront en fonction de votre choix',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Color(0xFF666666),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShapeTab() {
    final shapes = [
      ('heart', 'Cœur', '❤️'),
      ('round', 'Rond', '●'),
      ('square', 'Carré', '■'),
      ('hexagon', 'Hexagone', '⬡'),
      ('star', 'Étoile', '★'),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Choisissez la forme',
            style: GoogleFonts.playfairDisplay(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: AppTheme.darkPrimary,
            ),
          ),
          const SizedBox(height: 24),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            children: shapes.map((shape) {
              final (shapeKey, name, emoji) = shape;
              final isSelected = _selectedShape == shapeKey;
              return GestureDetector(
                onTap: () {
                  setState(() => _selectedShape = shapeKey);
                },
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: isSelected
                          ? AppTheme.premiumGold
                          : AppTheme.mediumGray,
                      width: isSelected ? 2 : 1,
                    ),
                    borderRadius: AppTheme.largeRadius,
                    color: isSelected
                        ? AppTheme.premiumGold.withOpacity(0.1)
                        : AppTheme.lightGray,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(emoji, style: const TextStyle(fontSize: 48)),
                      const SizedBox(height: 8),
                      Text(
                        name,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.darkPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildIngredientsTab() {
    final allIngredients = [
      'Fraise',
      'Framboise',
      'Cerise',
      'Pistache',
      'Noisette',
      'Vanille',
      'Miel',
      'Caramel',
      'Café',
      'Gingembre',
      'Menthe',
      'Cannelle',
      'Coco',
      'Miel Acacia',
      'Or comestible',
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Sélectionnez les ingrédients',
            style: GoogleFonts.playfairDisplay(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: AppTheme.darkPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Suggestions basées sur votre sélection:',
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: Color(0xFF999999),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _suggestedIngredients.map((ingredient) {
              return ChipTheme(
                data: ChipThemeData(
                  backgroundColor: AppTheme.premiumGold.withOpacity(0.1),
                  selectedColor: AppTheme.premiumGold,
                  labelStyle: GoogleFonts.poppins(fontSize: 12),
                  side: const BorderSide(color: AppTheme.premiumGold),
                ),
                child: FilterChip(
                  label: Text(ingredient),
                  selected: _selectedIngredients.contains(ingredient),
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _selectedIngredients.add(ingredient);
                      } else {
                        _selectedIngredients.remove(ingredient);
                      }
                    });
                  },
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          Text(
            'Autres ingrédients disponibles:',
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppTheme.darkPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: allIngredients
                .where((i) => !_suggestedIngredients.contains(i))
                .map((ingredient) {
              return ChipTheme(
                data: ChipThemeData(
                  backgroundColor: AppTheme.lightGray,
                  selectedColor: AppTheme.premiumGold.withOpacity(0.2),
                  labelStyle: GoogleFonts.poppins(fontSize: 12),
                  side: const BorderSide(color: AppTheme.mediumGray),
                ),
                child: FilterChip(
                  label: Text(ingredient),
                  selected: _selectedIngredients.contains(ingredient),
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _selectedIngredients.add(ingredient);
                      } else {
                        _selectedIngredients.remove(ingredient);
                      }
                    });
                  },
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildOccasionTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Pour quelle occasion?',
            style: GoogleFonts.playfairDisplay(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: AppTheme.darkPrimary,
            ),
          ),
          const SizedBox(height: 24),
          ...[
            ('romantic', 'Romantic', 'Pour exprimer votre amour', '💕'),
            ('business', 'Business', 'Cadeau professionnel', '💼'),
            ('celebration', 'Celebration', 'Pour célébrer', '🎉'),
            ('luxury', 'Luxury', 'Prestige et exclusivité', '👑'),
            ('gift', 'Cadeau', 'Un présent spécial', '🎁'),
          ].map((item) {
            final (key, label, desc, emoji) = item;
            final isSelected = _selectedOccasion == key;
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: GestureDetector(
                onTap: () {
                  setState(() => _selectedOccasion = key);
                  _updateSuggestions();
                },
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: isSelected
                          ? AppTheme.premiumGold
                          : AppTheme.mediumGray,
                      width: isSelected ? 2 : 1,
                    ),
                    borderRadius: AppTheme.largeRadius,
                    color: isSelected
                        ? AppTheme.premiumGold.withOpacity(0.1)
                        : AppTheme.lightGray,
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Text(emoji, style: const TextStyle(fontSize: 36)),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              label,
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.darkPrimary,
                              ),
                            ),
                            Text(
                              desc,
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: Color(0xFF999999),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
          const SizedBox(height: 24),
          CheckboxListTile(
            title: Text(
              'Version Premium',
              style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
            ),
            subtitle: Text(
              '+50% prix | Or comestible inclus',
              style: GoogleFonts.poppins(fontSize: 12),
            ),
            value: _isPremium,
            onChanged: (value) {
              setState(() => _isPremium = value ?? false);
              _updateSuggestions();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryTab() {
    final price = _calculatePrice();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppTheme.accentRose.withOpacity(0.2),
                  AppTheme.accentGold.withOpacity(0.2),
                ],
              ),
              borderRadius: AppTheme.largeRadius,
            ),
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Votre Création',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.darkPrimary,
                  ),
                ),
                const SizedBox(height: 24),
                _buildSummaryRow('Type', _selectedChocolateType.capitalize()),
                _buildSummaryRow('Forme', _selectedShape.capitalize()),
                _buildSummaryRow('Occasion', _selectedOccasion.capitalize()),
                _buildSummaryRow(
                    'Ingrédients', _selectedIngredients.join(', ')),
                if (_isPremium) _buildSummaryRow('Édition', 'Premium'),
                const Divider(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.darkPrimary,
                      ),
                    ),
                    Text(
                      '${price.toStringAsFixed(2)} DZD',
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.premiumGold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          TextField(
            controller: TextEditingController(text: _customMessage),
            onChanged: (value) => _customMessage = value,
            decoration: InputDecoration(
              hintText: 'Ajouter un message personnalisé (optionnel)',
              border: OutlineInputBorder(
                borderRadius: AppTheme.mediumRadius,
                borderSide: const BorderSide(color: AppTheme.mediumGray),
              ),
              filled: true,
              fillColor: AppTheme.lightGray,
            ),
            maxLines: 3,
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                final newChocolate = ChocolateCustom(
                  id: DateTime.now().toString(),
                  name:
                      '${_selectedChocolateType.capitalize()} ${_selectedShape.capitalize()}',
                  description: _selectedIngredients.join(', '),
                  chocolateType: _selectedChocolateType,
                  shape: _selectedShape,
                  ingredients: _selectedIngredients,
                  customMessage: _customMessage,
                  totalPrice: price,
                  quantity: 1,
                  isPremium: _isPremium,
                );

                context.read<CartProvider>().addToCart(newChocolate);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Ajouté au panier')),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Ajouter au Panier',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Color(0xFF999999),
            ),
          ),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppTheme.darkPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${substring(1)}";
  }
}
