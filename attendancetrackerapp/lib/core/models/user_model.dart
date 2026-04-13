class User {final String id; final String role; final String name;

  User({required this.id, required this.role, required this.name});
  
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String, //AI told me to add 'as String' to these 3
      role: json['role'] as String,
      name: json['name'] as String
    );
  }
}