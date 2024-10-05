class UserModel {
  final String id;
  final String name;
  final String email;
  final String? token;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.token,
  });

  factory UserModel.fromMap(
      {required Map<String, dynamic> user, String? token}) {
    return UserModel(
        id: user['id'] ?? '',
        name: user['name'] ?? '',
        email: user['email'] ?? '',
        token: token);
  }
  @override
  String toString() {
    return 'UserModel($name::$email::$id::$token)';
  }
}
/*

login
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6Ijc2NmNmODM0LTU0MmMtNDA3Yy1hNGE2LTBhODBjN2FlYjJlZiJ9.8gti3vx_nUZYGGMQYQQCJ2WznkDLd7tJz1NVfvEqt5w",
  "user": {
    "name": "riv",
    "email": "riv",
    "password": "$2b$12$x5TFrN1DHPvdbKN9iiNgd.VQ9mJE12cR8Qoj463M946FzwM5n1ZVC",
    "id": "766cf834-542c-407c-a4a6-0a80c7aeb2ef"
  }
}

signup
{
  "name": "hoda21",
  "email": "hoda21@hoda",
  "password": "$2b$12$Lha5LKFMu4JcV6NvPk/YseBwFN2TPf/39HFhNiQFzkXzeSdq9n8HS",
  "id": "4e5d8b78-546b-47ef-8b57-8c7d3c3fb8dd"
}

data
{
  "name": "riv",
  "email": "riv",
  "password": "$2b$12$x5TFrN1DHPvdbKN9iiNgd.VQ9mJE12cR8Qoj463M946FzwM5n1ZVC",
  "id": "766cf834-542c-407c-a4a6-0a80c7aeb2ef"
}
*/