class UserResponse {
  final int id;
  final String name;
  final String username;
  final String email;

  UserResponse(
      {required this.id, required this.name, required this.username, required this.email});

  factory UserResponse.fromJson(Map<String, dynamic> json) {
    return switch(json){
    {
    'id': int id,
    'name': String name,
    'username': String username,
    'email': String email,
    } => UserResponse(id: id, name: name, username: username, email: email),
      _ => throw const FormatException('Failed to load users')
    };
  }
}