// ignore_for_file: non_constant_identifier_names

import 'dart:convert';

class UpdateKitchenModel {
  final int? user_id;
  final String name;
  final String description;
  final double latitude;
  final double longitude;
  final String phone_number;
  final String? second_phone_number;
  final bool can_deliver;
  final String open_at;
  final String close_at;

  UpdateKitchenModel({
    this.user_id,
    required this.name,
    required this.description,
    required this.latitude,
    required this.longitude,
    required this.phone_number,
    this.second_phone_number,
    required this.can_deliver,
    required this.open_at,
    required this.close_at,
  });

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'name': name,
      'description': description,
      'latitude': latitude.toString(),
      'longitude': longitude.toString(),
      'phone_number': phone_number,
      'can_deliver': can_deliver,
      'open_at': open_at,
      'close_at': close_at,
    };

    if (user_id != null) {
      map['user_id'] = user_id;
    }

    if (second_phone_number != null && second_phone_number!.isNotEmpty) {
      map['second_phone_number'] = second_phone_number;
    }

    return map;
  }

  String toJson() => json.encode(toMap());
}
