import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../providers/wishlist_provider.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.pureWhite,
      appBar: AppBar(
        title: Text(
          'Ma Wishlist',
          style: GoogleFonts.playfairDisplay(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: AppTheme.darkPrimary,
          ),
        ),
        backgroundColor: AppTheme.pureWhite,
        elevation: 0,
        centerTitle: true,
      ),
      body: Consumer<WishlistProvider>(
        builder: (context, wishlistProvider, _) {
          if (wishlistProvider.wishlistItems.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '💭',
                    style: const TextStyle(fontSize: 80),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Votre wishlist est vide',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.darkPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Ajoutez vos chocolats préférés',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: const Color(0xFF999999),
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(24),
            itemCount: wishlistProvider.wishlistItems.length,
            itemBuilder: (context, index) {
              final item = wishlistProvider.wishlistItems[index];
              var description2 = item.chocolate.description;
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppTheme.pureWhite,
                    borderRadius: AppTheme.largeRadius,
                    boxShadow: [AppTheme.subtleShadow],
                    border: item.isPriority
                        ? Border.all(color: AppTheme.premiumGold, width: 2)
                        : null,
                  ),
                  child: Stack(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                color: AppTheme.lightGray,
                                borderRadius: AppTheme.mediumRadius,
                              ),
                              child: const Center(
                                child:
                                    Text('🍫', style: TextStyle(fontSize: 50)),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.chocolate.base,
                                    style: GoogleFonts.poppins(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: AppTheme.darkPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    description2!,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      color: const Color(0xFF999999),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    '${item.chocolate.totalPrice.toStringAsFixed(2)} DZD',
                                    style: GoogleFonts.playfairDisplay(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: AppTheme.premiumGold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Row(
                          children: [
                            IconButton(
                              icon: Icon(
                                item.isPriority
                                    ? Icons.star
                                    : Icons.star_outline,
                                color: AppTheme.premiumGold,
                                size: 20,
                              ),
                              onPressed: () {
                                wishlistProvider
                                    .togglePriority(item.chocolate.id);
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline, size: 20),
                              color: AppTheme.errorRed,
                              onPressed: () {
                                wishlistProvider
                                    .removeFromWishlist(item.chocolate.id);
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
