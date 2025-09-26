import 'package:flutter/material.dart';

class Fruit {
  final String imagePath;
  final String name;
  final String calories;
  final String price;
  final String unit;
  final Color backgroundColor;

  Fruit({
    required this.imagePath,
    required this.name,
    required this.calories,
    required this.price,
    required this.unit,
    required this.backgroundColor,
  });
}
