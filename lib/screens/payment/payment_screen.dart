import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../providers/auth_provider.dart';
import '../../providers/loyalty_provider.dart';
import '../../theme/app_theme.dart';
import '../orders/order_success_screen.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({Key? key}) : super(key: key);

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final supabase = Supabase.instance.client;

  double total = 0;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    loadTotal();
  }

  Future<void> loadTotal() async {
    final user = supabase.auth.currentUser;
    if (user == null) return;

    final items = await supabase
        .from('cart_items')
        .select('price')
        .eq('user_id', user.id);

    double t = 0;
    for (var row in items) {
      t += (row['price'] as num).toDouble();
    }

    setState(() => total = t);
  }

  Future<void> confirmOrder() async {
    setState(() => isLoading = true);

    final authUser = supabase.auth.currentUser;
    if (authUser == null) return;

    final cartItems =
        await supabase.from('cart_items').select().eq('user_id', authUser.id);

    if (cartItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Votre panier est vide")),
      );
      return;
    }

    await supabase.from('orders').insert({
      'user_id': authUser.id,
      'total': total,
      'status': 'pending',
      'payment_method': 'cod',
      'items': cartItems,
    });

    await context.read<LoyaltyProvider>().applyOrderLoyalty(total);

    await supabase.from('cart_items').delete().eq('user_id', authUser.id);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const OrderSuccessScreen()),
    );

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: AppTheme.pureWhite,
      appBar: AppBar(
        title: Text(
          "Paiement",
          style: GoogleFonts.playfairDisplay(
            fontWeight: FontWeight.bold,
            fontSize: 26,
          ),
        ),
        backgroundColor: AppTheme.pureWhite,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- INFO PERSONNELLES ---
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.premiumGold),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Informations personnelles",
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      )),
                  const SizedBox(height: 10),
                  Text("Nom : ${authProvider.userName}",
                      style: GoogleFonts.poppins()),
                  Text("Email : ${authProvider.userEmail}",
                      style: GoogleFonts.poppins()),
                  Text("Téléphone : ${authProvider.userPhone}",
                      style: GoogleFonts.poppins()),
                  Text("Adresse : ${authProvider.userAddress}",
                      style: GoogleFonts.poppins()),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // --- MÉTHODE DE PAIEMENT ---
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.premiumGold),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Méthode de paiement",
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      )),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.delivery_dining,
                          color: AppTheme.darkPrimary),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          "Paiement à la livraison (Cash On Delivery)",
                          style: GoogleFonts.poppins(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // --- TOTAL ---
            Text("Montant total",
                style: GoogleFonts.poppins(fontSize: 14)),
            const SizedBox(height: 6),

            Text(
              "${total.toStringAsFixed(2)} DZD",
              style: GoogleFonts.playfairDisplay(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: AppTheme.premiumGold,
              ),
            ),

            const Spacer(),

            // --- CONFIRMER ---
            isLoading
                ? const Center(child: CircularProgressIndicator())
                : ElevatedButton(
                    onPressed: confirmOrder,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(55),
                    ),
                    child: Text(
                      "Confirmer la commande",
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
