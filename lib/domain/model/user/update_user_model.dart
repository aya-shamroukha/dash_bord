// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class UpdateUserModel {
  final String name;
    final String email;
  final String role;
  UpdateUserModel({
    required this.name,
    required this.email,
    required this.role,
  });

  UpdateUserModel copyWith({
    String? name,
    String? email,
    String? role,
  }) {
    return UpdateUserModel(
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'email': email,
      'role': role,
    };
  }

  factory UpdateUserModel.fromMap(Map<String, dynamic> map) {
    return UpdateUserModel(
      name: map['name'] as String,
      email: map['email'] as String,
      role: map['role'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory UpdateUserModel.fromJson(String source) => UpdateUserModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'UpdateUserModel(name: $name, email: $email, role: $role)';

  @override
  bool operator ==(covariant UpdateUserModel other) {
    if (identical(this, other)) return true;
  
    return 
      other.name == name &&
      other.email == email &&
      other.role == role;
  }

  @override
  int get hashCode => name.hashCode ^ email.hashCode ^ role.hashCode;
}
