import 'package:flutter/material.dart';
import '../models/restaurant.dart';
import 'package:cached_network_image/cached_network_image.dart';

class DetailView extends StatefulWidget {
  final Restaurant restaurant;
  const DetailView({super.key, required this.restaurant});

  @override
  State<DetailView> createState() => _DetailViewState();
}

class _DetailViewState extends State<DetailView> {
  bool showHorario = false;
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    final r = widget.restaurant;
    return Scaffold(
      appBar: AppBar(title: Text(r.nombre)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CachedNetworkImage(
                  imageUrl: r.imagen,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  placeholder: (c, s) => const SizedBox(height:180, child: Center(child: CircularProgressIndicator())),
                  errorWidget: (c, s, e) => const SizedBox(height:180, child: Center(child: Icon(Icons.broken_image, size:48))),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(r.tipoCocina, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                Row(children: [
                  Text(r.calificacion.toString(), style: const TextStyle(fontSize: 16)),
                  const SizedBox(width: 8),
                  IconButton(
                    tooltip: 'Favorito',
                    onPressed: () => setState(() => isFavorite = !isFavorite),
                    icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border, color: isFavorite ? Colors.red : null),
                  )
                ])
              ],
            ),
            const SizedBox(height: 8),
            Text(r.descripcion),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => setState(() => showHorario = !showHorario),
              child: Text(showHorario ? 'Ocultar horario' : 'Mostrar horario'),
            ),
            if (showHorario)
              Padding(
                padding: const EdgeInsets.only(top:8.0),
                child: Row(
                  children: [
                    const Icon(Icons.access_time),
                    const SizedBox(width:8),
                    Text(r.horario),
                  ],
                ),
              ),
            const SizedBox(height: 16),
            Text('Dirección', style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(r.direccion),
          ],
        ),
      ),
    );
  }
}
