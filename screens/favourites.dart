import 'package:flutter/material.dart';
import '../widgets/bus_card.dart';

class FavouritesScreen extends StatelessWidget {
  const FavouritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favourites')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView.separated(
            itemCount: 4,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              return BusCard(
                route: 'Fav ${index + 1}',
                eta: '${5 + index} min',
                status: 'Running',
                onTap: () => Navigator.pushNamed(context, '/bus_details'),
              );
            },
          ),
        ),
      ),
    );
  }
}
