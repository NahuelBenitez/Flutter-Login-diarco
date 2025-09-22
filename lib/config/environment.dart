// config/environment.dart
import 'package:flutter_dotenv/flutter_dotenv.dart';

class Environment {
  static String get apiBaseUrl => dotenv.env['API_BASE_URL'] ?? '';
  
  // Método para debug
  static void printConfig() {
    print('🌐 API Base URL: $apiBaseUrl');
  }
}