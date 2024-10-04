class UserModel {
  final String id;
  final String name;
  final String email;
  final String token;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.token,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    final user = map['user'];
    return UserModel(
        id: user['id'] ?? '',
        name: user['name'] ?? '',
        email: user['email'] ?? '',
        token: map['token']);
  }
  @override
  String toString() {
    return 'UserModel($name::$email::$id::$token)';
  }
}
