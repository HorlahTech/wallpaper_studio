import 'package:flutter/material.dart';

class Wallpaper {
  final String id;
  final String name;
  final String category;
  final List<String> tags;
  final String description;
  final List<Color> gradientColors;
  bool isFavorite;

  Wallpaper({
    required this.id,
    required this.name,
    required this.category,
    this.tags = const [],
    this.description = '',
    required this.gradientColors,
    this.isFavorite = false,
  });
}
