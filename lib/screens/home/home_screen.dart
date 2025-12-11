import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../theme/app_theme.dart';

// Providers
import '../../providers/auth_provider.dart';
import '../../providers/wishlist_provider.dart';
import '../../providers/loyalty_provider.dart';
import '../../providers/template_provider.dart';
import '../../providers/notification_provider.dart';

// Screens
import '../chocolate/chocolate_customize_screen.dart';
import '../cart/cart_screen.dart';
import '../profile/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = const [
      HomeContentScreen(),
      ChocolateCustomizeScreen(),
      CartScreen(),
      ProfileScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.pureWhite,
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppTheme.pureWhite,
        elevation: 16,
        selectedItemColor: AppTheme.premiumGold,
        unselectedItemColor: AppTheme.mediumGray,
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined, size: 24),
            activeIcon: Icon(Icons.home, size: 24),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.palette_outlined, size: 24),
            activeIcon: Icon(Icons.palette, size: 24),
            label: 'Créer',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined, size: 24),
            activeIcon: Icon(Icons.shopping_bag, size: 24),
            label: 'Panier',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outlined, size: 24),
            activeIcon: Icon(Icons.person, size: 24),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

class HomeContentScreen extends StatefulWidget {
  const HomeContentScreen({Key? key}) : super(key: key);

  @override
  State<HomeContentScreen> createState() => _HomeContentScreenState();
}

