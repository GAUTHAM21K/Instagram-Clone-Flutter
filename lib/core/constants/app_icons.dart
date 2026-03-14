import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class AppIcons {
  // Navigation - Modern rounded styles
  static const IconData home = LucideIcons.house;
  static const IconData homeFilled =
      Icons.home_rounded; // Rounded material variant
  static const IconData search = LucideIcons.search;
  static const IconData add = LucideIcons.plus; // Rounded box variant for '+'
  static const IconData reels = LucideIcons.clapperboard;
  static const IconData profile = LucideIcons.circleUser;

  // Actions - Rounded and Instagram-specific silhouettes
  static const IconData heart = LucideIcons.heart;
  static const IconData heartFilled =
      Icons.favorite_rounded; // Smooth rounded fill

  // Comment icon with the tail on the right side
  static const IconData comment = LucideIcons.messageCircle;

  // The 'paper plane' send icon
  static const IconData share = LucideIcons.send;

  static const IconData bookmark = LucideIcons.bookmark;
  static const IconData bookmarkFilled = Icons.bookmark_rounded;

  // Top Bar Items
  static const IconData notifications = LucideIcons.heart;
  static const IconData messages =
      LucideIcons.messageCircleMore; // Rounded variant with dots
}
