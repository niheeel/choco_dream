import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
import '../../providers/loyalty_provider.dart';
import '../../theme/app_theme.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _addressController;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    final user = context.read<AuthProvider>().user;
    _nameController = TextEditingController(text: user?.name ?? '');
    _phoneController = TextEditingController(text: user?.phone ?? '');
    _addressController = TextEditingController(text: user?.address ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.pureWhite,
      appBar: AppBar(
        title: Text(
          'Profil',
          style: GoogleFonts.playfairDisplay(fontWeight: FontWeight.w600),
        ),
        backgroundColor: AppTheme.pureWhite,
        elevation: 0,
      ),
      body: Consumer2<AuthProvider, LoyaltyProvider>(
        builder: (context, authProvider, loyaltyProvider, _) {
          final user = authProvider.user;
          final loyaltyUser = loyaltyProvider.user;

          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppTheme.premiumGold,
                            AppTheme.accentGold,
                          ],
                        ),
                        shape: BoxShape.circle,
                        boxShadow: [AppTheme.luxyShadow],
                      ),
                      child: Icon(
                        Icons.person,
                        size: 50,
                        color: AppTheme.darkPrimary,
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // ───────────────── INFOS PERSONNELLES ─────────────────
                  if (!_isEditing)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Informations personnelles',
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.darkPrimary,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildInfoCard('Nom', user?.name ?? 'N/A'),
                        _buildInfoCard('Email', user?.email ?? 'N/A'),
                        _buildInfoCard('Téléphone', user?.phone ?? 'N/A'),
                        _buildInfoCard(
                          'Adresse',
                          user?.address ?? 'Non renseignée',
                        ),

                        const SizedBox(height: 24),

                        // ───────────────── PROGRAMME FIDÉLITÉ ─────────────────
                        Text(
                          'Programme de fidélité',
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.darkPrimary,
                          ),
                        ),
                        const SizedBox(height: 16),

                        if (loyaltyProvider.isLoading || loyaltyUser == null)
                          const Center(
                            child: CircularProgressIndicator(),
                          )
                        else
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  AppTheme.premiumGold.withOpacity(0.15),
                                  AppTheme.accentGold.withOpacity(0.1),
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
                                  'Tier actuel: ${loyaltyProvider.currentTier.badgeIcon} ${loyaltyProvider.currentTier.name}',
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    color: AppTheme.darkPrimary,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  'Points de fidélité',
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: AppTheme.darkPrimary,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${loyaltyUser.totalPoints} pts',
                                  style: GoogleFonts.playfairDisplay(
                                    fontSize: 28,
                                    fontWeight: FontWeight.w700,
                                    color: AppTheme.premiumGold,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                if (loyaltyProvider.pointsToNextTier > 0)
                                  Text(
                                    '${loyaltyProvider.pointsToNextTier} pts jusqu’au prochain tier',
                                    style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      color: const Color(0xFF999999),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                      ],
                    )
                  else
                    // ───────────────── MODE ÉDITION ─────────────────
                    Column(
                      children: [
                        TextField(
                          controller: _nameController,
                          decoration: const InputDecoration(labelText: 'Nom'),
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: _phoneController,
                          decoration:
                              const InputDecoration(labelText: 'Téléphone'),
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: _addressController,
                          maxLines: 3,
                          decoration:
                              const InputDecoration(labelText: 'Adresse'),
                        ),
                      ],
                    ),

                  const SizedBox(height: 24),

                  // ───────────────── BOUTONS ─────────────────
                  if (_isEditing)
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              setState(() => _isEditing = false);
                            },
                            child: Text(
                              'Annuler',
                              style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              authProvider.updateProfile(
                                name: _nameController.text,
                                phone: _phoneController.text,
                                address: _addressController.text,
                              );
                              setState(() => _isEditing = false);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Profil mis à jour'),
                                ),
                              );
                            },
                            child: Text(
                              'Enregistrer',
                              style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w700),
                            ),
                          ),
                        ),
                      ],
                    )
                  else
                    ElevatedButton(
                      onPressed: () =>
                          setState(() => _isEditing = true),
                      child: Text(
                        'Modifier le profil',
                        style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w700),
                      ),
                    ),

                  const SizedBox(height: 12),

                  ElevatedButton(
                    onPressed: () {
                      authProvider.logout();
                      Navigator.of(context)
                          .pushReplacementNamed('/login');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.errorRed,
                    ),
                    child: Text(
                      'Déconnexion',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoCard(String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.lightGray,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.mediumGray),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: AppTheme.darkPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: AppTheme.darkPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
