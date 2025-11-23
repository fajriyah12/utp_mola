import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/voucher_screen.dart';
import 'screens/pesanan_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(const ForeCoffeeApp());
}

class ForeCoffeeApp extends StatelessWidget {
  const ForeCoffeeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fore Coffee Clone',
      theme: ThemeData(
        primaryColor: const Color(0xFF006241),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(),
        '/voucher': (context) => const VoucherScreen(),
        '/pesanan': (context) => const PesananScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
    );
  }
}
