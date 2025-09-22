
import 'dart:convert';
import 'dart:async';
import 'package:http/http.dart' as http;
import '../../config/environment.dart';
import '../../models/user_model.dart';

class AuthRemoteDataSource {
  Future<User> login(String username, String password) async {
    try {
      final url = Uri.parse("${Environment.apiBaseUrl}/gettoken");
      
      print("🔗 URL: $url");
      print("👤 User: $username");
      print("🔐 Password: $password");

      final response = await http.get(
        url,
        headers: {
          'user': username,
          'password': password,
        },
      ).timeout(const Duration(seconds: 30));

      print("📡 Status: ${response.statusCode}");
      print("📦 Response: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        
        if (data['resultado'] == 'OK' && data['idtoken'] != null) {
          return User(
            nombreUsuario: data['nombre_usuario'] ?? username,
            token: data['idtoken']!,
          );
        } else {
          throw Exception("Respuesta inválida del servidor: ${response.body}");
        }
      } else {
        throw Exception("Error ${response.statusCode}: ${response.body}");
      }
    } on http.ClientException catch (e) {
      throw Exception("Error de red: ${e.message}");
    } on TimeoutException catch (e) {
      throw Exception("Timeout - Servidor no responde: ${e.toString()}");
    } on FormatException catch (e) {
      throw Exception("Respuesta no es JSON válido: ${e.toString()}");
    } catch (e) {
      throw Exception("Error inesperado: ${e.toString()}");
    }
  }

  // método para logout
  Future<void> logout(String token) async {
    try {
      final url = Uri.parse("${Environment.apiBaseUrl}/logout");
      
      print("🔗 Logout URL: $url");
      print("🔐 Token a invalidar: $token");

      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      ).timeout(const Duration(seconds: 30));

      print("📡 Logout Status: ${response.statusCode}");
      
      if (response.statusCode == 200) {
        print("✅ Logout exitoso en el servidor");
      } else {
        print("⚠️  Logout en servidor falló, pero se procede con logout local");
      }
    } catch (e) {
      print("⚠️  Error en logout remoto: $e");
      
    }
  }
}