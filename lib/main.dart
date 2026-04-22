import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'جولي تاكسي',
      theme: ThemeData(
        primarySwatch: Colors.amber,
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
        textTheme: GoogleFonts.tajawalTextTheme(ThemeData.light().textTheme),
        primaryTextTheme: GoogleFonts.tajawalTextTheme(
          ThemeData.light().primaryTextTheme,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
