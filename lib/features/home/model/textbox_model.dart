import 'package:flutter/material.dart';

class CustomTextBox {
  final String hintText;
  final IconData icon;
  final bool isPassword; // tambahin biar tau ini password atau bukan

  const CustomTextBox({
    required this.hintText,
    required this.icon,
    this.isPassword = false,
  });
}