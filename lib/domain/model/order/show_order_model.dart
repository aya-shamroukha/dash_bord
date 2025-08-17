// ignore_for_file: public_member_api_docs, sort_constructors_first, non_constant_identifier_names
import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'package:dash_bord/domain/model/kitchen/all_kitchen_model.dart';
import 'package:dash_bord/domain/model/user/user_model.dart';

class ShowOrderModel {
  final int id;
  final int user_id;
  final int kitchen_id;
  final int meal_id;
  final int count;
  final dynamic total_price;
  final String phone_number;
  final double latitude;
  final double longitude;
  final String notes;
  final String qr_code;
  final String status;
  final String created_at;
  final String updated_at;
  final String meal_name;
  final String created_from;
  final AllKitchenModel kitchen;
  final GetAllUsersModel user;
  final MealDetailModel meal;
  ShowOrderModel({
    required this.id,
    required this.user_id,
    required this.kitchen_id,
    required this.meal_id,
    required this.count,
    required this.total_price,
    required this.phone_number,
    required this.latitude,
    required this.longitude,
    required this.notes,
    required this.qr_code,
    required this.status,
    required this.created_at,
    required this.updated_at,
    required this.meal_name,
    required this.created_from,
    required this.kitchen,
    required this.user,
    required this.meal,
  });

  ShowOrderModel copyWith({
    int? id,
    int? user_id,
    int? kitchen_id,
    int? meal_id,
    int? count,
    dynamic? total_price,
    String? phone_number,
    double? latitude,
    double? longitude,
    String? notes,
    String? qr_code,
    String? status,
    String? created_at,
    String? updated_at,
    String? meal_name,
    String? created_from,
    AllKitchenModel? kitchen,
    GetAllUsersModel? user,
    MealDetailModel? meal,
  }) {
    return ShowOrderModel(
      id: id ?? this.id,
      user_id: user_id ?? this.user_id,
      kitchen_id: kitchen_id ?? this.kitchen_id,
      meal_id: meal_id ?? this.meal_id,
      count: count ?? this.count,
      total_price: total_price ?? this.total_price,
      phone_number: phone_number ?? this.phone_number,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      notes: notes ?? this.notes,
      qr_code: qr_code ?? this.qr_code,
      status: status ?? this.status,
      created_at: created_at ?? this.created_at,
      updated_at: updated_at ?? this.updated_at,
      meal_name: meal_name ?? this.meal_name,
      created_from: created_from ?? this.created_from,
      kitchen: kitchen ?? this.kitchen,
      user: user ?? this.user,
      meal: meal ?? this.meal,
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
      'latitude': latitude,
      'longitude': longitude,
      'notes': notes,
      'qr_code': qr_code,
      'status': status,
      'created_at': created_at,
      'updated_at': updated_at,
      'meal_name': meal_name,
      'created_from': created_from,
      'kitchen': kitchen.toMap(),
      'user': user.toMap(),
      'meal': meal.toMap(),
    };
  }

  factory ShowOrderModel.fromMap(Map<String, dynamic> map) {
    return ShowOrderModel(
      id: map['id'] as int,
      user_id: map['user_id'] as int,
      kitchen_id: map['kitchen_id'] as int,
      meal_id: map['meal_id'] as int,
      count: map['count'] as int,
      total_price: map['total_price'] as dynamic,
      phone_number: map['phone_number'] as String,
      latitude: (map['latitude'] as num).toDouble(),
      longitude: (map['longitude'] as num).toDouble(),
      notes: map['notes'] as String,
      qr_code: map['qr_code'] as String,
      status: map['status'] as String,
      created_at: map['created_at'] as String,
      updated_at: map['updated_at'] as String,
      meal_name: map['meal_name'] as String,
      created_from: map['created_from'] as String,
      kitchen: AllKitchenModel.fromMap(map['kitchen'] as Map<String, dynamic>),
      user: GetAllUsersModel.fromMap(map['user'] as Map<String, dynamic>),
      meal: MealDetailModel.fromMap(map['meal'] as Map<String, dynamic>),
    );
  }

  String toJson() => json.encode(toMap());

  factory ShowOrderModel.fromJson(String source) =>
      ShowOrderModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ShowOrderModel(id: $id, user_id: $user_id, kitchen_id: $kitchen_id, meal_id: $meal_id, count: $count, total_price: $total_price, phone_number: $phone_number, latitude: $latitude, longitude: $longitude, notes: $notes, qr_code: $qr_code, status: $status, created_at: $created_at, updated_at: $updated_at, meal_name: $meal_name, created_from: $created_from, kitchen: $kitchen, user: $user, meal: $meal)';
  }

  @override
  bool operator ==(covariant ShowOrderModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.user_id == user_id &&
        other.kitchen_id == kitchen_id &&
        other.meal_id == meal_id &&
        other.count == count &&
        other.total_price == total_price &&
        other.phone_number == phone_number &&
        other.latitude == latitude &&
        other.longitude == longitude &&
        other.notes == notes &&
        other.qr_code == qr_code &&
        other.status == status &&
        other.created_at == created_at &&
        other.updated_at == updated_at &&
        other.meal_name == meal_name &&
        other.created_from == created_from &&
        other.kitchen == kitchen &&
        other.user == user &&
        other.meal == meal;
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
        latitude.hashCode ^
        longitude.hashCode ^
        notes.hashCode ^
        qr_code.hashCode ^
        status.hashCode ^
        created_at.hashCode ^
        updated_at.hashCode ^
        meal_name.hashCode ^
        created_from.hashCode ^
        kitchen.hashCode ^
        user.hashCode ^
        meal.hashCode;
  }
}

