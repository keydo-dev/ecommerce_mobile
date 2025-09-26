import 'dart:ui';

import 'package:flutter/material.dart';

class MainColors {
  MainColors._();

  static const primaryColor = MaterialColor(0xFF19253E, {
    200: Color(0xFF3A4660), // lebih terang
    400: Color(0xFF2B3550), // medium terang
    600: Color(0xFF141D32), // agak gelap
    800: Color(0xFF0D1422), // paling gelap
  });

  static const blackColor = MaterialColor(0xff000000, {
    200: Color(0xFF222222),
    400: Color(0xFF444444),
    600: Color(0xFF666666),
    800: Color(0xFF999999),
  });

  static const whiteColor = MaterialColor(0xffFAFAFA, {
    400: Color(0xffF5F5F5),
    500: Color(0xffE0E0E0),
    600: Color(0xffCCCCCC),
    800: Color(0xffB8B8B8),
  });

  static const greenColor = MaterialColor(0xFF4CD964, {
    200: Color(0xFF7CDB94),
    400: Color(0xFF60D47D),
    600: Color(0xFF44C35A),
    800: Color(0xFF329645),
  });
}
