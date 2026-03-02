import 'package:flutter/material.dart';
import '../screens/main_navigation_screen.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/country/country_detail_screen.dart';
import '../screens/disease/disease_detail_screen.dart';
import '../screens/network/network_graph_screen.dart';
import '../screens/profile/profile_screen.dart';

class AppRoutes {
  static const String initial = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home'; // Now uses main navigation
  static const String countryDetail = '/country-detail';
  static const String diseaseDetail = '/disease-detail';
  static const String networkGraph = '/network-graph';
  static const String profile = '/profile';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case initial:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const MainNavigationScreen());
      case countryDetail:
        return MaterialPageRoute(builder: (_) => const CountryDetailScreen());
      case diseaseDetail:
        return MaterialPageRoute(builder: (_) => const DiseaseDetailScreen());
      case networkGraph:
        return MaterialPageRoute(builder: (_) => const NetworkGraphScreen());
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
