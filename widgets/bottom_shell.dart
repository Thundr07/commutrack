import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class BottomShell extends StatefulWidget {
  final int initialIndex;
  const BottomShell({super.key, this.initialIndex = 0});

  @override
  State<BottomShell> createState() => _BottomShellState();
}

class _BottomShellState extends State<BottomShell> {
  int _selected = 0;
  final List<Widget> _tabs = const [
    // we use the routes so these can be placeholders; actual usage in HomeScreen will replace
    // these are minimal placeholders for bottom navigation behaviour if needed
    Center(child: Text('Home Placeholder')),
    Center(child: Text('Map Placeholder')),
    Center(child: Text('Favorites Placeholder')),
    Center(child: Text('Profile Placeholder')),
  ];

  @override
  void initState() {
    super.initState();
    _selected = widget.initialIndex;
  }

  void _onTap(int idx) {
    setState(() => _selected = idx);
    // you can route for each tab instead of swapping child
    switch (idx) {
      case 0:
        Navigator.pushReplacementNamed(context, '/home');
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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _tabs[_selected],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selected,
        onTap: _onTap,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppTheme.primaryBlue,
        unselectedItemColor: Colors.grey[600],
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
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
