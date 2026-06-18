class AuthModel {
  final String id;
  final String name;
  final String? phone;
  final String email;
  final String role;

  AuthModel({
    required this.id,
    required this.name,
    this.phone,
    required this.email,
    required this.role,
  });

  factory AuthModel.fromJson(Map<String, dynamic> json) {
    return AuthModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      phone: json['phone'],
      email: json['email'] ?? '',
      role: json['role'] ?? 'rider',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'phone': phone,
        'email': email,
        'role': role,
      };
}
