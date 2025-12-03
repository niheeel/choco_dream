import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../models/chocolate_model.dart';
import '../../theme/app_theme.dart';

class ChocolatePreviewScreen extends StatelessWidget {
  final ChocolateCustom chocolate;

  const ChocolatePreviewScreen({
    Key? key,
    required this.chocolate,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Aperçu de votre création',
          style: GoogleFonts.playfairDisplay(fontWeight: FontWeight.w700),
        ),
        backgroundColor: AppTheme.richBrown,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 250,
                  height: 250,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _getChocolateColor(chocolate.type),
                    boxShadow: [AppTheme.luxyShadow],
                  ),
                  child: Center(
                    child: Text(
                      '🍫',
                      style: const TextStyle(fontSize: 120),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppTheme.premiumGold.withOpacity(0.1),
                      AppTheme.accentGold.withOpacity(0.05),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppTheme.premiumGold,
                    width: 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDetailRow('Type:', chocolate.type),
                    _buildDetailRow('Base:', chocolate.base),
                    _buildDetailRow('Saveur:', chocolate.flavor),
                    _buildDetailRow('Enrobage:', chocolate.coating),
                    _buildDetailRow('Garniture:', chocolate.filling),
                    _buildDetailRow('Emballage:', chocolate.package),
                    if (chocolate.message.isNotEmpty)
                      _buildDetailRow('Message:', chocolate.message),
                    const Divider(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Prix total:',
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          '${chocolate.price.toStringAsFixed(2)} DZD',
                          style: GoogleFonts.playfairDisplay(
                            fontWeight: FontWeight.w700,
                            fontSize: 20,
                            color: AppTheme.premiumGold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: Text(
                    'Continuer',
                    style: GoogleFonts.poppins(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              color: AppTheme.darkPrimary,
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: GoogleFonts.poppins(
                color: AppTheme.darkGray,
              ),
            ),
          ),
        ],
      ),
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
