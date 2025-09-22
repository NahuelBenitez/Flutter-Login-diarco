
import '../../models/user_model.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  Future<User> login(String username, String password) async {
    return await remoteDataSource.login(username, password);
  }

  
  Future<void> logout(String token) async {
    await remoteDataSource.logout(token);
  }
}