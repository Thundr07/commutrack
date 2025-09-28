import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/buses_near_you.dart';
import '../screens/favourites.dart';
import '../screens/profile_screen.dart';
import '../theme/app_theme.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;
  final PageStorageBucket _bucket = PageStorageBucket();

  // Give each page a PageStorageKey so state (scroll position, form state) is preserved
  final List<Widget> _pages = const [
    HomeScreen(key: PageStorageKey('home')),
    BusesNearYouScreen(key: PageStorageKey('buses')),
    FavouritesScreen(key: PageStorageKey('favs')),
    ProfileScreen(key: PageStorageKey('profile')),
  ];

  void _onTap(int index) => setState(() => _selectedIndex = index);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Scaffold here ensures a Material ancestor for all tab content
      body: Material(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: PageStorage(
          bucket: _bucket,
          child: IndexedStack(index: _selectedIndex, children: _pages),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onTap,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: AppTheme.primaryBlue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.directions_bus),
            label: "Buses",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star_border),
            label: "Favourites",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
