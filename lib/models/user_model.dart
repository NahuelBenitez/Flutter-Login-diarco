//modelo de la api
// models/user_model.dart
class User {
  final String nombreUsuario;
  final String token;

  User({
    required this.nombreUsuario,
    required this.token,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      nombreUsuario: json['nombre_usuario'] ?? '', // ✅ Default value
      token: json['idtoken'] ?? '', // ✅ Default value
    );
  }
}
// La clase UserModel extiende de User y se utiliza para representar a un usuario.
// Tiene un constructor que recibe el nombre de usuario y el token, y los pasa al constructor de
// la clase base (User).
// Además, incluye un método de fábrica `fromJson` que crea una instancia de UserModel
// a partir de un objeto JSON.
