import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/home_screen.dart';
import 'screens/buses_near_you.dart';
import 'screens/lite_mode.dart';
import 'screens/favourites.dart';
import 'screens/bus_details.dart';
import 'screens/bus_route.dart';
import 'screens/current_location.dart';
import 'screens/profile_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const CommuTrackApp());
}

class CommuTrackApp extends StatelessWidget {
  const CommuTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CommuTrack',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/home': (context) => const HomeScreen(),
        '/buses': (context) => const BusesNearYouScreen(),
        '/lite': (context) => const LiteModeScreen(),
        '/favourites': (context) => const FavouritesScreen(),
        '/bus_details': (context) => const BusDetailsScreen(),
        '/bus_route': (context) => const BusRouteScreen(),
        '/current_location': (context) => const CurrentLocationScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
    );
  }
}
