// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class AddUserModel {
  final String name;
    final String email;
  final String password;
  final String role;
  AddUserModel({
    required this.name,
    required this.email,
    required this.password,
    required this.role,
  });


  AddUserModel copyWith({
    String? name,
    String? email,
    String? password,
    String? role,
  }) {
    return AddUserModel(
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      role: role ?? this.role,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'email': email,
      'password': password,
      'role': role,
    };
  }

  factory AddUserModel.fromMap(Map<String, dynamic> map) {
    return AddUserModel(
      name: map['name'] as String,
      email: map['email'] as String,
      password: map['password'] as String,
      role: map['role'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory AddUserModel.fromJson(String source) => AddUserModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'AddUserModel(name: $name, email: $email, password: $password, role: $role)';
  }

  @override
  bool operator ==(covariant AddUserModel other) {
    if (identical(this, other)) return true;
  
    return 
      other.name == name &&
      other.email == email &&
      other.password == password &&
      other.role == role;
  }

  @override
  int get hashCode {
    return name.hashCode ^
      email.hashCode ^
      password.hashCode ^
      role.hashCode;
  }
}
