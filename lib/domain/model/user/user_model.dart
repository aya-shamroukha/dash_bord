// ignore_for_file: public_member_api_docs, sort_constructors_first, non_constant_identifier_names
import 'dart:convert';

class GetAllUsersModel {
  final int id;
  final String name;
  final String email;
  final String? device_token;
  final String created_at;
  final String updated_at;
  final dynamic is_blocked;
  final String role_name;
  GetAllUsersModel({
    required this.id,
    required this.name,
    required this.email,
    this.device_token,
    required this.created_at,
    required this.updated_at,
    required this.is_blocked,
    required this.role_name,
  });
 

  

  GetAllUsersModel copyWith({
    int? id,
    String? name,
    String? email,
    String? device_token,
    String? created_at,
    String? updated_at,
    dynamic is_blocked,
    String? role_name,
  }) {
    return GetAllUsersModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      device_token: device_token ?? this.device_token,
      created_at: created_at ?? this.created_at,
      updated_at: updated_at ?? this.updated_at,
      is_blocked: is_blocked ?? this.is_blocked,
      role_name: role_name ?? this.role_name,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'email': email,
      'device_token': device_token,
      'created_at': created_at,
      'updated_at': updated_at,
      'is_blocked': is_blocked,
      'role_name': role_name,
    };
  }

  factory GetAllUsersModel.fromMap(Map<String, dynamic> map) {
    return GetAllUsersModel(
      id: map['id'] as int,
      name: map['name'] as String,
      email: map['email'] as String,
      device_token: map['device_token'] != null ? map['device_token'] as String : null,
      created_at: map['created_at'] as String,
      updated_at: map['updated_at'] as String,
      is_blocked: map['is_blocked'] as dynamic,
      role_name: map['role_name'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory GetAllUsersModel.fromJson(String source) => GetAllUsersModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'GetAllUsersModel(id: $id, name: $name, email: $email, device_token: $device_token, created_at: $created_at, updated_at: $updated_at, is_blocked: $is_blocked, role_name: $role_name)';
  }

  @override
  bool operator ==(covariant GetAllUsersModel other) {
    if (identical(this, other)) return true;
  
    return 
      other.id == id &&
      other.name == name &&
      other.email == email &&
      other.device_token == device_token &&
      other.created_at == created_at &&
      other.updated_at == updated_at &&
      other.is_blocked == is_blocked &&
      other.role_name == role_name;
  }

  @override
  int get hashCode {
    return id.hashCode ^
      name.hashCode ^
      email.hashCode ^
      device_token.hashCode ^
      created_at.hashCode ^
      updated_at.hashCode ^
      is_blocked.hashCode ^
      role_name.hashCode;
  }
}
