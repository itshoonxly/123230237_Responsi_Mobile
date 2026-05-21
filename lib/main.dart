// lib/main.dart

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'providers/cart_provider.dart';
import 'pages/login_page.dart';
import 'pages/main_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi Hive
  await Hive.initFlutter();

  // Inisialisasi CartProvider & load data Hive
  final cartProvider = CartProvider();
  await cartProvider.init();

  // Cek apakah user sudah login
  final prefs = await SharedPreferences.getInstance();
  final email = prefs.getString('user_email');
  final isLoggedIn = email != null && email.isNotEmpty;

  runApp(
    ChangeNotifierProvider.value(
      value: cartProvider,
      child: ShopediaApp(isLoggedIn: isLoggedIn),
    ),
  );
}

class ShopediaApp extends StatelessWidget {
  final bool isLoggedIn;
  const ShopediaApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shopedia',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF2ECC71),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Roboto',
      ),
      home: isLoggedIn ? const MainPage() : const LoginPage(),
    );
  }
}
