import 'package:flutter/material.dart';
import 'signup_screen.dart';
import 'login_screen.dart';
import 'home_screen.dart';
import 'online_scholar_screen.dart';
import 'all_my_requests_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // App start signup se hogi
      initialRoute: '/signup',

      routes: {
        '/signup': (context) => const SignupScreen(),
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(),

        // ✅ ONLINE SCHOLAR REQUEST ROUTE
        // myId = logged in user id
        '/onlineScholar': (context) =>
            const OnlineScholarScreen(myId: "1"),
      },
    );
  }
}