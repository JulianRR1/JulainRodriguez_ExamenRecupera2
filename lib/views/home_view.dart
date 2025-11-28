import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/restaurant_vm.dart';
import '../widgets/restaurant_card.dart';
import 'detail_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<RestaurantViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Guía de Restaurantes')),
      body: Builder(builder: (context) {
        if (vm.state == LoadingState.loading) {
          return const Center(child: CircularProgressIndicator());
        } else if (vm.state == LoadingState.error) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline, size: 56),
                const SizedBox(height: 8),
                Text('Error al cargar datos', style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 8),
                Text(vm.error ?? ''),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => vm.loadRestaurants(),
                  child: const Text('Reintentar'),
                )
              ],
            ),
          );
        } else if (vm.restaurants.isEmpty) {
          return const Center(child: Text('No hay restaurantes disponibles'));
        }

        return RefreshIndicator(
          onRefresh: () => vm.loadRestaurants(),
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: vm.restaurants.length,
            itemBuilder: (context, i) {
              final r = vm.restaurants[i];
              return GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailView(restaurant: r))),
                child: RestaurantCard(restaurant: r),
              );
            },
          ),
        );
      }),
    );
  }
}
