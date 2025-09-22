// main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data/datasources/auth_remote_datasource.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'ui/viewmodels/login_viewmodel.dart';
import 'app.dart';
import 'utils/app_initializer.dart';
import 'config/environment.dart';
import 'utils/storage_service.dart';
import 'models/user_model.dart';
import 'routing/app_router.dart'; 

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  print("🔄 Iniciando carga de variables de entorno...");
  
  await AppInitializer.init();

  final userData = await StorageService.getUserData();
  print("📦 Datos de usuario guardados: $userData");

  final authRepository = AuthRepositoryImpl(AuthRemoteDataSource());
  final viewModel = LoginViewModel(authRepository);

  if (userData['token'] != null && userData['username'] != null) {
    await viewModel.restoreUser(
      User(
        nombreUsuario: userData['username']!,
        token: userData['token']!,
      )
    );
    print("✅ Usuario restaurado desde almacenamiento local");
  }

  // router para pasar el context
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => viewModel),
      ],
      child: MyApp(router: createAppRouter()), //  Pasa el router al MyApp
    ),
  );
}