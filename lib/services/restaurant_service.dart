import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/restaurant.dart';

class RestaurantService {
  Future<List<Restaurant>> fetchRestaurantsFromAssets() async {
    try {
      final data = await rootBundle.loadString('assets/datos.json');
      final List<dynamic> jsonList = json.decode(data);
      return jsonList.map((e) => Restaurant.fromMap(e as Map<String, dynamic>)).toList();
    } catch (e) {
      rethrow;
    }
  }
}
