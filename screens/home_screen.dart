import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/bus_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openBuses(BuildContext context) =>
      Navigator.pushNamed(context, '/buses');
  void _openFavourites(BuildContext context) =>
      Navigator.pushNamed(context, '/favourites');
  void _openLite(BuildContext context) => Navigator.pushNamed(context, '/lite');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CommuTrack'),
        backgroundColor: AppTheme.background,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 12),
          child: Column(
            children: [
              // search + quick actions
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search by bus number or stop',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _openBuses(context),
                      icon: const Icon(Icons.near_me),
                      label: const Text('Buses Near You'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _openLite(context),
                      icon: const Icon(Icons.light_mode),
                      label: const Text('Lite Mode'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              // quick cards (favorites / recent)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Recommended',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  TextButton(
                    onPressed: () => _openFavourites(context),
                    child: const Text('View all'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              // sample bus list
              Expanded(
                child: ListView.separated(
                  itemCount: 6,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    return BusCard(
                      route: 'B${100 + index}',
                      eta: '${3 + index} mins',
                      status: index % 2 == 0 ? 'Arriving' : 'Running',
                      onTap: () => Navigator.pushNamed(context, '/bus_details'),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: AppTheme.primaryBlue,
        unselectedItemColor: Colors.grey[600],
        onTap: (i) {
          switch (i) {
            case 0:
              // already on home
              break;
            case 1:
              Navigator.pushReplacementNamed(context, '/buses');
              break;
            case 2:
              Navigator.pushReplacementNamed(context, '/favourites');
              break;
            case 3:
              Navigator.pushReplacementNamed(context, '/profile');
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.directions_bus),
            label: 'Buses',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star_border),
            label: 'Favourites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
