import 'package:flutter/material.dart';

class BusRouteScreen extends StatelessWidget {
  const BusRouteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final stops = List.generate(12, (i) => 'Stop ${i + 1} • Landmark ${i + 1}');
    return Scaffold(
      appBar: AppBar(title: const Text('Bus Route')),
      body: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: stops.length,
          separatorBuilder: (_, __) => const Divider(),
          itemBuilder: (context, idx) {
            return ListTile(
              leading: CircleAvatar(child: Text('${idx + 1}')),
              title: Text(stops[idx]),
              subtitle: idx == 2 ? const Text('Current stop') : null,
            );
          },
        ),
      ),
    );
  }
}