class _HomeContentScreenState extends State<HomeContentScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _dummyController;

  @override
  void initState() {
    super.initState();
    // On garde un controller pour respecter le mixin, même si on ne l'utilise pas
    _dummyController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    _dummyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loyaltyProvider = context.watch<LoyaltyProvider>();
    final notificationProvider = context.watch<NotificationProvider>();
    final authProvider = context.watch<AuthProvider>();

    // 🔒 Protection : si fidélité pas encore chargée → loader
    if (loyaltyProvider.isLoading || loyaltyProvider.user == null) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: Colors.brown),
        ),
      );
    }

    final userLoyalty = loyaltyProvider.user!;
    final currentTier = loyaltyProvider.currentTier;
    final int points = userLoyalty.totalPoints;

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          // ---------------- HEADER / HERO ----------------
          SliverAppBar(
            expandedHeight: 280,
            floating: false,
            pinned: true,
            backgroundColor: AppTheme.pureWhite,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppTheme.darkPrimary,
                      AppTheme.richBrown,
                    ],
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'ChocoDream',
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 48,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.premiumGold,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Créez votre luxe chocolaté',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: AppTheme.accentGold,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.premiumGold.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: AppTheme.premiumGold),
                          ),
                          child: Row(
                            children: [
                              Text(
                                currentTier.badgeIcon,
                                style: const TextStyle(fontSize: 18),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '${currentTier.name} • ${points}pts',
                                style: GoogleFonts.poppins(
                                  color: AppTheme.premiumGold,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: IconButton(
                      icon: const Icon(Icons.notifications_none),
                      color: AppTheme.darkPrimary,
                      onPressed: () {
                        // TODO: écran notifications
                      },
                    ),
                  ),
                  if (notificationProvider.unreadCount > 0)
                    Positioned(
                      right: 12,
                      top: 12,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: AppTheme.errorRed,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          notificationProvider.unreadCount.toString(),
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),

          // ----------- SECTION "CRÉEZ VOTRE CHEF D'ŒUVRE" ----------
          SliverToBoxAdapter(
            child: Padding(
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
                          AppTheme.accentRose.withOpacity(0.3),
                          AppTheme.accentGold.withOpacity(0.2),
                        ],
                      ),
                      borderRadius: AppTheme.largeRadius,
                      boxShadow: [AppTheme.luxyShadow],
                    ),
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Créez votre chef-d\'œuvre',
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 32,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.darkPrimary,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Personnalisez chaque détail de votre chocolat de luxe',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: const Color(0xFF666666),
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton.icon(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) =>
                                    const ChocolateCustomizeScreen(),
                              ),
                            );
                          },
                          icon: const Icon(Icons.add_circle_outline),
                          label: Text(
                            'Commencer',
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // --------------- INSPIRATIONS PREMIUM ----------------
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
              child: Text(
                'Inspirations Premium',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.darkPrimary,
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 240,
              child: Consumer<TemplateProvider>(
                builder: (context, templateProvider, _) {
                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    itemCount: templateProvider.templates.length,
                    itemBuilder: (context, index) {
                      final template = templateProvider.templates[index];
                      final isWishlisted = context
                          .watch<WishlistProvider>()
                          .isInWishlist(template.id);

                      return Padding(
                        padding: const EdgeInsets.only(right: 16),
                        child: Container(
                          width: 200,
                          decoration: BoxDecoration(
                            color: AppTheme.pureWhite,
                            borderRadius: AppTheme.largeRadius,
                            boxShadow: [AppTheme.luxyShadow],
                          ),
                          child: Stack(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 120,
                                    decoration: BoxDecoration(
                                      color: AppTheme.lightGray,
                                      borderRadius: const BorderRadius.only(
                                        topLeft: Radius.circular(20),
                                        topRight: Radius.circular(20),
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        template.baseChocolate == 'dark'
                                            ? '🍫'
                                            : template.baseChocolate == 'milk'
                                                ? '🍬'
                                                : '🤍',
                                        style: const TextStyle(fontSize: 60),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(16),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          template.name,
                                          style: GoogleFonts.poppins(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w700,
                                            color: AppTheme.darkPrimary,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.star_rounded,
                                              color: AppTheme.premiumGold,
                                              size: 16,
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              template.rating.toString(),
                                              style: GoogleFonts.poppins(
                                                fontSize: 12,
                                                color: AppTheme.darkPrimary,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 12),
                                        Text(
                                          '${template.basePrice.toStringAsFixed(2)} DZD',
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
                              Positioned(
                                top: 12,
                                right: 12,
                                child: GestureDetector(
                                  onTap: () {
                                    final wishlistProvider =
                                        context.read<WishlistProvider>();
                                    if (isWishlisted) {
                                      wishlistProvider
                                          .removeFromWishlist(template.id);
                                    } else {
                                      // TODO: ajouter réellement à la wishlist
                                    }
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: AppTheme.pureWhite,
                                      shape: BoxShape.circle,
                                      boxShadow: [AppTheme.subtleShadow],
                                    ),
                                    child: Icon(
                                      isWishlisted
                                          ? Icons.favorite
                                          : Icons.favorite_outline,
                                      color: AppTheme.premiumGold,
                                      size: 18,
                                    ),
                                  ),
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
            ),
          ),

          // --------------- CATEGORIES ----------------
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
              child: Text(
                'Explorer par catégorie',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.darkPrimary,
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 1,
              ),
              delegate: SliverChildListDelegate(
                const [
                  _CategoryCardLuxe(
                    title: 'Chocolat Noir',
                    emoji: '🍫',
                    color: AppTheme.richBrown,
                  ),
                  _CategoryCardLuxe(
                    title: 'Chocolat Au Lait',
                    emoji: '🤎',
                    color: Color(0xFFC17855),
                  ),
                  _CategoryCardLuxe(
                    title: 'Chocolat Blanc',
                    emoji: '🤍',
                    color: Color(0xFFE8D5C4),
                  ),
                  _CategoryCardLuxe(
                    title: 'Assortiments',
                    emoji: '✨',
                    color: AppTheme.premiumGold,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryCardLuxe extends StatelessWidget {
  final String title;
  final String emoji;
  final Color color;

  const _CategoryCardLuxe({
    Key? key,
    required this.title,
    required this.emoji,
    required this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$title sélectionné'),
            duration: const Duration(milliseconds: 800),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              color,
              color.withOpacity(0.8),
            ],
          ),
          borderRadius: AppTheme.largeRadius,
          boxShadow: [AppTheme.luxyShadow],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: AppTheme.largeRadius,
            onTap: () {},
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  emoji,
                  style: const TextStyle(fontSize: 48),
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: color.computeLuminance() > 0.5
                        ? AppTheme.darkPrimary
                        : Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
