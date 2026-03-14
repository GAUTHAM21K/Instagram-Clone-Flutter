import 'package:flutter/material.dart';
import '../constants/app_color.dart';

class InstagramSnackbar {
  static void show(BuildContext context, String message) {
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    // Removes existing snackbar before showing a new one
    scaffoldMessenger.removeCurrentSnackBar();

    scaffoldMessenger.showSnackBar(
      SnackBar(
        content: Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppColors.white,
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ),
        backgroundColor: AppColors.black.withOpacity(0.9),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 3), // Persists for a few seconds
      ),
    );
  }
}
