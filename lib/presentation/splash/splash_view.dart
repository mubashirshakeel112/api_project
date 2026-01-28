import 'package:api_project/presentation/home/home_view.dart';
import 'package:api_project/presentation/login/login_view.dart';
import 'package:api_project/services/preferences_service.dart';
import 'package:flutter/material.dart';

class SplashView extends StatefulWidget {
  static const String id = '/splash_view';

  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 3), () {
      if (PreferencesService.isTokenAvailable) {
        Navigator.pushReplacementNamed(context, HomeView.id);
      } else {
        Navigator.pushReplacementNamed(context, LoginView.id);
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text('Splash View')));
  }
}
