// ui/screens/home_screen.dart
import 'package:diarco_app/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../viewmodels/login_viewmodel.dart';
import '../../utils/storage_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  static const List<Map<String, dynamic>> _menuOptions = [
    {'title': 'Inicio', 'icon': Icons.home},
    {'title': 'Perfil', 'icon': Icons.person},
    {'title': 'Configuración', 'icon': Icons.settings},
    {'title': 'Configuración', 'icon': Icons.bar_chart},
    {'title': 'Ayuda', 'icon': Icons.help},
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

// En el método _handleLogout:
Future<void> _handleLogout(BuildContext context) async {
  final viewModel = Provider.of<LoginViewModel>(context, listen: false);
  
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('Cerrar Sesión'),
        content: const Text('¿Estás seguro de que quieres cerrar sesión?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Sí, Cerrar Sesión'),
          ),
        ],
      );
    },
  );

  if (confirmed == true) {
    await viewModel.logout();
    await StorageService.clearUserData();
    
    if (context.mounted) {
      // ✅ Usa goNamed para navegar por el nombre de la ruta
      context.goNamed('login');
      
     
    }
  }
}

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<LoginViewModel>();
    final user = viewModel.user;

    return Scaffold(
      appBar: AppBar(
        title: Text(_menuOptions[_selectedIndex]['title']),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.redAccent,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Text(
                      user?.nombreUsuario?.substring(0, 2).toUpperCase() ?? 'US', 
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    user?.nombreUsuario ?? 'Usuario', // 
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    user?.token != null ? '${user!.token.substring(0, 10)}...' : '', 
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            
            ..._menuOptions.asMap().entries.map((entry) {
              final index = entry.key;
              final option = entry.value;
              
              return ListTile(
                leading: Icon(option['icon']),
                title: Text(option['title']),
                selected: _selectedIndex == index,
                onTap: () {
                  _onItemTapped(index);
                  Navigator.pop(context);
                },
              );
            }).toList(),
            
            Divider(),
            
            ListTile(
              leading: Icon(Icons.logout, color: Colors.red),
              title: Text('Cerrar Sesión', style: TextStyle(color: Colors.red)),
              onTap: () => _handleLogout(context),
            ),
          ],
        ),
      ),
      body: _buildContent(_selectedIndex, user),
    );
  }

  Widget _buildContent(int index, User? user) {
    switch (index) {
      case 0:
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.home, size: 64, color: Colors.blue),
              SizedBox(height: 20),
              Text(
                'Bienvenido a la App',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(
                user?.nombreUsuario ?? 'Usuario', 
                style: TextStyle(fontSize: 18, color: Colors.grey[600]),
              ),
              SizedBox(height: 20),
              Text(
                user?.token != null ? 'Token: ${user!.token.substring(0, 20)}...' : 'No hay token', 
                style: TextStyle(fontSize: 14, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      case 1:
        return Center(child: Text('Pantalla de Perfil'));
      case 2:
        return Center(child: Text('Pantalla de Configuración'));
      case 3:
        return Center(child: Text('Pantalla de Reportes'));
      case 4:
        return Center(child: Text('Pantalla de Ayuda'));
      default:
        return Center(child: Text('Pantalla no encontrada'));
    }
  }
}