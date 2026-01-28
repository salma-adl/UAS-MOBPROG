import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:salma/providers/auth_provider.dart';
import 'package:salma/providers/cart_provider.dart';
import 'package:salma/providers/product_provider.dart';
import 'package:salma/screens/cart_screen.dart';
import 'package:salma/screens/home_screen.dart';
import 'package:salma/screens/login_screen.dart';
import 'package:salma/screens/product_detail_screen.dart';
import 'package:salma/screens/register_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: MaterialApp(
        title: 'Toko Serba Ada',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
          textTheme: GoogleFonts.poppinsTextTheme(),
        ),
        home: const ConsumerAuthWrapper(),
        routes: {
          LoginScreen.routeName: (ctx) => const LoginScreen(),
          HomeScreen.routeName: (ctx) => const HomeScreen(),
          CartScreen.routeName: (ctx) => const CartScreen(),
          ProductDetailScreen.routeName: (ctx) => const ProductDetailScreen(),
          RegisterScreen.routeName: (ctx) => const RegisterScreen(),
        },
      ),
    );
  }
}

class ConsumerAuthWrapper extends StatelessWidget {
  const ConsumerAuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (ctx, auth, _) {
        if (auth.isAuthenticated) {
          return const HomeScreen();
        } else {
          return const LoginScreen();
        }
      },
    );
  }
}
