// ignore_for_file: non_constant_identifier_names

import 'dart:convert';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class GetOrderModel {
  final int id;
  final int user_id;
  final int kitchen_id;
  final int meal_id;
  final int count;
  final dynamic total_price;

  final String phone_number;
  final String notes;
  final String status;
  final String meal_name;
  final String created_from;
  GetOrderModel({
    required this.id,
    required this.user_id,
    required this.kitchen_id,
    required this.meal_id,
    required this.count,
    required this.total_price,
    required this.phone_number,
    required this.notes,
    required this.status,
    required this.meal_name,
    required this.created_from,
  });

  GetOrderModel copyWith({
    int? id,
    int? user_id,
    int? kitchen_id,
    int? meal_id,
    int? count,
    dynamic? total_price,
    String? phone_number,
    String? notes,
    String? status,
    String? meal_name,
    String? created_from,
  }) {
    return GetOrderModel(
      id: id ?? this.id,
      user_id: user_id ?? this.user_id,
      kitchen_id: kitchen_id ?? this.kitchen_id,
      meal_id: meal_id ?? this.meal_id,
      count: count ?? this.count,
      total_price: total_price ?? this.total_price,
      phone_number: phone_number ?? this.phone_number,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      meal_name: meal_name ?? this.meal_name,
      created_from: created_from ?? this.created_from,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'user_id': user_id,
      'kitchen_id': kitchen_id,
      'meal_id': meal_id,
      'count': count,
      'total_price': total_price,
      'phone_number': phone_number,
      'notes': notes,
      'status': status,
      'meal_name': meal_name,
      'created_from': created_from,
    };
  }

  factory GetOrderModel.fromMap(Map<String, dynamic> map) {
    return GetOrderModel(
      id: map['id'] as int,
      user_id: map['user_id'] as int,
      kitchen_id: map['kitchen_id'] as int,
      meal_id: map['meal_id'] as int,
      count: map['count'] as int,
      total_price: map['total_price'] as dynamic,
      phone_number: map['phone_number'] as String,
      notes: map['notes'] as String,
      status: map['status'] as String,
      meal_name: map['meal_name'] as String,
      created_from: map['created_from'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory GetOrderModel.fromJson(String source) => GetOrderModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'GetOrderModel(id: $id, user_id: $user_id, kitchen_id: $kitchen_id, meal_id: $meal_id, count: $count, total_price: $total_price, phone_number: $phone_number, notes: $notes, status: $status, meal_name: $meal_name, created_from: $created_from)';
  }

  @override
  bool operator ==(covariant GetOrderModel other) {
    if (identical(this, other)) return true;
  
    return 
      other.id == id &&
      other.user_id == user_id &&
      other.kitchen_id == kitchen_id &&
      other.meal_id == meal_id &&
      other.count == count &&
      other.total_price == total_price &&
      other.phone_number == phone_number &&
      other.notes == notes &&
      other.status == status &&
      other.meal_name == meal_name &&
      other.created_from == created_from;
  }

  @override
  int get hashCode {
    return id.hashCode ^
      user_id.hashCode ^
      kitchen_id.hashCode ^
      meal_id.hashCode ^
      count.hashCode ^
      total_price.hashCode ^
      phone_number.hashCode ^
      notes.hashCode ^
      status.hashCode ^
      meal_name.hashCode ^
      created_from.hashCode;
  }
}
