import 'package:ecommerce_mobile/features/splash/splash_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.light(),
        fontFamily: 'Poppins',
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 20),
            backgroundColor: const Color(0xffFFFFFF),
            foregroundColor: const Color(0xff19253E),
            textStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 20),
            side: BorderSide(color: Color(0xffFFFFFF)),
            foregroundColor: Color(0xffFFFFFF),
            textStyle: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(10),
          ),
          fillColor: Color(0xffF3F1F1),
          filled: true,
          hintStyle: TextStyle(color: Color(0xffC2BDBD)),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xffFFA451),
          centerTitle: true,
          toolbarHeight: 100,
          surfaceTintColor: Color(0xffFFA451),
          leadingWidth: 150,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
