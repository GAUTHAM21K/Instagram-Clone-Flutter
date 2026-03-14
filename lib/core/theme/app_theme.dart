import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_color.dart';

class AppTheme {
  static TextStyle get instagramSansHeading => GoogleFonts.gabarito(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5, // Mimics the tight "squircle" look
  );
  static TextTheme get textTheme => TextTheme(
    // Used for Captions and Comments for high readability [cite: 7]
    bodyMedium: GoogleFonts.roboto(
      fontSize: 14,
      fontWeight: FontWeight.w400, // Regular weight for captions
      color: Colors.black,
    ),
    // Used for Usernames to create visual hierarchy
    titleSmall: GoogleFonts.roboto(
      fontSize: 14,
      fontWeight: FontWeight.w600, // Semi-bold for usernames
      color: Colors.black,
    ),
  );
  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.white,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: AppColors.black, size: 24),
        titleTextStyle: TextStyle(
          color: AppColors.black,
          fontSize: 24,
          fontWeight: FontWeight.w700,
          // Use Gabarito as the closest free alternative to Instagram Sans
          fontFamily: 'InstagramSans',
        ),
      ),
      // Mirroring system fonts: SF Pro (iOS) / Roboto (Android)
      textTheme: GoogleFonts.robotoTextTheme().copyWith(
        bodyLarge: const TextStyle(color: AppColors.black, fontSize: 14),
        bodyMedium: const TextStyle(color: AppColors.black, fontSize: 14),
        titleSmall: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.white,
        selectedItemColor: AppColors.black,
        unselectedItemColor: AppColors.black,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}
