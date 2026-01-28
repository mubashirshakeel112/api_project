import 'dart:developer';

import 'package:api_project/presentation/home/cubit/theme_state.dart';
import 'package:api_project/services/preferences_service.dart';
import 'package:bloc/bloc.dart';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit() : super(ThemeState(isDark: PreferencesService.theme));

  Future<void> toggleTheme() async {
    try {
      bool isDark = !state.isDark;
      await PreferencesService.setTheme(isDark);
      emit(state.copyWith(isDark: isDark));
    } catch (e) {
      log('Error: $e');
    }
  }
}