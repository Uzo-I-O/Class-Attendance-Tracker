class User {final String id; final String role; final String name;

  User({required this.id, required this.role, required this.name});
  
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      role: json['role'],
      name: json['name']
    );
  }
}