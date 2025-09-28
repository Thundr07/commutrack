import 'package:flutter/material.dart';

class CurrentLocationScreen extends StatelessWidget {
  const CurrentLocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Current Location')),
      body: const SafeArea(
        child: Center(
          child: Text('Current location & nearby stops map placeholder'),
        ),
      ),
    );
  }
}
