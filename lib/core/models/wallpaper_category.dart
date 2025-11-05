import 'package:flutter/material.dart';

class WallpaperCategory {
  final String title;
  final String description;
  final int wallpaperCount;
  final String imagePath;
  final List<Color> gradientColors;

  WallpaperCategory({
    required this.title,
    required this.description,
    required this.wallpaperCount,
    this.imagePath = '',
    required this.gradientColors,
  });
}
