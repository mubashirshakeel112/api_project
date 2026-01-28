import 'package:api_project/presentation/home/home_view.dart';
import 'package:api_project/presentation/login/login_view.dart';
import 'package:api_project/presentation/splash/splash_view.dart';
import 'package:flutter/material.dart';

class RouteGenerator {
  static Route<dynamic> generateRoutes(RouteSettings settings) {
    switch (settings.name) {
      case LoginView.id:
        return MaterialPageRoute(builder: (_) => LoginView());
      case SplashView.id:
        return MaterialPageRoute(builder: (_) => SplashView());
      case HomeView.id:
        return MaterialPageRoute(builder: (_) => HomeView());
      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(appBar: AppBar(title: Text('Error'))),
    );
  }
}