class MealDetailModel {
  final int id;
  final int kitchen_id;
  final String name;
  final String ingredients;
  final int type;
  final double price;
  final double new_price;
  final String meal_form;
  final bool is_available;
  final String created_at;
  final String updated_at;
  final String kitchen_name;
  final bool is_on_sales;
  final bool can_be_delivered;
  MealDetailModel({
    required this.id,
    required this.kitchen_id,
    required this.name,
    required this.ingredients,
    required this.type,
    required this.price,
    required this.new_price,
    required this.meal_form,
    required this.is_available,
    required this.created_at,
    required this.updated_at,
    required this.kitchen_name,
    required this.is_on_sales,
    required this.can_be_delivered,
  });

  MealDetailModel copyWith({
    int? id,
    int? kitchen_id,
    String? name,
    String? ingredients,
    int? type,
    double? price,
    double? new_price,
    String? meal_form,
    bool? is_available,
    String? created_at,
    String? updated_at,
    String? kitchen_name,
    bool? is_on_sales,
    bool? can_be_delivered,
  }) {
    return MealDetailModel(
      id: id ?? this.id,
      kitchen_id: kitchen_id ?? this.kitchen_id,
      name: name ?? this.name,
      ingredients: ingredients ?? this.ingredients,
      type: type ?? this.type,
      price: price ?? this.price,
      new_price: new_price ?? this.new_price,
      meal_form: meal_form ?? this.meal_form,
      is_available: is_available ?? this.is_available,
      created_at: created_at ?? this.created_at,
      updated_at: updated_at ?? this.updated_at,
      kitchen_name: kitchen_name ?? this.kitchen_name,
      is_on_sales: is_on_sales ?? this.is_on_sales,
      can_be_delivered: can_be_delivered ?? this.can_be_delivered,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'kitchen_id': kitchen_id,
      'name': name,
      'ingredients': ingredients,
      'type': type,
      'price': price,
      'new_price': new_price,
      'meal_form': meal_form,
      'is_available': is_available,
      'created_at': created_at,
      'updated_at': updated_at,
      'kitchen_name': kitchen_name,
      'is_on_sales': is_on_sales,
      'can_be_delivered': can_be_delivered,
    };
  }

  factory MealDetailModel.fromMap(Map<String, dynamic> map) {
    return MealDetailModel(
      id: map['id'] as int,
      kitchen_id: map['kitchen_id'] as int,
      name: map['name'] as String,
      ingredients: map['ingredients'] as String,
      type: map['type'] as int,
      price: double.parse(map['price'].toString()),
      new_price: double.parse(map['new_price'].toString()),
      meal_form: map['meal_form'] as String,
      is_available: map['is_available'] as bool,
      created_at: map['created_at'] as String,
      updated_at: map['updated_at'] as String,
      kitchen_name: map['kitchen_name'] as String,
      is_on_sales: map['is_on_sales'] as bool,
      can_be_delivered: map['can_be_delivered'] as bool,
    );
  }

  String toJson() => json.encode(toMap());

  factory MealDetailModel.fromJson(String source) =>
      MealDetailModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'MealDetailModel(id: $id, kitchen_id: $kitchen_id, name: $name, ingredients: $ingredients, type: $type, price: $price, new_price: $new_price, meal_form: $meal_form, is_available: $is_available, created_at: $created_at, updated_at: $updated_at, kitchen_name: $kitchen_name, is_on_sales: $is_on_sales, can_be_delivered: $can_be_delivered)';
  }

  @override
  bool operator ==(covariant MealDetailModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.kitchen_id == kitchen_id &&
        other.name == name &&
        other.ingredients == ingredients &&
        other.type == type &&
        other.price == price &&
        other.new_price == new_price &&
        other.meal_form == meal_form &&
        other.is_available == is_available &&
        other.created_at == created_at &&
        other.updated_at == updated_at &&
        other.kitchen_name == kitchen_name &&
        other.is_on_sales == is_on_sales &&
        other.can_be_delivered == can_be_delivered;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        kitchen_id.hashCode ^
        name.hashCode ^
        ingredients.hashCode ^
        type.hashCode ^
        price.hashCode ^
        new_price.hashCode ^
        meal_form.hashCode ^
        is_available.hashCode ^
        created_at.hashCode ^
        updated_at.hashCode ^
        kitchen_name.hashCode ^
        is_on_sales.hashCode ^
        can_be_delivered.hashCode;
  }
}
