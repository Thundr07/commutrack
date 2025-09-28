import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/bus_card.dart';

class BusesNearYouScreen extends StatelessWidget {
  const BusesNearYouScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buses Near You')),
      body: SafeArea(
        child: Column(
          children: [
            // Map placeholder
            Container(
              margin: const EdgeInsets.all(16),
              height: 200,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.withOpacity(0.12)),
              ),
              child: const Center(
                child: Icon(Icons.map_outlined, size: 64, color: Colors.grey),
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: 8,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, i) {
                  return BusCard(
                    route: 'B${201 + i}',
                    eta: '${2 + i} min',
                    status: i % 2 == 0 ? 'Arriving' : 'Running',
                    onTap: () => Navigator.pushNamed(context, '/bus_details'),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
