import 'package:flutter/foundation.dart';
import '../models/restaurant.dart';
import '../services/restaurant_service.dart';

enum LoadingState { idle, loading, success, error }

class RestaurantViewModel extends ChangeNotifier {
  final RestaurantService _service = RestaurantService();
  List<Restaurant> restaurants = [];
  LoadingState state = LoadingState.idle;
  String? error;

  Future<void> loadRestaurants() async {
    state = LoadingState.loading;
    error = null;
    notifyListeners();
    try {
      restaurants = await _service.fetchRestaurantsFromAssets();
      state = LoadingState.success;
    } catch (e) {
      state = LoadingState.error;
      error = e.toString();
    }
    notifyListeners();
  }
}
