import 'package:flutter/material.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

class ThemeCubit extends HydratedCubit<ThemeMode> {
  ThemeCubit() : super(ThemeMode.system);

  // toggle light/dark mode
  void updateTheme(ThemeMode themeMode) => emit(themeMode);

  @override
  ThemeMode? fromJson(Map<String, dynamic> json) {
    if (json['themeMode'] == 'dark') {
      return ThemeMode.dark;
    } else if (json['themeMode'] == 'light') {
      return ThemeMode.light;
    }
    return ThemeMode.system; // default to system theme
  }

  @override
  Map<String, dynamic>? toJson(ThemeMode state) {
    if (state == ThemeMode.dark) {
      return {'themeMode': 'dark'};
    } else if (state == ThemeMode.light) {
      return {'themeMode': 'light'};
    }
    return {'themeMode': 'system'}; // default to system theme
  }
}
