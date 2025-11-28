import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/restaurant_vm.dart';
import 'views/home_view.dart';

void main() {
  runApp(const RestaurantApp());
}

class RestaurantApp extends StatelessWidget {
  const RestaurantApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => RestaurantViewModel()..loadRestaurants(),
      child: MaterialApp(
        title: 'Guía de Restaurantes',
        theme: ThemeData(primarySwatch: Colors.teal),
        home: const HomeView(),
      ),
    );
  }
}
