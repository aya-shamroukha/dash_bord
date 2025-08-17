// ignore_for_file: public_member_api_docs, sort_constructors_first, non_constant_identifier_names
import 'dart:convert';

class AddKitchenModel {
  final int user_id;
  final String name;
  final String description;
  final double latitude;
  final double longitude;
  final String phone_number;
  final String? second_phone_number;

  final bool can_deliver;
  final String open_at;
  final String close_at;
  AddKitchenModel({
    required this.user_id,
    required this.name,
    required this.description,
    required this.latitude,
    required this.longitude,
    required this.phone_number,
    required this.second_phone_number,
    required this.can_deliver,
    required this.open_at,
    required this.close_at,
  });

  AddKitchenModel copyWith({
    int? user_id,
    String? name,
    String? description,
    double? latitude,
    double? longitude,
    String? phone_number,
    String? second_phone_number,
    bool? can_deliver,
    String? open_at,
    String? close_at,
  }) {
    return AddKitchenModel(
      user_id: user_id ?? this.user_id,
      name: name ?? this.name,
      description: description ?? this.description,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      phone_number: phone_number ?? this.phone_number,
      second_phone_number: second_phone_number ?? this.second_phone_number,
      can_deliver: can_deliver ?? this.can_deliver,
      open_at: open_at ?? this.open_at,
      close_at: close_at ?? this.close_at,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'user_id': user_id,
      'name': name,
      'description': description,
      'latitude': latitude,
      'longitude': longitude,
      'phone_number': phone_number,
      'second_phone_number': second_phone_number,
      'can_deliver': can_deliver ? 1 : 0,
      'open_at': open_at,
      'close_at': close_at,
    };
  }

  factory AddKitchenModel.fromMap(Map<String, dynamic> map) {
    return AddKitchenModel(
      user_id: map['user_id'] as int,
      name: map['name'] as String,
      description: map['description'] as String,
      latitude: (map['latitude'] as num).toDouble(),
      longitude: (map['longitude'] as num).toDouble(),
      phone_number: map['phone_number'] as String,
      second_phone_number: map['second_phone_number'] != null
          ? map['second_phone_number'] as String
          : null,
      can_deliver: map['can_deliver'] as bool,
      open_at: map['open_at'] as String,
      close_at: map['close_at'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory AddKitchenModel.fromJson(String source) => AddKitchenModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'AddKitchenModel(user_id: $user_id, name: $name, description: $description, latitude: $latitude, longitude: $longitude, phone_number: $phone_number, second_phone_number: $second_phone_number, can_deliver: $can_deliver, open_at: $open_at, close_at: $close_at)';
  }

  @override
  bool operator ==(covariant AddKitchenModel other) {
    if (identical(this, other)) return true;
  
    return 
      other.user_id == user_id &&
      other.name == name &&
      other.description == description &&
      other.latitude == latitude &&
      other.longitude == longitude &&
      other.phone_number == phone_number &&
      other.second_phone_number == second_phone_number &&
      other.can_deliver == can_deliver &&
      other.open_at == open_at &&
      other.close_at == close_at;
  }

  @override
  int get hashCode {
    return user_id.hashCode ^
      name.hashCode ^
      description.hashCode ^
      latitude.hashCode ^
      longitude.hashCode ^
      phone_number.hashCode ^
      second_phone_number.hashCode ^
      can_deliver.hashCode ^
      open_at.hashCode ^
      close_at.hashCode;
  }
}
