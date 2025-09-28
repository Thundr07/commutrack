import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final SupabaseClient supabase = Supabase.instance.client;

  List<Map<String, dynamic>> buses = [];
  List<Map<String, dynamic>> routes = [];

  @override
  void initState() {
    super.initState();
    fetchBuses();
    fetchRoutes();
    subscribeToBusUpdates();
  }

  // Fetch buses
  Future<void> fetchBuses() async {
    final response = await supabase.from('buses').select('*, routes(*)');
    setState(() {
      buses = List<Map<String, dynamic>>.from(response);
    });
  }

  // Fetch routes
  Future<void> fetchRoutes() async {
    final response = await supabase.from('routes').select();
    setState(() {
      routes = List<Map<String, dynamic>>.from(response);
    });
  }

  // Subscribe to realtime bus updates
  void subscribeToBusUpdates() {
    supabase
        .channel('buses-changes')
        .onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'buses',
          callback: (payload) {
            fetchBuses();
          },
        )
        .subscribe();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Live Bus Tracker")),
      body: FlutterMap(
        options: MapOptions(
          center: LatLng(13.0827, 80.2707), // Default Chennai
          zoom: 12.5,
        ),
        children: [
          TileLayer(
            urlTemplate: "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
            subdomains: const ['a', 'b', 'c'],
          ),
          // Show buses as markers
          MarkerLayer(
            markers: buses.map((bus) {
              return Marker(
                width: 60.0,
                height: 60.0,
                point: LatLng(bus['latitude'], bus['longitude']),
                builder: (ctx) => GestureDetector(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: Text("Bus ${bus['bus_number']}"),
                        content: Text(
                          "Route: ${bus['routes']['name']}\n"
                          "Status: ${bus['status']}",
                        ),
                      ),
                    );
                  },
                  child: const Icon(
                    Icons.directions_bus,
                    color: Colors.red,
                    size: 35,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
