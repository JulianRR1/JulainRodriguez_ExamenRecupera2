import 'package:flutter/material.dart';
import '../models/restaurant.dart';
import 'package:cached_network_image/cached_network_image.dart';

class RestaurantCard extends StatelessWidget {
  final Restaurant restaurant;
  const RestaurantCard({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom:12),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                imageUrl: restaurant.imagen,
                width: 90,
                height: 70,
                fit: BoxFit.cover,
                placeholder: (c,s) => const SizedBox(width:90, height:70, child: Center(child:CircularProgressIndicator())),
                errorWidget: (c,s,e) => const SizedBox(width:90, height:70, child:Center(child:Icon(Icons.broken_image))),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(restaurant.nombre, style: const TextStyle(fontSize:16, fontWeight: FontWeight.bold)),
                  const SizedBox(height:4),
                  Text(restaurant.tipoCocina),
                ],
              ),
            ),
            Column(
              children: [
                Text(restaurant.calificacion.toString()),
                const Icon(Icons.star, size:18),
              ],
            )
          ],
        ),
      ),
    );
  }
}
