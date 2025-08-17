// ignore_for_file: public_member_api_docs, sort_constructors_first, non_constant_identifier_names
import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'package:dash_bord/domain/model/kitchen/all_kitchen_model.dart';

class ShowKitchenDetailsModel {
  final AllKitchenModel allKitchenModel;
  final List<Meal> meal;
  ShowKitchenDetailsModel({
    required this.allKitchenModel,
    required this.meal,
  });

  ShowKitchenDetailsModel copyWith({
    AllKitchenModel? allKitchenModel,
    List<Meal>? meal,
  }) {
    return ShowKitchenDetailsModel(
      allKitchenModel: allKitchenModel ?? this.allKitchenModel,
      meal: meal ?? this.meal,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allKitchenModel': allKitchenModel.toMap(),
      'meal': meal.map((x) => x.toMap()).toList(),
    };
  }

  factory ShowKitchenDetailsModel.fromMap(Map<String, dynamic> map) {
    return ShowKitchenDetailsModel(
      allKitchenModel: AllKitchenModel.fromMap(map),
      meal: map['meal'] is List
          ? List<Meal>.from(
              (map['meal'] as List<dynamic>)
                  // Filter out any potential nulls or non-map items in the list
                  .where((x) => x is Map<String, dynamic>)
                  .map<Meal>((x) => Meal.fromMap(x as Map<String, dynamic>)),
            )
          : [], // Default to an empty list if 'meal' is null or not a list
    );
  }

  String toJson() => json.encode(toMap());

  factory ShowKitchenDetailsModel.fromJson(String source) =>
      ShowKitchenDetailsModel.fromMap(
          json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'ShowKitchenDetailsModel(allKitchenModel: $allKitchenModel, meal: $meal)';

  @override
  bool operator ==(covariant ShowKitchenDetailsModel other) {
    if (identical(this, other)) return true;

    return other.allKitchenModel == allKitchenModel &&
        listEquals(other.meal, meal);
  }

  @override
  int get hashCode => allKitchenModel.hashCode ^ meal.hashCode;
}

class Meal {
  final int id;
  final int kitchen_id;
  final String name;
  final String ingredients;
  final int type;
  final double price;
  final double? new_price;
  final String meal_form;
  final bool is_available;
  final String kitchen_name;
  final String created_at;
  final String updated_at;
  final bool is_on_sales;
  final bool can_be_delivered;
  Meal({
    required this.id,
    required this.kitchen_id,
    required this.name,
    required this.ingredients,
    required this.type,
    required this.price,
    required this.new_price,
    required this.meal_form,
    required this.is_available,
    required this.kitchen_name,
    required this.created_at,
    required this.updated_at,
    required this.is_on_sales,
    required this.can_be_delivered,
  });

  Meal copyWith({
    int? id,
    int? kitchen_id,
    String? name,
    String? ingredients,
    int? type,
    double? price,
    double? new_price,
    String? meal_form,
    bool? is_available,
    String? kitchen_name,
    String? created_at,
    String? updated_at,
    bool? is_on_sales,
    bool? can_be_delivered,
  }) {
    return Meal(
      id: id ?? this.id,
      kitchen_id: kitchen_id ?? this.kitchen_id,
      name: name ?? this.name,
      ingredients: ingredients ?? this.ingredients,
      type: type ?? this.type,
      price: price ?? this.price,
      new_price: new_price ?? this.new_price,
      meal_form: meal_form ?? this.meal_form,
      is_available: is_available ?? this.is_available,
      kitchen_name: kitchen_name ?? this.kitchen_name,
      created_at: created_at ?? this.created_at,
      updated_at: updated_at ?? this.updated_at,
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
      'kitchen_name': kitchen_name,
      'created_at': created_at,
      'updated_at': updated_at,
      'is_on_sales': is_on_sales,
      'can_be_delivered': can_be_delivered,
    };
  }

  factory Meal.fromMap(Map<String, dynamic> map) {
    return Meal(
      id: map['id'] as int,
      kitchen_id: map['kitchen_id'] as int,
      name: map['name'] as String,
      ingredients: map['ingredients'] as String,
      type: map['type'] as int,
      price: double.parse(map['price'].toString()),
      new_price: map['new_price'] != null
          ? double.parse(map['new_price'].toString())
          : null,
      meal_form: map['meal_form'] as String,
      is_available: map['is_available'] as bool,
      kitchen_name: map['kitchen_name'] as String,
      created_at: map['created_at'] as String,
      updated_at: map['updated_at'] as String,
      is_on_sales: map['is_on_sales'] as bool,
      can_be_delivered: map['can_be_delivered'] as bool,
    );
  }

  String toJson() => json.encode(toMap());

  factory Meal.fromJson(String source) =>
      Meal.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'Meal(id: $id, kitchen_id: $kitchen_id, name: $name, ingredients: $ingredients, type: $type, price: $price, new_price: $new_price, meal_form: $meal_form, is_available: $is_available, kitchen_name: $kitchen_name, created_at: $created_at, updated_at: $updated_at, is_on_sales: $is_on_sales, can_be_delivered: $can_be_delivered)';
  }

  @override
  bool operator ==(covariant Meal other) {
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
        other.kitchen_name == kitchen_name &&
        other.created_at == created_at &&
        other.updated_at == updated_at &&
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
        kitchen_name.hashCode ^
        created_at.hashCode ^
        updated_at.hashCode ^
        is_on_sales.hashCode ^
        can_be_delivered.hashCode;
  }
}
