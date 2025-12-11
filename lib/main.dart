import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// THEME
import 'theme/app_theme.dart';

// PROVIDERS
import 'providers/auth_provider.dart';
import 'providers/chocolate_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/wishlist_provider.dart';
import 'providers/loyalty_provider.dart';
import 'providers/notification_provider.dart';
import 'providers/review_provider.dart';
import 'providers/template_provider.dart';


// SCREENS
import 'screens/splash/splach_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/onboarding/onboarding_screen.dart';

// SUPABASE
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:choco_dream/supabase_client.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // INIT SUPABASE
  await SupabaseManager.init();
  await SupabaseManager.testConnection();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ChocolateProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => WishlistProvider()),
        ChangeNotifierProvider(create: (_) => LoyaltyProvider()),
        ChangeNotifierProvider(create: (_) => NotificationProvider()),
        ChangeNotifierProvider(create: (_) => ReviewProvider()),
        ChangeNotifierProvider(create: (_) => TemplateProvider()),
        
      ],
      child: Builder(
        builder: (context) {
          // 🔥 CHARGER FIDÉLITÉ AUTOMATIQUEMENT SI UTILISATEUR CONNECTÉ
          final user = Supabase.instance.client.auth.currentUser;
          if (user != null) {
            context.read<LoyaltyProvider>().loadUserLoyalty();
          }

          return MaterialApp(
            title: 'ChocoDream Premium',
            theme: AppTheme.lightTheme,
            debugShowCheckedModeBanner: false,
            home: const SplashScreen(),
            routes: {
              '/splash': (context) => const SplashScreen(),
              '/onboarding': (context) => const OnboardingScreen(),
              '/login': (context) => const LoginScreen(),
              '/home': (context) => const HomeScreen(),
            },
          );
        },
      ),
    );
  }
}
