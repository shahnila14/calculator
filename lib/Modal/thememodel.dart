import 'package:flutter/material.dart';
class ThemeModel with ChangeNotifier{
  bool isNotify=false;
  ThemeData _defaultTheme = ThemeData.light();
  ThemeData get defaultTheme =>_defaultTheme;
  void themeIs(bool isDarkMode){
    _defaultTheme=isDarkMode? ThemeData.dark():ThemeData.light();
    isNotify=isDarkMode;
    notifyListeners();
  }
}