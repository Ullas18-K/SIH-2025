class UserModel {
  final String id;
  final String role;
  final String? name;

  UserModel({required this.id, required this.role, this.name});

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] ?? '',
      role: map['role'] ?? 'patient',
      name: map['name'],
    );
  }
}
