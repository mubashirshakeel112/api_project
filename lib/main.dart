import 'package:api_project/base/app_view.dart';
import 'package:api_project/services/preferences_service.dart';
import 'package:flutter/cupertino.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await PreferencesService.init();
  runApp(AppView());
}