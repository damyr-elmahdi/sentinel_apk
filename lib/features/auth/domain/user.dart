enum Role { admin, operator }

class User {
  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.phoneNumber,
    this.photoUrl,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json['id'] as String,
        name: json['name'] as String,
        email: json['email'] as String,
        role: Role.values.byName((json['role'] as String).toLowerCase()),
        phoneNumber: json['phoneNumber'] as String?,
        photoUrl: json['photoUrl'] as String?,
      );

  final String id;
  final String name;
  final String email;
  final Role role;
  final String? phoneNumber;
  final String? photoUrl;
}
