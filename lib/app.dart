// app.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'ui/screens/login_screen.dart';
import 'ui/screens/home_screen.dart';

class MyApp extends StatelessWidget {
  final GoRouter router;
  
  const MyApp({super.key, required this.router});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: "Diarco App",
      routerConfig: router, // ✅ Usa el router que se pasa como parámetro
      debugShowCheckedModeBanner: false,
    );
  }
}