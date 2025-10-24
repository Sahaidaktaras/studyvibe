import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primarySwatch: Colors.grey,
    scaffoldBackgroundColor: Colors.white,
    shadowColor: Colors.black12,
    dividerColor: Colors.grey.shade400,
    cardColor: const Color(0xFFF7F7F7),

    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: Colors.deepOrangeAccent,
      foregroundColor: Colors.black,
      titleTextStyle: GoogleFonts.pangolin(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
    ),
    textTheme: GoogleFonts.pangolinTextTheme().apply(
      bodyColor: Colors.black,
      displayColor: Colors.black,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.deepOrangeAccent,
        textStyle: GoogleFonts.pangolin(fontSize: 16),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(

      selectedItemColor: Colors.blue,
      unselectedItemColor: Colors.black,
      selectedLabelStyle: GoogleFonts.pangolin(fontSize: 12),
      unselectedLabelStyle: GoogleFonts.pangolin(fontSize: 12),
    ),
  );

  static ThemeData darkTheme = ThemeData(

    brightness: Brightness.dark,
    primarySwatch: Colors.deepOrange,
    scaffoldBackgroundColor: Colors.grey[900],
    shadowColor: Colors.black12,
    dividerColor: Colors.grey.shade600,
    cardColor: Colors.grey[800]!,
    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: Colors.deepOrangeAccent,
      foregroundColor: Colors.white,
      titleTextStyle: GoogleFonts.pangolin(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),
    textTheme: GoogleFonts.pangolinTextTheme().apply(
      bodyColor: Colors.white,
      displayColor: Colors.white,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.deepOrangeAccent,
        textStyle: GoogleFonts.pangolin(fontSize: 16),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      selectedItemColor: Colors.blue[300],
      unselectedItemColor: Colors.grey[300],
      selectedLabelStyle: GoogleFonts.pangolin(fontSize: 12),
      unselectedLabelStyle: GoogleFonts.pangolin(fontSize: 12),
    ),
  );
}