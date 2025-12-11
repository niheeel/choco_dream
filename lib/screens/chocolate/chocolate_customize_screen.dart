import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../providers/chocolate_provider.dart';
import '../../providers/cart_provider.dart';
import '../../providers/auth_provider.dart';
import '../../theme/app_theme.dart';

class ChocolateCustomizeScreen extends StatefulWidget {
  const ChocolateCustomizeScreen({Key? key}) : super(key: key);

  @override
  State<ChocolateCustomizeScreen> createState() =>
      _ChocolateCustomizeScreenState();
}

class _ChocolateCustomizeScreenState extends State<ChocolateCustomizeScreen> {
  late TextEditingController messageController;

  @override
  void initState() {
    super.initState();

    final userId = context.read<AuthProvider>().user?.id ?? 'guest';
    context.read<ChocolateProvider>().initializeCustomization(userId);

    messageController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.pureWhite,
      appBar: AppBar(
        title: Text(
          'Créer mon chocolat',
          style: GoogleFonts.playfairDisplay(fontWeight: FontWeight.w600),
        ),
        backgroundColor: AppTheme.pureWhite,
        elevation: 0,
      ),
      body: SafeArea(
        child: Consumer<ChocolateProvider>(
          builder: (context, chocolateProvider, _) {
            if (chocolateProvider.currentCustomization == null) {
              return const Center(child: CircularProgressIndicator());
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          _getChocolateColor(
                              chocolateProvider.currentCustomization!.type),
                          _getChocolateColor(
                                  chocolateProvider.currentCustomization!.type)
                              .withOpacity(0.7),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [AppTheme.luxyShadow],
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.favorite,
                            size: 64,
                            color: Colors.white,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Mon Chocolat',
                            style: GoogleFonts.playfairDisplay(
                              fontSize: 28,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // --- TYPE ---
                  _buildSectionTitle(context, 'Type de chocolat'),
                  _buildOptionChips(
                    context,
                    ['Noir', 'Au lait', 'Blanc'],
                    ['dark', 'milk', 'white'],
                    chocolateProvider.currentCustomization!.type,
                    (value) => chocolateProvider.updateChocolateType(value),
                  ),

                  const SizedBox(height: 20),

                  // --- BASE ---
                  _buildSectionTitle(context, 'Base'),
                  _buildOptionChips(
                    context,
                    ['Cœur', 'Barre', 'Praline'],
                    ['coeur', 'barre', 'praline'],
                    chocolateProvider.currentCustomization!.base,
                    (value) => chocolateProvider.updateChocolateBase(value),
                  ),

                  const SizedBox(height: 20),

                  // --- SAVEUR ---
                  _buildSectionTitle(context, 'Saveur'),
                  _buildOptionChips(
                    context,
                    ['Vanille', 'Caramel', 'Noix', 'Fruits rouges'],
                    ['vanille', 'caramel', 'noix', 'fruits_rouges'],
                    chocolateProvider.currentCustomization!.flavor,
                    (value) => chocolateProvider.updateChocolateFlavor(value),
                  ),

                  const SizedBox(height: 20),

                  // --- ENROBAGE ---
                  _buildSectionTitle(context, 'Enrobage'),
                  _buildOptionChips(
                    context,
                    ['Chocolat Noir', 'Noix', 'Sucre', 'Paillettes'],
                    ['dark', 'noix', 'sucre', 'paillettes'],
                    chocolateProvider.currentCustomization!.coating,
                    (value) => chocolateProvider.updateChocolateCoating(value),
                  ),

                  const SizedBox(height: 20),

                  // --- GARNITURE ---
                  _buildSectionTitle(context, 'Garniture'),
                  _buildOptionChips(
                    context,
                    ['Ganache', 'Praliné', 'Caramel', 'Nougat'],
                    ['ganache', 'praline', 'caramel', 'nougat'],
                    chocolateProvider.currentCustomization!.filling,
                    (value) => chocolateProvider.updateChocolateFilling(value),
                  ),

                  const SizedBox(height: 20),

                  // --- EMBALLAGE ---
                  _buildSectionTitle(context, 'Emballage'),
                  _buildOptionChips(
                    context,
                    ['Standard', 'Premium', 'Luxe'],
                    ['standard', 'premium', 'luxe'],
                    chocolateProvider.currentCustomization!.package,
                    (value) => chocolateProvider.updateChocolatePackage(value),
                  ),

                  const SizedBox(height: 20),

                  // --- MESSAGE ---
                  _buildSectionTitle(context, 'Message personnalisé'),
                  TextField(
                    controller: messageController,
                    maxLength: 50,
                    maxLines: 2,
                    onChanged: (value) =>
                        chocolateProvider.updateChocolateMessage(value),
                    decoration: const InputDecoration(
                      hintText: 'Ajouter un message...',
                      counterText: '',
                    ),
                  ),

                  const SizedBox(height: 24),

                  // --- PRIX ---
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppTheme.accentGold.withOpacity(0.15),
                          AppTheme.premiumGold.withOpacity(0.1),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppTheme.premiumGold,
                        width: 2,
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Prix estimé',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: AppTheme.darkPrimary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${chocolateProvider.estimatedPrice.toStringAsFixed(2)} DZD',
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 32,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.premiumGold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // --- BOUTONS ---
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            final userId =
                                context.read<AuthProvider>().user?.id ?? 'guest';

                            context
                                .read<ChocolateProvider>()
                                .resetCustomization(userId);

                            /// 🔥 RESET AUTOMATIQUE DU MESSAGE
                            messageController.clear();
                          },
                          child: Text(
                            'Réinitialiser',
                            style:
                                GoogleFonts.poppins(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: ElevatedButton(
                          onPressed: () async {
                            final auth = context.read<AuthProvider>().user;

                            if (auth == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                      "Veuillez vous connecter avant d'ajouter au panier."),
                                ),
                              );
                              return;
                            }

                            final chocolate =
                                chocolateProvider.currentCustomization!;

                            final updatedChocolate = chocolate.copyWith(
                              price: chocolateProvider.estimatedPrice,
                            );

                            await context
                                .read<CartProvider>()
                                .addToCart(updatedChocolate);

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Chocolat ajouté au panier !"),
                              ),
                            );
                          },
                          child: Text(
                            'Ajouter au panier',
                            style:
                                GoogleFonts.poppins(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: GoogleFonts.playfairDisplay(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppTheme.darkPrimary,
        ),
      ),
    );
  }

  Widget _buildOptionChips(
    BuildContext context,
    List<String> labels,
    List<String> values,
    String selectedValue,
    Function(String) onSelected,
  ) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: List.generate(labels.length, (index) {
        final isSelected = selectedValue == values[index];
        return FilterChip(
          label: Text(
            labels[index],
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : AppTheme.darkPrimary,
            ),
          ),
          selected: isSelected,
          onSelected: (selected) {
            if (selected) {
              onSelected(values[index]);
            }
          },
          selectedColor: AppTheme.premiumGold,
          backgroundColor: AppTheme.lightGray,
        );
      }),
    );
  }

  Color _getChocolateColor(String type) {
    switch (type) {
      case 'dark':
        return const Color(0xFF3E2723);
      case 'milk':
        return const Color(0xFF8D6E63);
      case 'white':
        return const Color(0xFFD7CCC8);
      default:
        return AppTheme.richBrown;
    }
  }
}
