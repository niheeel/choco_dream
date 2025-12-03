import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../providers/review_provider.dart';
import '../../models/review_model.dart';

class ReviewsScreen extends StatefulWidget {
  final String chocolateId;
  final String chocolateName;

  const ReviewsScreen({
    Key? key,
    required this.chocolateId,
    required this.chocolateName,
  }) : super(key: key);

  @override
  State<ReviewsScreen> createState() => _ReviewsScreenState();
}

class _ReviewsScreenState extends State<ReviewsScreen> {
  final _commentController = TextEditingController();
  double _selectedRating = 5;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.pureWhite,
      appBar: AppBar(
        title: Text(
          'Avis & Évaluations',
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
      body: Consumer<ReviewProvider>(
        builder: (context, reviewProvider, _) {
          final reviews =
              reviewProvider.getReviewsForChocolate(widget.chocolateId);
          final avgRating = reviewProvider.getAverageRating(widget.chocolateId);
          final reviewCount = reviewProvider.getReviewCount(widget.chocolateId);

          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppTheme.lightGray,
                      borderRadius: AppTheme.largeRadius,
                    ),
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Text(
                          avgRating.toStringAsFixed(1),
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 48,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.darkPrimary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(5, (index) {
                            return Icon(
                              index < avgRating.toInt()
                                  ? Icons.star_rounded
                                  : Icons.star_outline,
                              color: AppTheme.premiumGold,
                              size: 24,
                            );
                          }),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '$reviewCount avis',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: const Color(0xFF999999),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Partager votre avis',
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.darkPrimary,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Votre note',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.darkPrimary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: List.generate(5, (index) {
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedRating = (index + 1).toDouble();
                              });
                            },
                            child: Padding(
                              padding: const EdgeInsets.only(right: 12),
                              child: Icon(
                                index < _selectedRating.toInt()
                                    ? Icons.star_rounded
                                    : Icons.star_outline,
                                color: AppTheme.premiumGold,
                                size: 32,
                              ),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'Votre avis',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.darkPrimary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _commentController,
                        maxLines: 4,
                        decoration: InputDecoration(
                          hintText: 'Partagez votre expérience...',
                          border: OutlineInputBorder(
                            borderRadius: AppTheme.mediumRadius,
                            borderSide:
                                const BorderSide(color: AppTheme.mediumGray),
                          ),
                          filled: true,
                          fillColor: AppTheme.lightGray,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          if (_commentController.text.isNotEmpty) {
                            final newReview = Review(
                              id: DateTime.now().toString(),
                              userId: 'user123',
                              chocolateId: widget.chocolateId,
                              title: 'Avis Client',
                              content: _commentController.text,
                              rating: _selectedRating,
                              helpfulCount: 0,
                              createdAt: DateTime.now(),
                            );
                            reviewProvider.addReview(
                                widget.chocolateId, newReview);
                            _commentController.clear();
                            setState(() => _selectedRating = 5);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text('Avis ajouté avec succès')),
                            );
                          }
                        },
                        child: Text(
                          'Publier l\'avis',
                          style:
                              GoogleFonts.poppins(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (reviews.isNotEmpty)
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final review = reviews[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppTheme.pureWhite,
                              borderRadius: AppTheme.mediumRadius,
                              boxShadow: [AppTheme.subtleShadow],
                            ),
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Avis Client',
                                      style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: AppTheme.darkPrimary,
                                      ),
                                    ),
                                    Row(
                                      children: List.generate(5, (rIndex) {
                                        return Icon(
                                          rIndex < review.rating.toInt()
                                              ? Icons.star_rounded
                                              : Icons.star_outline,
                                          color: AppTheme.premiumGold,
                                          size: 16,
                                        );
                                      }),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  review.content,
                                  style: GoogleFonts.poppins(
                                    fontSize: 13,
                                    color: const Color(0xFF666666),
                                    height: 1.5,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.thumb_up_outlined,
                                      size: 16,
                                      color: const Color(0xFF999999),
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      '${review.helpfulCount} utile',
                                      style: GoogleFonts.poppins(
                                        fontSize: 11,
                                        color: const Color(0xFF999999),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      childCount: reviews.length,
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
