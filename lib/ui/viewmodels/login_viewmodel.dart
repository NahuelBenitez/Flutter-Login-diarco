
import 'package:flutter/foundation.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../models/user_model.dart';

class LoginViewModel extends ChangeNotifier {
  final AuthRepositoryImpl repository;

  LoginViewModel(this.repository);

  bool _isLoading = false;
  String? _errorMessage;
  User? _user;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  User? get user => _user;

  Future<void> restoreUser(User user) async {
    _user = user;
    notifyListeners();
  }

  Future<void> login(String username, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await repository.login(username, password);
      _user = result;
    } catch (e) {
      _errorMessage = e.toString();
      print("❌ Error de login: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    // Limpiar todo el estado
    _isLoading = false;
    _errorMessage = null;
    _user = null;
    
    notifyListeners();
    
    print("✅ Logout completado - Estado limpiado");
  }

  //limpieza completa al dispose
  void disposeViewModel() {
    _user = null;
    _errorMessage = null;
    _isLoading = false;
  }
}