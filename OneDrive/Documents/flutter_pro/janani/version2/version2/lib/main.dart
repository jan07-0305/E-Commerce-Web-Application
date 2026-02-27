import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/authenticate_screen.dart';
import 'screens/home_screen.dart';
import 'screens/main_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/address_form_screen.dart';
import 'screens/shopping_bag_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/payment_screen.dart';
import 'screens/payment_success_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/wishlist_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Future<String> getInitialRoute() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    // Check if user has signed up before (or change condition as needed)
    bool isSignedUp = prefs.containsKey('email') && prefs.getString('email')!.isNotEmpty;

    return isSignedUp ? '/home' : '/signup';
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
      future: getInitialRoute(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const MaterialApp(
            home: Scaffold(
              body: Center(child: CircularProgressIndicator()),
            ),
          );
        }

        return MaterialApp(
          title: 'Stylish App',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            primarySwatch: Colors.pink,
            scaffoldBackgroundColor: Colors.pink.shade50,
          ),
          initialRoute: snapshot.data!,
          routes: {
            '/': (context) => SplashScreen(),
            '/onboarding': (context) => OnboardingScreen(),
            '/login': (context) => LoginScreen(),
            '/signup': (context) => SignupScreen(),
            '/forgot': (context) => ForgotPasswordScreen(),
            '/authenticate': (context) => AuthenticateScreen(),
            '/home': (context) => HomeScreen(),
            '/main': (context) => MainScreen(),
            '/productDetail': (context) => ProductDetailScreen(),
            '/addressForm': (context) => AddressScreen(),
            '/shoppingBag': (context) => ShoppingBagScreen(),
            '/checkout': (context) => const CheckoutPage(), // NOTE: Use `const`
            '/payment': (context) => PaymentScreen(),
            '/paymentSuccess': (context) => PaymentSuccessScreen(),
            '/settings': (context) => SettingsScreen(),
            '/wishlist': (context) => WishlistScreen(),
          },
        );
      },
    );
  }
}
