import 'package:flutter/material.dart';

class LiteModeScreen extends StatelessWidget {
  const LiteModeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lite Mode')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            children: const [
              Text(
                'Lite Mode is a low-data, simplified view for slow networks.',
              ),
              SizedBox(height: 12),
              ListTile(
                leading: Icon(Icons.low_priority),
                title: Text('Reduced animations'),
              ),
              ListTile(
                leading: Icon(Icons.data_saver_on),
                title: Text('No live map, list-only'),
              ),
              ListTile(
                leading: Icon(Icons.bolt),
                title: Text('Minimal icons and text'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
