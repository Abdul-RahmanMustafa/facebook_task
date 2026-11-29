import 'package:facebook/screens/Login_Screen.dart';
import 'package:facebook/screens/main_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(FacebookApp());
}

class FacebookApp extends StatelessWidget {
  const FacebookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: LoginScreen.routeName,
      routes: {
        LoginScreen.routeName: (_) => const LoginScreen(),
        MainScreen.routeName: (_) => const MainScreen(),
      },
    );
  }
}
