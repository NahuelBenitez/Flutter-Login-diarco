import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../ui/screens/splash_screen.dart';
import '../ui/screens/login_screen.dart';
import '../ui/screens/home_screen.dart';
import '../ui/viewmodels/login_viewmodel.dart';

GoRouter createAppRouter() {
  return GoRouter(
    initialLocation: "/splash",
    routes: [
      GoRoute(
        path: "/splash",
        name: "splash",
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: "/login",
        name: "login",
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: "/home",
        name: "home",
        builder: (context, state) => const HomeScreen(),
      ),
    ],
    redirect: (context, state) {
      // Obtener el ViewModel para verificar autenticación
      final loginViewModel = Provider.of<LoginViewModel>(context, listen: false);
      final isLoggedIn = loginViewModel.user != null;

      print("🔍 Ruta actual: ${state.matchedLocation}"); 
      print("🔍 Usuario logueado: $isLoggedIn");

      // Si intenta acceder a rutas protegidas sin estar logueado
      if (state.matchedLocation == '/home' && !isLoggedIn) {
        print("🚫 Redirigiendo a login desde home");
        return '/login';
      }

      // Si ya está logueado y va al login, redirigir a home
      if (state.matchedLocation == '/login' && isLoggedIn) {
        print("✅ Redirigiendo a home desde login");
        return '/home';
      }

      // Si está en splash, decidir a dónde redirigir
      if (state.matchedLocation == '/splash') {
        if (isLoggedIn) {
          print("✅ Redirigiendo a home desde splash");
          return '/home';
        } else {
          print("🚫 Redirigiendo a login desde splash");
          return '/login';
        }
      }

      return null;
    },
    errorBuilder: (context, state) {
      // Página de error personalizada
      return Scaffold(
        appBar: AppBar(title: Text('Error')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Página no encontrada', style: TextStyle(fontSize: 24)),
              SizedBox(height: 20),
              Text('Ruta: ${state.matchedLocation}'), 
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => context.go('/'),
                child: Text('Volver al Inicio'),
              ),
            ],
          ),
        ),
      );
    },
  );
}