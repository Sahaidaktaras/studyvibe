import 'package:flutter/material.dart';

class ThemeNotifier extends ChangeNotifier{
  ThemeMode _themeMode = ThemeMode.system;
  ThemeMode get themeMode=> _themeMode;

  void changeThemeMod(String modeStr){
     if(modeStr!= null){
       _themeMode  = ThemeMode.values.firstWhere(
             (e) => e.name == modeStr.toLowerCase(),
       );
      notifyListeners();
     }
  }
}
