import 'package:flutter/widgets.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppInitializer {
  static FlutterSecureStorage? storage;

  static Future<void> init() async {
    WidgetsFlutterBinding.ensureInitialized();

    storage = const FlutterSecureStorage();

    //  Cargar variables de entorno
    await dotenv.load(fileName: "assets/.env");

    debugPrint("✅ App inicializada con API_BASE_URL=${dotenv.env['API_BASE_URL']}");
  }
}
