// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/foundation.dart';

class StatisticsModel {
  final int users;
  final int clients;
  final int kitchens;
  final int orders;
  final int acceptedOrders;
  final int rejectedOrders;
  final List<TopMeal> topMeals;
  StatisticsModel({
    required this.users,
    required this.clients,
    required this.kitchens,
    required this.orders,
    required this.acceptedOrders,
    required this.rejectedOrders,
    required this.topMeals,
  });

  StatisticsModel copyWith({
    int? users,
    int? clients,
    int? kitchens,
    int? orders,
    int? acceptedOrders,
    int? rejectedOrders,
    List<TopMeal>? topMeals,
  }) {
    return StatisticsModel(
      users: users ?? this.users,
      clients: clients ?? this.clients,
      kitchens: kitchens ?? this.kitchens,
      orders: orders ?? this.orders,
      acceptedOrders: acceptedOrders ?? this.acceptedOrders,
      rejectedOrders: rejectedOrders ?? this.rejectedOrders,
      topMeals: topMeals ?? this.topMeals,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'users': users,
      'clients': clients,
      'kitchens': kitchens,
      'orders': orders,
      'accepted_orders': acceptedOrders,
      'rejected_orders': rejectedOrders,
      'top_meals': topMeals.map((x) => x.toMap()).toList(),
    };
  }

  factory StatisticsModel.fromMap(Map<String, dynamic> map) {
    return StatisticsModel(
      users: map['users'] as int,
      clients: map['clients'] as int,
      kitchens: map['kitchens'] as int,
      orders: map['orders'] as int,
      acceptedOrders: map['accepted_orders'] as int,
      rejectedOrders: map['rejected_orders'] as int,
      topMeals: List<TopMeal>.from(
        (map['top_meals'] as List).map<TopMeal>(
          (x) => TopMeal.fromMap(x as Map<String, dynamic>),
        ),
      ),
    );
  }

  String toJson() => json.encode(toMap());

  factory StatisticsModel.fromJson(String source) =>
      StatisticsModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'StatisticsModel(users: $users, clients: $clients, kitchens: $kitchens, orders: $orders, acceptedOrders: $acceptedOrders, rejectedOrders: $rejectedOrders, topMeals: $topMeals)';
  }

  @override
  bool operator ==(covariant StatisticsModel other) {
    if (identical(this, other)) return true;

    return other.users == users &&
        other.clients == clients &&
        other.kitchens == kitchens &&
        other.orders == orders &&
        other.acceptedOrders == acceptedOrders &&
        other.rejectedOrders == rejectedOrders &&
        listEquals(other.topMeals, topMeals);
  }

  @override
  int get hashCode {
    return users.hashCode ^
        clients.hashCode ^
        kitchens.hashCode ^
        orders.hashCode ^
        acceptedOrders.hashCode ^
        rejectedOrders.hashCode ^
        topMeals.hashCode;
  }
}

class TopMeal {
  final int id;
  final int kitchenId;
  final String name;
  final String ingredients;
  final int type;
  final String price;
  final String? newPrice;
  final String mealForm;
  final bool isAvailable;
  final int orderCount;
  final String kitchenName;
  final bool isOnSales;
  final bool canBeDelivered;
  TopMeal({
    required this.id,
    required this.kitchenId,
    required this.name,
    required this.ingredients,
    required this.type,
    required this.price,
    this.newPrice,
    required this.mealForm,
    required this.isAvailable,
    required this.orderCount,
    required this.kitchenName,
    required this.isOnSales,
    required this.canBeDelivered,
  });

  TopMeal copyWith({
    int? id,
    int? kitchenId,
    String? name,
    String? ingredients,
    int? type,
    String? price,
    String? newPrice,
    String? mealForm,
    bool? isAvailable,
    int? orderCount,
    String? kitchenName,
    bool? isOnSales,
    bool? canBeDelivered,
  }) {
    return TopMeal(
      id: id ?? this.id,
      kitchenId: kitchenId ?? this.kitchenId,
      name: name ?? this.name,
      ingredients: ingredients ?? this.ingredients,
      type: type ?? this.type,
      price: price ?? this.price,
      newPrice: newPrice ?? this.newPrice,
      mealForm: mealForm ?? this.mealForm,
      isAvailable: isAvailable ?? this.isAvailable,
      orderCount: orderCount ?? this.orderCount,
      kitchenName: kitchenName ?? this.kitchenName,
      isOnSales: isOnSales ?? this.isOnSales,
      canBeDelivered: canBeDelivered ?? this.canBeDelivered,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'kitchen_id': kitchenId,
      'name': name,
      'ingredients': ingredients,
      'type': type,
      'price': price,
      'new_price': newPrice,
      'meal_form': mealForm,
      'is_available': isAvailable,
      'order_count': orderCount,
      'kitchen_name': kitchenName,
      'is_on_sales': isOnSales,
      'can_be_delivered': canBeDelivered,
    };
  }

  factory TopMeal.fromMap(Map<String, dynamic> map) {
    return TopMeal(
      id: map['id'] as int,
      kitchenId: map['kitchen_id'] as int,
      name: map['name'] as String,
      ingredients: map['ingredients'] as String,
      type: map['type'] as int,
      price: map['price'] as String,
      newPrice: map['new_price'] as String?,
      mealForm: map['meal_form'] as String,
      isAvailable: map['is_available'] as bool,
      orderCount: map['order_count'] as int,
      kitchenName: map['kitchen_name'] as String,
      isOnSales: map['is_on_sales'] as bool,
      canBeDelivered: map['can_be_delivered'] as bool,
    );
  }

  String toJson() => json.encode(toMap());

  factory TopMeal.fromJson(String source) =>
      TopMeal.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'TopMeal(id: $id, kitchenId: $kitchenId, name: $name, ingredients: $ingredients, type: $type, price: $price, newPrice: $newPrice, mealForm: $mealForm, isAvailable: $isAvailable, orderCount: $orderCount, kitchenName: $kitchenName, isOnSales: $isOnSales, canBeDelivered: $canBeDelivered)';
  }

  @override
  bool operator ==(covariant TopMeal other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.kitchenId == kitchenId &&
        other.name == name &&
        other.ingredients == ingredients &&
        other.type == type &&
        other.price == price &&
        other.newPrice == newPrice &&
        other.mealForm == mealForm &&
        other.isAvailable == isAvailable &&
        other.orderCount == orderCount &&
        other.kitchenName == kitchenName &&
        other.isOnSales == isOnSales &&
        other.canBeDelivered == canBeDelivered;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        kitchenId.hashCode ^
        name.hashCode ^
        ingredients.hashCode ^
        type.hashCode ^
        price.hashCode ^
        newPrice.hashCode ^
        mealForm.hashCode ^
        isAvailable.hashCode ^
        orderCount.hashCode ^
        kitchenName.hashCode ^
        isOnSales.hashCode ^
        canBeDelivered.hashCode;
  }
}
