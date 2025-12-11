import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../theme/app_theme.dart';
import '../../screens/payment/payment_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({Key? key}) : super(key: key);

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final supabase = Supabase.instance.client;
  List<Map<String, dynamic>> cartItems = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadCart();
  }

  /// ✔️ Traduction du type de chocolat
  String translateChocolateType(String type) {
    switch (type) {
      case 'dark':
        return 'noir';
      case 'milk':
        return 'au lait';
      case 'white':
        return 'blanc';
      default:
        return type;
    }
  }

  /// ✔️ Charger les items depuis Supabase
  Future<void> loadCart() async {
    final userId = supabase.auth.currentUser!.id;

    final response = await supabase
        .from('cart_items')
        .select()
        .eq('user_id', userId)
        .order('created_at');

    setState(() {
      cartItems = response;
      isLoading = false;
    });
  }

  /// ✔️ Supprimer un item
  Future<void> deleteItem(String id) async {
    await supabase.from('cart_items').delete().eq('id', id);
    loadCart();
  }

  /// ✔️ Calcul du total
  double getTotal() {
    return cartItems.fold(
      0.0,
      (sum, item) => sum + (item['price'] as num).toDouble(),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (cartItems.isEmpty) {
      return Scaffold(
        backgroundColor: AppTheme.pureWhite,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.shopping_cart_outlined,
                  size: 64, color: AppTheme.mediumGray),
              const SizedBox(height: 16),
              Text(
                'Votre panier est vide',
                style: GoogleFonts.playfairDisplay(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.darkPrimary),
              ),
              const SizedBox(height: 8),
              Text(
                'Créez votre première création',
                style: GoogleFonts.poppins(color: Color(0xFF666666)),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppTheme.pureWhite,
      appBar: AppBar(
        title: Text(
          'Panier',
          style: GoogleFonts.playfairDisplay(fontWeight: FontWeight.w600),
        ),
        backgroundColor: AppTheme.pureWhite,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                final item = cartItems[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.pureWhite,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [AppTheme.subtleShadow],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Chocolat ${translateChocolateType(item['chocolate_type'])}',
                            style: GoogleFonts.playfairDisplay(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.darkPrimary,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close),
                            color: AppTheme.errorRed,
                            onPressed: () => deleteItem(item['id']),
                          ),
                        ],
                      ),

                      const SizedBox(height: 6),

                      Text("Base : ${item['base']}"),
                      Text("Saveur : ${item['flavor']}"),
                      Text("Enrobage : ${item['coating']}"),
                      Text("Garniture : ${item['garnish']}"),
                      Text("Emballage : ${item['packaging']}"),
                      if (item['message'] != null &&
                          item['message'].toString().isNotEmpty)
                        Text("Message : ${item['message']}"),

                      const SizedBox(height: 12),

                      Text(
                        '${(item['price'] as num).toStringAsFixed(2)} DZD',
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.premiumGold,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          /// 🔥 BLOC TOTAL + PASSER LA COMMANDE
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.pureWhite,
              boxShadow: [AppTheme.luxyShadow],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total:',
                        style: GoogleFonts.playfairDisplay(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.darkPrimary)),
                    Text(
                      '${getTotal().toStringAsFixed(2)} DZD',
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.premiumGold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                /// 🔥🔥🔥 NAVIGATION VERS PAYMENT SCREEN ICI !!
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const PaymentScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(50)),
                  child: Text(
                    'Passer la commande',
                    style: GoogleFonts.poppins(
                        fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
